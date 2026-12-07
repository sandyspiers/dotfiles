-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Move selected lines; tmux takes LazyVim's <A-j>/<A-k> for pane focus
vim.keymap.set("v", "J", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down", silent = true })
vim.keymap.set("v", "K", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up", silent = true })

-- zF: close only function folds (methods included, nested functions left open);
-- the stock fold settings also fold if/for/imports/arg lists, so zM closes too much
local fn_types = {
  python = { function_definition = true },
  julia = { function_definition = true, macro_definition = true },
  lua = { function_declaration = true, function_definition = true },
}
local function fold_functions()
  local ok, parser = pcall(vim.treesitter.get_parser)
  if not ok or not parser then
    return vim.notify("No treesitter parser", vim.log.levels.WARN)
  end
  local types = fn_types[parser:lang()] or { function_definition = true }
  local ranges = {}
  local function walk(node)
    for child in node:iter_children() do
      if types[child:type()] then
        local s, _, e = child:range()
        if e > s then
          table.insert(ranges, { s + 1, e + 1 })
        end
      else
        walk(child) -- don't descend into functions
      end
    end
  end
  walk(parser:parse()[1]:root())
  local view = vim.fn.winsaveview()
  vim.cmd("normal! zR")
  for _, r in ipairs(ranges) do
    vim.api.nvim_win_set_cursor(0, { r[1], 0 })
    -- close outward until the closed fold covers the whole function
    -- (skips the inner fold a multi-line signature makes)
    for _ = 1, 10 do
      if vim.fn.foldclosedend(r[1]) >= r[2] or vim.fn.foldlevel(r[1]) == 0 then
        break
      end
      vim.cmd("normal! zc")
    end
  end
  vim.fn.winrestview(view)
end
vim.keymap.set("n", "zF", fold_functions, { desc = "Fold functions only" })
