
-- REXZ UTILITY MODULE v2.0

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Utility = {}

function Utility.GetPlayerInfo()
    local player = Players.LocalPlayer

    return {
        Username = player.Name,
        DisplayName = player.DisplayName,
        UserId = player.UserId
    }
end

function Utility.GetGameInfo()
    return {
        GameId = game.GameId,
        PlaceId = game.PlaceId,
        JobId = game.JobId
    }
end

function Utility.GetCharacterStatus()
    local player = Players.LocalPlayer
    local character = player.Character

    if not character then
        return "Character Not Loaded"
    end

    return "Character Loaded"
end

return Utility
