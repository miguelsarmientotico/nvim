local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local c = ls.choice_node

return {
  s("choice", {
    t("Elige una opción: "),
    c(1, {
      t("Opción 1"),
      t("Opción 2"),
      t("Opción 3"),
    }),
  }),
}


