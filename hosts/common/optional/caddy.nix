{ pkgs, ... }:
{
  networking.firewall.allowedTCPPorts = [80 443];
  services.caddy = {
    enable = true;

    virtualHosts = {
      "clonarr.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:6060
        '';
      };
      "git.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:3000
        '';
      };
      "watch.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:8096
        '';
      };
      "lidarr.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:8686
        '';
      };
      "prowlarr.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:9696
        '';
      };
      "qbittorrent.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:8080
        '';
      };
      "radarr.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:7878
        '';
      };
      "catalogue.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:5055
        '';
      };
      "sonarr.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:8989
        '';
      };
      "vaultwarden.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:8000
        '';
      };
      "invite.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:5690
        '';
      };
      "prometheus.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:9090
        '';
      };
      "monitoring.craplume.fr" = {
        extraConfig = ''
          reverse_proxy 127.0.0.1:3000
        '';
      };
    };
  };

  environment.systemPackages = with pkgs; [
    caddy
    nssTools
  ];
}
