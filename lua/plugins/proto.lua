-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE
-- none-ls `buf_lint` runs `buf lint <file>#include_package_files=true`, which reports errors
-- for every file in the package, and none-ls attaches all of them to the current buffer by
-- line number. buf_ls (buf-lsp) already reports compile/lint diagnostics scoped per file, so
-- only keep none-ls for `buf format`.
---@type LazySpec
return {
  "jay-babu/mason-null-ls.nvim",
  optional = true,
  opts = function(_, opts)
    opts.handlers = opts.handlers or {}
    opts.handlers.buf = function() require("null-ls").register(require("null-ls").builtins.formatting.buf) end
  end,
}
