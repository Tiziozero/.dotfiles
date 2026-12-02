-- everything works for me
vim.g.mapleader = " "
vim.opt.swapfile = false
vim.opt.winborder = "rounded"
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
-- vim.opt.showtabline = 4
vim.opt.signcolumn = "yes"
vim.opt.smartindent = true
vim.opt.wrap = true
-- vim.opt.cursorcolumn = false
vim.opt.colorcolumn = "80"
vim.opt.mouse = ""
-- show tab/spaces
vim.opt.list = true
vim.opt.listchars = {
  tab = "▸ ",
  space = "·",
  trail = "·",
}



vim.pack.add({
    { src = "https://github.com/nyoom-engineering/oxocarbon.nvim" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/ThePrimeagen/harpoon" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", lazy = false }, -- build = ":TSUpdate" },
    { src = "https://github.com/vrischmann/tree-sitter-templ" },
    { src = "https://github.com/nvim-telescope/telescope.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },

    { src = "https://github.com/ellisonleao/gruvbox.nvim.git" }, -- cholorscheme
    { src = "https://github.com/rose-pine/neovim.git" }, -- rose-pine
    { src = "https://github.com/metalelf0/black-metal-theme-neovim.git" }, -- black-metal

    { src = "https://github.com/williamboman/mason.nvim" },
    { src = "https://github.com/williamboman/mason-lspconfig.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/hrsh7th/nvim-cmp" },
    { src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
    { src = "https://github.com/L3MON4D3/LuaSnip" },
    { src = "https://github.com/ej-shafran/compile-mode.nvim" },
})
-- make background transparent
vim.cmd[[colorscheme oxocarbon ]]
vim.opt.background = "dark"
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "Statusline", { bg = "none" })

-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
-- vim.api.nvim_set_hl(0, 'LineNr', { bg = nil })

vim.cmd[[hi StatusLine guibg=NONE ctermbg=NONE]]
vim.cmd[[hi StatusLineNC guibg=NONE ctermbg=NONE]]

-- harpoon
local mark = require("harpoon.mark")
local ui = require("harpoon.ui")

vim.keymap.set("n", "<leader>a", mark.add_file)
vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu)

vim.keymap.set("n", "<C-t>", function() ui.nav_file(1) end)
vim.keymap.set("n", "<C-h>", function() ui.nav_file(2) end)
vim.keymap.set("n", "<C-n>", function() ui.nav_file(3) end)
vim.keymap.set("n", "<C-s>", function() ui.nav_file(4) end)

-- treesitter
--[[ require'nvim-treesitter.configs'.setup {
    ensure_installed = {"javascript", "typescript", "html"},
    sync_install = false,
    auto_install = true,
    highlight = {
        enable = true,
        additional_vim_regex_highlighting = {"html", "htmlangular"},
    },
    indent = { enable = true },
    fold = { enable = true },
} ]]--
-- vim.cmd[[TSUpdate]]

-- telescope
require('telescope').setup{
  defaults = {
    preview = {
      treesitter = false,
    },
  },
}
local builtin = require('telescope.builtin')
vim.keymap.set("n", "<leader>g", builtin.live_grep, { desc = "Grep all files" })
vim.keymap.set("n", "<leader>f", builtin.find_files, {})
vim.keymap.set("n", "<C-p>", builtin.git_files, {})


local function setup_lsp()
    require("mason").setup()

    require("mason-lspconfig").setup({
        -- automatic_enable = true,
    })

    local capabilities = require("cmp_nvim_lsp").default_capabilities()
    local mason = vim.fn.stdpath("data") .. "/mason/packages/"

    vim.lsp.config("html", {
        cmd = {
            "node",
            mason .. "html-lsp/node_modules/vscode-langservers-extracted/bin/vscode-html-language-server",
            "--stdio",
        },
        capabilities = capabilities,
    })

    vim.lsp.config("tailwindcss", {
        cmd = {
            "node",
            mason .. "tailwindcss-language-server/node_modules/@tailwindcss/language-server/bin/tailwindcss-language-server",
            "--stdio",
        },
        capabilities = capabilities,
    })
end

-- completion
local cmp = require("cmp")

require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
    mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-o>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<Tab>"] = cmp.mapping.confirm({ select = true }),
    }),
    snippet = {
        expand = function(args)
            require("luasnip").lsp_expand(args.body)
        end,
    },
    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
    }, {
        { name = "buffer" },
    }),
})
setup_lsp()


