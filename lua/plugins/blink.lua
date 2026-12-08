return {
  {
    "saghen/blink.cmp",
    opts = {
      enabled = function()
        local blocked_filetypes = { "markdown", "markdown.mdx", "evox" }
        return not vim.tbl_contains(blocked_filetypes, vim.bo.filetype)
      end,
    },
  },
}
