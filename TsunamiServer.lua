-- [[ ESCAPE TSUNAMI HELPER - UCMA VERSION ]] --

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

-- 1. ÖLÜMSÜZLÜK (GOD MODE)
-- Dalga çarptığında canın 100'ün altına düşerse anında fuller.
Humanoid.HealthChanged:Connect(function(health)
    if health < 100 then
        Humanoid.Health = 100
    end
end)

print("Ölümsüzlük Modu: AKTİF (Dalgalar seni öldüremez)")

-- 2. PET GETİRME FONKSİYONU
-- Not: Bu kısım oyunun içindeki 'RemoteEvent' isimlerine göre çalışır.
local function GetPet()
    -- Oyunun içindeki yaygın pet event isimlerini arar
    local events = {
        game:GetService("ReplicatedStorage"):FindFirstChild("PetEvent"),
        game:GetService("ReplicatedStorage"):FindFirstChild("EquipPet"),
        game:GetService("ReplicatedStorage"):FindFirstChild("GivePet")
    }

    for _, event in pairs(events) do
        if event then
            -- 'CommonPet' kısmını oyunun içindeki bir pet ismiyle değiştirebilirsin
            event:FireServer("Equip", "CommonPet") 
            print("Pet tetiklendi: " .. event.Name)
            return
        end
    end
    print("Uyarı: Bu oyunda pet sistemi farklı bir isimle kayıtlı olabilir.")
end

-- 'P' Tuşuna Basınca Pet Gelsin
game:GetService("UserInputService").InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.P then
        GetPet()
    end
end)

-- 3. EKSTRA: HIZ VE ZIPLAMA (İsteğe bağlı)
-- Tsunami'den kaçarken daha hızlı olmanı sağlar
Humanoid.WalkSpeed = 32 -- Normali 16'dır
Humanoid.JumpPower = 60 -- Normali 50'dir
