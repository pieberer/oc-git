local commands = { require("clone") , require("pull") , require("status") }

return {
	name = "help",
	syntax = "i dont think this is needed",
	desc = "Shows all commands.",
	run = function()
		local str = ""
		for _, cmd in ipairs(commands) do
			str = cmd["name"]
			for k = 1, 10 - #str do
				str = str .. " "
			end
			str = str .. cmd["desc"]
		end
		print("help      Displays this message.")
		print("\nI do have to remind again that this is a very simple program that is made by an amateur.")
	end
}