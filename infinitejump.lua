-- 💎 Universal Diamond Infinite Jump (All Maps) NO LOG

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local enabled = false

-- GUI
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 220, 0, 60)
button.Position = UDim2.new(0, 20, 0.7, 0)
button.Text = "💎 Diamond Jump : OFF"
button.TextScaled = true
button.TextColor3 = Color3.fromRGB(0,0,0)
button.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = button

-- Diamond background
local bg = Instance.new("ImageLabel")
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundTransparency = 1
bg.Image = "rbxassetid://12891535183"
bg.ScaleType = Enum.ScaleType.Tile
bg.Parent = button

-- Rainbow colors
local colors = {
	Color3.fromRGB(255,0,0),
	Color3.fromRGB(255,165,0),
	Color3.fromRGB(255,255,0),
	Color3.fromRGB(0,255,0),
	Color3.fromRGB(0,0,255),
	Color3.fromRGB(138,43,226)
}

-- Rainbow loop
task.spawn(function()
	local i = 1
	while task.wait(0.4) do
		bg.ImageColor3 = colors[i]
		i += 1
		if i > #colors then i = 1 end
	end
end)

-- Toggle ON / OFF
button.MouseButton1Click:Connect(function()
	enabled = not enabled
	button.Text = enabled and "💎 Diamond Jump : ON" or "💎 Diamond Jump : OFF"
end)

-- Infinite Jump (All Maps)
UserInputService.JumpRequest:Connect(function()
	if enabled then
		local char = player.Character or player.CharacterAdded:Wait()
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)
