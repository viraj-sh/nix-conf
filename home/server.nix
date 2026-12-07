{
  lib,
  ...
}:
{
  imports = [
    ./modules/git.nix
    ./modules/nvim.nix
    ./modules/shell.nix
    ./modules/fastfetch.nix
  ];

  home = {
    username = "virajs-server";
    homeDirectory = lib.mkForce "/home/virajs-server";
    stateVersion = "26.11";
  };
  programs.home-manager.enable = true;
  home.sessionPath = [ "$HOME/.local/bin" ];
}
