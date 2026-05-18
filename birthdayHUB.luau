--// Birthday Hub Ultimate
--// LocalScript

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera

----------------------------------------------------
-- REMOVE OLD
----------------------------------------------------

if playerGui:FindFirstChild("BirthdayHub") then
	playerGui.BirthdayHub:Destroy()
end

----------------------------------------------------
-- SETTINGS
----------------------------------------------------

local realUsername = player.Name
local realDisplay = player.DisplayName

local fakeUsername = realUsername
local fakeDisplay = realDisplay

local espEnabled = false
local showTeammates = true

local chamsEnabled = true
local boxEspEnabled = false

local highlights = {}
local boxDrawings = {}

----------------------------------------------------
-- GUI
----------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Name = "BirthdayHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 560, 0, 380)
main.Position = UDim2.new(0.5, -280, 0.5, -190)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

----------------------------------------------------
-- TOPBAR
----------------------------------------------------

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1,0,0,40)
topBar.BackgroundColor3 = Color3.fromRGB(30,30,30)
topBar.BorderSizePixel = 0
topBar.Parent = main

Instance.new("UICorner", topBar).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-50,1,0)
title.Position = UDim2.new(0,10,0,0)
title.BackgroundTransparency = 1
title.Text = "Birthday Hub"
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextColor3 = Color3.new(1,1,1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topBar

----------------------------------------------------
-- MINIMIZE
----------------------------------------------------

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0,30,0,30)
minimize.Position = UDim2.new(1,-35,0,5)
minimize.Text = "-"
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 24
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundColor3 = Color3.fromRGB(45,45,45)
minimize.Parent = topBar

Instance.new("UICorner", minimize).CornerRadius = UDim.new(0,8)

----------------------------------------------------
-- TABS
----------------------------------------------------

local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(0,140,1,-40)
tabs.Position = UDim2.new(0,0,0,40)
tabs.BackgroundColor3 = Color3.fromRGB(25,25,25)
tabs.BorderSizePixel = 0
tabs.Parent = main

local content = Instance.new("Frame")
content.Size = UDim2.new(1,-140,1,-40)
content.Position = UDim2.new(0,140,0,40)
content.BackgroundColor3 = Color3.fromRGB(35,35,35)
content.BorderSizePixel = 0
content.Parent = main

----------------------------------------------------
-- PAGES
----------------------------------------------------

local espPage = Instance.new("Frame")
espPage.Size = UDim2.new(1,0,1,0)
espPage.BackgroundTransparency = 1
espPage.Parent = content

local spoofPage = Instance.new("Frame")
spoofPage.Size = UDim2.new(1,0,1,0)
spoofPage.BackgroundTransparency = 1
spoofPage.Visible = false
spoofPage.Parent = content

----------------------------------------------------
-- TAB BUTTONS
----------------------------------------------------

local espTab = Instance.new("TextButton")
espTab.Size = UDim2.new(1,-10,0,40)
espTab.Position = UDim2.new(0,5,0,10)
espTab.Text = "ESP"
espTab.Font = Enum.Font.GothamBold
espTab.TextSize = 18
espTab.TextColor3 = Color3.new(1,1,1)
espTab.BackgroundColor3 = Color3.fromRGB(60,60,60)
espTab.Parent = tabs

Instance.new("UICorner", espTab).CornerRadius = UDim.new(0,8)

local spoofTab = Instance.new("TextButton")
spoofTab.Size = UDim2.new(1,-10,0,40)
spoofTab.Position = UDim2.new(0,5,0,60)
spoofTab.Text = "Name Spoof"
spoofTab.Font = Enum.Font.GothamBold
spoofTab.TextSize = 18
spoofTab.TextColor3 = Color3.new(1,1,1)
spoofTab.BackgroundColor3 = Color3.fromRGB(40,40,40)
spoofTab.Parent = tabs

Instance.new("UICorner", spoofTab).CornerRadius = UDim.new(0,8)

----------------------------------------------------
-- SWITCH TAB
----------------------------------------------------

local function switchTab(tab)

	espPage.Visible = false
	spoofPage.Visible = false

	espTab.BackgroundColor3 = Color3.fromRGB(40,40,40)
	spoofTab.BackgroundColor3 = Color3.fromRGB(40,40,40)

	if tab == "ESP" then

		espPage.Visible = true
		espTab.BackgroundColor3 = Color3.fromRGB(60,60,60)

	else

		spoofPage.Visible = true
		spoofTab.BackgroundColor3 = Color3.fromRGB(60,60,60)

	end
end

