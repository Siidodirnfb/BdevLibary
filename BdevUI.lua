-- Bdev UI Library
-- High-Design Roblox UI Library for Executors
-- Theme: Black, White, Gray
-- Created by Bdev

local BdevUI = {}

-- Services
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Theme Configuration
BdevUI.Theme = {
    -- Primary Colors
    Background = Color3.fromRGB(15, 15, 15),
    SecondaryBackground = Color3.fromRGB(25, 25, 25),
    TertiaryBackground = Color3.fromRGB(35, 35, 35),

    -- Text Colors
    PrimaryText = Color3.fromRGB(255, 255, 255),
    SecondaryText = Color3.fromRGB(200, 200, 200),
    TertiaryText = Color3.fromRGB(150, 150, 150),

    -- Accent Colors
    Accent = Color3.fromRGB(100, 100, 255),
    AccentHover = Color3.fromRGB(120, 120, 255),
    AccentPressed = Color3.fromRGB(80, 80, 255),

    -- Border Colors
    Border = Color3.fromRGB(45, 45, 45),
    BorderLight = Color3.fromRGB(65, 65, 65),
    BorderDark = Color3.fromRGB(0, 0, 0),

    -- Status Colors
    Success = Color3.fromRGB(100, 255, 100),
    Warning = Color3.fromRGB(255, 255, 100),
    Error = Color3.fromRGB(255, 100, 100),

    -- Transparency
    BackgroundTransparency = 0,
    ElementTransparency = 0.1,
    BorderTransparency = 0.2
}

-- Utility Functions
BdevUI.Utilities = {}

function BdevUI.Utilities.CreateInstance(className, properties)
    local instance = Instance.new(className)
    for property, value in pairs(properties) do
        instance[property] = value
    end
    return instance
end

function BdevUI.Utilities.Tween(instance, tweenInfo, properties, callback)
    local tween = TweenService:Create(instance, tweenInfo, properties)
    if callback then
        tween.Completed:Connect(callback)
    end
    tween:Play()
    return tween
end

function BdevUI.Utilities.Round(number, decimalPlaces)
    local multiplier = 10 ^ (decimalPlaces or 0)
    return math.floor(number * multiplier + 0.5) / multiplier
end

function BdevUI.Utilities.Clamp(value, min, max)
    return math.max(min, math.min(max, value))
end

function BdevUI.Utilities.Lerp(a, b, t)
    return a + (b - a) * t
end

-- Animation Presets
BdevUI.Animations = {
    Fast = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Normal = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Slow = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Bounce = TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out),
    Elastic = TweenInfo.new(0.6, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
}

-- Core Components
BdevUI.Components = {}

