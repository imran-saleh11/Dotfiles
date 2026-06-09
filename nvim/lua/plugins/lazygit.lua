return {
  "akinsho/toggleterm.nvim",
  version = "*",
  opts = {
    size = function(term)
      return math.floor(vim.o.lines * 0.9) -- 90% of screen height
    end,
    open_mapping = [[<c-\>]],
    direction = "float",
    float_opts = {
      border = "rounded",
      width = function()
        return math.floor(vim.o.columns * 0.95)
      end,
      height = function()
        return math.floor(vim.o.lines * 0.95)
      end,
      winblend = 0,
    },
  },

  config = function(_, opts)
    require("toggleterm").setup(opts)

    local Terminal = require("toggleterm.terminal").Terminal

    -- Lazygit terminal instance
    local lazygit = Terminal:new({
      cmd = "lazygit",
      hidden = true,
      direction = "float",
      float_opts = {
        border = "rounded",
      },
    })

    -- Keybinding: <leader>g
    vim.keymap.set("n", "<leader>g", function()
      lazygit:toggle()
    end, { desc = "LazyGit" })
  end,
}
