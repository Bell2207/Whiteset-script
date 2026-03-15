print("Shadow Script Loaded")

local player = game.Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,200,0,100)
frame.Position = UDim2.new(0.4,0,0.4,0)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)

local button = Instance.new("TextButton")
button.Parent = frame
button.Size = UDim2.new(1,0,1,0)
button.Text = "Auto Lupen : OFF"
button.BackgroundColor3 = Color3.fromRGB(50,50,50)

local on = false

button.MouseButton1Click:Connect(function()
	on = not on
	if on then
		button.Text = "Auto Lupen : ON"
	else
		button.Text = "Auto Lupen : OFF"
	end
end)

while true do
	task.wait(1)

	if on then
		local char = player.Character
		if char and char:FindFirstChild("HumanoidRootPart") then
			
			for _,v in pairs(workspace:GetDescendants()) do
				if v.Name == "Lupen" and v:IsA("BasePart") then
					
					char.HumanoidRootPart.CFrame = v.CFrame + Vector3.new(0,3,0)
					task.wait(0.5)
					
				end
			end
			
		end
	end
end