-- Window Component
function BdevUI.Components.Window(config)
    config = config or {}

    local window = {
        Title = config.Title or "Bdev UI",
        Size = config.Size or UDim2.new(0, 600, 0, 400),
        Position = config.Position or UDim2.new(0.5, -300, 0.5, -200),
        CanResize = config.CanResize ~= false,
        CanMinimize = config.CanMinimize ~= false,
        CanClose = config.CanClose ~= false,
        Draggable = config.Draggable ~= false,
        Tabs = {},
        ActiveTab = nil,
        IsMinimized = false,
        IsDragging = false,
        DragStart = nil,
        DragOffset = nil
    }

    -- Create ScreenGui
    window.ScreenGui = BdevUI.Utilities.CreateInstance("ScreenGui", {
        Name = "BdevUI_" .. window.Title:gsub("%s+", "_"),
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ResetOnSpawn = false
    })

    -- Create Main Frame
    window.MainFrame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "MainFrame",
        Size = window.Size,
        Position = window.Position,
        BackgroundColor3 = BdevUI.Theme.Background,
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.BackgroundTransparency,
        Parent = window.ScreenGui
    })

    -- Add Drop Shadow
    local shadow = BdevUI.Utilities.CreateInstance("ImageLabel", {
        Name = "DropShadow",
        Size = UDim2.new(1, 20, 1, 20),
        Position = UDim2.new(0, -10, 0, -10),
        BackgroundTransparency = 1,
        Image = "rbxassetid://6015897843",
        ImageColor3 = Color3.fromRGB(0, 0, 0),
        ImageTransparency = 0.5,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(49, 49, 450, 450),
        ZIndex = -1,
        Parent = window.MainFrame
    })

    -- Create Title Bar
    window.TitleBar = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "TitleBar",
        Size = UDim2.new(1, 0, 0, 40),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = BdevUI.Theme.SecondaryBackground,
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.ElementTransparency,
        Parent = window.MainFrame
    })

    -- Title Bar Gradient
    local titleGradient = BdevUI.Utilities.CreateInstance("UIGradient", {
        Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, BdevUI.Theme.SecondaryBackground),
            ColorSequenceKeypoint.new(1, BdevUI.Theme.TertiaryBackground)
        },
        Rotation = 90,
        Parent = window.TitleBar
    })

    -- Title Text
    window.TitleLabel = BdevUI.Utilities.CreateInstance("TextLabel", {
        Name = "Title",
        Size = UDim2.new(1, -120, 1, 0),
        Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1,
        Text = window.Title,
        TextColor3 = BdevUI.Theme.PrimaryText,
        TextSize = 18,
        Font = Enum.Font.SourceSansBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = window.TitleBar
    })

    -- Control Buttons Frame
    window.ControlButtons = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "ControlButtons",
        Size = UDim2.new(0, 90, 1, 0),
        Position = UDim2.new(1, -90, 0, 0),
        BackgroundTransparency = 1,
        Parent = window.TitleBar
    })

    -- Minimize Button
    if window.CanMinimize then
        window.MinimizeButton = BdevUI.Utilities.CreateInstance("TextButton", {
            Name = "Minimize",
            Size = UDim2.new(0, 25, 0, 25),
            Position = UDim2.new(0, 0, 0.5, -12.5),
            BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
            BorderSizePixel = 0,
            BackgroundTransparency = BdevUI.Theme.ElementTransparency,
            Text = "−",
            TextColor3 = BdevUI.Theme.SecondaryText,
            TextSize = 16,
            Font = Enum.Font.SourceSansBold,
            Parent = window.ControlButtons
        })

        local minimizeCorner = BdevUI.Utilities.CreateInstance("UICorner", {
            CornerRadius = UDim.new(0, 4),
            Parent = window.MinimizeButton
        })

        window.MinimizeButton.MouseEnter:Connect(function()
            BdevUI.Utilities.Tween(window.MinimizeButton, BdevUI.Animations.Fast, {
                BackgroundColor3 = BdevUI.Theme.BorderLight,
                TextColor3 = BdevUI.Theme.PrimaryText
            })
        end)

        window.MinimizeButton.MouseLeave:Connect(function()
            BdevUI.Utilities.Tween(window.MinimizeButton, BdevUI.Animations.Fast, {
                BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
                TextColor3 = BdevUI.Theme.SecondaryText
            })
        end)

        window.MinimizeButton.MouseButton1Click:Connect(function()
            window:ToggleMinimize()
        end)
    end

    -- Close Button
    if window.CanClose then
        window.CloseButton = BdevUI.Utilities.CreateInstance("TextButton", {
            Name = "Close",
            Size = UDim2.new(0, 25, 0, 25),
            Position = UDim2.new(1, -25, 0.5, -12.5),
            BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
            BorderSizePixel = 0,
            BackgroundTransparency = BdevUI.Theme.ElementTransparency,
            Text = "×",
            TextColor3 = BdevUI.Theme.SecondaryText,
            TextSize = 16,
            Font = Enum.Font.SourceSansBold,
            Parent = window.ControlButtons
        })

        local closeCorner = BdevUI.Utilities.CreateInstance("UICorner", {
            CornerRadius = UDim.new(0, 4),
            Parent = window.CloseButton
        })

        window.CloseButton.MouseEnter:Connect(function()
            BdevUI.Utilities.Tween(window.CloseButton, BdevUI.Animations.Fast, {
                BackgroundColor3 = BdevUI.Theme.Error,
                TextColor3 = BdevUI.Theme.PrimaryText
            })
        end)

        window.CloseButton.MouseLeave:Connect(function()
            BdevUI.Utilities.Tween(window.CloseButton, BdevUI.Animations.Fast, {
                BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
                TextColor3 = BdevUI.Theme.SecondaryText
            })
        end)

        window.CloseButton.MouseButton1Click:Connect(function()
            window:Destroy()
        end)
    end

    -- Content Frame
    window.ContentFrame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "Content",
        Size = UDim2.new(1, -20, 1, -60),
        Position = UDim2.new(0, 10, 0, 50),
        BackgroundTransparency = 1,
        Parent = window.MainFrame
    })

    -- Tab Container
    window.TabContainer = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "TabContainer",
        Size = UDim2.new(1, 0, 0, 35),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        Parent = window.ContentFrame
    })

    -- Tab Scrolling Frame
    window.TabScroll = BdevUI.Utilities.CreateInstance("ScrollingFrame", {
        Name = "TabScroll",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.X,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Parent = window.TabContainer
    })

    -- Tab Content Frame
    window.TabContent = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "TabContent",
        Size = UDim2.new(1, 0, 1, -40),
        Position = UDim2.new(0, 0, 0, 40),
        BackgroundTransparency = 1,
        Parent = window.ContentFrame
    })

    -- Add corners and borders
    local mainCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(0, 8),
        Parent = window.MainFrame
    })

    local titleCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(0, 8),
        Parent = window.TitleBar
    })

    -- Make draggable
    if window.Draggable then
        window.TitleBar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                window.IsDragging = true
                window.DragStart = input.Position
                window.DragOffset = window.MainFrame.Position - UDim2.new(0, input.Position.X, 0, input.Position.Y)

                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        window.IsDragging = false
                    end
                end)
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if window.IsDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local newPosition = UDim2.new(
                    window.DragOffset.X.Scale,
                    window.DragOffset.X.Offset + input.Position.X - window.DragStart.X,
                    window.DragOffset.Y.Scale,
                    window.DragOffset.Y.Offset + input.Position.Y - window.DragStart.Y
                )

                -- Clamp to screen bounds
                local screenSize = workspace.CurrentCamera.ViewportSize
                local frameSize = window.MainFrame.AbsoluteSize

                newPosition = UDim2.new(
                    0,
                    BdevUI.Utilities.Clamp(newPosition.X.Offset, 0, screenSize.X - frameSize.X),
                    0,
                    BdevUI.Utilities.Clamp(newPosition.Y.Offset, 0, screenSize.Y - frameSize.Y)
                )

                BdevUI.Utilities.Tween(window.MainFrame, BdevUI.Animations.Fast, {Position = newPosition})
            end
        end)
    end

    -- Window Methods
    function window:AddTab(name, icon)
        local tab = {
            Name = name,
            Icon = icon or "",
            Elements = {},
            ContentFrame = nil,
            IsActive = false
        }

        -- Create Tab Button
        tab.Button = BdevUI.Utilities.CreateInstance("TextButton", {
            Name = name:gsub("%s+", "_"),
            Size = UDim2.new(0, 100, 1, 0),
            Position = UDim2.new(0, #window.Tabs * 105, 0, 0),
            BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
            BorderSizePixel = 0,
            BackgroundTransparency = BdevUI.Theme.ElementTransparency,
            Text = (icon and icon .. " " or "") .. name,
            TextColor3 = BdevUI.Theme.SecondaryText,
            TextSize = 14,
            Font = Enum.Font.SourceSansSemibold,
            Parent = window.TabScroll
        })

        local tabCorner = BdevUI.Utilities.CreateInstance("UICorner", {
            CornerRadius = UDim.new(0, 6),
            Parent = tab.Button
        })

        -- Tab Content Frame
        tab.ContentFrame = BdevUI.Utilities.CreateInstance("ScrollingFrame", {
            Name = name:gsub("%s+", "_") .. "_Content",
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1,
            ScrollBarThickness = 6,
            ScrollBarImageColor3 = BdevUI.Theme.Border,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            Parent = window.TabContent
        })

        -- Tab Events
        tab.Button.MouseEnter:Connect(function()
            if not tab.IsActive then
                BdevUI.Utilities.Tween(tab.Button, BdevUI.Animations.Fast, {
                    BackgroundColor3 = BdevUI.Theme.BorderLight,
                    TextColor3 = BdevUI.Theme.PrimaryText
                })
            end
        end)

        tab.Button.MouseLeave:Connect(function()
            if not tab.IsActive then
                BdevUI.Utilities.Tween(tab.Button, BdevUI.Animations.Fast, {
                    BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
                    TextColor3 = BdevUI.Theme.SecondaryText
                })
            end
        end)

        tab.Button.MouseButton1Click:Connect(function()
            window:SelectTab(tab)
        end)

        -- Update canvas size
        window.TabScroll.CanvasSize = UDim2.new(0, (#window.Tabs + 1) * 105, 0, 0)

        table.insert(window.Tabs, tab)

        -- Auto-select first tab
        if #window.Tabs == 1 then
            window:SelectTab(tab)
        end

        return tab
    end

    function window:SelectTab(tab)
        if window.ActiveTab == tab then return end

        -- Deactivate current tab
        if window.ActiveTab then
            window.ActiveTab.IsActive = false
            BdevUI.Utilities.Tween(window.ActiveTab.Button, BdevUI.Animations.Fast, {
                BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
                TextColor3 = BdevUI.Theme.SecondaryText
            })
            window.ActiveTab.ContentFrame.Visible = false
        end

        -- Activate new tab
        window.ActiveTab = tab
        tab.IsActive = true
        BdevUI.Utilities.Tween(tab.Button, BdevUI.Animations.Fast, {
            BackgroundColor3 = BdevUI.Theme.Accent,
            TextColor3 = BdevUI.Theme.PrimaryText
        })
        tab.ContentFrame.Visible = true

        -- Update tab content canvas
        window:UpdateTabCanvas()
    end

    function window:UpdateTabCanvas()
        if not window.ActiveTab then return end

        local contentHeight = 0
        for _, element in ipairs(window.ActiveTab.Elements) do
            if element.Frame and element.Frame.Visible then
                contentHeight = contentHeight + element.Frame.AbsoluteSize.Y + 10
            end
        end

        window.ActiveTab.ContentFrame.CanvasSize = UDim2.new(0, 0, 0, contentHeight)
    end

    function window:ToggleMinimize()
        window.IsMinimized = not window.IsMinimized

        if window.IsMinimized then
            BdevUI.Utilities.Tween(window.ContentFrame, BdevUI.Animations.Normal, {
                Size = UDim2.new(1, -20, 0, 0)
            })
            BdevUI.Utilities.Tween(window.MainFrame, BdevUI.Animations.Normal, {
                Size = UDim2.new(window.MainFrame.Size.X.Scale, window.MainFrame.Size.X.Offset, 0, 40)
            })
        else
            BdevUI.Utilities.Tween(window.ContentFrame, BdevUI.Animations.Normal, {
                Size = UDim2.new(1, -20, 1, -60)
            })
            BdevUI.Utilities.Tween(window.MainFrame, BdevUI.Animations.Normal, {
                Size = window.Size
            })
        end
    end

    function window:Destroy()
        if window.ScreenGui then
            window.ScreenGui:Destroy()
        end
        window = nil
    end

    -- Parent to PlayerGui
    window.ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    return window
end

-- Button Component
function BdevUI.Components.Button(config)
    config = config or {}

    local button = {
        Text = config.Text or "Button",
        Callback = config.Callback or function() end,
        Size = config.Size or UDim2.new(1, 0, 0, 35),
        Position = config.Position or UDim2.new(0, 0, 0, 0),
        Style = config.Style or "Primary", -- Primary, Secondary, Success, Warning, Error
        Disabled = config.Disabled or false
    }

    -- Create Frame
    button.Frame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "ButtonFrame",
        Size = button.Size,
        Position = button.Position,
        BackgroundTransparency = 1
    })

    -- Create Button
    button.Button = BdevUI.Utilities.CreateInstance("TextButton", {
        Name = "Button",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = button:GetColor(),
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.ElementTransparency,
        Text = button.Text,
        TextColor3 = BdevUI.Theme.PrimaryText,
        TextSize = 14,
        Font = Enum.Font.SourceSansSemibold,
        Parent = button.Frame
    })

    local corner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(0, 6),
        Parent = button.Button
    })

    -- Style colors
    function button:GetColor()
        if button.Style == "Secondary" then return BdevUI.Theme.SecondaryBackground
        elseif button.Style == "Success" then return BdevUI.Theme.Success
        elseif button.Style == "Warning" then return BdevUI.Theme.Warning
        elseif button.Style == "Error" then return BdevUI.Theme.Error
        else return BdevUI.Theme.Accent
        end
    end

    -- Events
    if not button.Disabled then
        button.Button.MouseEnter:Connect(function()
            BdevUI.Utilities.Tween(button.Button, BdevUI.Animations.Fast, {
                BackgroundColor3 = button:GetColor():Lerp(Color3.new(1, 1, 1), 0.1),
                BackgroundTransparency = BdevUI.Theme.ElementTransparency - 0.1
            })
        end)

        button.Button.MouseLeave:Connect(function()
            BdevUI.Utilities.Tween(button.Button, BdevUI.Animations.Fast, {
                BackgroundColor3 = button:GetColor(),
                BackgroundTransparency = BdevUI.Theme.ElementTransparency
            })
        end)

        button.Button.MouseButton1Down:Connect(function()
            BdevUI.Utilities.Tween(button.Button, BdevUI.Animations.Fast, {
                BackgroundColor3 = button:GetColor():Lerp(Color3.new(0, 0, 0), 0.2),
                BackgroundTransparency = BdevUI.Theme.ElementTransparency - 0.1
            })
        end)

        button.Button.MouseButton1Up:Connect(function()
            BdevUI.Utilities.Tween(button.Button, BdevUI.Animations.Fast, {
                BackgroundColor3 = button:GetColor():Lerp(Color3.new(1, 1, 1), 0.1),
                BackgroundTransparency = BdevUI.Theme.ElementTransparency - 0.1
            })
            button.Callback()
        end)
    else
        button.Button.BackgroundColor3 = BdevUI.Theme.TertiaryBackground
        button.Button.TextColor3 = BdevUI.Theme.TertiaryText
    end

    return button
