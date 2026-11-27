if game.PlaceId ~= 113708293010070 then return end
local function getball()
    for _, c in workspace:GetChildren() do
        if c.Name:lower():find("ball") or c.Name:lower() == "ball" then
            return c
        end
    end
end

game:GetService("UserInputService").InputBegan:Connect(function(Input, GP)
    if GP then return end
    if Input.KeyCode ~= Enum.KeyCode.B then return end

    local ball = getball()

    if ball then
        local character = game:GetService("Players").LocalPlayer.Character
        local vel = ball.AssemblyLinearVelocity
        local cf = ball.Position + vel * 0.1

        character:PivotTo(CFrame.new(cf))
    end
end)

local function getcarrier()
    for _, p in game:GetService("Players"):GetPlayers() do
        if p ~= game:GetService("Players").LocalPlayer then
            local c = p.Character
    
            if c and c:FindFirstChildOfClass("Tool") then
                return c
            end
        end
    end
end

game:GetService("UserInputService").InputBegan:Connect(function(Input, GP)
    if GP then return end
    if Input.KeyCode ~= Enum.KeyCode.N then return end

    local carrier = getcarrier()

    if carrier then
        local character = game:GetService("Players").LocalPlayer.Character

        character:PivotTo(carrier:GetPivot())
    end
end)
