local terminal = "com.superlogical.terminal"

-- Directory of the focused pane, so a popup starts where you are.
-- NOTE: Rex reports it as a file://host/path URL; strip the scheme and host.
local function focused_dir(ctx)
	local r = rex.block.call(terminal, "pwd", { block_id = ctx.block_id })
	if r and r.pwd then
		return (r.pwd:gsub("^file://[^/]*", ""))
	end
end

-- Run a command in a floating layer, like tmux display-popup. The layer goes
-- away with its program.
rex.action({
	name = "popup",
	title = "Open Popup",
	args = { command = "array" },
	run = function(ctx, args)
		local _, err = rex.session.new_layer({
			bounds = { 0.1, 0.1, 0.8, 0.8 },
			focus = true,
			layout = rex.layout.block({
				flavor = terminal .. ".shell",
				options = { command = args.command, cwd = focused_dir(ctx) },
			}),
		})
		if err ~= nil then
			error(err, 0)
		end
	end,
})

-- NOTE: ctrl+cmd+g has no default Rex binding (cmd+g is Find Next).
rex.bind("ctrl+cmd+g", "popup", { command = { "rex-sessionizer" } })
