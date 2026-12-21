# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

## Rust debugging

Uses rustaceanvim + nvim-dap (LazyVim `dap.core` extra) with codelldb from Mason.
Mason installs codelldb on first launch, so wait for it on a fresh machine.

- `<leader>dR` – pick a binary/test to debug (`:RustLsp debuggables`)
- `<leader>db` – toggle breakpoint, `<leader>dc` – run/continue
- `<leader>dO` / `<leader>di` / `<leader>do` – step over / into / out
- `<leader>du` – toggle debug UI, `<leader>dt` – terminate
