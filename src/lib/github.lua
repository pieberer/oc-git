local internet = require("internet")

local branch = 'master' -- defaulted

-- BRO I SWEAR LUA NAMING CONVENTIONS ARE WEIRD AS HELL
local function get_usr(url)
	local tmp = url:gsub("https://github.com/")
	local ind, _ = tmp:find("/", 1, true)
	return tmp:sub(1, ind - 1)
end
local function get_repo(url)
	local tmp = url:gsub("https://github.com/")
	local ind, _ = tmp:find("/", 1, true)
	return tmp:sub(ind + 1, #tmp)
end

local M = {}

function setBranch(new)
	branch = new
end

function getFileList(url)

end

return M