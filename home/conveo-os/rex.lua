-- Read by the Rex server. After a change: rex config reload

rex.action{
  name        = "files",
  title       = "Open File Browser",
  description = "Browse the focused terminal's folder in a pane on the right.",
  keywords    = "folder viewer tree",
  run         = function(ctx)
    -- Not `pwd`: it is empty unless the shell reports its folder.
    -- A pane that isn't a terminal has no process, so it opens the home folder.
    local info = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
    local proc = info and (info.foreground or info.child)
    local dir = proc and proc.cwd
    local split, err = rex.session.new_split{
      anchor_id = ctx.block_id,
      direction = "horizontal",
      side      = "after",
      ratio     = 0.6,
      focus     = true,
      layout    = rex.layout.block{
        flavor  = "com.superlogical.fs.browser",
        options = dir and { working_dir = dir } or nil,
      },
    }
    if err ~= nil then error(err, 0) end
    return { block_ids = split.block_ids }
  end,
}

rex.bind("shift+cmd+e", "files")
