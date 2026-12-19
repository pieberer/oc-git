local internet = require("internet")

local main = "main" -- the default value

-- BRO I SWEAR LUA NAMING CONVENTIONS ARE WEIRD AS HELL
local function get_usr(url)
	local tmp = url:gsub("https://github.com/")
	local __i, _ = tmp:find("/", 1, true)
	return tmp:sub(1, __i - 1)
end
local function get_repo(url)
	local tmp = url:gsub("https://github.com/")
	local __i, _ = tmp:find("/", 1, true)
	return tmp:sub(__i + 1, #tmp)
end

local git = {}

function setBranch(new)
	branch = new
end
function getFileList(url)

end

function getTree(usr, repo, branch)
	-- template https://api.github.com/repos/pieberer/oc-git/git/trees/main?recursive=1
	local url = string.format("https://api.github.com/repos/%s/%s/git/trees/%s?recursive=1", usr, repo, branch or main)
	local suc, res = pcall(internet.request, url)
	if not suc then
		return nil
	end
	return res
end

return git