local constantsOf = getconstants or debug.getconstants
local originalSend, deadline, currentScript = nil, os.clock() + 30, debug.info(1, "f")
local signature = {LastUpdate = 1, NewEncrypt = 1, Key = 1, Fire = 1}
hookfunction(game:GetService("Players").LocalPlayer.Kick, coroutine.yield)
repeat
	for _, callback in ipairs(getgc()) do
		local success, constants = pcall(constantsOf, callback)
		local matches = 0
		for _, value in pairs(success and type(constants) == "table" and constants or {}) do
			matches += signature[value] or 0
		end
		if matches == 4 and callback ~= currentScript then
			originalSend = hookfunction(callback, function(command, ...)
				return (if command == "Detected" then coroutine.yield else originalSend)(command, ...)
			end)
			break
		end
	end
	task.wait(if originalSend then 0 else 0.5)
until originalSend or os.clock() >= deadline
