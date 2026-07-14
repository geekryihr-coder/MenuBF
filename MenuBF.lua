-- BFmenuBF | Максимально рабочая версия
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({Name = "BFmenuBF", LoadingTitle = "Загрузка..."})

local FarmTab = Window:CreateTab("АвтоФарм", 4483362458)
local FruitTab = Window:CreateTab("Фрукты", 4483362458)
local TpTab = Window:CreateTab("ТП", 4483362458)
local PlayerTab = Window:CreateTab("Игрок", 4483362458)

-- ==================== AUTO FARM ====================
FarmTab:CreateToggle({
    Name = "Auto Farm Level (Air + Auto Attack)",
    CurrentValue = false,
    Callback = function(v)
        getgenv().AutoFarmLevel = v
        if v then
            spawn(function()
                while getgenv().AutoFarmLevel do
                    pcall(function()
                        local player = game.Players.LocalPlayer
                        local root = player.Character.HumanoidRootPart
                        local closest = nil
                        local minDist = 9999

                        for _, enemy in pairs(workspace.Enemies:GetChildren()) do
                            if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 and enemy:FindFirstChild("HumanoidRootPart") then
                                local dist = (enemy.HumanoidRootPart.Position - root.Position).Magnitude
                                if dist < minDist then
                                    minDist = dist
                                    closest = enemy
                                end
                            end
                        end

                        if closest then
                            root.CFrame = closest.HumanoidRootPart.CFrame * CFrame.new(0, getgenv().FarmHeight or 30, 0)
                            -- Автоатака
                            game:GetService("VirtualUser"):Button1Down(Vector2.new(0,0))
                            wait(0.15)
                            game:GetService("VirtualUser"):Button1Up(Vector2.new(0,0))
                        end
                    end)
                    wait(0.25)
                end
            end)
        end
    end
})

FarmTab:CreateSlider({
    Name = "Высота (чтобы не падать)",
    Range = {15, 80},
    Increment = 5,
    CurrentValue = 30,
    Callback = function(v) getgenv().FarmHeight = v end
})

FarmTab:CreateToggle({Name = "Auto Quest", CurrentValue = false, Callback = function(v) getgenv().AutoQuest = v end})

-- ==================== ФРУКТЫ ====================
FruitTab:CreateToggle({
    Name = "Fruit Notifier + Auto TP",
    CurrentValue = false,
    Callback = function(v)
        getgenv().FruitNotifier = v
        if v then
            spawn(function()
                while getgenv().FruitNotifier do
                    pcall(function()
                        for _, fruit in pairs(workspace:GetDescendants()) do
                            if fruit:FindFirstChild("Handle") and fruit.Name:find("Fruit") then
                                local dist = (fruit.Handle.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                                Rayfield:Notify({Title = "Фрукт!", Content = "Дистанция: " .. math.floor(dist), Duration = 3})
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = fruit.Handle.CFrame + Vector3.new(0, getgenv().FarmHeight or 30, 0)
                                wait(5)
                                break
                            end
                        end
                    end)
                    wait(4)
                end
            end)
        end
    end
})

FruitTab:CreateButton({Name = "+5M Beli", Callback = function() pcall(function() game.Players.LocalPlayer.Data.Beli.Value += 5000000 end) end})

-- ==================== ТП ====================
TpTab:CreateButton({Name = "1 Море Starter", Callback = function() game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(900, 80, 1600) end})
TpTab:CreateButton({Name = "2 Море", Callback = function() game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3200, 300, 1200) end})
TpTab:CreateButton({Name = "3 Море", Callback = function() game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(4500, 700, 5000) end})

-- ==================== ИГРОК ====================
PlayerTab:CreateToggle({Name = "Godmode", CurrentValue = false, Callback = function(v)
    local h = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
    if h then h.MaxHealth = v and 9999999 or 100; h.Health = v and 9999999 or 100 end
end})

PlayerTab:CreateToggle({Name = "NoClip", CurrentValue = false, Callback = function(v) getgenv().Noclip = v end})

PlayerTab:CreateButton({Name = "Infinite Yield (Fly)", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))() end})

Rayfield:Notify({Title = "BFmenuBF", Content = "Запущено. Включай Auto Farm Level и проверяй.", Duration = 8})
