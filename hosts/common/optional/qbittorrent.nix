{ ... }:
{
  services.qbittorrent = {
    enable = true;
    serverConfig = {
      BitTorrent.Session = {
        Interface = "protonvpn";
        InterfaceName = "protonvpn";
        DefaultSavePath = "/data/torrents";
        ExcludedFileNames = "*.rar, *.r[0-9]*";
        MaxActiveDownloads = 100;
        MaxActiveTorrents = 500;
        MaxActiveUploads = 100;
      };
      Preferences = {
        WebUI = {
          BanDuration = 10;
          Password_PBKDF2="@ByteArray(alVlJvRLuwNGqKYjt4jnxg==:y8P/iLTaIjAIMWlGzEL27tDoXZULIbWLVap8Pji9wCD/D4Xz33GKpEpohQBSHscfzLBZW7KEw0MT9vnXpzpznQ==)";
          Username = "homelab";
        };
        IPFilter = {
          BannedIps = "";
        };
      };
    };
  };

}
