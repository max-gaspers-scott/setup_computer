-- Rust debugging: rustaceanvim + nvim-dap (via the LazyVim dap.core extra) + codelldb (Mason).
-- <leader>dR picks a binary/test from the project and starts debugging it.
return {
  {
    "mrcjkb/rustaceanvim",
    keys = {
      { "<leader>dR", "<cmd>RustLsp debuggables<cr>", ft = "rust", desc = "Rust Debuggables" },
    },
    opts = {
      dap = {
        adapter = {},
      },
    },
  },
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")
      dap.defaults.fallback.terminal_win_cmd = "50vsplit new"
      dap.configurations.rust = dap.configurations.rust or {}
      table.insert(dap.configurations.rust, {
        name = "Launch CLI (integratedTerminal)",
        type = "codelldb",
        request = "launch",
        program = function()
          return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
        end,
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
        console = "integratedTerminal",
      })
    end,
  }
}
