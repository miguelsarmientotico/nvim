return {
  "williamboman/mason.nvim",
  build = ":MasonUpdate",
  event = "VeryLazy",
  main = "config.mason",
  config = true,
}