end

-- Toggle Component
function BdevUI.Components.Toggle(config)
    config = config or {}

    local toggle = {
        Text = config.Text or "Toggle",
        Default = config.Default or false,
        Callback = config.Callback or function() end,
        Size = config.Size or UDim2.new(1, 0, 0, 35),
        Position = config.Position or UDim2.new(0, 0, 0, 0),
        Value = config.Default or false
    }

    -- Create Frame
    toggle.Frame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "ToggleFrame",
        Size = toggle.Size,
        Position = toggle.Position,
        BackgroundTransparency = 1
    })

    -- Create Text Label
    toggle.Label = BdevUI.Utilities.CreateInstance("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, -50, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        Text = toggle.Text,
        TextColor3 = BdevUI.Theme.PrimaryText,
        TextSize = 14,
        Font = Enum.Font.SourceSansSemibold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = toggle.Frame
    })

    -- Create Toggle Switch Frame
    toggle.SwitchFrame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "SwitchFrame",
        Size = UDim2.new(0, 40, 0, 20),
        Position = UDim2.new(1, -40, 0.5, -10),
        BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.ElementTransparency,
        Parent = toggle.Frame
    })

    local switchCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(1, 0),
        Parent = toggle.SwitchFrame
    })

    -- Create Toggle Knob
    toggle.Knob = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "Knob",
        Size = UDim2.new(0, 16, 0, 16),
        Position = toggle.Value and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = toggle.Value and BdevUI.Theme.Accent or BdevUI.Theme.Border,
        BorderSizePixel = 0,
        Parent = toggle.SwitchFrame
    })

    local knobCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(1, 0),
        Parent = toggle.Knob
    })

    -- Events
    toggle.Frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            toggle:SetValue(not toggle.Value)
        end
    end)

    function toggle:SetValue(value)
        toggle.Value = value
        toggle.Callback(toggle.Value)

        BdevUI.Utilities.Tween(toggle.SwitchFrame, BdevUI.Animations.Fast, {
            BackgroundColor3 = value and BdevUI.Theme.Accent or BdevUI.Theme.TertiaryBackground
        })

        BdevUI.Utilities.Tween(toggle.Knob, BdevUI.Animations.Fast, {
            BackgroundColor3 = value and BdevUI.Theme.AccentHover or BdevUI.Theme.Border,
            Position = value and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        })
    end

    return toggle
