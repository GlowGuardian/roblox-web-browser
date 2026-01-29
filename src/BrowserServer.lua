local ReplicatedStorage = game:GetService("ReplicatedStorage")
local BrowserService = require(ReplicatedStorage:WaitForChild("BrowserService"))

local request = ReplicatedStorage:WaitForChild("BrowserRequest")

request.OnServerInvoke = function(_player, url)
    local success, data = BrowserService.Fetch(url)
    return {
        success = success,
        data = data,
    }
end