espTab.MouseButton1Click:Connect(function()
	switchTab("ESP")
end)

spoofTab.MouseButton1Click:Connect(function()
	switchTab("SPOOF")
end)

----------------------------------------------------
-- ESP PAGE
----------------------------------------------------

local espTitle = Instance.new("TextLabel")
espTitle.Size = UDim2.new(1,0,0,40)
espTitle.BackgroundTransparency = 1
espTitle.Text = "ESP"
espTitle.Font = Enum.Font.GothamBold
espTitle.TextSize = 24
espTitle.TextColor3 = Color3.new(1,1,1)
espTitle.Parent = espPage

----------------------------------------------------
-- ESP TOGGLE
----------------------------------------------------

local espToggle = Instance.new("TextButton")
espToggle.Size = UDim2.new(0,180,0,45)
espToggle.Position = UDim2.new(0,20,0,60)
espToggle.Text = "Enable ESP"

espToggle.Font = Enum.Font.GothamBold
espToggle.TextSize = 18
espToggle.TextColor3 = Color3.new(1,1,1)

espToggle.BackgroundColor3 = Color3.fromRGB(170,0,0)
espToggle.Parent = espPage

Instance.new("UICorner", espToggle).CornerRadius = UDim.new(0,10)

----------------------------------------------------
-- TEAMMATES BUTTON
----------------------------------------------------

local teamToggle = Instance.new("TextButton")
teamToggle.Size = UDim2.new(0,180,0,45)
teamToggle.Position = UDim2.new(0,20,0,120)

teamToggle.Text = "Show Teammates : ON"

teamToggle.Font = Enum.Font.GothamBold
teamToggle.TextSize = 18
teamToggle.TextColor3 = Color3.new(1,1,1)

teamToggle.BackgroundColor3 = Color3.fromRGB(0,170,0)
teamToggle.Parent = espPage

Instance.new("UICorner", teamToggle).CornerRadius = UDim.new(0,10)

----------------------------------------------------
-- CHAMS BUTTON
----------------------------------------------------

local chamsToggle = Instance.new("TextButton")
chamsToggle.Size = UDim2.new(0,180,0,45)
chamsToggle.Position = UDim2.new(0,20,0,180)

chamsToggle.Text = "Chams : ON"

chamsToggle.Font = Enum.Font.GothamBold
chamsToggle.TextSize = 18
chamsToggle.TextColor3 = Color3.new(1,1,1)

chamsToggle.BackgroundColor3 = Color3.fromRGB(0,170,0)
chamsToggle.Parent = espPage

Instance.new("UICorner", chamsToggle).CornerRadius = UDim.new(0,10)

----------------------------------------------------
-- BOX ESP BUTTON
----------------------------------------------------

local boxToggle = Instance.new("TextButton")
boxToggle.Size = UDim2.new(0,180,0,45)
boxToggle.Position = UDim2.new(0,20,0,240)

boxToggle.Text = "Box ESP : OFF"

boxToggle.Font = Enum.Font.GothamBold
boxToggle.TextSize = 18
boxToggle.TextColor3 = Color3.new(1,1,1)

boxToggle.BackgroundColor3 = Color3.fromRGB(170,0,0)
boxToggle.Parent = espPage

Instance.new("UICorner", boxToggle).CornerRadius = UDim.new(0,10)

----------------------------------------------------
-- NAME SPOOF PAGE
----------------------------------------------------

local spoofTitle = Instance.new("TextLabel")
spoofTitle.Size = UDim2.new(1,0,0,40)
spoofTitle.BackgroundTransparency = 1
spoofTitle.Text = "Name Spoof"
spoofTitle.Font = Enum.Font.GothamBold
spoofTitle.TextSize = 24
spoofTitle.TextColor3 = Color3.new(1,1,1)
spoofTitle.Parent = spoofPage

local userBox = Instance.new("TextBox")
userBox.Size = UDim2.new(0,250,0,40)
userBox.Position = UDim2.new(0,20,0,60)
userBox.PlaceholderText = "Fake Username"

userBox.Text = ""
userBox.Font = Enum.Font.Gotham
userBox.TextSize = 18

userBox.TextColor3 = Color3.new(1,1,1)
userBox.BackgroundColor3 = Color3.fromRGB(45,45,45)

userBox.Parent = spoofPage

Instance.new("UICorner", userBox).CornerRadius = UDim.new(0,8)

local displayBox = Instance.new("TextBox")
displayBox.Size = UDim2.new(0,250,0,40)
displayBox.Position = UDim2.new(0,20,0,115)
displayBox.PlaceholderText = "Fake Display Name"

