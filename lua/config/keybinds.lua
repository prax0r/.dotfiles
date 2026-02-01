vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>")


vim.keymap.set("n", "<leader>S", function()
  local count = vim.v.count1
  local cur = vim.fn.line(".")
  local start = cur
  local finish = cur + count - 1

  local cmd = string.format(
    ":%d,%ds/\\<%s\\>/%s/gI",
    start,
    finish,
    vim.fn.expand("<cword>"),
    vim.fn.expand("<cword>")
  )
  vim.api.nvim_feedkeys(cmd .. string.rep(vim.api.nvim_replace_termcodes("<Left>", true, false, true), 3), "n", false)
end, { silent = true })

