-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Hide whitespace/list markers (e.g. tab:> ) so they don't look like indent guides.
vim.opt.list = false

-- Neovim never rotates lsp.log, so keep it bounded: on startup, move it to
-- lsp.log.1 (replacing the previous backup) once it exceeds the size limit.
do
  local max_bytes = 10 * 1024 * 1024
  local log_file = vim.fs.joinpath(vim.fn.stdpath("log"), "lsp.log")
  local stat = vim.uv.fs_stat(log_file)
  if stat and stat.size > max_bytes then
    vim.uv.fs_rename(log_file, log_file .. ".1")
  end
end
