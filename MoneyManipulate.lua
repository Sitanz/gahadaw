local ReplicatedStorage = game:GetService("ReplicatedStorage")
local lp = game:GetService("Players").LocalPlayer

local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "FinalGoldV74"

local btn = Instance.new("TextButton", Instance.new("Frame", screenGui))
btn.Parent.Size = UDim2.new(0, 300, 0, 100)
btn.Parent.Position = UDim2.new(0.4, 0, 0.4, 0)
btn.Size = UDim2.new(1, 0, 1, 0)
btn.Text = "FORCE INJECT GOLD\n(BRUTE-FORCE NAMES)"
btn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)

btn.MouseButton1Click:Connect(function()
    local replica = ReplicatedStorage:FindFirstChild("Replica_ReplicaRequestData", true)
    if replica then
        -- Daftar nama variabel mata uang premium yang sering digunakan developer
        local keys = {"Gold", "G", "Gems", "Premium", "Credits", "Points", "DonatorPoints", "G_Coins"}
        
        for _, key in pairs(keys) do
            task.spawn(function()
                -- Mencoba 3 metode pengiriman data Replica
                pcall(function() replica:FireServer("Update", key, 999999) end)
                pcall(function() replica:FireServer("Set", key, 999999) end)
                pcall(function() replica:FireServer(key, 999999) end)
            end)
        end
        btn.Text = "ATTACK DISPATCHED!"
    else
        btn.Text = "REPLICA NOT FOUND"
    end
end)