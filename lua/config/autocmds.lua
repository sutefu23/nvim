-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- マルチリポジトリ対応:
-- 通常ファイルを開いたら、そのファイルが属する Git リポジトリのルートへ
-- ウィンドウローカルの作業ディレクトリ(lcd)を自動で合わせる。
-- これで ~/projects のような「複数リポジトリの親フォルダ」から nvim を開いても、
-- <leader>gd (Snacks git_diff) など cwd 基準のコマンドが正しいリポジトリで動く。
vim.api.nvim_create_autocmd({ "BufEnter" }, {
  group = vim.api.nvim_create_augroup("auto_git_root_cd", { clear = true }),
  callback = function(args)
    -- 実ファイルを持つ通常バッファのみ対象 (ターミナル/プラグインUI等は除外)
    if vim.bo[args.buf].buftype ~= "" then
      return
    end
    local name = vim.api.nvim_buf_get_name(args.buf)
    if name == "" or name:match("^%w+://") then
      return
    end
    -- ファイルの場所から上方向に .git を探してリポジトリルートを特定
    local root = vim.fs.root(args.buf, ".git")
    if root and root ~= vim.fn.getcwd() then
      vim.cmd.lcd(vim.fn.fnameescape(root))
    end
  end,
})
