local branch = 'main' -- defaulted

local github = {}

function getBranch()
	return branch
end
function setBranch(new)
	branch = new
end

return github