end

-- Slider Component
function BdevUI.Components.Slider(config)
    config = config or {}

    local slider = {
        Text = config.Text or "Slider",
        Min = config.Min or 0,
        Max = config.Max or 100,
        Default = config.Default or 50,
        Callback = config.Callback or function() end,
        Size = config.Size or UDim2.new(1, 0, 0, 50),
        Position = config.Position or UDim2.new(0, 0, 0, 0),
        Value = config.Default or 50,
        Precision = config.Precision or 0
    }

    -- Create Frame
    slider.Frame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "SliderFrame",
        Size = slider.Size,
        Position = slider.Position,
        BackgroundTransparency = 1
    })

    -- Create Text Label
    slider.Label = BdevUI.Utilities.CreateInstance("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        Text = slider.Text,
        TextColor3 = BdevUI.Theme.PrimaryText,
        TextSize = 14,
        Font = Enum.Font.SourceSansSemibold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = slider.Frame
    })

    -- Create Value Label
    slider.ValueLabel = BdevUI.Utilities.CreateInstance("TextLabel", {
        Name = "Value",
        Size = UDim2.new(0, 50, 0, 20),
        Position = UDim2.new(1, -50, 0, 0),
        BackgroundTransparency = 1,
        Text = tostring(slider.Value),
        TextColor3 = BdevUI.Theme.Accent,
        TextSize = 14,
        Font = Enum.Font.SourceSansBold,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = slider.Frame
    })

    -- Create Slider Bar Background
    slider.BarBackground = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "BarBackground",
        Size = UDim2.new(1, 0, 0, 6),
        Position = UDim2.new(0, 0, 0, 30),
        BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.ElementTransparency,
        Parent = slider.Frame
    })

    local barBgCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(1, 0),
        Parent = slider.BarBackground
    })

    -- Create Slider Bar Fill
    slider.BarFill = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "BarFill",
        Size = UDim2.new((slider.Value - slider.Min) / (slider.Max - slider.Min), 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = BdevUI.Theme.Accent,
        BorderSizePixel = 0,
        Parent = slider.BarBackground
    })

    local barFillCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(1, 0),
        Parent = slider.BarFill
    })

    -- Create Slider Knob
    slider.Knob = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "Knob",
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new((slider.Value - slider.Min) / (slider.Max - slider.Min), -8, 0.5, -8),
        BackgroundColor3 = BdevUI.Theme.PrimaryText,
        BorderSizePixel = 2,
        BorderColor3 = BdevUI.Theme.Accent,
        Parent = slider.BarBackground
    })

    local knobCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(1, 0),
        Parent = slider.Knob
    })

    -- Events
    local isDragging = false

    slider.Frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = true
            slider:UpdateValue(input.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            slider:UpdateValue(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = false
        end
    end)

    function slider:UpdateValue(mouseX)
        local barPos = slider.BarBackground.AbsolutePosition.X
        local barSize = slider.BarBackground.AbsoluteSize.X
        local relativePos = (mouseX - barPos) / barSize
        relativePos = BdevUI.Utilities.Clamp(relativePos, 0, 1)

        local newValue = BdevUI.Utilities.Lerp(slider.Min, slider.Max, relativePos)
        newValue = BdevUI.Utilities.Round(newValue, slider.Precision)

        if newValue ~= slider.Value then
            slider.Value = newValue
            slider.ValueLabel.Text = tostring(slider.Value)

            BdevUI.Utilities.Tween(slider.BarFill, BdevUI.Animations.Fast, {
                Size = UDim2.new(relativePos, 0, 1, 0)
            })

            BdevUI.Utilities.Tween(slider.Knob, BdevUI.Animations.Fast, {
                Position = UDim2.new(relativePos, -8, 0.5, -8)
            })

            slider.Callback(slider.Value)
        end
    end

    function slider:SetValue(value)
        value = BdevUI.Utilities.Clamp(value, slider.Min, slider.Max)
        value = BdevUI.Utilities.Round(value, slider.Precision)

        if value ~= slider.Value then
            slider.Value = value
            slider.ValueLabel.Text = tostring(slider.Value)

            local relativePos = (value - slider.Min) / (slider.Max - slider.Min)

            BdevUI.Utilities.Tween(slider.BarFill, BdevUI.Animations.Fast, {
                Size = UDim2.new(relativePos, 0, 1, 0)
            })

            BdevUI.Utilities.Tween(slider.Knob, BdevUI.Animations.Fast, {
                Position = UDim2.new(relativePos, -8, 0.5, -8)
            })
        end
    end

    return slider
end

-- Textbox Component
function BdevUI.Components.Textbox(config)
    config = config or {}

    local textbox = {
        Text = config.Text or "Textbox",
        Placeholder = config.Placeholder or "",
        Default = config.Default or "",
        Callback = config.Callback or function() end,
        Size = config.Size or UDim2.new(1, 0, 0, 35),
        Position = config.Position or UDim2.new(0, 0, 0, 0),
        Value = config.Default or "",
        Numeric = config.Numeric or false,
        MaxLength = config.MaxLength or 0
    }

    -- Create Frame
    textbox.Frame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "TextboxFrame",
        Size = textbox.Size,
        Position = textbox.Position,
        BackgroundTransparency = 1
    })

    -- Create Label
    if textbox.Text ~= "" then
        textbox.Label = BdevUI.Utilities.CreateInstance("TextLabel", {
            Name = "Label",
            Size = UDim2.new(1, 0, 0, 20),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1,
            Text = textbox.Text,
            TextColor3 = BdevUI.Theme.PrimaryText,
            TextSize = 14,
            Font = Enum.Font.SourceSansSemibold,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = textbox.Frame
        })
    end

    -- Create TextBox
    textbox.TextBox = BdevUI.Utilities.CreateInstance("TextBox", {
        Name = "TextBox",
        Size = UDim2.new(1, 0, 0, textbox.Text ~= "" and 30 or 35),
        Position = UDim2.new(0, 0, 0, textbox.Text ~= "" and 25 or 0),
        BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.ElementTransparency,
        Text = textbox.Value,
        PlaceholderText = textbox.Placeholder,
        TextColor3 = BdevUI.Theme.PrimaryText,
        PlaceholderColor3 = BdevUI.Theme.TertiaryText,
        TextSize = 14,
        Font = Enum.Font.SourceSans,
        ClearTextOnFocus = false,
        Parent = textbox.Frame
    })

    local textboxCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(0, 6),
        Parent = textbox.TextBox
    })

    -- Events
    textbox.TextBox.Focused:Connect(function()
        BdevUI.Utilities.Tween(textbox.TextBox, BdevUI.Animations.Fast, {
            BackgroundColor3 = BdevUI.Theme.BorderLight,
            BackgroundTransparency = BdevUI.Theme.ElementTransparency - 0.1
        })
    end)

    textbox.TextBox.FocusLost:Connect(function(enterPressed)
        BdevUI.Utilities.Tween(textbox.TextBox, BdevUI.Animations.Fast, {
            BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
            BackgroundTransparency = BdevUI.Theme.ElementTransparency
        })

        local newValue = textbox.TextBox.Text

        if textbox.Numeric then
            newValue = tonumber(newValue) or textbox.Value
            textbox.TextBox.Text = tostring(newValue)
        end

        if textbox.MaxLength > 0 and #newValue > textbox.MaxLength then
            newValue = newValue:sub(1, textbox.MaxLength)
            textbox.TextBox.Text = newValue
        end

        if newValue ~= textbox.Value then
            textbox.Value = newValue
            textbox.Callback(textbox.Value, enterPressed)
        end
    end)

    return textbox
