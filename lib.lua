local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local UI = {}
UI.__index = UI

local CONFIG = {
    Window = {
        Size = UDim2.new(0, 300, 0, 400),
        Position = UDim2.new(0.5, -150, 0.5, -200),
        BackgroundColor = Color3.fromRGB(30, 30, 30),
        BorderColor = Color3.fromRGB(50, 50, 50),
        BorderThickness = 1,
        CornerRadius = UDim.new(0, 8),
    },
    TitleBar = {
        Height = 30,
        BackgroundColor = Color3.fromRGB(40, 40, 40),
        TextColor = Color3.fromRGB(255, 255, 255),
        TextSize = 18,
        Font = Enum.Font.SourceSansBold,
    },
    Section = {
        Padding = 8,
        HeaderHeight = 25,
        HeaderBackgroundColor = Color3.fromRGB(50, 50, 50),
        HeaderTextColor = Color3.fromRGB(255, 255, 255),
        HeaderTextSize = 16,
        HeaderFont = Enum.Font.SourceSansSemibold,
        ItemSpacing = 6,
        ItemHeight = 26,
    },
    Button = {
        BackgroundColor = Color3.fromRGB(60, 60, 60),
        HoverColor = Color3.fromRGB(75, 75, 75),
        ClickColor = Color3.fromRGB(90, 90, 90),
        TextColor = Color3.fromRGB(255, 255, 255),
        TextSize = 16,
        Font = Enum.Font.SourceSansSemibold,
        CornerRadius = UDim.new(0, 4),
    },
    Toggle = {
        BackgroundColor = Color3.fromRGB(60, 60, 60),
        OnColor = Color3.fromRGB(0, 150, 255),
        OffColor = Color3.fromRGB(100, 100, 100),
        TextColor = Color3.fromRGB(255, 255, 255),
        TextSize = 16,
        Font = Enum.Font.SourceSansSemibold,
        CornerRadius = UDim.new(0, 4),
        IndicatorSize = 20,
    },
    Slider = {
        TrackBackgroundColor = Color3.fromRGB(60, 60, 60),
        FillColor = Color3.fromRGB(0, 150, 255),
        HandleColor = Color3.fromRGB(255, 255, 255),
        TextColor = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
        Font = Enum.Font.SourceSansSemibold,
        CornerRadius = UDim.new(0, 4),
        HandleSize = 12,
        TrackHeight = 8,
    },
    Label = {
        TextColor = Color3.fromRGB(220, 220, 220),
        TextSize = 15,
        Font = Enum.Font.SourceSansSemibold,
    },
    Textbox = {
        BackgroundColor = Color3.fromRGB(60, 60, 60),
        BorderColor = Color3.fromRGB(80, 80, 80),
        BorderThickness = 1,
        TextColor = Color3.fromRGB(255, 255, 255),
        PlaceholderColor = Color3.fromRGB(150, 150, 150),
        TextSize = 16,
        Font = Enum.Font.SourceSansSemibold,
        CornerRadius = UDim.new(0, 4),
    },
    Tabs = {
        BarBackgroundColor = Color3.fromRGB(45, 45, 45),
        ButtonBackgroundColor = Color3.fromRGB(60, 60, 60),
        ButtonHoverColor = Color3.fromRGB(75, 75, 75),
        ButtonActiveColor = Color3.fromRGB(0, 150, 255),
        ButtonTextColor = Color3.fromRGB(255, 255, 255),
        ButtonTextSize = 16,
        ButtonFont = Enum.Font.SourceSansSemibold,
        ButtonHeight = 30,
    },
    Dropdown = {
        HeaderBackgroundColor = Color3.fromRGB(60, 60, 60),
        HeaderHoverColor = Color3.fromRGB(75, 75, 75),
        HeaderTextColor = Color3.fromRGB(255, 255, 255),
        HeaderTextSize = 16,
        HeaderFont = Enum.Font.SourceSansSemibold,
        OptionBackgroundColor = Color3.fromRGB(50, 50, 50),
        OptionHoverColor = Color3.fromRGB(70, 70, 70),
        OptionTextColor = Color3.fromRGB(255, 255, 255),
        OptionTextSize = 16,
        OptionFont = Enum.Font.SourceSansSemibold,
        CornerRadius = UDim.new(0, 4),
    },
}

