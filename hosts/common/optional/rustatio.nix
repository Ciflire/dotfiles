{ pkgs, ... }:
{
  virtualisation.oci-containers.containers.rustatio = {
    image = "ghcr.io/takitsu21/rustatio:latest";
    extraOptions = [ "--network=host" ];
    environment = {
      PORT = "8081";
      RUST_LOG = "info";
      VPN_PORT_SYNC = "off";
      PUID = "994";
      PGID = "994"; # à vérifier avec : id -g qbittorrent
    };
    environmentFiles = [ "/var/lib/rustatio/env" ];
    volumes = [ "rustatio_data:/data" "/data/torrents:/torrents:ro"];
  };

  # Bloque ce qui ne passe pas par le VPN pour cet UID
  systemd.services.vpn-killswitch = {
    wantedBy = [ "multi-user.target" ];
    before = [ "qbittorrent.service" "podman-rustatio.service" ];
    requiredBy = [ "qbittorrent.service" "podman-rustatio.service" ];
    serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
    path = [ pkgs.iproute2 ];
    script = ''
      ip -4 rule del priority 103 2>/dev/null || true
      ip -4 rule add priority 103 uidrange 994-994 prohibit
      ip -6 rule del priority 99 2>/dev/null || true
      ip -6 rule add priority 99 uidrange 994-994 prohibit
    '';
  };
}
