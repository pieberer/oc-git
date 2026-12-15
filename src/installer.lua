local fs = require("filesystem")

local default = "/user/git/"
local function dir(path)
end

if not fs.exists(default) then
	fs.makeDirectory(default .. path)
	fs.makeDirectory(default .. "bin")
	fs.makeDirectory(default .. "lib")
	fs.makeDirectory(default .. "cmd")
end

env = os.getenv()
if not env:find("/usr/git/bin", 1, true) then
	os.setenv(env .. ":/usr/git/bin")
end