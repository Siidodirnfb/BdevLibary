# Bdev UI Library

A high-design Roblox UI library created specifically for executors. Features modern components with smooth animations, customizable themes, and an intuitive API.

![Bdev UI Preview](https://via.placeholder.com/800x400/151515/FFFFFF?text=Bdev+UI+Preview)

## Features

- 🎨 **Modern Design**: Black, white, and gray theme with sleek components
- ⚡ **Smooth Animations**: Fluid transitions and hover effects
- 🖱️ **Interactive Components**: Buttons, toggles, sliders, textboxes, and dropdowns
- 📱 **Responsive Layout**: Draggable windows with resize support
- 🔔 **Notification System**: Toast notifications with different types
- 🎯 **Tab System**: Organized interface with smooth tab switching
- 🔧 **Customizable**: Easy to modify themes and component properties
- 🚀 **Executor-Friendly**: Optimized for Roblox exploit executors

## Installation

### For Executors
```lua
local BdevUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/your-repo/BdevUI/main/BdevUI.lua"))()
```

### Local Development
Download `BdevUI.lua` and require it in your script.

## Quick Start

```lua
-- Load the library
local BdevUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/your-repo/BdevUI/main/BdevUI.lua"))()

-- Create a window
local Window = BdevUI.CreateWindow({
    Title = "My Script Hub",
    Size = UDim2.new(0, 600, 0, 400)
})

-- Create a tab
local MainTab = Window:AddTab("Main", "🏠")

-- Add components
local toggle = BdevUI.Components.Toggle({
    Text = "Enable Feature",
    Callback = function(enabled)
        print("Toggle:", enabled)
    end
})
toggle.Frame.Parent = MainTab.ContentFrame

-- Show notification
BdevUI.Notify({
    Title = "Script Loaded",
    Text = "Welcome to Bdev UI!",
    Type = "Success"
})
```

## API Reference

### BdevUI.CreateWindow(config)

Creates a new window with the specified configuration.

**Parameters:**
- `config` (table):
  - `Title` (string): Window title (default: "Bdev UI")
  - `Size` (UDim2): Window size (default: UDim2.new(0, 600, 0, 400))
  - `Position` (UDim2): Window position (default: centered)
  - `CanResize` (boolean): Enable window resizing (default: true)
  - `CanMinimize` (boolean): Show minimize button (default: true)
  - `CanClose` (boolean): Show close button (default: true)
  - `Draggable` (boolean): Make window draggable (default: true)

**Returns:** Window object

**Methods:**
- `AddTab(name, icon)`: Adds a new tab
- `SelectTab(tab)`: Selects a specific tab
- `ToggleMinimize()`: Toggles window minimization
- `Destroy()`: Destroys the window

### Window:AddTab(name, icon)

Adds a new tab to the window.

**Parameters:**
- `name` (string): Tab name
- `icon` (string, optional): Tab icon/emoji

**Returns:** Tab object

### BdevUI.Components.Button(config)

Creates a button component.

**Parameters:**
- `config` (table):
  - `Text` (string): Button text
  - `Callback` (function): Click callback function
  - `Size` (UDim2): Button size (default: UDim2.new(1, 0, 0, 35))
  - `Position` (UDim2): Button position
  - `Style` (string): Button style - "Primary", "Secondary", "Success", "Warning", "Error" (default: "Primary")
  - `Disabled` (boolean): Disable button (default: false)

**Returns:** Button object

### BdevUI.Components.Toggle(config)

Creates a toggle component.

**Parameters:**
- `config` (table):
  - `Text` (string): Toggle label text
  - `Default` (boolean): Default state (default: false)
  - `Callback` (function): State change callback (receives boolean value)
  - `Size` (UDim2): Component size (default: UDim2.new(1, 0, 0, 35))
  - `Position` (UDim2): Component position

**Returns:** Toggle object

**Methods:**
- `SetValue(value)`: Sets the toggle state

### BdevUI.Components.Slider(config)

Creates a slider component.

**Parameters:**
- `config` (table):
  - `Text` (string): Slider label text
  - `Min` (number): Minimum value (default: 0)
  - `Max` (number): Maximum value (default: 100)
  - `Default` (number): Default value (default: 50)
  - `Precision` (number): Decimal places (default: 0)
  - `Callback` (function): Value change callback (receives number value)
  - `Size` (UDim2): Component size (default: UDim2.new(1, 0, 0, 50))
  - `Position` (UDim2): Component position

**Returns:** Slider object

**Methods:**
- `SetValue(value)`: Sets the slider value

### BdevUI.Components.Textbox(config)

Creates a textbox component.

**Parameters:**
- `config` (table):
  - `Text` (string): Label text (optional)
  - `Placeholder` (string): Placeholder text
  - `Default` (string): Default value
  - `Callback` (function): Text change callback (receives string value and enterPressed boolean)
  - `Size` (UDim2): Component size (default: UDim2.new(1, 0, 0, 35))
  - `Position` (UDim2): Component position
  - `Numeric` (boolean): Restrict to numbers only (default: false)
  - `MaxLength` (number): Maximum character length (default: 0 = unlimited)

**Returns:** Textbox object

### BdevUI.Components.Dropdown(config)

Creates a dropdown component.

**Parameters:**
- `config` (table):
  - `Text` (string): Label text
  - `Options` (table): Array of option strings
  - `Default` (string): Default selected option
  - `Callback` (function): Selection change callback (receives selected string)
  - `Size` (UDim2): Component size (default: UDim2.new(1, 0, 0, 35))
  - `Position` (UDim2): Component position

**Returns:** Dropdown object

**Methods:**
- `SelectOption(option)`: Programmatically select an option
- `Toggle()`: Toggle dropdown open/closed state

### BdevUI.Notify(config)

Shows a toast notification.

**Parameters:**
- `config` (table):
  - `Title` (string): Notification title
  - `Text` (string): Notification message
  - `Duration` (number): Display duration in seconds (default: 5)
  - `Type` (string): Notification type - "Info", "Success", "Warning", "Error" (default: "Info")

**Returns:** Notification object

## Theme Customization

The library uses a comprehensive theme system. You can modify colors in `BdevUI.Theme`:

```lua
-- Example: Change accent color to blue
BdevUI.Theme.Accent = Color3.fromRGB(0, 100, 255)
BdevUI.Theme.AccentHover = Color3.fromRGB(0, 120, 255)
BdevUI.Theme.AccentPressed = Color3.fromRGB(0, 80, 255)
```

Available theme properties:
- `Background`, `SecondaryBackground`, `TertiaryBackground`
- `PrimaryText`, `SecondaryText`, `TertiaryText`
- `Accent`, `AccentHover`, `AccentPressed`
- `Border`, `BorderLight`, `BorderDark`
- `Success`, `Warning`, `Error`
- `BackgroundTransparency`, `ElementTransparency`, `BorderTransparency`

## Component Positioning

Components are positioned manually within tabs. Use the `Position` property with `UDim2` values:

```lua
local button = BdevUI.Components.Button({
    Text = "My Button",
    Position = UDim2.new(0, 0, 0, 100) -- X: 0 offset, Y: 100 offset
})
button.Frame.Parent = tab.ContentFrame
```

Remember to update the tab's canvas size after adding components:
```lua
window:UpdateTabCanvas()
```

## Advanced Usage

### Custom Animations

```lua
-- Custom tween for a component
BdevUI.Utilities.Tween(
    component.Frame,
    TweenInfo.new(0.5, Enum.EasingStyle.Bounce),
    {BackgroundTransparency = 0.5}
)
```

### Dynamic Component Updates

```lua
-- Update a slider value programmatically
speedSlider:SetValue(75)

-- Update toggle state
godModeToggle:SetValue(true)

-- Change button text
myButton.Button.Text = "New Text"
```

### Event Handling

```lua
-- Advanced callback with multiple parameters
local slider = BdevUI.Components.Slider({
    Text = "Advanced Slider",
    Callback = function(value)
        print("Slider value changed to:", value)
        -- Update character speed
        local player = game.Players.LocalPlayer
        if player.Character then
            player.Character.Humanoid.WalkSpeed = value
        end
        -- Show notification
        BdevUI.Notify({
            Title = "Speed Updated",
            Text = "WalkSpeed set to " .. value,
            Type = "Info"
        })
    end
})
```

## Files

- `BdevUI.lua` - Main library file
- `Example.lua` - Comprehensive example with all components
- `SimpleExample.lua` - Basic usage example
- `ComponentShowcase.lua` - Interactive component demonstration
- `README.md` - This documentation

## Examples

### Comprehensive Example
See `Example.lua` for a full demonstration of all components and features.

### Simple Example
See `SimpleExample.lua` for a basic usage example.

### Component Showcase
See `ComponentShowcase.lua` for an interactive demonstration of all components organized by category.

## Compatibility

- ✅ Synapse X
- ✅ Script-Ware
- ✅ Krnl
- ✅ Other popular executors

## License

This library is created for educational and development purposes. Use responsibly.

## Support

For issues, feature requests, or questions, please create an issue in the repository.

---

**Created by Bdev** | **Version 1.0.0**