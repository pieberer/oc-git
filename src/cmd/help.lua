local commands = { require("clone") , require("pull") , require("status") }

return {
	name = "help",
	syntax = "i dont think this is needed",
	desc = "Shows all commands.",
	run = function()
		local str = ""
		for i, cmd in ipairs(commands) do
			str = cmd["name"]
			local j = 8 - #str
			for k = 1, j do
				str = str .. " "
			end
			str = str .. cmd["desc"]
		end
		print("help    Displays this message.")
	end
}