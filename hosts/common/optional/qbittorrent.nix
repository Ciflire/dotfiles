{ ... }:
{
  services.qbittorrent = {
    enable = true;
    serverConfig = {
      Application.FileLogger = {
        Age = 1;
        AgeType = 1;
        Backup = true;
        DeleteOld = true;
        Enabled = true;
        MaxSizeBytes = 66560;
        Path = "logs";
      };

      BitTorrent.Session = {
        Interface = "protonvpn";
        InterfaceName = "protonvpn";
        DefaultSavePath = "/data/torrents";
        ExcludedFileNames = "*.rar, *.r[0-9]*";
        MaxActiveDownloads = 100;
        MaxActiveTorrents = 500;
        MaxActiveUploads = 100;
        DisableAutoTMMByDefault = false;
        DisableAutoTMMTriggers = {
          CategorySavePathChanged = false;
          DefaultSavePathChanged = false;
        };
        StartPaused = false;
      };
      Core = {
        AutoDeleteAddedTorrentFile = "Never";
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
