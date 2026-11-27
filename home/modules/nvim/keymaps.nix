_ : {
    programs.nvf.settings.vim.keymaps = [
    {
        key = "jk";
        mode = "i";
        silent = true;
        noremap = true;
        action = "<Esc>";
    }
    ];
}