local currentLocalPlayer = Players.LocalPlayer
local PlayerGui = currentLocalPlayer:WaitForChild("PlayerGui")

local function create(className)
    return Instance.new(className)
end

function UI.new(title)
    local self = setmetatable({}, UI)

    self.screenGui = create("ScreenGui")
    self.screenGui.Name = "MacbotUI"
    self.screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    self.window = create("Frame")
    self.window.Name = "Window"
    self.window.Size = CONFIG.Window.Size
    self.window.Position = CONFIG.Window.Position
    self.window.BackgroundColor3 = CONFIG.Window.BackgroundColor
    self.window.BorderColor3 = CONFIG.Window.BorderColor
    self.window.BorderSizePixel = CONFIG.Window.BorderThickness
    self.window.Draggable = true
    self.window.ClipsDescendants = true
    self.window.Parent = self.screenGui

    local windowCorner = create("UICorner")
    windowCorner.CornerRadius = CONFIG.Window.CornerRadius
    windowCorner.Parent = self.window

    self.titleBar = create("Frame")
    self.titleBar.Name = "TitleBar"
    self.titleBar.Size = UDim2.new(1, 0, 0, CONFIG.TitleBar.Height)
    self.titleBar.BackgroundColor3 = CONFIG.TitleBar.BackgroundColor
    self.titleBar.Parent = self.window

    local titleLabel = create("TextLabel")
    titleLabel.Name = "TitleLabel"
    titleLabel.Size = UDim2.new(1, 0, 1, 0)
    titleLabel.BackgroundColor3 = CONFIG.TitleBar.BackgroundColor
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextColor3 = CONFIG.TitleBar.TextColor
    titleLabel.TextSize = CONFIG.TitleBar.TextSize
    titleLabel.Font = CONFIG.TitleBar.Font
    titleLabel.Text = title
    titleLabel.Parent = self.titleBar

    self.contentFrame = create("Frame")
    self.contentFrame.Name = "Content"
    self.contentFrame.Size = UDim2.new(1, 0, 1, -CONFIG.TitleBar.Height)
    self.contentFrame.Position = UDim2.new(0, 0, 0, CONFIG.TitleBar.Height)
    self.contentFrame.BackgroundColor3 = CONFIG.Window.BackgroundColor
    self.contentFrame.BackgroundTransparency = 1
    self.contentFrame.ClipsDescendants = true
    self.contentFrame.Parent = self.window

    self.layout = create("UIListLayout")
    self.layout.Name = "MainLayout"
    self.layout.FillDirection = Enum.FillDirection.Vertical
    self.layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    self.layout.VerticalAlignment = Enum.VerticalAlignment.Top
    self.layout.Padding = UDim.new(0, CONFIG.Section.Padding)
    self.layout.Parent = self.contentFrame

    self.screenGui.Parent = PlayerGui

    return self
end

