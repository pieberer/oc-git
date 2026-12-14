local fs = require("filesystem")

local default = "/user/git/"
local function dir(path)
	fs.makeDirectory(default .. path)
end

if not fs.exists(default) then
	dir("")
	dir("bin")
	dir("lib")
	dir("cmd")
end

env = os.getenv()
if not env:find("/usr/git/bin", 1, true) then
	os.setenv(env .. ":/usr/git/bin")
end