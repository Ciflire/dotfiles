{ ... }:
{
  services.qbittorrent = {
    enable = true;
    serverConfig = {
      BitTorrent.Session = {
        InterfaceName = "protonvpn";
      };
      Preferences = {
        WebUI = {
          BanDuration = 10;
        };
        IPFilter = {
          BannedIps = "";
        };
      };
    };
  };

}