end

-- Dropdown Component
function BdevUI.Components.Dropdown(config)
    config = config or {}

    local dropdown = {
        Text = config.Text or "Dropdown",
        Options = config.Options or {},
        Default = config.Default or "",
        Callback = config.Callback or function() end,
        Size = config.Size or UDim2.new(1, 0, 0, 35),
        Position = config.Position or UDim2.new(0, 0, 0, 0),
        Value = config.Default or "",
        IsOpen = false
    }

    -- Create Frame
    dropdown.Frame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "DropdownFrame",
        Size = dropdown.Size,
        Position = dropdown.Position,
        BackgroundTransparency = 1
    })

    -- Create Button
    dropdown.Button = BdevUI.Utilities.CreateInstance("TextButton", {
        Name = "Button",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.ElementTransparency,
        Text = dropdown.Value ~= "" and dropdown.Value or dropdown.Text,
        TextColor3 = dropdown.Value ~= "" and BdevUI.Theme.PrimaryText or BdevUI.Theme.TertiaryText,
        TextSize = 14,
        Font = Enum.Font.SourceSansSemibold,
        Parent = dropdown.Frame
    })

    local buttonCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(0, 6),
        Parent = dropdown.Button
    })

    -- Create Arrow
    dropdown.Arrow = BdevUI.Utilities.CreateInstance("ImageLabel", {
        Name = "Arrow",
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new(1, -25, 0.5, -8),
        BackgroundTransparency = 1,
        Image = "rbxassetid://6031090990", -- Down arrow
        ImageColor3 = BdevUI.Theme.SecondaryText,
        Parent = dropdown.Button
    })

    -- Create Dropdown List Frame
    dropdown.ListFrame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "ListFrame",
        Size = UDim2.new(1, 0, 0, 0),
        Position = UDim2.new(0, 0, 1, 5),
        BackgroundColor3 = BdevUI.Theme.SecondaryBackground,
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.BackgroundTransparency,
        ClipsDescendants = true,
        Visible = false,
        Parent = dropdown.Frame
    })

    local listCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(0, 6),
        Parent = dropdown.ListFrame
    })

    -- Create Scrolling Frame for Options
    dropdown.ScrollFrame = BdevUI.Utilities.CreateInstance("ScrollingFrame", {
        Name = "ScrollFrame",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        ScrollBarThickness = 6,
        ScrollBarImageColor3 = BdevUI.Theme.Border,
        CanvasSize = UDim2.new(0, 0, 0, #dropdown.Options * 30),
        Parent = dropdown.ListFrame
    })

    -- Create Option Buttons
    dropdown.OptionButtons = {}
    for i, option in ipairs(dropdown.Options) do
        local optionButton = BdevUI.Utilities.CreateInstance("TextButton", {
            Name = "Option_" .. i,
            Size = UDim2.new(1, -10, 0, 30),
            Position = UDim2.new(0, 5, 0, (i-1) * 30),
            BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
            BorderSizePixel = 0,
            BackgroundTransparency = BdevUI.Theme.ElementTransparency,
            Text = option,
            TextColor3 = BdevUI.Theme.PrimaryText,
            TextSize = 14,
            Font = Enum.Font.SourceSans,
            Parent = dropdown.ScrollFrame
        })

        local optionCorner = BdevUI.Utilities.CreateInstance("UICorner", {
            CornerRadius = UDim.new(0, 4),
            Parent = optionButton
        })

        optionButton.MouseEnter:Connect(function()
            BdevUI.Utilities.Tween(optionButton, BdevUI.Animations.Fast, {
                BackgroundColor3 = BdevUI.Theme.BorderLight,
                BackgroundTransparency = BdevUI.Theme.ElementTransparency - 0.1
            })
        end)

        optionButton.MouseLeave:Connect(function()
            BdevUI.Utilities.Tween(optionButton, BdevUI.Animations.Fast, {
                BackgroundColor3 = BdevUI.Theme.TertiaryBackground,
                BackgroundTransparency = BdevUI.Theme.ElementTransparency
            })
        end)

        optionButton.MouseButton1Click:Connect(function()
            dropdown:SelectOption(option)
        end)

        table.insert(dropdown.OptionButtons, optionButton)
    end

    -- Events
    dropdown.Button.MouseButton1Click:Connect(function()
        dropdown:Toggle()
    end)

    function dropdown:Toggle()
        dropdown.IsOpen = not dropdown.IsOpen

        if dropdown.IsOpen then
            dropdown.ListFrame.Visible = true
            BdevUI.Utilities.Tween(dropdown.ListFrame, BdevUI.Animations.Normal, {
                Size = UDim2.new(1, 0, 0, math.min(#dropdown.Options * 30 + 10, 150))
            })
            BdevUI.Utilities.Tween(dropdown.Arrow, BdevUI.Animations.Normal, {
                Rotation = 180
            })
        else
            BdevUI.Utilities.Tween(dropdown.ListFrame, BdevUI.Animations.Normal, {
                Size = UDim2.new(1, 0, 0, 0)
            }, function()
                dropdown.ListFrame.Visible = false
            end)
            BdevUI.Utilities.Tween(dropdown.Arrow, BdevUI.Animations.Normal, {
                Rotation = 0
            })
        end
    end

    function dropdown:SelectOption(option)
        dropdown.Value = option
        dropdown.Button.Text = option
        dropdown.Button.TextColor3 = BdevUI.Theme.PrimaryText
        dropdown.Callback(option)
        dropdown:Toggle()
    end

    return dropdown
end

-- Notification System
BdevUI.NotificationSystem = {
    Notifications = {},
    Container = nil
}

function BdevUI.NotificationSystem:Init()
    self.Container = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "NotificationContainer",
        Size = UDim2.new(0, 300, 1, -20),
        Position = UDim2.new(1, -320, 0, 10),
        BackgroundTransparency = 1,
        Parent = LocalPlayer:WaitForChild("PlayerGui")
    })
end

function BdevUI.NotificationSystem:Notify(config)
    config = config or {}

    local notification = {
        Title = config.Title or "Notification",
        Text = config.Text or "",
        Duration = config.Duration or 5,
        Type = config.Type or "Info" -- Info, Success, Warning, Error
    }

    -- Create Notification Frame
    notification.Frame = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "Notification",
        Size = UDim2.new(1, 0, 0, 80),
        Position = UDim2.new(0, 0, 0, (#self.Notifications + 1) * 90),
        BackgroundColor3 = BdevUI.Theme.Background,
        BorderSizePixel = 0,
        BackgroundTransparency = BdevUI.Theme.BackgroundTransparency,
        Parent = self.Container
    })

    local notifCorner = BdevUI.Utilities.CreateInstance("UICorner", {
        CornerRadius = UDim.new(0, 8),
        Parent = notification.Frame
    })

    -- Type indicator
    local typeColor = BdevUI.Theme.Accent
    if notification.Type == "Success" then typeColor = BdevUI.Theme.Success
    elseif notification.Type == "Warning" then typeColor = BdevUI.Theme.Warning
    elseif notification.Type == "Error" then typeColor = BdevUI.Theme.Error
    end

    notification.TypeBar = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "TypeBar",
        Size = UDim2.new(0, 4, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = typeColor,
        BorderSizePixel = 0,
        Parent = notification.Frame
    })

    -- Title
    notification.TitleLabel = BdevUI.Utilities.CreateInstance("TextLabel", {
        Name = "Title",
        Size = UDim2.new(1, -20, 0, 20),
        Position = UDim2.new(0, 15, 0, 5),
        BackgroundTransparency = 1,
        Text = notification.Title,
        TextColor3 = BdevUI.Theme.PrimaryText,
        TextSize = 16,
        Font = Enum.Font.SourceSansBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = notification.Frame
    })

    -- Text
    notification.TextLabel = BdevUI.Utilities.CreateInstance("TextLabel", {
        Name = "Text",
        Size = UDim2.new(1, -20, 0, 40),
        Position = UDim2.new(0, 15, 0, 30),
        BackgroundTransparency = 1,
        Text = notification.Text,
        TextColor3 = BdevUI.Theme.SecondaryText,
        TextSize = 14,
        Font = Enum.Font.SourceSans,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Parent = notification.Frame
    })

    -- Progress bar
    notification.ProgressBar = BdevUI.Utilities.CreateInstance("Frame", {
        Name = "ProgressBar",
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = typeColor,
        BorderSizePixel = 0,
        Parent = notification.Frame
    })

    -- Animate in
    notification.Frame.Position = UDim2.new(1, 20, 0, notification.Frame.Position.Y.Offset)
    BdevUI.Utilities.Tween(notification.Frame, BdevUI.Animations.Normal, {
        Position = UDim2.new(0, 0, 0, notification.Frame.Position.Y.Offset)
    })

    -- Progress animation
    BdevUI.Utilities.Tween(notification.ProgressBar, TweenInfo.new(notification.Duration, Enum.EasingStyle.Linear), {
        Size = UDim2.new(0, 0, 0, 2)
    })

    -- Auto remove
    task.delay(notification.Duration, function()
        self:RemoveNotification(notification)
    end)

    table.insert(self.Notifications, notification)
    self:UpdatePositions()

    return notification
end

function BdevUI.NotificationSystem:RemoveNotification(notification)
    for i, notif in ipairs(self.Notifications) do
        if notif == notification then
            table.remove(self.Notifications, i)
            break
        end
    end

    BdevUI.Utilities.Tween(notification.Frame, BdevUI.Animations.Normal, {
        Position = UDim2.new(1, 20, 0, notification.Frame.Position.Y.Offset)
    }, function()
        notification.Frame:Destroy()
    end)

    self:UpdatePositions()
end

function BdevUI.NotificationSystem:UpdatePositions()
    for i, notification in ipairs(self.Notifications) do
        BdevUI.Utilities.Tween(notification.Frame, BdevUI.Animations.Normal, {
            Position = UDim2.new(0, 0, 0, (i-1) * 90)
        })
    end
end

-- Initialize notification system
BdevUI.NotificationSystem:Init()

-- Main Library Functions
function BdevUI.CreateWindow(config)
    return BdevUI.Components.Window(config)
end

function BdevUI.Notify(config)
    return BdevUI.NotificationSystem:Notify(config)
end

-- Export library
return BdevUI