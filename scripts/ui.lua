-- Lumora Hub: UI shell (LocalScript, place in StarterPlayer > StarterPlayerScripts)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "LumoraHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(420, 300)
main.Position = UDim2.new(0.5, -210, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 40)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "Lumora Hub"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(235, 235, 245)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(28, 28)
closeBtn.Position = UDim2.new(1, -36, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 60, 70)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextSize = 14
closeBtn.BorderSizePixel = 0
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(0, 110, 1, -52)
tabBar.Position = UDim2.fromOffset(10, 44)
tabBar.BackgroundTransparency = 1
tabBar.Parent = main
Instance.new("UIListLayout", tabBar).Padding = UDim.new(0, 6)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -140, 1, -52)
content.Position = UDim2.fromOffset(130, 44)
content.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
content.BorderSizePixel = 0
content.Parent = main
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 8)

-- Tabs: each name becomes a button; the content area shows its label.
local tabs = { "Home", "Scripts", "Settings" }
local buttons = {}

local function showTab(name)
	for tabName, btn in pairs(buttons) do
		btn.BackgroundColor3 = tabName == name and Color3.fromRGB(70, 110, 220) or Color3.fromRGB(44, 48, 58)
	end
	content:ClearAllChildren()
	Instance.new("UICorner", content).CornerRadius = UDim.new(0, 8)
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -20, 1, -20)
	label.Position = UDim2.fromOffset(10, 10)
	label.BackgroundTransparency = 1
	label.Text = name .. " tab (add your content here)"
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.TextColor3 = Color3.fromRGB(210, 210, 220)
	label.TextWrapped = true
	label.Parent = content
end

for _, name in ipairs(tabs) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 34)
	btn.BackgroundColor3 = Color3.fromRGB(44, 48, 58)
	btn.BorderSizePixel = 0
	btn.Text = name
	btn.Font = Enum.Font.GothamMedium
	btn.TextSize = 14
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.Parent = tabBar
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	btn.MouseButton1Click:Connect(function()
		showTab(name)
	end)
	buttons[name] = btn
end

showTab(tabs[1])

-- Close and reopen with the RightShift key
local open = true
local function setOpen(state)
	open = state
	main.Visible = state
end

closeBtn.MouseButton1Click:Connect(function()
	setOpen(false)
end)

game:GetService("UserInputService").InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.RightShift then
		setOpen(not open)
	end
end)
