-- Zorph Ware UI Library
local ZorphWare = {}

function ZorphWare:CreateWindow()
    -- ScreenGui
    local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
    ScreenGui.Name = "ZorphWareUI"

    -- Main Frame
    local MainFrame = Instance.new("Frame", ScreenGui)
    MainFrame.Size = UDim2.new(0, 650, 0, 400)
    MainFrame.Position = UDim2.new(0.5, -325, 0.5, -200)
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 30, 40)
    MainFrame.BorderSizePixel = 0

    -- Title
    local Title = Instance.new("TextLabel", MainFrame)
    Title.Text = "Zorph Ware"
    Title.Size = UDim2.new(0, 200, 0, 40)
    Title.Position = UDim2.new(0, 15, 0, 0)
    Title.Font = Enum.Font.SourceSansBold
    Title.TextSize = 25
    Title.TextColor3 = Color3.fromRGB(100, 180, 255)
    Title.BackgroundTransparency = 1

    -- Top Buttons (Icons Example)
    local DiscordButton = Instance.new("TextButton", MainFrame)
    DiscordButton.Size = UDim2.new(0, 30, 0, 30)
    DiscordButton.Position = UDim2.new(1, -70, 0, 5)
    DiscordButton.Text = "" -- fake icon (replace with ImageLabel if you want icons)
    DiscordButton.BackgroundTransparency = 1
    DiscordButton.TextColor3 = Color3.fromRGB(255,255,255)

    local SettingsButton = Instance.new("TextButton", MainFrame)
    SettingsButton.Size = UDim2.new(0, 30, 0, 30)
    SettingsButton.Position = UDim2.new(1, -35, 0, 5)
    SettingsButton.Text = "⚙"
    SettingsButton.BackgroundTransparency = 1
    SettingsButton.TextColor3 = Color3.fromRGB(255,255,255)

    -- Tabs Holder
    local TabsFrame = Instance.new("Frame", MainFrame)
    TabsFrame.Size = UDim2.new(1, 0, 0, 35)
    TabsFrame.Position = UDim2.new(0, 0, 0, 45)
    TabsFrame.BackgroundTransparency = 1

    local UIListLayout = Instance.new("UIListLayout", TabsFrame)
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 10)

    -- Tab Buttons
    local Tabs = {}
    local TabNames = {"Visual", "Aimbot", "Misc", "Whitelist", "Teleport"}

    local ContentFrame = Instance.new("Frame", MainFrame)
    ContentFrame.Size = UDim2.new(1, -20, 1, -90)
    ContentFrame.Position = UDim2.new(0, 10, 0, 85)
    ContentFrame.BackgroundTransparency = 1

    for _, name in ipairs(TabNames) do
        local TabButton = Instance.new("TextButton", TabsFrame)
        TabButton.Size = UDim2.new(0, 100, 1, 0)
        TabButton.Text = name
        TabButton.Font = Enum.Font.SourceSansBold
        TabButton.TextSize = 18
        TabButton.TextColor3 = Color3.fromRGB(200,200,200)
        TabButton.BackgroundTransparency = 1

        local TabPage = Instance.new("ScrollingFrame", ContentFrame)
        TabPage.Size = UDim2.new(1, 0, 1, 0)
        TabPage.CanvasSize = UDim2.new(0, 0, 0, 0)
        TabPage.ScrollBarThickness = 3
        TabPage.BackgroundTransparency = 1
        TabPage.Visible = false

        Tabs[name] = TabPage

        TabButton.MouseButton1Click:Connect(function()
            for _, page in pairs(ContentFrame:GetChildren()) do
                if page:IsA("ScrollingFrame") then
                    page.Visible = false
                end
            end
            TabPage.Visible = true
        end)
    end

    -- Default open tab
    Tabs["Visual"].Visible = true

    return Tabs
end

return ZorphWare
