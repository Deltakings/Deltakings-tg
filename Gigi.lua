local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- Настройка цветовой палитры в стиле DELTAKINGS (Фиолетовый неоновый стиль)
local Window = Fluent:CreateWindow({
    Title = "DELTAKINGS Local",
    SubTitle = "by t.me/deltakings",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 420), -- Немного увеличили высоту для вмещения аватарки
    Acrylic = true, -- Красивое размытие заднего фона (Blur)
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl -- Для ПК, а для мобилок будет полоска
})

-- Кастомный перекрас интерфейса под цвета картинки (Фиолетовый неон)
local FluentWindow = game:GetService("CoreGui").Fluent.Main
if FluentWindow then
    FluentWindow.BackgroundColor3 = Color3.fromRGB(15, 10, 25) -- Глубокий темный фон
    FluentWindow.DropShadow.ImageColor3 = Color3.fromRGB(138, 43, 226) -- Фиолетовое неоновое свечение
end

-- Ссылка на твою новую аватарку watermarked_img_17080090472999002103.png
-- (Замени 1234567890 на свой скопированный Asset ID после модерации в Roblox)
local MyImageAsset = "rbxassetid://1234567890"

-- ================= СОЗДАНИЕ ВКЛАДОК =================
local Tabs = {
    Main = Window:CreateTab({ Title = "Главная (Farm)", Icon = "swords" }),
    Teleport = Window:CreateTab({ Title = "Телепорты", Icon = "map-pin" }),
    Credits = Window:CreateTab({ Title = "Credits", Icon = "shield" })
}

-- ================= КРАСИВАЯ ЗАСТАВКА И АВАТАРКА =================

-- Встраиваем красивую аватарку watermarked_img_17080090472999002103.png в меню
local ImageLabel = instance.new("ImageLabel")
ImageLabel.Name = "DeltaKingsLogo"
ImageLabel.Image = MyImageAsset
ImageLabel.Size = UDim2.new(0, 140, 0, 140) -- Красивый квадратный размер
ImageLabel.Position = UDim2.new(0.5, -70, 0, 10) -- По центру сверху
ImageLabel.BackgroundTransparency = 1
ImageLabel.BorderSizePixel = 0

-- UI Скругление для углов аватарки
local UICorner = instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = ImageLabel

-- Добавление картинки в контейнер первой вкладки
pcall(function()
    local mainScroll = Tabs.Main.Frame:FindFirstChildOfClass("ScrollingFrame")
    if mainScroll then
        ImageLabel.Parent = mainScroll
    end
end)

-- Контейнер приветствия на главной странице
Tabs.Main:AddParagraph({
    Title = "Добро пожаловать в DeltaKings!",
    Content = "Скрипт успешно оптимизирован для мобильных устройств."
})

-- Функция автофарма (Визуально оформленный тумблер)
local Toggle = Tabs.Main:AddToggle("AutoFarmLevel", {Title = "Авто-Фарм Уровня", Default = false })
Toggle:OnChanged(function(Value)
    _G.AutoFarm = Value
    spawn(function()
        while _G.AutoFarm do
            task.wait(0.1)
            pcall(function()
                for _, enemy in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                    if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                        if not _G.AutoFarm then break end
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0)
                        -- Имитация удара
                        game:GetService("VirtualUser"):ClickButton1(Vector2.new(851, 529))
                    end
                end
            end)
        end
    end)
end)

-- ================= ВКЛАДКА ТЕЛЕПОРТОВ =================
Tabs.Teleport:AddButton({
    Title = "Телепорт к Сундукам",
    Description = "Автоматически собирает золото по всей карте",
    Callback = function()
        Window:Dialog({
            Title = "Телепортация",
            Content = "Начать сбор сундуков?",
            Buttons = {
                { Title = "Да", Callback = function()
                    for _, v in pairs(game:GetService("Workspace"):GetChildren()) do
                        if v.Name:find("Chest") and v:IsA("Part") then
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
                            task.wait(0.4)
                        end
                    end
                end },
                { Title = "Отмена" }
            }
        })
    end
})

Tabs.Teleport:AddButton({
    Title = "Телепорт к Фруктам",
    Description = "Проверяет наличие упавших фруктов",
    Callback = function()
        local found = false
        for _, v in pairs(game:GetService("Workspace"):GetChildren()) do
            if v:IsA("Tool") and (v.Name:find("Fruit") or v:FindFirstChild("Handle")) then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v:GetModelCFrame() or v.Handle.CFrame
                found = true; break
            end
        end
        if not found then
            Fluent:Notify({Title = "DeltaKings", Content = "Фруктов на земле не обнаружено.", Duration = 3})
        end
    end
})

-- ================= ЗОЛОТЫЕ КРЕДИТЫ (CREDITS) =================
local GoldParagraph = Tabs.Credits:AddParagraph({
    Title = "⚡ НАШ ТЕЛЕГРАМ КАНАЛ ⚡",
    Content = "Официальный ресурс: https://t.me/deltakings\n\nЗдесь вы найдете самые свежие обновления и читы на Роблокс!"
})

-- Скрипт динамически находит плашку во Fluent и перекрашивает её в чистое золото
spawn(function()
    task.wait(0.5)
    pcall(function()
        local coreUI = game:GetService("CoreGui"):FindFirstChild("Fluent") or game.Players.LocalPlayer.PlayerGui:FindFirstChild("Fluent")
        if coreUI then
            for _, v in pairs(coreUI:GetDescendants()) do
                if v:IsA("TextLabel") and (v.Text:find("deltakings") or v.Text:find("НАШ ТЕЛЕГРАМ")) then
                    v.TextColor3 = Color3.fromRGB(255, 215, 0) -- Золотой цвет text
                end
            end
        end
    end)
end)

-- Уведомление о успешном запуске стильного интерфейса
Fluent:Notify({
    Title = "DELTAKINGS",
    Content = "Премиум дизайн с аватаром успешно загружен!",
    Duration = 5
})

Window:SelectTab(1)
