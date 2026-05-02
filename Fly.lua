loadstring([[
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local flying = false
local speed = 50
local bodyVelocity = nil

local function toggleFly()
	flying = not flying
	
	if flying then
		print("Flying: ON")
		bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.Velocity = Vector3.new(0, 0, 0)
		bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bodyVelocity.Parent = humanoidRootPart
	else
		print("Flying: OFF")
		if bodyVelocity then
			bodyVelocity:Destroy()
			bodyVelocity = nil
		end
	end
end

RunService.RenderStepped:Connect(function()
	if not flying or not bodyVelocity then return end
	
	local moveDirection = Vector3.new(0, 0, 0)
	
	-- Forward/Backward
	if UserInputService:IsKeyDown(Enum.KeyCode.W) then 
		moveDirection = moveDirection + (humanoidRootPart.CFrame.LookVector) 
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then 
		moveDirection = moveDirection - (humanoidRootPart.CFrame.LookVector) 
	end
	
	-- Left/Right
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then 
		moveDirection = moveDirection - (humanoidRootPart.CFrame.RightVector) 
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then 
		moveDirection = moveDirection + (humanoidRootPart.CFrame.RightVector) 
	end
	
	-- Up/Down
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then 
		moveDirection = moveDirection + Vector3.new(0, 1, 0) 
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then 
		moveDirection = moveDirection - Vector3.new(0, 1, 0) 
	end
	
	if moveDirection.Magnitude > 0 then
		bodyVelocity.Velocity = moveDirection.Unit * speed
	else
		bodyVelocity.Velocity = Vector3.new(0, 0, 0)
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	if input.KeyCode == Enum.KeyCode.F then
		toggleFly()
	end
end)
]])()
