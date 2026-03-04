return {
  "j-hui/fidget.nvim",
  -- Must not be lazy-loaded; the handler must be active before clangd starts
  lazy = false,
  opts = {
    progress = {
      display = {
        done_ttl = 3, -- Duration (in seconds) to display the completion message
        render_limit = 16,
      },
    },
    notification = {
      window = {
        winblend = 0, -- Set to 0 for solid background, adjust if using transparency
      },
    },
  },
}
