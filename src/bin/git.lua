local shell = require('shell')

local cmdlist = {
	help = require("cmd/help")
}

local args = {...}

local task = cmdlist[args[1]]
if task then
	task.run(args)
else
	print("Unknown command: " .. tostring(args[1]) .. ". Check help for commands.")
end