{ ... }:
{
  services.jellyfin = {
    enable = true;
    user = "homelab";
    openFirewall = true;
  };
}
