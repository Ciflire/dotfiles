# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:
let
  qbUser = config.services.qbittorrent.user;
  qbUid = toString config.users.users.${qbUser}.uid;
  table = "51820";
  endpointIp = "62.93.166.122"; # IP de l'endpoint Proton
in
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ../common/core

    ../common/optional/caddy.nix
    ../common/optional/jellyfin.nix
    ../common/optional/prowlarr.nix
    ../common/optional/qbittorrent.nix
    ../common/optional/radarr.nix
    ../common/optional/seerr.nix
    ../common/optional/sonarr.nix
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "homelab"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "fr";

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    #  wget
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.fail2ban = {
    enable = true;
    maxretry = 5;
    bantime = "24h";
  };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  services.resolved.enable = true;

  networking.networkmanager.dns = "systemd-resolved";

  # Optionnel : DNS globaux par défaut
  networking.nameservers = [
    "1.1.1.1"
    "9.9.9.9"
  ];

  # --- WireGuard : interface sur l'hôte, routes dans une table dédiée ---
  networking.wireguard.interfaces.protonvpn = {
    ips = [ "10.2.0.2/32" ];
    privateKeyFile = "/var/lib/wireguard/protonvpn.key";
    table = "51820"; # la route par défaut va dans la table 51820, pas dans main
    peers = [
      {
        publicKey = "IjsYenMdJFqbaNdVDx9t9NROTkA4EHBpXVejC36E1Wk=";
        endpoint = "62.93.166.122:51820";
        allowedIPs = [ "0.0.0.0/0" ];
        persistentKeepalive = 25;
      }
    ];

    # Les paquets marqués utilisent la table 51820
    postSetup = ''
      # Le trafic WireGuard vers l'endpoint ne doit jamais entrer dans le tunnel
      ${pkgs.iproute2}/bin/ip rule add to ${endpointIp}/32 lookup main priority 98
            # Tout ce que fait l'utilisateur qbittorrent passe par la table du VPN
            ${pkgs.iproute2}/bin/ip rule add uidrange ${qbUid}-${qbUid} table ${table} priority 99
            # Sockets liés à l'interface ou à son adresse
            ${pkgs.iproute2}/bin/ip rule add oif protonvpn table ${table} priority 101
            ${pkgs.iproute2}/bin/ip rule add from 10.2.0.2 table ${table} priority 102
    '';
    postShutdown = ''
      ${pkgs.iproute2}/bin/ip rule del to ${endpointIp}/32 lookup main priority 98 || true
      ${pkgs.iproute2}/bin/ip rule del uidrange ${qbUid}-${qbUid} table ${table} priority 99 || true
      ${pkgs.iproute2}/bin/ip rule del oif protonvpn table ${table} priority 101 || true
      ${pkgs.iproute2}/bin/ip rule del from 10.2.0.2 table ${table} priority 102 || true
    '';
  };

  users.users.qbittorrent = {
    isSystemUser = true;
    group = "qbittorrent";
    # pas de shell de login nécessaire
  };
  users.groups.qbittorrent = { }; # Les réponses arrivent par le tunnel alors que main route vers l'interface physique
  networking.firewall.checkReversePath = "loose";

  # --- Marquage par UID, masquerade et kill switch ---
  networking.nftables.enable = true;
  networking.nftables.tables.qbit-vpn = {
    family = "inet";
    content = ''
      # Marque les paquets de qBittorrent (type route : force un nouveau routage)
      chain mark-out {
        type route hook output priority mangle; policy accept;
        meta skuid 994 meta mark set 51820
      }

      # Réécrit l'IP source (celle de l'interface physique) en 10.2.0.2
      chain nat-post {
        type nat hook postrouting priority srcnat; policy accept;
        oifname "protonvpn" masquerade
      }

      # Kill switch : qBittorrent ne peut sortir que par le VPN (ou en local)
      chain killswitch {
        type filter hook output priority filter; policy accept;
        meta skuid 994 oifname != { "lo", "protonvpn" } drop
      }
    '';
  };
  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
