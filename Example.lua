-- Bdev UI Library Example
-- This example demonstrates all components and features of the Bdev UI library

-- Load the library (in executor, use loadstring)
local BdevUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/your-repo/BdevUI/main/BdevUI.lua"))()

-- Create main window
local Window = BdevUI.CreateWindow({
    Title = "Bdev UI Example",
    Size = UDim2.new(0, 700, 0, 500),
    Position = UDim2.new(0.5, -350, 0.5, -250)
})

-- Create tabs
local MainTab = Window:AddTab("Main", "🏠")
local SettingsTab = Window:AddTab("Settings", "⚙️")
local AboutTab = Window:AddTab("About", "ℹ️")

-- Main Tab Components
local welcomeLabel = BdevUI.Components.Textbox({
    Text = "Welcome to Bdev UI!",
    Placeholder = "This is a demonstration of the library",
    Default = "High-quality Roblox UI for executors",
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 10)
})
welcomeLabel.Frame.Parent = MainTab.ContentFrame

-- Button Examples
local buttonSection = BdevUI.Utilities.CreateInstance("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    Position = UDim2.new(0, 0, 0, 60),
    BackgroundTransparency = 1,
    Text = "Button Examples:",
    TextColor3 = BdevUI.Theme.Accent,
    TextSize = 16,
    Font = Enum.Font.SourceSansBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = MainTab.ContentFrame
})

local primaryButton = BdevUI.Components.Button({
    Text = "Primary Button",
    Callback = function()
        BdevUI.Notify({
            Title = "Button Clicked!",
            Text = "You clicked the primary button",
            Type = "Success",
            Duration = 3
        })
    end,
    Size = UDim2.new(0.48, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 95)
})
primaryButton.Frame.Parent = MainTab.ContentFrame

local secondaryButton = BdevUI.Components.Button({
    Text = "Secondary Button",
    Style = "Secondary",
    Callback = function()
        print("Secondary button clicked!")
    end,
    Size = UDim2.new(0.48, 0, 0, 35),
    Position = UDim2.new(0.52, 0, 0, 95)
})
secondaryButton.Frame.Parent = MainTab.ContentFrame

-- Toggle Examples
local toggleSection = BdevUI.Utilities.CreateInstance("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    Position = UDim2.new(0, 0, 0, 150),
    BackgroundTransparency = 1,
    Text = "Toggle Examples:",
    TextColor3 = BdevUI.Theme.Accent,
    TextSize = 16,
    Font = Enum.Font.SourceSansBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = MainTab.ContentFrame
})

local speedToggle = BdevUI.Components.Toggle({
    Text = "Enable Speed Hack",
    Default = false,
    Callback = function(value)
        if value then
            BdevUI.Notify({
                Title = "Speed Hack",
                Text = "Speed hack enabled!",
                Type = "Success"
            })
        else
            BdevUI.Notify({
                Title = "Speed Hack",
                Text = "Speed hack disabled!",
                Type = "Warning"
            })
        end
    end,
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 185)
})
speedToggle.Frame.Parent = MainTab.ContentFrame

local flyToggle = BdevUI.Components.Toggle({
    Text = "Enable Fly",
    Default = true,
    Callback = function(value)
        print("Fly toggled:", value)
    end,
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 235)
})
flyToggle.Frame.Parent = MainTab.ContentFrame

-- Slider Examples
local sliderSection = BdevUI.Utilities.CreateInstance("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    Position = UDim2.new(0, 0, 0, 290),
    BackgroundTransparency = 1,
    Text = "Slider Examples:",
    TextColor3 = BdevUI.Theme.Accent,
    TextSize = 16,
    Font = Enum.Font.SourceSansBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = MainTab.ContentFrame
})

local speedSlider = BdevUI.Components.Slider({
    Text = "WalkSpeed",
    Min = 16,
    Max = 100,
    Default = 50,
    Callback = function(value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = value
        BdevUI.Notify({
            Title = "WalkSpeed Updated",
            Text = "WalkSpeed set to " .. value,
            Type = "Info",
            Duration = 2
        })
    end,
    Size = UDim2.new(1, 0, 0, 50),
    Position = UDim2.new(0, 0, 0, 325)
})
speedSlider.Frame.Parent = MainTab.ContentFrame

local jumpSlider = BdevUI.Components.Slider({
    Text = "JumpPower",
    Min = 50,
    Max = 200,
    Default = 50,
    Precision = 1,
    Callback = function(value)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = value
    end,
    Size = UDim2.new(1, 0, 0, 50),
    Position = UDim2.new(0, 0, 0, 385)
})
jumpSlider.Frame.Parent = MainTab.ContentFrame

-- Settings Tab Components
local settingsLabel = BdevUI.Utilities.CreateInstance("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    Position = UDim2.new(0, 0, 0, 10),
    BackgroundTransparency = 1,
    Text = "Application Settings:",
    TextColor3 = BdevUI.Theme.Accent,
    TextSize = 16,
    Font = Enum.Font.SourceSansBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = SettingsTab.ContentFrame
})

-- Textbox Examples
local usernameTextbox = BdevUI.Components.Textbox({
    Text = "Username",
    Placeholder = "Enter your username",
    Default = game.Players.LocalPlayer.Name,
    Callback = function(value, enterPressed)
        print("Username changed to:", value)
        if enterPressed then
            BdevUI.Notify({
                Title = "Username Updated",
                Text = "Welcome, " .. value .. "!",
                Type = "Success"
            })
        end
    end,
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 45)
})
usernameTextbox.Frame.Parent = SettingsTab.ContentFrame

