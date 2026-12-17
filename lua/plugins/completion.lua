return {
  {
    "saghen/blink.cmp",
    -- Be ready before the first command-line input instead of loading on CmdlineEnter.
    lazy = false,
  },
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      opts.completion.completeopt = "menu,menuone,noinsert"

      opts.experimental = {
        ghost_text = true, -- Inline suggestions
      }
    end,
  },
}
