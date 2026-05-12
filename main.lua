-- get ALL references BEFORE hook
local rep = game:GetService("ReplicatedStorage")
local ev = rep.Events.UseBagItem
local player = game.Players.LocalPlayer
local char = player.Character
local hum = char and char:FindFirstChild("Humanoid")

-- NOW set up hook
local mt = getrawmetatable(game)
local old = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if method == "FireServer" and self.Name == "UseBagItem" then
        for i = 1, 5 do
            old(self, ...)
        end
        return old(self, ...)
    end
    return old(self, ...)
end)
setreadonly(mt, true)

-- loop uses pre-cached references only
task.spawn(function()
    while true do
        if hum and hum.Health < hum.MaxHealth then
            ev:FireServer("Bloodfruit")
        end
        task.wait(1/41.9)
    end
end)

print("running! get hit and watch HP!")