displayBox.Text = ""
displayBox.Font = Enum.Font.Gotham
displayBox.TextSize = 18

displayBox.TextColor3 = Color3.new(1,1,1)
displayBox.BackgroundColor3 = Color3.fromRGB(45,45,45)

displayBox.Parent = spoofPage

Instance.new("UICorner", displayBox).CornerRadius = UDim.new(0,8)

local applySpoof = Instance.new("TextButton")
applySpoof.Size = UDim2.new(0,250,0,45)
applySpoof.Position = UDim2.new(0,20,0,175)

applySpoof.Text = "Apply Spoof"

applySpoof.Font = Enum.Font.GothamBold
applySpoof.TextSize = 18

applySpoof.TextColor3 = Color3.new(1,1,1)
applySpoof.BackgroundColor3 = Color3.fromRGB(0,170,255)

applySpoof.Parent = spoofPage

Instance.new("UICorner", applySpoof).CornerRadius = UDim.new(0,10)

----------------------------------------------------
-- NAME SPOOF SYSTEM
----------------------------------------------------

local function updateText(obj)

	if obj:IsA("TextLabel")
	or obj:IsA("TextButton")
	or obj:IsA("TextBox") then

		local text = obj.Text

		text = text:gsub(fakeUsername, realUsername)
		text = text:gsub(fakeDisplay, realDisplay)

		text = text:gsub(realUsername, fakeUsername)
		text = text:gsub(realDisplay, fakeDisplay)

		obj.Text = text
	end
end

local function scanAll()

	for _,obj in pairs(game:GetDescendants()) do

		pcall(function()
			updateText(obj)
		end)

	end
end

applySpoof.MouseButton1Click:Connect(function()

	if userBox.Text ~= "" then
		fakeUsername = userBox.Text
	else
		fakeUsername = realUsername
	end

	if displayBox.Text ~= "" then
		fakeDisplay = displayBox.Text
	else
		fakeDisplay = realDisplay
	end

	scanAll()
end)

game.DescendantAdded:Connect(function(obj)

	task.wait()

	pcall(function()
		updateText(obj)
	end)

end)

----------------------------------------------------
-- ESP SYSTEM
----------------------------------------------------

local function getPlayerColor(plr)

	if showTeammates then

		if player.Team ~= nil and plr.Team == player.Team then
			return Color3.fromRGB(0,255,0)
		else
			return Color3.fromRGB(255,0,0)
		end

	else
		return Color3.fromRGB(255,0,0)
	end
end

local function removeESP()

	for _,v in pairs(highlights) do
		if v then
			v:Destroy()
		end
	end

	highlights = {}

	for _,drawing in pairs(boxDrawings) do
		if drawing then
			drawing:Remove()
		end
	end

	boxDrawings = {}
end

----------------------------------------------------
-- CHAMS
----------------------------------------------------

local function addChams(plr, character)

	if not character then return end

	if character:FindFirstChild("BirthdayESP") then
		return
	end

	local hl = Instance.new("Highlight")
	hl.Name = "BirthdayESP"

	hl.FillColor = getPlayerColor(plr)
	hl.OutlineColor = Color3.new(1,1,1)

	hl.FillTransparency = 0.5
	hl.OutlineTransparency = 0

	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

	hl.Parent = character

	table.insert(highlights, hl)
end

----------------------------------------------------
-- BOX ESP
----------------------------------------------------

local function createBox(plr)

	local square = Drawing.new("Square")

	square.Visible = false
	square.Thickness = 2
	square.Filled = false

	boxDrawings[plr] = square
end

local function updateBoxes()

	for _,plr in pairs(Players:GetPlayers()) do

		if plr ~= player
		and plr.Character
		and plr.Character:FindFirstChild("HumanoidRootPart")
		and plr.Character:FindFirstChild("Head") then

			if not boxDrawings[plr] then
				createBox(plr)
			end

			local square = boxDrawings[plr]

			local hrp = plr.Character.HumanoidRootPart
			local humanoid = plr.Character:FindFirstChildOfClass("Humanoid")

			if humanoid and humanoid.Health > 0 then

				local topPos = hrp.Position + Vector3.new(0, 2.775, 0)
				local bottomPos = hrp.Position - Vector3.new(0, 2.775, 0)

				local topScreen, topVisible =
					camera:WorldToViewportPoint(topPos)

				local bottomScreen, bottomVisible =
					camera:WorldToViewportPoint(bottomPos)

				if topVisible and bottomVisible and boxEspEnabled then

					local height =
						math.abs(bottomScreen.Y - topScreen.Y)

					local width = height / 1.38

					square.Size = Vector2.new(width, height)

					square.Position = Vector2.new(
						topScreen.X - width / 2,
						topScreen.Y
					)

					square.Color = getPlayerColor(plr)

					square.Visible = true

				else
					square.Visible = false
				end

			else
				square.Visible = false
			end
		end
	end
