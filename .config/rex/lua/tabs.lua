local function pane_cwd(block_id)
  local process = assert(rex.block.call("com.superlogical.terminal", "process", { block_id = block_id }))
  if process.foreground and process.foreground.cwd then
    return process.foreground.cwd
  end
  for _, ancestor in ipairs(process.ancestors or {}) do
    if ancestor.cwd then
      return ancestor.cwd
    end
  end
  return process.home
end

rex.action({
  name = "new_indexed_tab",
  title = "New Numbered Tab",
  run = function(ctx)
    local view = assert(rex.session.view({}))
    local windows = view.windows or {}
    local block_id = ctx.block_id
    if not block_id then
      for _, window in ipairs(windows) do
        if window.window_id == view.active_window_id then
          block_id = window.focused_block_id
          break
        end
      end
    end

    local window = assert(rex.session.new_window({
      window_label = tostring(#windows + 1),
      layout = rex.layout.block({
        flavor = "com.superlogical.terminal.shell",
        options = { cwd = block_id and pane_cwd(block_id) },
      }),
    }))

    -- Let Rex deliver the new window to the GUI before asking it to select it.
    -- Work around the new_window/session.select race without a persistent helper.
    local yielded, err = rex.exec({ "sleep", "0" }, { timeout = 1 })
    assert(yielded and yielded.ok, err or "Could not yield before selecting the new tab")
    rex.client.queue("session.select", { session_id = ctx.session_id, window_id = window.window_id })
  end,
})