function UI:AddSection(name)
    local sectionFrame = create("Frame")
    sectionFrame.Name = name:gsub("%s+", "") .. "Section"
    sectionFrame.Size = UDim2.new(1, -CONFIG.Section.Padding * 2, 0, 0)
    sectionFrame.AutomaticSize = Enum.AutomaticSize.Y
    sectionFrame.BackgroundColor3 = CONFIG.Window.BackgroundColor
    sectionFrame.BackgroundTransparency = 1
    sectionFrame.Parent = self.contentFrame

    local sectionHeader = create("Frame")
    sectionHeader.Name = "Header"
    sectionHeader.Size = UDim2.new(1, 0, 0, CONFIG.Section.HeaderHeight)
    sectionHeader.BackgroundColor3 = CONFIG.Section.HeaderBackgroundColor
    sectionHeader.Parent = sectionFrame

    local headerLabel = create("TextLabel")
    headerLabel.Name = "HeaderText"
    headerLabel.Size = UDim2.new(1, 0, 1, 0)
    headerLabel.BackgroundColor3 = CONFIG.Section.HeaderBackgroundColor
    headerLabel.BackgroundTransparency = 1
    headerLabel.TextColor3 = CONFIG.Section.HeaderTextColor
    headerLabel.TextSize = CONFIG.Section.HeaderTextSize
    headerLabel.Font = CONFIG.Section.HeaderFont
    headerLabel.Text = name
    headerLabel.Parent = sectionHeader

    local sectionContent = create("Frame")
    sectionContent.Name = "Content"
    sectionContent.Size = UDim2.new(1, 0, 0, 0)
    sectionContent.AutomaticSize = Enum.AutomaticSize.Y
    sectionContent.Position = UDim2.new(0, 0, 0, CONFIG.Section.HeaderHeight)
    sectionContent.BackgroundColor3 = CONFIG.Window.BackgroundColor
    sectionContent.BackgroundTransparency = 1
    sectionContent.Parent = sectionFrame

    local sectionLayout = create("UIListLayout")
    sectionLayout.Name = "SectionLayout"
    sectionLayout.FillDirection = Enum.FillDirection.Vertical
    sectionLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    sectionLayout.Padding = UDim.new(0, CONFIG.Section.ItemSpacing)
    sectionLayout.Parent = sectionContent

    local sectionPadding = create("UIPadding")
    sectionPadding.PaddingTop = UDim.new(0, CONFIG.Section.Padding)
    sectionPadding.PaddingBottom = UDim.new(0, CONFIG.Section.Padding)
    sectionPadding.Parent = sectionContent

    local newSection = {
        _frame = sectionFrame,
        _content = sectionContent,
    }
    setmetatable(newSection, {__index = UI})
    return newSection
end

function UI:AddButton(text, callback)
    local buttonFrame = create("TextButton")
    buttonFrame.Name = text:gsub("%s+", "") .. "Button"
    buttonFrame.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight)
    buttonFrame.BackgroundColor3 = CONFIG.Button.BackgroundColor
    buttonFrame.TextColor3 = CONFIG.Button.TextColor
    buttonFrame.TextSize = CONFIG.Button.TextSize
    buttonFrame.Font = CONFIG.Button.Font
    buttonFrame.Text = text
    buttonFrame.Parent = self._content or self.contentFrame

    local buttonCorner = create("UICorner")
    buttonCorner.CornerRadius = CONFIG.Button.CornerRadius
    buttonCorner.Parent = buttonFrame

    buttonFrame.MouseButton1Click:Connect(function()
        if callback then
            callback()
        end
    end)

    buttonFrame.MouseEnter:Connect(function()
        buttonFrame.BackgroundColor3 = CONFIG.Button.HoverColor
    end)
    buttonFrame.MouseLeave:Connect(function()
        buttonFrame.BackgroundColor3 = CONFIG.Button.BackgroundColor
    end)
    buttonFrame.MouseButton1Down:Connect(function()
        buttonFrame.BackgroundColor3 = CONFIG.Button.ClickColor
    end)
    buttonFrame.MouseButton1Up:Connect(function()
        if buttonFrame.MouseIsOver then
            buttonFrame.BackgroundColor3 = CONFIG.Button.HoverColor
        else
            buttonFrame.BackgroundColor3 = CONFIG.Button.BackgroundColor
        end
    end)

    return buttonFrame
end

