local M = {}

local state = {
  buf = -1,
  win = -1,
}

local function create_window_config()
  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.9)
  local col = math.floor((vim.o.columns - width) / 2)
  local row = math.floor((vim.o.lines - height) / 2)

  return {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "single",
  }
end

-- open wikid
function M.open()
  local cmd = "wikid"

  -- create buffer
  if not vim.api.nvim_buf_is_valid(state.buf) then
    state.buf = vim.api.nvim_create_buf(false, true) -- unlisted, scratch
  end

  -- create window
  if not vim.api.nvim_win_is_valid(state.win) then
    local win_opts = create_window_config()
    state.win = vim.api.nvim_open_win(state.buf, true, win_opts)
  end

  vim.fn.termopen(cmd, {
    on_exit = function(_, exit_code, _)
      if vim.api.nvim_win_is_valid(state.win) then
        vim.api.nvim_win_close(state.win, true)
      end
      state.win = -1
      state.buf = -1
    end,
  })

  -- enter insert mode for the tui
  vim.cmd("startinsert")
end

--- toggle wikid window
function M.toggle()
  if vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_win_close(state.win, true)
    state.win = -1
  else
    M.open()
  end
end

return M
