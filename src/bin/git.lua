local shell = require("shell")

local cmd_list = {
	help = require("cmd/help")
	clone = require("cmd/clone")
	pull = require("cmd/pull")
	status = require("cmd/status")
}

local args = shell.parse{...}

local task = cmd_list[args[1]]
if task then
	task.run(args:remove(1))
else
	print("Unknown command: " .. tostring(args[1]) .. ". Type help for commands.")
end