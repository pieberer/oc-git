local component = require('component')

local cmd = { require('cmd.clone') , require('cmd.pull') , require('cmd.status') }

local gpu = component.gpu

path = './' -- default, also exported
branch = 'main' -- default, also exported

while true do
	gpu.setForeground(0x007700)
	io.write('git ')
	gpu.setForeground(0x0000FF)
	io.write(path .. ' ')
	gpu.setForeground(0x77FF77)
	io.write('(' .. branch .. ') ')
	gpu.setForeground(0xFFFFFF)
	io.write('> ')
	
	local input = io.read():gsub('\n', '')
	
	local action = cmd[input] -- imma figure this out later somehow
    if action then
        action()
    else
        print("Unknown command: " .. tostring(cmd))
    end
	
	if a == 'exit' then
		break
	elseif a == 'help' then

	else
		io.write("Unknown command. Type 'help' for list of commands.")
	end
	io.write('\n\n')
end