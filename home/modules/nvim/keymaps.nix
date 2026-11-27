_: {
  programs.nvf.settings.vim.keymaps = [
    {
      key = "jk";
      mode = "i";
      silent = true;
      noremap = true;
      action = "<Esc>";
      desc = "Escape insert mode";
    }
    {
      key = "<leader>w";
      mode = "n";
      action = "<cmd>write<cr>";
      desc = "Save file";
    }
    {
      key = "<Esc>";
      mode = "n";
      action = "<cmd>nohlsearch<cr>";
      silent = true;
      noremap = true;
      desc = "Clear search highlight";
    }
    {
      key = "<C-h>";
      mode = "n";
      action = "<C-w>h";
      silent = true;
      noremap = true;
      desc = "Move to left window";
    }
    # Window Navigation
    {
      key = "<C-j>";
      mode = "n";
      action = "<C-w>j";
      silent = true;
      noremap = true;
      desc = "Move to bottom window";
    }
    {
      key = "<C-k>";
      mode = "n";
      action = "<C-w>k";
      silent = true;
      noremap = true;
      desc = "Move to top window";
    }
    {
      key = "<C-l>";
      mode = "n";
      action = "<C-w>l";
      silent = true;
      noremap = true;
      desc = "Move to right window";
    }

    # Resize window
    {
      key = "<C-Up>";
      mode = "n";
      action = "<cmd>resize +2<cr>";
      silent = true;
      noremap = true;
      desc = "Increase window height";
    }
    {
      key = "<C-Down>";
      mode = "n";
      action = "<cmd>resize -2<cr>";
      silent = true;
      noremap = true;
      desc = "Decrease window height";
    }
    {
      key = "<C-Left>";
      mode = "n";
      action = "<cmd>vertical resize -2<cr>";
      silent = true;
      noremap = true;
      desc = "Decrease window width";
    }
    {
      key = "<C-Right>";
      mode = "n";
      action = "<cmd>vertical resize +2<cr>";
      silent = true;
      noremap = true;
      desc = "Increase window width";
    }

    # Move Lines

    {
      key = "<A-j>";
      mode = "n";
      action = "<cmd>move .+1<cr>==";
      silent = true;
      noremap = true;
      desc = "Move line down";
    }
    {
      key = "<A-k>";
      mode = "n";
      action = "<cmd>move .-2<cr>==";
      silent = true;
      noremap = true;
      desc = "Move line up";
    }
    {
      key = "<A-j>";
      mode = "v";
      action = ":move '>+1<cr>gv=gv";
      silent = true;
      noremap = true;
      desc = "Move selection down";
    }
    {
      key = "<A-k>";
      mode = "v";
      action = ":move '<-2<cr>gv=gv";
      silent = true;
      noremap = true;
      desc = "Move selection up";
    }

    # Buffer Navigation
    {
      key = "[b";
      mode = "n";
      action = "<cmd>bprevious<cr>";
      desc = "Previous buffer";
    }
    {
      key = "]b";
      mode = "n";
      action = "<cmd>bnext<cr>";
      desc = "Next buffer";
    }
    {
      key = "<leader>bd";
      mode = "n";
      action = "<cmd>bdelete<cr>";
      desc = "Delete buffer";
    }

    # Diagnostics

    {
      key = "]d";
      mode = "n";
      action = "vim.diagnostic.goto_next";
      desc = "Next diagnostic";
    }
    {
      key = "[d";
      mode = "n";
      action = "vim.diagnostic.goto_prev";
      desc = "Previous diagnostic";
    }
    {
      key = "<leader>cd";
      mode = "n";
      action = "vim.diagnostic.open_float";
      desc = "Diagnostic details";
    }

    # visual mode indentation

    {
      key = "<";
      mode = "v";
      action = "<gv";
      silent = true;
      noremap = true;
      desc = "Indent left, keep selection";
    }

    {
      key = ">";
      mode = "v";
      action = ">gv";
      silent = true;
      noremap = true;
      desc = "Indent right, keep selection";
    }

    # search navigation

    {
      key = "n";
      mode = "n";
      action = "nzzzv";
      silent = true;
      noremap = true;
      desc = "Next match, center screen";
    }
    {
      key = "N";
      mode = "n";
      action = "Nzzzv";
      silent = true;
      noremap = true;
      desc = "Previous match, center screen";
    }
    {
      key = "G";
      mode = "n";
      action = "Gzz";
      silent = true;
      noremap = true;
      desc = "Go to end, center screen";
    }
  ];
}
