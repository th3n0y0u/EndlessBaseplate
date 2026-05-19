local ProfileService = require(script.ProfileService)
local Players = game:GetService("Players")
local Profiles = {}
local DataManager = {}
local ProfileStore = ProfileService.GetProfileStore(
	"Player",
	{
		Distance = 0;
	}
)

local function onPlayerAdded(player)
	local profile = ProfileStore:LoadProfileAsync(
		"Player_" .. player.UserId,
		"ForceLoad"
	)
	
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local MaxDistance = Instance.new("IntValue")
	MaxDistance.Value = 0
	MaxDistance.Name = "Max Distance"
	MaxDistance.Parent = leaderstats
	
	if profile then
		profile:ListenToRelease(function()
			Profiles[player] = nil
			player:Kick()
		end)
		
		if player:IsDescendantOf(Players) then
			Profiles[player] = profile
			
			MaxDistance.Value = profile.Data.Distance
		else
			profile:Release()
		end
	else
		player:Kick()
	end
end

local function onPlayerRemoving(player)
	local profile = Profiles[player]
	if profile then
		profile.Data.Distance = player.leaderstats["Max Distance"].Value
		profile:Release()
	end
end

Players.PlayerRemoving:Connect(onPlayerRemoving)
Players.PlayerAdded:Connect(onPlayerAdded)

function DataManager:Get(player)
	local profile = Profiles[player]
	
	if profile then
		return profile.Data
	end
end

return DataManager
