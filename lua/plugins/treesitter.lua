return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    config = function()
      local status_ok, ts = pcall(require, "nvim-treesitter.configs")
      if not status_ok then
        -- Try alternative module name
        status_ok, ts = pcall(require, "nvim-treesitter.config")
        if not status_ok then
          vim.notify("Treesitter not found! Error: " .. tostring(ts), vim.log.levels.ERROR)
          return
        end
      end

      ts.setup({
        ensure_installed = { "c", "cpp", "go", "lua", "python", "javascript", "typescript", "rust", "java" }, -- languages
        sync_install = false,
        auto_install = true,
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = { enable = true },
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = "gnn",
            node_incremental = "grn",
            scope_incremental = "grc",
            node_decremental = "grm",
          },
        },
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
              ["ac"] = "@class.outer",
              ["ic"] = "@class.inner",
            },
          },
        },
      })
    end,
  },
}
