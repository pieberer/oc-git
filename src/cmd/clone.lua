return {
	name = "clone",
	syntax = "clone [url] [branch] [path]",
	desc = "Clones a repository from GitHub. Repository must be public.",
	run = function(args)
		if not args then
			print([[
				Syntax:
					clone [url] [branch] [path]
				Note: URL must be to the master branch, the branch is inputted separately.
			]])
			os.exit()
		end
	end
}