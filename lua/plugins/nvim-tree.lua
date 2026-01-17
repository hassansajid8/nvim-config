return {
  {
    "nvim-tree/nvim-tree.lua",
    version = "*", -- install the latest stable version
    lazy = false, -- not lazy-loaded, so it is available on startup
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- optional, for file icons
    },
    config = function()
      -- disable netrw at the very start of your init.lua (or here if you are sure)
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
      vim.g.nvim_auto_tree_open = 1

      -- keybinds
      vim.keymap.set('n', '<Leader>e', ':NvimTreeToggle<CR>')
      vim.keymap.set('n', '<Leader>f', ':NvimTreeFindFile<CR>')

      require("nvim-tree").setup({
        sort_by = "case_sensitive",
        view = {
          width = 30,
        },
        renderer = {
          group_empty = true,
        },
        filters = {
          dotfiles = true,
        },
      })
    end,
  },
}

