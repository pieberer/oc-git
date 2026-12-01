local component = require('component')
local shell = require('shell')
local text = require('text')

local gpu = component.gpu

local c = {}
-- import the commands to here

while true do
	PATH = shell.getWorkingDirectory()
	
	gpu.setForeground(0x007700)
	io.write('git ')
	gpu.setForeground(0xFF0000)
	io.write(_G.PATH .. ' ')
	gpu.setForeground(0x77FF77)
	io.write('(' .. _G.BRANCH .. ') ')
	gpu.setForeground(0xFFFFFF)
	io.write('> ')
	
	local inp = text.tokenize(io.read())
	local args = table.remove(inp, 1)
	-- ops currently unavailable because i don't fucking know how to use shell.parse(...)
	
	local cmd = c[inp[1]]
    if cmd then
        c[inp[1]].run(args)
	elseif inp[1] == 'exit' then
		break
    else
		io.write("Unknown command. Type 'help' for list of commands.")
    end
	io.write('\n')
end