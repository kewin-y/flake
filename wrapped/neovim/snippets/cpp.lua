---@diagnostic disable: undefined-global

local function header_guard()
  local name = vim.fn.expand("%:t")
  return name:gsub("%.", "_"):gsub("[^%w_]", "_"):upper()
end

local function captured_var(_, snip)
  return snip.captures[1]
end

return {
  s(
    { trig = "cp", name = "Competitive Programming Template", dscr = "Standard C++ CP boilerplate" },
    {
      t({
        "#include <bits/stdc++.h>",
        "#define ll long long",
        "using namespace std;",
        "",
        "int main()",
        "{",
        "  ios_base::sync_with_stdio(false);",
        "  cin.tie(NULL);",
        "  ",
      }),
      i(1),
      t({
        "",
        "  return 0;",
        "}",
      }),
    }
  ),

  s("guard", {
    t("#ifndef "),
    f(header_guard),
    t({ "", "#define " }),
    f(header_guard),
    t({ "", "", "" }),
    t({ "", "#endif" }),
  }),

  s({ trig = "for([%a_][%w_]*)", regTrig = true }, {
    t("for ("),
    i(1, "int"),
    t(" "),
    f(captured_var),
    t(" = "),
    i(2, "0"),
    t("; "),
    f(captured_var),
    t(" < "),
    i(3, "n"),
    t("; "),
    i(4, "++"),
    f(captured_var),
    t(") {"),
    t({ "", "  " }),
    i(0),
    t({ "", "}" }),
  }),

  s("arr", {
    t("array<"),
    i(1, "int"),
    t(", "),
    i(2, "N"),
    t("> "),
    i(3, "a"),
    t(";"),
  }),

  s("vec", {
    t("vector<"),
    i(1, "int"),
    t("> "),
    i(2, "a"),
    t("("),
    i(3, "n"),
    t(");"),
  }),
}
