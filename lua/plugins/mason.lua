return {
  "williamboman/mason.nvim",
  version = "v1.32.0",
  build = ":MasonUpdate",
  config = function()
    require("mason").setup()
  end,
}