function UI:AddToggle(text, defaultValue, callback)
    local toggleFrame = create("Frame")
    toggleFrame.Name = text:gsub("%s+", "") .. "Toggle"
    toggleFrame.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight)
    toggleFrame.BackgroundColor3 = CONFIG.Window.BackgroundColor
    toggleFrame.BackgroundTransparency = 1
    toggleFrame.Parent = self._content or self.contentFrame

    local toggleLayout = create("UIListLayout")
    toggleLayout.FillDirection = Enum.FillDirection.Horizontal
    toggleLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    toggleLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    toggleLayout.Parent = toggleFrame

    local toggleLabel = create("TextLabel")
    toggleLabel.Name = "Label"
    toggleLabel.Size = UDim2.new(1, -CONFIG.Toggle.IndicatorSize - 5, 1, 0)
    toggleLabel.BackgroundColor3 = CONFIG.Window.BackgroundColor
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.TextColor3 = CONFIG.Toggle.TextColor
    toggleLabel.TextSize = CONFIG.Toggle.TextSize
    toggleLabel.Font = CONFIG.Toggle.Font
    toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    toggleLabel.Text = text
    toggleLabel.Parent = toggleFrame

    local indicatorButton = create("TextButton")
    indicatorButton.Name = "Indicator"
    indicatorButton.Size = UDim2.new(0, CONFIG.Toggle.IndicatorSize, 0, CONFIG.Toggle.IndicatorSize)
    indicatorButton.BackgroundColor3 = defaultValue and CONFIG.Toggle.OnColor or CONFIG.Toggle.OffColor
    indicatorButton.Text = ""
    indicatorButton.Parent = toggleFrame

    local indicatorCorner = create("UICorner")
    indicatorCorner.CornerRadius = CONFIG.Toggle.CornerRadius
    indicatorCorner.Parent = indicatorButton

    local toggled = defaultValue

    indicatorButton.MouseButton1Click:Connect(function()
        toggled = not toggled
        indicatorButton.BackgroundColor3 = toggled and CONFIG.Toggle.OnColor or CONFIG.Toggle.OffColor
        if callback then
            callback(toggled)
        end
    end)

    return toggleFrame, function(newValue)
        toggled = newValue
        indicatorButton.BackgroundColor3 = toggled and CONFIG.Toggle.OnColor or CONFIG.Toggle.OffColor
    end, function()
        return toggled
    end
end

function UI:AddSlider(text, minValue, maxValue, defaultValue, callback)
    local sliderFrame = create("Frame")
    sliderFrame.Name = text:gsub("%s+", "") .. "Slider"
    sliderFrame.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight + 10)
    sliderFrame.AutomaticSize = Enum.AutomaticSize.None
    sliderFrame.BackgroundColor3 = CONFIG.Window.BackgroundColor
    sliderFrame.BackgroundTransparency = 1
    sliderFrame.Parent = self._content or self.contentFrame

    local sliderLayout = create("UIListLayout")
    sliderLayout.FillDirection = Enum.FillDirection.Vertical
    sliderLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    sliderLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    sliderLayout.Parent = sliderFrame

    local topFrame = create("Frame")
    topFrame.Size = UDim2.new(1, 0, 0, 16)
    topFrame.BackgroundTransparency = 1
    topFrame.Parent = sliderFrame

    local labelText = create("TextLabel")
    labelText.Name = "Label"
    labelText.Size = UDim2.new(0.7, 0, 1, 0)
    labelText.Position = UDim2.new(0, 0, 0, 0)
    labelText.BackgroundColor3 = CONFIG.Window.BackgroundColor
    labelText.BackgroundTransparency = 1
    labelText.TextColor3 = CONFIG.Slider.TextColor
    labelText.TextSize = CONFIG.Slider.TextSize
    labelText.Font = CONFIG.Slider.Font
    labelText.TextXAlignment = Enum.TextXAlignment.Left
    labelText.Text = text
    labelText.Parent = topFrame

    local valueLabel = create("TextLabel")
    valueLabel.Name = "Value"
    valueLabel.Size = UDim2.new(0.3, 0, 1, 0)
    valueLabel.Position = UDim2.new(0.7, 0, 0, 0)
    valueLabel.BackgroundColor3 = CONFIG.Window.BackgroundColor
    valueLabel.BackgroundTransparency = 1
    valueLabel.TextColor3 = CONFIG.Slider.TextColor
    valueLabel.TextSize = CONFIG.Slider.TextSize
    valueLabel.Font = CONFIG.Slider.Font
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Text = tostring(defaultValue)
    valueLabel.Parent = topFrame

    local trackFrame = create("Frame")
    trackFrame.Name = "Track"
    trackFrame.Size = UDim2.new(1, 0, 0, CONFIG.Slider.TrackHeight)
    trackFrame.BackgroundColor3 = CONFIG.Slider.TrackBackgroundColor
    trackFrame.Parent = sliderFrame

    local trackCorner = create("UICorner")
    trackCorner.CornerRadius = CONFIG.Slider.CornerRadius
    trackCorner.Parent = trackFrame

    local fillFrame = create("Frame")
    fillFrame.Name = "Fill"
    fillFrame.Size = UDim2.new(0, 0, 1, 0)
    fillFrame.BackgroundColor3 = CONFIG.Slider.FillColor
    fillFrame.Parent = trackFrame

    local fillCorner = create("UICorner")
    fillCorner.CornerRadius = CONFIG.Slider.CornerRadius
    fillCorner.Parent = fillFrame

    local handleFrame = create("Frame")
    handleFrame.Name = "Handle"
    handleFrame.Size = UDim2.new(0, CONFIG.Slider.HandleSize, 0, CONFIG.Slider.HandleSize)
    handleFrame.BackgroundColor3 = CONFIG.Slider.HandleColor
    handleFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    handleFrame.Parent = trackFrame

    local handleCorner = create("UICorner")
    handleCorner.CornerRadius = UDim.new(1, 0)
    handleCorner.Parent = handleFrame

    local value = defaultValue
    local isDragging = false

    local function updateSlider(input)
        local mousePos = input.Position.X - trackFrame.AbsolutePosition.X
        local normalizedPos = math.clamp(mousePos / trackFrame.AbsoluteSize.X, 0, 1)
        value = minValue + normalizedPos * (maxValue - minValue)
        value = math.floor(value + 0.5)

        fillFrame.Size = UDim2.new(normalizedPos, 0, 1, 0)
        handleFrame.Position = UDim2.new(normalizedPos, 0, 0.5, 0)
        valueLabel.Text = tostring(value)

        if callback then
            callback(value)
        end
    end

    trackFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = true
            updateSlider(input)
        end
    end)

    trackFrame.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            updateSlider(input)
        end
    end)

    local function setValue(newValue)
        value = math.clamp(newValue, minValue, maxValue)
        local normalizedPos = (value - minValue) / (maxValue - minValue)
        fillFrame.Size = UDim2.new(normalizedPos, 0, 1, 0)
        handleFrame.Position = UDim2.new(normalizedPos, 0, 0.5, 0)
        valueLabel.Text = tostring(value)
    end

    setValue(defaultValue)

    return sliderFrame, setValue, function() return value end
