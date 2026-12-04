local home = assert(os.getenv("HOME"), "HOME is not set")
local homebrew_bin = "/opt/homebrew/bin"
local sesh = homebrew_bin .. "/sesh"
local rex_dir = home
  .. "/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS"

rex.action({
  name = "sesh_last",
  title = "Last Session (Sesh)",
  run = function(ctx)
    local result, err = rex.exec({ sesh, "last" }, {
      env = {
        HOME = home,
        PATH = rex_dir .. ":" .. homebrew_bin .. ":/usr/local/bin:/usr/bin:/bin",
        REX_BLOCK = ctx.block_id,
      },
    })
    assert(result, err or "Could not run sesh last")
    assert(result.ok, result.stderr ~= "" and result.stderr or "sesh last failed")
  end,
})

rex.action({
  name = "sesh_picker",
  title = "Session Picker (Sesh)",
  run = function(ctx)
    local layer, err = rex.session.new_layer({
      session_id = ctx.session_id,
      bounds = { 0.20, 0.18, 0.60, 0.64 },
      focus = true,
      layout = rex.layout.block({
        flavor = "com.superlogical.terminal.shell",
        options = {
          shell = "none",
          command = {
            sesh,
            "picker",
            "--icons",
            "--preview",
            "--hide-duplicates",
            "--prompt",
            "Sessions › ",
            "--placeholder",
            "Type to filter",
          },
          path_prepend = { rex_dir, homebrew_bin },
          exit = { on_completion = true },
        },
      }),
    })
    assert(layer, err or "Could not open the Sesh picker")
  end,
})
