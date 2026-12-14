local fs = require('filesystem')
local sh = require('shell')

local path = ''

local file = {}

function getPath()
	return path
end
function setPath(new)
	if fs.exists(new) then
		sh.setWorkingDirectory(new)
		path = new
	end
	return fs.exists(new)
end

return file