-- other remaps
-- move lines with K/J
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
-- control backspace delete work
vim.api.nvim_set_keymap('i', '<C-h>', '<C-w>', { noremap = true, silent = true }) -- Insert mode
vim.api.nvim_set_keymap('c', '<C-h>', '<C-w>', { noremap = true, silent = true }) -- Command mode
-- vim.api.nvim_set_keymap('n', '<C-h>', '<C-w>', { noremap = true, silent = true }) -- Normal mode

-- copy to clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])
vim.keymap.set("i", "<C-c>", "<Esc>")
-- tabs
vim.api.nvim_set_keymap('n', '<S-Tab>', ':tabnext<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<C-Tab>', ':tabprevious<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>tn', ':tabnew<CR>', { noremap = true, silent = true })

-- old remaps
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")
-- replace in file under cursor
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
-- "Compile"
vim.keymap.set({"n", "v"}, "<leader>c", ":below Compile<CR>")
-- next error
vim.api.nvim_set_keymap('n', '<leader>d', '<cmd>lua vim.diagnostic.goto_next()<CR>', {noremap = true, silent = true})
vim.api.nvim_set_keymap('n', '<leader>u', '<cmd>lua vim.diagnostic.goto_prev()<CR>', {noremap = true, silent = true})

-- test cholorscheme
vim.o.background = "dark" -- or "light" for light mode
vim.cmd([[colorscheme gruvbox]])

-- Default options:
require("gruvbox").setup({
  terminal_colors = false, -- add neovim terminal colors
  undercurl = true,
  underline = true,
  bold = true,
  italic = {
    strings = true,
    emphasis = true,
    comments = true,
    operators = false,
    folds = true,
  },
  strikethrough = true,
  invert_selection = false,
  invert_signs = false,
  invert_tabline = false,
  inverse = true, -- invert background for search, diffs, statuslines and errors
  contrast = "soft", -- can be "hard", "soft" or empty string
  palette_overrides = {},
  overrides = {},
  dim_inactive = false,
  transparent_mode = false,
})

-- vim.cmd.colorscheme("monokai-dimmed")
vim.cmd.colorscheme("rose-pine")

-- background
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
-- vim.api.nvim_set_hl(0, "Statusline", { bg = "none" })

-- statusline bs
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
-- vim.api.nvim_set_hl(0, 'LineNr', { bg = nil })

function make_bg_clear() 
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "Statusline", { bg = "none" })
    vim.cmd[[hi StatusLine guibg=NONE ctermbg=NONE]]
    vim.cmd[[hi StatusLineNC guibg=NONE ctermbg=NONE]]
end

function setcs(cs)
    vim.cmd.colorscheme(cs)
    make_bg_clear()
end

setcs("monokai-dimmed")
setcs("bathory")
setcs("rose-pine")
-- expand tab golan
vim.api.nvim_create_autocmd("FileType", {
    pattern = "go",
    callback = function()
        vim.bo.expandtab = true
        vim.bo.shiftwidth = 4
        vim.bo.tabstop = 4
    end,
})
-- gala highlight
vim.filetype.add({
  extension = {
    gala = "gala",
  },
})


local function build_split()
    local build_file = vim.fn.findfile("build.py", ".;")

    if build_file == "" then
        vim.notify("No build.py found in current directory or parents", vim.log.levels.ERROR)
        return
    end

    vim.cmd("botright vsplit")
    vim.cmd("wincmd l")
    vim.cmd("vertical resize 30")

    vim.cmd("terminal python3 " .. vim.fn.shellescape(vim.fn.fnamemodify(build_file, ":p")))
end

vim.keymap.set("n", "<C-g>", build_split, { desc = "Run build.py" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact", "htlm" },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.expandtab = true
  end,
})

-- Always use Unix line endings
vim.opt.fileformat = "unix"
vim.opt.fileformats = { "unix", "dos" }

-- Force Unix line endings when saving
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = function()
        vim.bo.fileformat = "unix"
    end,
})
-- Resize panes by one column/row
-- vim.keymap.set("n", "<S-h>", "<cmd>vertical resize -1<CR>", { desc = "Decrease pane width" })
-- vim.keymap.set("n", "<S-l>", "<cmd>vertical resize +1<CR>", { desc = "Increase pane width" })
-- vim.keymap.set("n", "<S-j>", "<cmd>resize +1<CR>", { desc = "Increase pane height" })
-- vim.keymap.set("n", "<S-k>", "<cmd>resize -1<CR>", { desc = "Decrease pane height" })
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<CR>")
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<CR>")
vim.keymap.set("n", "<C-Down>", "<cmd>resize +2<CR>")
vim.keymap.set("n", "<C-Up>", "<cmd>resize -2<CR>")


vim.api.nvim_create_autocmd("FileType", {
    pattern = "html",
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.expandtab = true
    end,
})
