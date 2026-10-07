-- This file is loaded by LazyVim *after* lazyvim.config.options,
-- so anything set here wins over LazyVim's defaults.

-- Leader: LazyVim's defaults (mapleader = <space>, maplocalleader = "\") are
-- used as-is. Set them here if that ever needs to change.

-- Indentation (also the LazyVim default, kept explicit)
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.shiftwidth = 2

-- Clipboard: LazyVim sets `unnamedplus` itself (and leaves it empty over SSH so
-- OSC 52 isn't clobbered), then defers the actual pbcopy/xsel work until after
-- startup. Nothing to override here.

-- Line numbers. LazyVim enables relativenumber by default; turning it off to
-- keep absolute numbers only.
vim.o.number = true
vim.o.relativenumber = false

-- Spelling
vim.opt.spell = false
vim.opt.spelllang = "en_gb"
