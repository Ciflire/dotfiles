{...}: {
  virtualisation.oci-containers.containers.clonarr = {
    image = "ghcr.io/prophetse7en/clonarr:latest";
    environment = {
      TZ = "Europe/Stockholm";
      PUID = "1000";
      PGID = "100";
    };
    volumes = [ "/var/lib/clonarr:/config" ];
    # réseau de l'hôte : Radarr/Sonarr accessibles via localhost
    extraOptions = [ "--network=host" ];
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/clonarr 0750 1000 100 -"
  ];
}
}
