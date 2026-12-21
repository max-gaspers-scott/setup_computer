-- Rust debugging: rustaceanvim + nvim-dap (via the LazyVim dap.core extra) + codelldb (Mason).
-- <leader>dR picks a binary/test from the project and starts debugging it.
return {
	{
		"mrcjkb/rustaceanvim",
		keys = {
			{ "<leader>dR", "<cmd>RustLsp debuggables<cr>", ft = "rust", desc = "Rust Debuggables" },
		},
	},
}
