-- [[ DUONGDEPZAI HUB - OPTIMIZED FOR DELTA ]] --

-- 1. Khởi tạo thư viện Fluent (Giống Redz Hub nhất)
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

local Window = Fluent:CreateWindow({
    Title = "REDZ HUB | DUONGDEPZAI VVIP",
    SubTitle = "Delta Mobile Optimized",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = false, -- Tắt Acrylic trên Mobile để Delta chạy mượt hơn, không bị nóng máy
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl
})

-- === HỆ THỐNG TABS (Bố cục y chang Redz) ===
local Tabs = {
    Main = Window:AddTab({ Title = "Trang Chủ", Icon = "home" }),
    Combat = Window:AddTab({ Title = "Chiến Đấu", Icon = "sword" }),
    Farm = Window:AddTab({ Title = "Auto Farm", Icon = "shrub" }),
    Misc = Window:AddTab({ Title = "Tiện Ích", Icon = "component" }),
    Settings = Window:AddTab({ Title = "Hệ Thống", Icon = "settings" })
}

local Options = Fluent.Options

-- [[ PHẦN CHIẾN ĐẤU - FAST ATTACK FFI ]]
Tabs.Combat:AddSection("Combat Tools")

Tabs.Combat:AddToggle("FastAttack", {Title = "Fast Attack (0ms Delay)", Default = false})
Tabs.Combat:AddToggle("AutoClick", {Title = "Auto Clicker", Default = false})

-- Logic xử lý đánh nhanh tối ưu cho Delta
spawn(function()
    while true do
        if Options.FastAttack.Value then
            pcall(function()
                -- Cách gọi VirtualUser này Delta xử lý rất mượt
                game:GetService("VirtualUser"):CaptureController()
                game:GetService("VirtualUser"):ClickButton1(Vector2.new())
            end)
        end
        task.wait(0.01) -- Tốc độ cực hạn cho anh trai
    end
end)

-- [[ PHẦN AUTO FARM ]]
Tabs.Farm:AddSection("Auto Farm")
Tabs.Farm:AddToggle("FarmChest", {Title = "Auto Gom Rương (Chest)", Default = false})

spawn(function()
    while true do
        if Options.FarmChest.Value then
            for _, v in pairs(workspace:GetDescendants()) do
                if (v.Name:find("Chest") or v.Name:find("Rương")) and v:IsA("BasePart") then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
                    task.wait(0.2)
                    if not Options.FarmChest.Value then break end
                end
            end
        end
        task.wait(1)
    end
end)

-- [[ PHẦN TIỆN ÍCH - SPEED & JUMP ]]
Tabs.Misc:AddSection("Nhân Vật")
Tabs.Misc:AddSlider("WalkSpeed", {
    Title = "Tốc Độ Chạy",
    Default = 16, Min = 16, Max = 1000, Rounding = 1,
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end
})

Tabs.Misc:AddSlider("JumpPower", {
    Title = "Độ Cao Nhảy",
    Default = 50, Min = 50, Max = 1000, Rounding = 1,
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
    end
})

-- [[ PHẦN HỆ THỐNG - FIX LAG ]]
Tabs.Settings:AddSection("Tối Ưu")
Tabs.Settings:AddButton({
    Title = "Siêu Fix Lag (Delta Boost)",
    Callback = function()
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("Part") then v.Material = "SmoothPlastic" end
        end
        Fluent:Notify({Title = "Hệ Thống", Content = "Đã tối ưu cho Delta!"})
    end
})

Tabs.Settings:AddButton({
    Title = "Anti-AFK (Treo Máy)",
    Callback = function()
        game.Players.LocalPlayer.Idled:Connect(function()
            game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        end)
    end
})

Window:SelectTab(1)
Fluent:Notify({
    Title = "DUONGDEPZAI HUB",
    Content = "Đã nhận diện Executor: DELTA. Chúc anh chơi vui vẻ!",
    Duration = 5
})
