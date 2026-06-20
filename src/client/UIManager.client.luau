local Players = game:GetService("Players")
local player = Players.LocalPlayer -- Mengambil akses ke pemain lokal (dirimu)

-- 1. Tunggu data "Stage" dari backend/server selesai dimuat
local leaderstats = player:WaitForChild("leaderstats")
local stage = leaderstats:WaitForChild("Stage")

-- 2. Cari rute UI TextLabel sesuai struktur Explorer-mu
-- Catatan: StarterGui akan di-copy menjadi "PlayerGui" saat game berjalan
local playerGui = player:WaitForChild("PlayerGui")
local screenGui = playerGui:WaitForChild("ScreenGui")
local frame = screenGui:WaitForChild("Frame")
local textLabel = frame:WaitForChild("TextLabel")

-- 3. Fungsi untuk mengupdate teks di layar
local function updateUI()
    textLabel.Text = "Checkpoint : " .. stage.Value
end

-- Panggil saat pertama kali masuk game
updateUI()

-- 4. EVENT LISTENER: Otomatis jalankan fungsi updateUI setiap kali nilai Stage berubah
stage.Changed:Connect(updateUI)