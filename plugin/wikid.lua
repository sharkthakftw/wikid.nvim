if vim.g.loaded_wikid == 1 then
  return
end
vim.g.loaded_wikid = 1

vim.api.nvim_create_user_command("Wikid", function()
  require("wikid").open()
end, {
  nargs = 0,
  desc = "Open wikid in a floating window",
})

vim.api.nvim_create_user_command("WikidToggle", function()
  require("wikid").toggle()
end, {
  nargs = 0,
  desc = "Toggle wikid floating window",
})

