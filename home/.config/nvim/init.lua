-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")


vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").blood = {
      install_info = { url = "https://github.com/anomalyco/tree-sitter-blood" },
    }
  end,
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = "blood",
  callback = function()
    vim.treesitter.start()
    vim.wo[0][0].foldmethod = "expr"
    vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    vim.wo[0][0].foldlevel = 99 -- open until you close them
  end,
})
vim.lsp.config("blood", {
  cmd = { "blood", "lsp" },
  filetypes = { "blood" },
  root_dir = function(bufnr, on_dir)
    local name = vim.api.nvim_buf_get_name(bufnr)
    local root = vim.fs.root(name, "workspace.blood")
      or vim.fs.root(name, "package.blood")
      or vim.fs.root(name, ".git")
    if root then
      on_dir(root)
    end
  end,
})
vim.lsp.enable("blood")
