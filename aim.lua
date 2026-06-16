local player = game.Players.LocalPlayer
local camera = game.Workspace.CurrentCamera
local screen = game:GetService("GuiService"):GetScreenResolution()
local center = Vector2.new(screen.X / 2, screen.Y / 2)

local circle = Drawing.new("Circle")
circle.Visible = true
circle.Thickness = 2
circle.Radius = 150
circle.Color = Color3.fromRGB(255, 0, 0)
circle.Filled = false
circle.Position = center

local aimAssist = true

local function GetClosestEnemy()
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local closest, dist = nil, math.huge
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local pos = v.Character.HumanoidRootPart.Position
            local d = (pos - hrp.Position).Magnitude
            if d < dist then
                dist = d
                closest = v
            end
        end
    end
    return closest
end

game:GetService("RunService").Heartbeat:Connect(function()
    if aimAssist then
        local enemy = GetClosestEnemy()
        if enemy and enemy.Character and enemy.Character:FindFirstChild("HumanoidRootPart") then
            local pos, onScreen = camera:WorldToScreenPoint(enemy.Character.HumanoidRootPart.Position)
            if onScreen then
                local aimPos = Vector2.new(pos.X, pos.Y)
                if (aimPos - center).Magnitude <= circle.Radius then
                    mousemoverel(aimPos.X - center.X, aimPos.Y - center.Y)
                end
            end
        end
    end
end) 