end

function UI:AddLabel(text)
    local label = create("TextLabel")
    label.Name = text:gsub("%s+", "") .. "Label"
    label.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight)
    label.BackgroundColor3 = CONFIG.Window.BackgroundColor
    label.BackgroundTransparency = 1
    label.TextColor3 = CONFIG.Label.TextColor
    label.TextSize = CONFIG.Label.TextSize
    label.Font = CONFIG.Label.Font
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Text = text
    label.Parent = self._content or self.contentFrame
    return label
end

function UI:AddTextbox(placeholder, defaultValue, callback)
    local textbox = create("TextBox")
    textbox.Name = placeholder:gsub("%s+", "") .. "Textbox"
    textbox.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight)
    textbox.BackgroundColor3 = CONFIG.Textbox.BackgroundColor
    textbox.BorderColor3 = CONFIG.Textbox.BorderColor
    textbox.BorderSizePixel = CONFIG.Textbox.BorderThickness
    textbox.TextColor3 = CONFIG.Textbox.TextColor
    textbox.PlaceholderColor3 = CONFIG.Textbox.PlaceholderColor
    textbox.TextSize = CONFIG.Textbox.TextSize
    textbox.Font = CONFIG.Textbox.Font
    textbox.Text = defaultValue or ""
    textbox.PlaceholderText = placeholder
    textbox.ClearTextOnFocus = false
    textbox.Parent = self._content or self.contentFrame

    local textboxCorner = create("UICorner")
    textboxCorner.CornerRadius = CONFIG.Textbox.CornerRadius
    textboxCorner.Parent = textbox

    textbox.FocusLost:Connect(function(enterPressed)
        if callback then
            callback(textbox.Text, enterPressed)
        end
    end)
    return textbox
end

