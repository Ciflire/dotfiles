{ config, pkgs, ... }:
{
  virtualisation.podman.enable = true;
  virtualisation.oci-containers.backend = "podman";

  virtualisation.oci-containers.containers.wizarr = {
    image = "ghcr.io/wizarrrr/wizarr:latest"; # idéalement, épingle une version précise
    # Écoute uniquement en local : seul Caddy y accède
    ports = [ "127.0.0.1:5690:5690" ];
    volumes = [ "/var/lib/wizarr:/data/database" ];
    environment = {
      APP_URL = "https://join.example.com";
      TZ = "Europe/Stockholm";
      DISABLE_BUILTIN_AUTH = "false";
    };
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/wizarr 0750 root root -"
  ];
}
