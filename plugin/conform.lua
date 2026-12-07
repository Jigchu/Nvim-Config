local clang_format_style = "-style={"
  .. "BasedOnStyle: LLVM,"
  .. "IndentWidth: 4,"
  .. "IncludeCategories:"
  .. "["
  .. "{Regex: '^<windows\\.h>$', Priority: 1},"
  .. "{Regex: '^<bcrypt\\.h>$', Priority: 2},"
  .. "{Regex: '^<.*>', Priority: 3},"
  .. "{Regex: '^\".*\"', Priority: 4}"
  .. "]"
  .. "}"

vim.pack.add({ { src = "https://github.com/stevearc/conform.nvim" } })

require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "isort", "black" },
    c = { "clang_format" },
  },
  formatters = {
    clang_format = {
      prepend_args = {
        clang_format_style,
      },
    },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = "fallback",
  },
})
