
-- REXZ INTERFACE v2.0
-- Dark Neon Blue

local Players = game:GetService("Players")

local Interface = {}

function Interface.Create(Utility)
    local Player = Players.LocalPlayer
    local PlayerGui = Player:WaitForChild("PlayerGui")

    local Old = PlayerGui:FindFirstChild("REXZ_GUI")
    if Old then
        Old:Destroy()
    end

    local GUI = Instance.new("ScreenGui")
    GUI.Name = "REXZ_GUI"
    GUI.ResetOnSpawn = false
    GUI.Parent = PlayerGui

    local Main = Instance.new("Frame")
    Main.Size = UDim2.fromOffset(380, 250)
    Main.Position = UDim2.new(0.5, -190, 0.5, -125)
    Main.BackgroundColor3 = Color3.fromRGB(5, 12, 28)
    Main.BorderSizePixel = 0
    Main.Parent = GUI

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = Main

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(0, 145, 255)
    Stroke.Thickness = 2
    Stroke.Parent = Main

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 55)
    Title.BackgroundTransparency = 1
    Title.Text = "REXZ LOADER"
    Title.TextColor3 = Color3.fromRGB(35, 190, 255)
    Title.TextSize = 24
    Title.Font = Enum.Font.GothamBold
    Title.Parent = Main

    local Info = Instance.new("TextLabel")
    Info.Size = UDim2.new(1, -20, 0, 80)
    Info.Position = UDim2.fromOffset(10, 65)
    Info.BackgroundTransparency = 1
    Info.TextColor3 = Color3.new(1, 1, 1)
    Info.TextSize = 13
    Info.Text = "REXZ SYSTEM ONLINE"
    Info.Parent = Main

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -30, 0, 40)
    Button.Position = UDim2.fromOffset(15, 170)
    Button.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    Button.Text = "PLAYER INFO"
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.Font = Enum.Font.GothamBold
    Button.Parent = Main

    Button.Activated:Connect(function()
        local Data = Utility.GetPlayerInfo()

        Info.Text =
            "USERNAME: " .. Data.Username ..
            "\nDISPLAY: " .. Data.DisplayName ..
            "\nUSER ID: " .. Data.UserId
    end)

    return GUI
end

return Interface
