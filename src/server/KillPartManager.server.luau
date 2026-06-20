print("Hello from rojo!")
local Workspace = game:GetService("Workspace")
-- Mencari folder KillParts yang tadi kamu buat di Workspace
local killPartsFolder = Workspace:WaitForChild("KillParts")

-- Me-looping semua part di dalam folder tersebut
for _, part in ipairs(killPartsFolder:GetChildren()) do
    if part:IsA("BasePart") then
        -- Event listener: Terpicu saat part ini disentuh sesuatu
        part.Touched:Connect(function(hit)
            -- Cek apakah yang menyentuh adalah karakter pemain (punya Humanoid)
            local character = hit.Parent
            local humanoid = character:FindFirstChild("Humanoid")
            
            if humanoid then
                humanoid.Health = 0 -- Set darah ke 0 (Mati)
            end
        end)
    end
end