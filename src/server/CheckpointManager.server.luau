local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local checkpointsFolder = Workspace:WaitForChild("CheckPoints")

Players.PlayerAdded:Connect(function(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local stage = Instance.new("IntValue")
    stage.Name = "Stage"
    stage.Value = 0 -- Ubah nilai awal menjadi 0
    stage.Parent = leaderstats

    player.CharacterAdded:Connect(function(character)
        task.wait(0.1) 
        local currentStage = stage.Value
        
        -- Cek apakah player masih di Stage 0
        if currentStage == 0 then
            -- Cari SpawnLocation bawaan di Workspace
            local spawnLocation = Workspace:FindFirstChild("SpawnLocation")
            if spawnLocation then
                character:PivotTo(spawnLocation.CFrame + Vector3.new(0, 5, 0))
            end
        else
            -- Jika sudah di Stage 1 ke atas, cari di dalam folder CheckPoints
            local targetCheckpoint = checkpointsFolder:FindFirstChild("checkPoint" .. tostring(currentStage))
            
            if targetCheckpoint then
                character:PivotTo(targetCheckpoint.CFrame + Vector3.new(0, 5, 0))
            end
        end
    end)
end)

for _, checkpoint in ipairs(checkpointsFolder:GetChildren()) do
    checkpoint.Touched:Connect(function(hit)
        local character = hit.Parent
        local player = Players:GetPlayerFromCharacter(character)
        
        if player then
            local stageString = string.match(checkpoint.Name, "%d+")
            local stageNum = tonumber(stageString)
            
            if stageNum and player.leaderstats.Stage.Value < stageNum then
                player.leaderstats.Stage.Value = stageNum
            end
        end
    end)
end