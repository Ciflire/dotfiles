{
  pkgs,
  config,
  configLib,
  ...
}:
{
  home-manager.users."homelab" = import (
    configLib.relativeToRoot "home/homelab/${config.networking.hostName}.nix"
  );

  imports = [

  ];


  users.users."homelab" = {
    isNormalUser = true;
    description = "homelab";
    extraGroups = [ "networkmanager" "wheel" ];
    openssh.authorizedKeys.keys = [
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIP3AGUrO+R/+Wr/7WppEM2wbWjRj3FSNJVyANXVf8p55AAAABHNzaDo= ciflire@vivobook14"
    ];
    packages = with pkgs; [
      git
      helix
      nixd
      nixfmt
      lazygit
    ];
  };
}
