local shell = require("shell")
local fs = require("filesystem")

return {
	name = "clone",
	syntax = "clone [url] [branch] [path]",
	desc = "Clones a repository from GitHub. Repository must be public.",
	run = function(args)
		if not args then
			print([[
				usage: git clone <url> <path> <branch>
			]])
			return
		end
		
		
	end
}