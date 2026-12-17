return {
  -- terraform-ls writes its regular logs to stderr, which Neovim records as
  -- ERROR entries in lsp.log (millions of lines). Discard them instead.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        terraformls = {
          cmd = { "terraform-ls", "serve", "-log-file=/dev/null" },
        },
      },
    },
  },
}