local numericTextbox = BdevUI.Components.Textbox({
    Text = "Numeric Value",
    Placeholder = "Enter a number",
    Default = "42",
    Numeric = true,
    Callback = function(value)
        print("Numeric value:", value)
    end,
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 95)
})
numericTextbox.Frame.Parent = SettingsTab.ContentFrame

-- Dropdown Examples
local themeDropdown = BdevUI.Components.Dropdown({
    Text = "Select Theme",
    Options = {"Dark", "Light", "Blue", "Red", "Green"},
    Default = "Dark",
    Callback = function(value)
        BdevUI.Notify({
            Title = "Theme Changed",
            Text = "Switched to " .. value .. " theme",
            Type = "Info"
        })
    end,
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 150)
})
themeDropdown.Frame.Parent = SettingsTab.ContentFrame

local gameDropdown = BdevUI.Components.Dropdown({
    Text = "Select Game Mode",
    Options = {"Classic", "Speedrun", "Challenge", "Custom"},
    Callback = function(value)
        print("Game mode selected:", value)
    end,
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 200)
})
gameDropdown.Frame.Parent = SettingsTab.ContentFrame

-- Save Settings Button
local saveButton = BdevUI.Components.Button({
    Text = "Save Settings",
    Style = "Success",
    Callback = function()
        BdevUI.Notify({
            Title = "Settings Saved",
            Text = "Your settings have been saved successfully!",
            Type = "Success",
            Duration = 4
        })
    end,
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 260)
})
saveButton.Frame.Parent = SettingsTab.ContentFrame

-- About Tab
local aboutTitle = BdevUI.Utilities.CreateInstance("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30),
    Position = UDim2.new(0, 0, 0, 10),
    BackgroundTransparency = 1,
    Text = "Bdev UI Library",
    TextColor3 = BdevUI.Theme.PrimaryText,
    TextSize = 24,
    Font = Enum.Font.SourceSansBold,
    TextXAlignment = Enum.TextXAlignment.Center,
    Parent = AboutTab.ContentFrame
})

local aboutDesc = BdevUI.Utilities.CreateInstance("TextLabel", {
    Size = UDim2.new(1, -20, 0, 80),
    Position = UDim2.new(0, 10, 0, 50),
    BackgroundTransparency = 1,
    Text = "A high-design Roblox UI library created specifically for executors. Features modern components with smooth animations, customizable themes, and an intuitive API.",
    TextColor3 = BdevUI.Theme.SecondaryText,
    TextSize = 14,
    Font = Enum.Font.SourceSans,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
    Parent = AboutTab.ContentFrame
})

local featuresTitle = BdevUI.Utilities.CreateInstance("TextLabel", {
    Size = UDim2.new(1, 0, 0, 25),
    Position = UDim2.new(0, 0, 0, 140),
    BackgroundTransparency = 1,
    Text = "Features:",
    TextColor3 = BdevUI.Theme.Accent,
    TextSize = 18,
    Font = Enum.Font.SourceSansBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = AboutTab.ContentFrame
})

local features = {
    "• Modern black/white/gray theme",
    "• Smooth animations and transitions",
    "• Draggable windows with resize support",
    "• Tab system with smooth switching",
    "• Button, Toggle, Slider, Textbox, Dropdown components",
    "• Toast notification system",
    "• Fully customizable",
    "• Executor-friendly design"
}

for i, feature in ipairs(features) do
    local featureLabel = BdevUI.Utilities.CreateInstance("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.new(0, 0, 0, 170 + (i-1) * 22),
        BackgroundTransparency = 1,
        Text = feature,
        TextColor3 = BdevUI.Theme.SecondaryText,
        TextSize = 14,
        Font = Enum.Font.SourceSans,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = AboutTab.ContentFrame
    })
end

local versionLabel = BdevUI.Utilities.CreateInstance("TextLabel", {
    Size = UDim2.new(1, 0, 0, 20),
    Position = UDim2.new(0, 0, 0, 380),
    BackgroundTransparency = 1,
    Text = "Version: 1.0.0 | Created by Bdev",
    TextColor3 = BdevUI.Theme.TertiaryText,
    TextSize = 12,
    Font = Enum.Font.SourceSans,
    TextXAlignment = Enum.TextXAlignment.Center,
    Parent = AboutTab.ContentFrame
})

-- Demo notification button
local demoNotifyButton = BdevUI.Components.Button({
    Text = "Show Demo Notifications",
    Callback = function()
        -- Show different types of notifications
        BdevUI.Notify({
            Title = "Info Notification",
            Text = "This is an informational message",
            Type = "Info",
            Duration = 3
        })

        task.wait(1)
        BdevUI.Notify({
            Title = "Success!",
            Text = "Operation completed successfully",
            Type = "Success",
            Duration = 3
        })

        task.wait(1)
        BdevUI.Notify({
            Title = "Warning",
            Text = "Please check your settings",
            Type = "Warning",
            Duration = 3
        })

        task.wait(1)
        BdevUI.Notify({
            Title = "Error",
            Text = "Something went wrong!",
            Type = "Error",
            Duration = 3
        })
    end,
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.new(0, 0, 0, 320)
})
demoNotifyButton.Frame.Parent = AboutTab.ContentFrame

-- Update canvas sizes
Window:UpdateTabCanvas()

print("Bdev UI Example loaded successfully!")
print("Window created with " .. #Window.Tabs .. " tabs")
print("Library features: Modern design, smooth animations, notification system")