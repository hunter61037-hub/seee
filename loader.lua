
-- REXZ LOADER v2.0
-- Dark Neon Blue
-- Original Roblox Utility

local REXZ = {}

REXZ.Config = {
    Name = "REXZ LOADER",
    Version = "2.0.0",
    GameId = 93978595733734,
    Theme = "Dark Neon Blue"
}

function REXZ.Start(currentGameId)
    if currentGameId ~= REXZ.Config.GameId then
        warn("[REXZ] Unsupported Game")
        return false
    end

    print("========================")
    print("[REXZ] LOADER STARTED")
    print("[REXZ] Game Supported")
    print("[REXZ] Version: 2.0.0")
    print("========================")

    return true
end

return REXZ
