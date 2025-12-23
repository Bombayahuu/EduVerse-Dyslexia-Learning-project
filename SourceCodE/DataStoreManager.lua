-- EduVerse: Data Management & Progress System
local DataStoreService = game:GetService("DataStoreService")
local PlayerData = DataStoreService:GetDataStore("EduVerse_UserStats")

-- Function to save player metrics for dyslexia assessment
game.Players.PlayerRemoving:Connect(function(player)
    local success, err = pcall(function()
        local stats = {
            LevelReached = player.leaderstats.Level.Value,
            TimeSpent = player.SessionTime.Value,
            Accuracy = player.AccuracyRate.Value
        }
        PlayerData:SetAsync(tostring(player.UserId), stats)
    end)
    
    if not success then
        warn("Data Integrity Error: Could not save progress for " .. player.Name)
    end
end)
