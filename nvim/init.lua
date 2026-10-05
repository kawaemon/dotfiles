-- skips plugin installation
local lightweight = true

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.fileencodings = "utf-8,cp932,sjis"
vim.loader.enable()

if not lightweight then
    require("kplugin")
end

require("ksystem")
require("knetrw")
require("kfzf")
require("kgit")

-- keybind cheatsheet
-- knetrw:
--   <C-n>     toggle file tree
--   :Tree     toggle file tree
-- kfzf:
--   <C-p>     fuzzy find files (requires fzf)
--   :Files    fuzzy find files (requires fzf)
-- kgit:
--   git-gutter signs, updates on save/enter/focus
--   K           preview hunk under cursor (falls back to normal K if none)
--   :GitPreviewHunk

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.list = true
vim.opt.listchars = {
    tab = "> ",
    trail = "!",
}

vim.opt.wrap = false
vim.opt.title = true
vim.opt.hidden = true
vim.opt.number = true
vim.opt.autoread = true
vim.opt.laststatus = 3
vim.opt.autoindent = true
vim.opt.cursorline = true
vim.opt.updatetime = 300
vim.opt.signcolumn = "yes"
vim.opt.showmode = false
vim.opt.termguicolors = true

if vim.fn.exists("&smoothscroll") == 1 then
    vim.opt.smoothscroll = true
end

vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.showmatch = true
vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.opt.matchpairs:append({ "<:>" })
vim.opt.diffopt:append({ "algorithm:histogram" })

-- idk why default theme is a mess
require("ksolarized")

vim.opt.matchtime = 2
vim.opt.pumheight = 20

vim.g["man_hardwrap"] = 0

local mapopt = { noremap = true, silent = true }

-- disable arrow keys, help key, macro key, ex-mode key.
local disallowedKeys = { "<Up>", "<Down>", "<Left>", "<Right>", "<F1>" }
for i, v in ipairs(disallowedKeys) do
    vim.api.nvim_set_keymap("n", v, "<Nop>", mapopt)
    vim.api.nvim_set_keymap("i", v, "<Nop>", mapopt)
end

-- disallowedKeys = { "q", "Q" }
-- for i, v in ipairs(disallowedKeys) do
--     vim.api.nvim_set_keymap("n", v, "<Nop>", mapopt)
-- end

-- use Y to yank from cursor to end of line
vim.api.nvim_set_keymap("n", "Y", "y$", mapopt)

-- buffer keymaps
vim.api.nvim_set_keymap("n", "sh", ":bp<CR>", mapopt)
vim.api.nvim_set_keymap("n", "sl", ":bn<CR>", mapopt)
vim.api.nvim_set_keymap("n", "sd", ":b#|bw#|bp|bn<CR>", mapopt)

-- use esc-esc to remove search highlight
vim.api.nvim_set_keymap("n", "<Esc><Esc>", ":nohlsearch<CR>", { noremap = true, silent = true })

vim.cmd([[
    hi! NonText guifg=#0a4c5c
]])

vim.api.nvim_create_autocmd("StdinReadPost", {
    pattern = "*",
    callback = function()
        vim.opt.modified = false
    end,
})

vim.api.nvim_create_autocmd("FocusLost", {
    pattern = "*",
    command = "silent! wa",
})

local function def_alias(name, cmd)
    vim.api.nvim_create_user_command(
        name,
        function(opts)
            vim.cmd(cmd .. (opts.bang and "!" or "") .. (opts.args ~= "" and " " .. opts.args or ""))
        end,
        { bang = true, nargs = "*" }
    )
end

def_alias("W", "w")
def_alias("Wa", "wa")
def_alias("Wq", "wq")
def_alias("Wqa", "wqa")
def_alias("WQ", "wq")

def_alias("Q", "q")
def_alias("Qa", "qa")
