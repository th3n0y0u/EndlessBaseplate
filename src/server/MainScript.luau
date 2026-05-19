local basePlatesloaded = {}
local DataManager = require(game.ServerScriptService.DataManager)
local BadgeService = game:GetService("BadgeService")
local numbers = 1

while wait() do
	local loadIn = false
	
	for i, v in pairs(game.Players:GetPlayers()) do
		local char = v.Character or v.CharacterAdded:Wait()
		
		if char:FindFirstChild("HumanoidRootPart") then
			if (workspace.SpawnLocation.Position - char.HumanoidRootPart.Position).Magnitude >= ((numbers * 2047.5) / 2) then
				loadIn = true
			end
		end
		
		if (workspace.SpawnLocation.Position - char.HumanoidRootPart.Position).Magnitude > v:WaitForChild("leaderstats")["Max Distance"].Value then
			v.leaderstats["Max Distance"].Value = math.floor((workspace.SpawnLocation.Position - char.HumanoidRootPart.Position).Magnitude) 
		end
		
		if v:WaitForChild("leaderstats")["Max Distance"].Value > 1000 then
			BadgeService:AwardBadge(v.UserId, 4159030420595344)
		elseif v:WaitForChild("leaderstats")["Max Distance"].Value > 10000 then
			BadgeService:AwardBadge(v.UserId, 608593571555638)
		elseif v:WaitForChild("leaderstats")["Max Distance"].Value > 100000 then
			BadgeService:AwardBadge(v.UserId, 3498261565653017)
		elseif v:WaitForChild("leaderstats")["Max Distance"].Value > 1000000 then
			BadgeService:AwardBadge(v.UserId, 885425978723634)
		elseif v:WaitForChild("leaderstats")["Max Distance"].Value > 10000000 then
			BadgeService:AwardBadge(v.UserId, 442031459214398) 
		end
	end
	
	if loadIn == true then
		for i, v in pairs(workspace.Baseplates:GetChildren()) do
			if not table.find(basePlatesloaded, v) then
				for i = 1, 8, 1 do
					local cantPlace = false
					local newBasePlate = v:Clone()

					if i == 1 then
						newBasePlate.CFrame = CFrame.new(newBasePlate.Position.X - 2048, -8, newBasePlate.Position.Z)
					elseif i == 2 then
						newBasePlate.CFrame = CFrame.new(newBasePlate.Position.X - 2048, -8, newBasePlate.Position.Z + 2048)
					elseif i == 3 then
						newBasePlate.CFrame = CFrame.new(newBasePlate.Position.X, -8, newBasePlate.Position.Z + 2048)
					elseif i == 4 then
						newBasePlate.CFrame = CFrame.new(newBasePlate.Position.X + 2048, -8, newBasePlate.Position.Z + 2048)
					elseif i == 5 then
						newBasePlate.CFrame = CFrame.new(newBasePlate.Position.X + 2048, -8, newBasePlate.Position.Z)
					elseif i == 6 then
						newBasePlate.CFrame = CFrame.new(newBasePlate.Position.X + 2048, -8, newBasePlate.Position.Z - 2048)
					elseif i == 7 then
						newBasePlate.CFrame = CFrame.new(newBasePlate.Position.X, -8, newBasePlate.Position.Z - 2048)
					elseif i == 8 then
						newBasePlate.CFrame = CFrame.new(newBasePlate.Position.X - 2048, -8, newBasePlate.Position.Z - 2048)
					end
					
					for i, plates in pairs(workspace.Baseplates:GetChildren()) do
						if plates.CFrame == newBasePlate.CFrame then
							cantPlace = true
						end
					end
					
					if cantPlace == false then
						newBasePlate.Parent = workspace.Baseplates
						table.insert(basePlatesloaded, v)
					else
						newBasePlate:Destroy()
					end
				end
			end
		end
		
		numbers += 1
	end
end