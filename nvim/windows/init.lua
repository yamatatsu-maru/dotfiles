vim.opt.number = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.undofile = true
vim.opt.inccommand = "split"
vim.opt.scrolloff = 4
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.fileencodings = { "ucs-bom", "utf-8", "iso-2022-jp", "euc-jp", "cp932" }

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("DotfilesMarkdownWrap", { clear = true }),
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})

vim.keymap.set({ "n", "x", "o" }, ";", ":")
vim.keymap.set("i", "jj", "<Esc>")
vim.keymap.set("i", "<C-j>", "j")

local normal_mappings = {
  s = "<Nop>",
  sj = "<C-w>j",
  sk = "<C-w>k",
  sl = "<C-w>l",
  sh = "<C-w>h",
  sJ = "<C-w>J",
  sK = "<C-w>K",
  sL = "<C-w>L",
  sH = "<C-w>H",
  sn = "gt",
  sp = "gT",
  ss = "<Cmd>split<CR>",
  sv = "<Cmd>vsplit<CR>",
  sr = "<C-w>r",
  ["s="] = "<C-w>=",
  sw = "<C-w>w",
  so = "<C-w>_<C-w>|",
  sO = "<C-w>=",
  mp = "<Cmd>bprevious<CR>",
  mn = "<Cmd>bnext<CR>",
}
for key, action in pairs(normal_mappings) do
  vim.keymap.set("n", key, action, { silent = true })
end

vim.keymap.set("n", "<C-e>", function()
  if vim.fn.exists(":Explore") == 0 then
    vim.cmd.packadd("netrw")
  end
  vim.cmd.Explore()
end, { silent = true })
