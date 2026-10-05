-- Older bundled Rust syntax treats `crate` in paths as an invalid keyword.
-- Workaround for the local Neovim v0.9.5 runtime; fixed in v0.12.5.
-- Remove this file after upgrading to v0.12.5 or newer.
vim.cmd.syntax("clear rustInvalidBareKeyword")
vim.cmd.syntax("keyword rustKeyword crate")
