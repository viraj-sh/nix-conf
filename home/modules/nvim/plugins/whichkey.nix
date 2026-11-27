{ pkgs, ... }: {
  programs.nvf.settings.vim.lazy.plugins = {
    "which-key.nvim" = {
      package = pkgs.vimPlugins.which-key-nvim;
      setupModule = "which-key";
      event = [ "DeferredUIEnter" ];
      setupOpts = {
        preset = "modern";
        delay = 400;
        icons = {
          breadcrumb = "»";
          separator = "➜";
          group = "+";
        };
      };
    };
  };
  programs.nvf.settings.vim = {
    binds.whichKey.register = {
      "<leader>f" = "Find";
      "<leader>e" = "Explorer";
      "<leader>b" = "Buffers";
      "<leader>g" = "Git";
      "<leader>l" = "LSP";
      "<leader>d" = "Debug";
      "<leader>t" = "Tests/Toggles";
      "<leader>a" = "AI";
      "<leader>q" = "Diagnostics";
    };
  };
}
