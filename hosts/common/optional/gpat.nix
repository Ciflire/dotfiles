{...}: {

  sops.secrets."github_token" = {
    path = "/home/ciflire/.config/nix/github_token.conf";
    mode = "0400";
  };

}