function UI:AddTabs(tabNames)
    local tabsContainer = create("Frame")
    tabsContainer.Name = "TabsContainer"
    tabsContainer.Size = UDim2.new(1, 0, 1, 0)
    tabsContainer.BackgroundColor3 = CONFIG.Window.BackgroundColor
    tabsContainer.BackgroundTransparency = 1
    tabsContainer.Parent = self.contentFrame

    local tabButtonsFrame = create("Frame")
    tabButtonsFrame.Name = "TabButtons"
    tabButtonsFrame.Size = UDim2.new(1, 0, 0, CONFIG.Tabs.ButtonHeight)
    tabButtonsFrame.BackgroundColor3 = CONFIG.Tabs.BarBackgroundColor
    tabButtonsFrame.Parent = tabsContainer

    local tabButtonsLayout = create("UIListLayout")
    tabButtonsLayout.FillDirection = Enum.FillDirection.Horizontal
    tabButtonsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    tabButtonsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    tabButtonsLayout.Padding = UDim.new(0, 1)
    tabButtonsLayout.Parent = tabButtonsFrame

    local tabContentFrame = create("Frame")
    tabContentFrame.Name = "TabContent"
    tabContentFrame.Size = UDim2.new(1, 0, 1, -CONFIG.Tabs.ButtonHeight)
    tabContentFrame.Position = UDim2.new(0, 0, 0, CONFIG.Tabs.ButtonHeight)
    tabContentFrame.BackgroundColor3 = CONFIG.Window.BackgroundColor
    tabContentFrame.BackgroundTransparency = 1
    tabContentFrame.ClipsDescendants = true
    tabContentFrame.Parent = tabsContainer

    local tabs = {}
    local currentActiveTab = nil
    local tabButtons = {}

    local function activateTab(tabName)
        if currentActiveTab then
            tabs[currentActiveTab]._frame.Visible = false
            tabButtons[currentActiveTab].BackgroundColor3 = CONFIG.Tabs.ButtonBackgroundColor
        end
        local tab = tabs[tabName]
        if tab then
            tab._frame.Visible = true
            tabButtons[tabName].BackgroundColor3 = CONFIG.Tabs.ButtonActiveColor
            currentActiveTab = tabName
        end
    end

    for _, tabName in ipair(tabNames) do
        local tabButton = create("TextButton")
        tabButton.Name = tabName:gsub("%s+", "") .. "TabButton"
        tabButton.Size = UDim2.new(1 / #tabNames, -1, 1, 0)
        tabButton.BackgroundColor3 = CONFIG.Tabs.ButtonBackgroundColor
        tabButton.TextColor3 = CONFIG.Tabs.ButtonTextColor
        tabButton.TextSize = CONFIG.Tabs.ButtonTextSize
        tabButton.Font = CONFIG.Tabs.ButtonFont
        tabButton.Text = tabName
        tabButton.Parent = tabButtonsFrame
        tabButtons[tabName] = tabButton

        local tabFrame = create("Frame")
        tabFrame.Name = tabName:gsub("%s+", "") .. "Tab"
        tabFrame.Size = UDim2.new(1, -CONFIG.Section.Padding * 2, 1, -CONFIG.Section.Padding * 2)
        tabFrame.Position = UDim2.new(0, CONFIG.Section.Padding, 0, CONFIG.Section.Padding)
        tabFrame.BackgroundColor3 = CONFIG.Window.BackgroundColor
        tabFrame.BackgroundTransparency = 1
        tabFrame.Visible = false
        tabFrame.Parent = tabContentFrame

        local tabLayout = create("UIListLayout")
        tabLayout.FillDirection = Enum.FillDirection.Vertical
        tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        tabLayout.Padding = UDim.new(0, CONFIG.Section.ItemSpacing)
        tabLayout.Parent = tabFrame

        local newTab = {
            _frame = tabFrame,
            _content = tabFrame,
        }
        setmetatable(newTab, {__index = UI})
        tabs[tabName] = newTab

        tabButton.MouseButton1Click:Connect(function()
            activateTab(tabName)
        end)
        tabButton.MouseEnter:Connect(function()
            if currentActiveTab ~= tabName then
                tabButton.BackgroundColor3 = CONFIG.Tabs.ButtonHoverColor
            end
        end)
        tabButton.MouseLeave:Connect(function()
            if currentActiveTab ~= tabName then
                tabButton.BackgroundColor3 = CONFIG.Tabs.ButtonBackgroundColor
            end
        end)
    end

    if #tabNames > 0 then
        activateTab(tabNames[1])
    end

    return tabsContainer, tabs
end

function UI:AddDropdown(text, options, defaultValue, callback)
    local dropdownFrame = create("Frame")
    dropdownFrame.Name = text:gsub("%s+", "") .. "Dropdown"
    dropdownFrame.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight)
    dropdownFrame.AutomaticSize = Enum.AutomaticSize.Y
    dropdownFrame.BackgroundColor3 = CONFIG.Window.BackgroundColor
    dropdownFrame.BackgroundTransparency = 1
    dropdownFrame.Parent = self._content or self.contentFrame

    local dropdownHeader = create("TextButton")
    dropdownHeader.Name = "Header"
    dropdownHeader.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight)
    dropdownHeader.BackgroundColor3 = CONFIG.Dropdown.HeaderBackgroundColor
    dropdownHeader.TextColor3 = CONFIG.Dropdown.HeaderTextColor
    dropdownHeader.TextSize = CONFIG.Dropdown.HeaderTextSize
    dropdownHeader.Font = CONFIG.Dropdown.HeaderFont
    dropdownHeader.TextXAlignment = Enum.TextXAlignment.Left
    dropdownHeader.Text = text .. ": " .. (defaultValue or options[1] or "")
    dropdownHeader.Parent = dropdownFrame

    local headerCorner = create("UICorner")
    headerCorner.CornerRadius = CONFIG.Dropdown.CornerRadius
    headerCorner.Parent = dropdownHeader

    local optionsFrame = create("Frame")
    optionsFrame.Name = "Options"
    optionsFrame.Size = UDim2.new(1, 0, 0, 0)
    optionsFrame.AutomaticSize = Enum.AutomaticSize.Y
    optionsFrame.Position = UDim2.new(0, 0, 0, CONFIG.Section.ItemHeight + 1)
    optionsFrame.BackgroundColor3 = CONFIG.Dropdown.OptionBackgroundColor
    optionsFrame.Visible = false
    optionsFrame.ClipsDescendants = true
    optionsFrame.Parent = dropdownFrame

    local optionsLayout = create("UIListLayout")
    optionsLayout.FillDirection = Enum.FillDirection.Vertical
    optionsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    optionsLayout.Padding = UDim.new(0, 1)
    optionsLayout.Parent = optionsFrame

    local selectedValue = defaultValue or options[1]

    local function updateHeaderText()
        dropdownHeader.Text = text .. ": " .. selectedValue
    end

    for _, optionText in ipair(options) do
        local optionButton = create("TextButton")
        optionButton.Name = optionText:gsub("%s+", "") .. "Option"
        optionButton.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight)
        optionButton.BackgroundColor3 = CONFIG.Dropdown.OptionBackgroundColor
        optionButton.TextColor3 = CONFIG.Dropdown.OptionTextColor
        optionButton.TextSize = CONFIG.Dropdown.OptionTextSize
        optionButton.Font = CONFIG.Dropdown.OptionFont
        optionButton.TextXAlignment = Enum.TextXAlignment.Left
        optionButton.Text = optionText
        optionButton.Parent = optionsFrame

        optionButton.MouseButton1Click:Connect(function()
            selectedValue = optionText
            updateHeaderText()
            optionsFrame.Visible = false
            if callback then
                callback(selectedValue)
            end
        end)
        optionButton.MouseEnter:Connect(function()
            optionButton.BackgroundColor3 = CONFIG.Dropdown.OptionHoverColor
        end)
        optionButton.MouseLeave:Connect(function()
            optionButton.BackgroundColor3 = CONFIG.Dropdown.OptionBackgroundColor
        end)
    end

    dropdownHeader.MouseButton1Click:Connect(function()
        optionsFrame.Visible = not optionsFrame.Visible
        if optionsFrame.Visible then
            dropdownFrame.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight + optionsFrame.AbsoluteSize.Y + 1)
        else
            dropdownFrame.Size = UDim2.new(1, 0, 0, CONFIG.Section.ItemHeight)
        end
    end)

    dropdownHeader.MouseEnter:Connect(function()
        dropdownHeader.BackgroundColor3 = CONFIG.Dropdown.HeaderHoverColor
    end)
    dropdownHeader.MouseLeave:Connect(function()
        dropdownHeader.BackgroundColor3 = CONFIG.Dropdown.HeaderBackgroundColor
    end)

    updateHeaderText()

    return dropdownFrame, function(newValue)
        if table.find(options, newValue) then
            selectedValue = newValue
            updateHeaderText()
        end
    end, function()
        return selectedValue
    end
end

return UI
