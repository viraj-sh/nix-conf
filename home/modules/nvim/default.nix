_: {
    imports = [
        ./options.nix
        ./packages.nix
        ./keymaps.nix
        ./plugins
    ];
  programs.nvf = {
      enable = true;
  };
}
