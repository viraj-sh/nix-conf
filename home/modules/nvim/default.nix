_: {
    imports = [
        ./options.nix
        ./packages.nix
        ./keymaps.nix
    ];
  programs.nvf = {
      enable = true;
  };
}
