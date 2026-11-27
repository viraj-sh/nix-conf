_ : {
    programs.nvf.settings = {
        vim.options = {
            autoindent = true;
            cmdheight = 1;
            cursorlineopt = "both";
            mouse = "";
            shiftwidth = 2;
            tabstop = 2;
            signcolumn = "yes";
            splitright = true;
            splitbelow = true;
            termguicolors = true;
            tm = 300;
            updatetime = 250;
            wrap = true;

            # freeform
            number = true;
            relativenumber = true;
            cursorline = true;
            cursorcolumn = false;
            showmode = true;
            showcmd = true;
            laststatus = 2;
            ruler = false;
            pumheight = 15;
            pumblend = 0;

            expandtab = true;
            softtabstop = 4;
            smartindent = true;
            breakindent = true;
            copyindent = true;
            preserveindent = true;
            textwidth = 0;
            linebreak = true;
            virtualedit = "block";

            scrolloff = 10;
            sidescrolloff = 10;
            sidescroll = 1;
            equalalways = true;

            ignorecase = true;
            smartcase = true;
            incsearch = true;
            hlsearch = true;
            inccommand = "split";

            completeopt = ["menu" "menuone" "noselect" ];
            wildmode = "longest:full,full";
            wildignore = [
            "*.o"
            "*.a"
            "*.so"
            "*.pyc"
            "node_modules"
            ".git"
            ".venv"
            "dist"
            "build"
            "__pycache__"
            ];

            hidden = true;
            autoread = true;
            fileencoding = "utf-8";
            encoding = "utf-8";
            backup = false;
            writebackup = true;
            swapfile = true;
            undofile = true;
            undolevels = 10000;
            timeoutlen = 400;
            ttimeoutlen = 10;

            foldlevel = 99;
            foldlevelstart = 99;
            foldenable = true;

            conceallevel = 0;
            list = true;
            listchars = {
              tab = "» ";
              trail = "·";
              nbsp = "␣";
              extends = "›";
              precedes = "‹";
            };

        };
    };
}
