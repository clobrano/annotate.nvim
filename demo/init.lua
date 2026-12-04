-- Minimal config for the VHS demo: `vhs demo/demo.tape` from the repo root.
-- Older Neovims draw Vim's legacy 16-color scheme: fail instead of recording it.
if vim.fn.has("nvim-0.10") == 0 then
  io.stderr:write("demo needs Neovim 0.10+, got " .. table.concat({ vim.version().major, vim.version().minor, vim.version().patch }, ".") .. "\n")
  vim.cmd("cquit")
end

local repo = vim.fs.dirname(vim.fs.dirname(debug.getinfo(1, "S").source:sub(2)))
vim.opt.runtimepath:prepend(repo)

vim.g.mapleader = " "
vim.opt.number = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.opt.swapfile = false
vim.opt.hlsearch = false -- keep search matches from lingering in the recording
vim.opt.shortmess:append("I")
vim.opt.showcmd = false -- no pending "]" of "]a" in the corner
vim.opt.laststatus = 3
-- File on the left, the buffer's annotation count ("NOTE 2") on the right.
vim.opt.statusline = " %f %m%=%#DiagnosticInfo#%{v:lua.require'annotate'.statusline()}%*  %l:%c "

require("annotate").setup({
  -- Throwaway store, so the demo never touches real annotations.
  data_dir = vim.fn.tempname(),
})

local a = require("annotate")
vim.keymap.set({ "n", "x" }, "<leader>aa", a.add, { desc = "Annotate" })
vim.keymap.set("n", "<leader>ap", a.preview, { desc = "Annotate: preview" })
vim.keymap.set("n", "]a", function() a.jump(1) end, { desc = "Next annotation" })
vim.keymap.set("n", "[a", function() a.jump(-1) end, { desc = "Previous annotation" })
