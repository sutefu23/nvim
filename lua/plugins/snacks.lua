return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          -- ドットファイル (.env など) を常に表示
          hidden = true,
          -- gitignore 対象のファイルも常に表示
          ignored = true,
        },
      },
    },
  },
}
