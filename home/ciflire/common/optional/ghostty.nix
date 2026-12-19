{ ... }: {
  programs.ghostty = {
    enable = true;
    systemd.enable = true;

    settings = {
      focus-follows-mouse = true;
    };

  };
}