end

----------------------------------------------------
-- REFRESH ESP
----------------------------------------------------

local function refreshESP()

	removeESP()

	if not espEnabled then
		return
	end

	for _,plr in pairs(Players:GetPlayers()) do

		if plr ~= player and plr.Character then

			if chamsEnabled then
				addChams(plr, plr.Character)
			end

			if boxEspEnabled then
				createBox(plr)
			end
		end
	end
end

----------------------------------------------------
-- BUTTON EVENTS
----------------------------------------------------

espToggle.MouseButton1Click:Connect(function()

	espEnabled = not espEnabled

	if espEnabled then

		espToggle.Text = "Disable ESP"
		espToggle.BackgroundColor3 = Color3.fromRGB(0,170,0)

	else

		espToggle.Text = "Enable ESP"
		espToggle.BackgroundColor3 = Color3.fromRGB(170,0,0)

	end

	refreshESP()
end)

teamToggle.MouseButton1Click:Connect(function()

	showTeammates = not showTeammates

	if showTeammates then

		teamToggle.Text = "Show Teammates : ON"
		teamToggle.BackgroundColor3 = Color3.fromRGB(0,170,0)

	else

		teamToggle.Text = "Show Teammates : OFF"
		teamToggle.BackgroundColor3 = Color3.fromRGB(170,0,0)

	end

	refreshESP()
end)

chamsToggle.MouseButton1Click:Connect(function()

	chamsEnabled = not chamsEnabled

	if chamsEnabled then

		chamsToggle.Text = "Chams : ON"
		chamsToggle.BackgroundColor3 = Color3.fromRGB(0,170,0)

	else

		chamsToggle.Text = "Chams : OFF"
		chamsToggle.BackgroundColor3 = Color3.fromRGB(170,0,0)

	end

	refreshESP()
end)

boxToggle.MouseButton1Click:Connect(function()

	boxEspEnabled = not boxEspEnabled

	if boxEspEnabled then

		boxToggle.Text = "Box ESP : ON"
		boxToggle.BackgroundColor3 = Color3.fromRGB(0,170,0)

	else

		boxToggle.Text = "Box ESP : OFF"
		boxToggle.BackgroundColor3 = Color3.fromRGB(170,0,0)

	end

	refreshESP()
end)

----------------------------------------------------
-- PLAYER EVENTS
----------------------------------------------------

Players.PlayerAdded:Connect(function(plr)

	plr.CharacterAdded:Connect(function(char)

		task.wait(1)

		if espEnabled and plr ~= player then

			if chamsEnabled then
				addChams(plr, char)
			end

			if boxEspEnabled then
				createBox(plr)
			end
		end
	end)
end)

for _,plr in pairs(Players:GetPlayers()) do

	plr.CharacterAdded:Connect(function(char)

		task.wait(1)

		if espEnabled and plr ~= player then

			if chamsEnabled then
				addChams(plr, char)
			end

			if boxEspEnabled then
				createBox(plr)
			end
		end
	end)
end

----------------------------------------------------
-- BOX LOOP
----------------------------------------------------

RunService.RenderStepped:Connect(function()

	if espEnabled and boxEspEnabled then
		updateBoxes()
	end

end)

----------------------------------------------------
-- MINIMIZE
----------------------------------------------------

local minimized = false
local oldSize = main.Size

minimize.MouseButton1Click:Connect(function()

	minimized = not minimized

	if minimized then

		tabs.Visible = false
		content.Visible = false

		main.Size = UDim2.new(0,560,0,40)

		minimize.Text = "+"

	else

		tabs.Visible = true
		content.Visible = true

		main.Size = oldSize

		minimize.Text = "-"

	end
end)

----------------------------------------------------
-- DRAGGING
----------------------------------------------------

local dragging = false
local dragInput
local dragStart
local startPos

local function update(input)

	local delta = input.Position - dragStart

	main.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

topBar.InputBegan:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then

		dragging = true
		dragStart = input.Position
		startPos = main.Position

		input.Changed:Connect(function()

			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end

		end)
	end
end)

topBar.InputChanged:Connect(function(input)

	if input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch then

		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)

	if dragging and input == dragInput then
		update(input)
	end
end)
