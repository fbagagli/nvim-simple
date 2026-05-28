return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master", -- REQUIRED: Forces lazy.nvim to use the Neovim 0.11 compatible branch
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline" },
      highlight = {
        enable = true,
      },
    })
  end,
}
