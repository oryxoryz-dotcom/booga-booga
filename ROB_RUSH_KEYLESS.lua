local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local KEY_PAGE_URL = "https://morvix.xathosc.workers.dev/"
local VALIDATE_URL = "https://morvix.xathosc.workers.dev/validate"
local SCRIPT_URL = "https://raw.githubusercontent.com/oryxoryz-dotcom/booga-booga/refs/heads/main/robrushprotected.lua"
local SAVED_KEY_FILE = "morvix_roblox_key.txt"

local function getGuiParent()
    if type(gethui) == "function" then
        local ok, result = pcall(gethui)
        if ok and typeof(result) == "Instance" then
            return result
        end
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local guiParent = getGuiParent()
local oldGui = guiParent:FindFirstChild("MorvixKeyGate")
if oldGui then
    oldGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "MorvixKeyGate"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = guiParent

local shade = Instance.new("Frame")
shade.Name = "Shade"
shade.Size = UDim2.fromScale(1, 1)
shade.BackgroundColor3 = Color3.fromRGB(2, 6, 15)
shade.BackgroundTransparency = 1
shade.BorderSizePixel = 0
shade.Parent = gui

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.Size = UDim2.fromOffset(0, 0)
panel.BackgroundColor3 = Color3.fromRGB(8, 16, 31)
panel.BorderSizePixel = 0
panel.ClipsDescendants = true
panel.Parent = shade

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 14)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(35, 210, 255)
panelStroke.Transparency = 0.15
panelStroke.Thickness = 1.5
panelStroke.Parent = panel

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 72)
header.BackgroundColor3 = Color3.fromRGB(15, 93, 180)
header.BorderSizePixel = 0
header.Parent = panel

local headerGradient = Instance.new("UIGradient")
headerGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 72, 200)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(35, 205, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 90, 210)),
})
headerGradient.Parent = header

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(22, 11)
title.Size = UDim2.new(1, -70, 0, 30)
title.Font = Enum.Font.GothamBold
title.Text = "MORVIX ACCESS"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 23
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(23, 41)
subtitle.Size = UDim2.new(1, -70, 0, 20)
subtitle.Font = Enum.Font.Gotham
subtitle.Text = "Four-hour Roblox access key"
subtitle.TextColor3 = Color3.fromRGB(215, 245, 255)
subtitle.TextSize = 12
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

local closeButton = Instance.new("TextButton")
closeButton.AnchorPoint = Vector2.new(1, 0)
closeButton.Position = UDim2.new(1, -14, 0, 13)
closeButton.Size = UDim2.fromOffset(34, 34)
closeButton.BackgroundColor3 = Color3.fromRGB(7, 32, 65)
closeButton.BackgroundTransparency = 0.25
closeButton.BorderSizePixel = 0
closeButton.Font = Enum.Font.GothamBold
closeButton.Text = "×"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 24
closeButton.Parent = header

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

local keyLabel = Instance.new("TextLabel")
keyLabel.BackgroundTransparency = 1
keyLabel.Position = UDim2.fromOffset(24, 92)
keyLabel.Size = UDim2.new(1, -48, 0, 20)
keyLabel.Font = Enum.Font.GothamBold
keyLabel.Text = "LICENSE KEY"
keyLabel.TextColor3 = Color3.fromRGB(165, 220, 255)
keyLabel.TextSize = 12
keyLabel.TextXAlignment = Enum.TextXAlignment.Left
keyLabel.Parent = panel

local keyBox = Instance.new("TextBox")
keyBox.Position = UDim2.fromOffset(24, 116)
keyBox.Size = UDim2.new(1, -48, 0, 44)
keyBox.BackgroundColor3 = Color3.fromRGB(14, 27, 48)
keyBox.BorderSizePixel = 0
keyBox.ClearTextOnFocus = false
keyBox.Font = Enum.Font.Code
keyBox.PlaceholderColor3 = Color3.fromRGB(105, 135, 165)
keyBox.PlaceholderText = "Paste your 32-character key"
keyBox.Text = ""
keyBox.TextColor3 = Color3.fromRGB(240, 248, 255)
keyBox.TextSize = 15
keyBox.TextXAlignment = Enum.TextXAlignment.Left
keyBox.Parent = panel

local keyPadding = Instance.new("UIPadding")
keyPadding.PaddingLeft = UDim.new(0, 13)
keyPadding.PaddingRight = UDim.new(0, 13)
keyPadding.Parent = keyBox

local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0, 9)
keyCorner.Parent = keyBox

local keyStroke = Instance.new("UIStroke")
keyStroke.Color = Color3.fromRGB(35, 105, 160)
keyStroke.Transparency = 0.25
keyStroke.Parent = keyBox

local getKeyButton = Instance.new("TextButton")
getKeyButton.Position = UDim2.fromOffset(24, 178)
getKeyButton.Size = UDim2.new(0.5, -30, 0, 42)
getKeyButton.BackgroundColor3 = Color3.fromRGB(20, 48, 82)
getKeyButton.BorderSizePixel = 0
getKeyButton.Font = Enum.Font.GothamBold
getKeyButton.Text = "GET KEY"
getKeyButton.TextColor3 = Color3.fromRGB(205, 235, 255)
getKeyButton.TextSize = 13
getKeyButton.Parent = panel

local validateButton = Instance.new("TextButton")
validateButton.AnchorPoint = Vector2.new(1, 0)
validateButton.Position = UDim2.new(1, -24, 0, 178)
validateButton.Size = UDim2.new(0.5, -30, 0, 42)
validateButton.BackgroundColor3 = Color3.fromRGB(25, 165, 215)
validateButton.BorderSizePixel = 0
validateButton.Font = Enum.Font.GothamBold
validateButton.Text = "VALIDATE"
validateButton.TextColor3 = Color3.fromRGB(255, 255, 255)
validateButton.TextSize = 13
validateButton.Parent = panel

for _, button in ipairs({ getKeyButton, validateButton }) do
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 9)
    corner.Parent = button
end

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(24, 239)
status.Size = UDim2.new(1, -48, 0, 42)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.Text = "Get a key, paste it above, then press Validate."
status.TextColor3 = Color3.fromRGB(155, 190, 220)
status.TextSize = 12
status.TextWrapped = true
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextYAlignment = Enum.TextYAlignment.Top
status.Parent = panel

local userLabel = Instance.new("TextLabel")
userLabel.AnchorPoint = Vector2.new(0, 1)
userLabel.Position = UDim2.new(0, 24, 1, -12)
userLabel.Size = UDim2.new(1, -48, 0, 18)
userLabel.BackgroundTransparency = 1
userLabel.Font = Enum.Font.Gotham
userLabel.Text = "Bound to Roblox user " .. tostring(LocalPlayer.UserId)
userLabel.TextColor3 = Color3.fromRGB(85, 120, 150)
userLabel.TextSize = 10
userLabel.TextXAlignment = Enum.TextXAlignment.Left
userLabel.Parent = panel

local busy = false

local function setStatus(text, color)
    status.Text = text
    status.TextColor3 = color or Color3.fromRGB(155, 190, 220)
end

local function normalizeKey(value)
    return string.upper((tostring(value or ""):gsub("%s+", "")))
end

local function saveKey(key)
    if type(writefile) == "function" then
        pcall(writefile, SAVED_KEY_FILE, key)
    end
end

local function loadSavedKey()
    if type(isfile) == "function" and type(readfile) == "function" then
        local exists, found = pcall(isfile, SAVED_KEY_FILE)
        if exists and found then
            local readOk, saved = pcall(readfile, SAVED_KEY_FILE)
            if readOk then
                keyBox.Text = normalizeKey(saved)
            end
        end
    end
end

local function loadMainScript()
    local downloaded, source = pcall(function()
        return game:HttpGet(SCRIPT_URL, true)
    end)
    if not downloaded then
        return false, "Script download failed: " .. tostring(source)
    end

    if type(loadstring) ~= "function" then
        return false, "This environment does not provide loadstring."
    end

    local compiled, compileError = loadstring(source)
    if not compiled then
        return false, "Script compilation failed: " .. tostring(compileError)
    end

    local executed, runtimeError = pcall(compiled)
    if not executed then
        return false, "Script execution failed: " .. tostring(runtimeError)
    end
    return true
end

local function validateKey()
    if busy then
        return
    end

    local key = normalizeKey(keyBox.Text)
    keyBox.Text = key
    if #key ~= 32 or not key:match("^%x+$") then
        setStatus("Enter a valid 32-character hexadecimal key.", Color3.fromRGB(255, 120, 130))
        return
    end

    busy = true
    validateButton.Text = "CHECKING..."
    validateButton.AutoButtonColor = false
    setStatus("Contacting the Morvix key server...", Color3.fromRGB(255, 220, 125))

    local requestUrl = VALIDATE_URL
        .. "?key=" .. HttpService:UrlEncode(key)
        .. "&hwid=" .. HttpService:UrlEncode(tostring(LocalPlayer.UserId))
        .. "&client=roblox"

    local requestOk, responseText = pcall(function()
        return game:HttpGet(requestUrl, true)
    end)

    if not requestOk then
        busy = false
        validateButton.Text = "VALIDATE"
        validateButton.AutoButtonColor = true
        setStatus("Could not contact the key server: " .. tostring(responseText), Color3.fromRGB(255, 120, 130))
        return
    end

    local decodeOk, response = pcall(function()
        return HttpService:JSONDecode(responseText)
    end)

    if not decodeOk or type(response) ~= "table" then
        busy = false
        validateButton.Text = "VALIDATE"
        validateButton.AutoButtonColor = true
        setStatus("The key server returned an invalid response.", Color3.fromRGB(255, 120, 130))
        return
    end

    if response.valid ~= true then
        busy = false
        validateButton.Text = "VALIDATE"
        validateButton.AutoButtonColor = true
        setStatus(tostring(response.message or "Key rejected."), Color3.fromRGB(255, 120, 130))
        return
    end

    saveKey(key)
    local seconds = tonumber(response.remainingSeconds) or 0
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    setStatus(string.format("Key accepted — %02dh %02dm remaining. Loading...", hours, minutes), Color3.fromRGB(105, 255, 180))
    validateButton.Text = "ACCEPTED"

    task.wait(0.45)
    local loaded, loadError = loadMainScript()
    if not loaded then
        busy = false
        validateButton.Text = "VALIDATE"
        validateButton.AutoButtonColor = true
        setStatus(loadError, Color3.fromRGB(255, 120, 130))
        return
    end

    TweenService:Create(panel, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.fromOffset(0, 0),
    }):Play()
    TweenService:Create(shade, TweenInfo.new(0.2), { BackgroundTransparency = 1 }):Play()
    task.wait(0.22)
    gui:Destroy()
end

getKeyButton.MouseButton1Click:Connect(function()
    local copied = false
    if type(setclipboard) == "function" then
        copied = pcall(setclipboard, KEY_PAGE_URL)
    elseif type(toclipboard) == "function" then
        copied = pcall(toclipboard, KEY_PAGE_URL)
    end

    if copied then
        setStatus("Key link copied. Open it in your browser and complete the steps.", Color3.fromRGB(115, 220, 255))
    else
        setStatus("Open this link: " .. KEY_PAGE_URL, Color3.fromRGB(115, 220, 255))
    end
end)

validateButton.MouseButton1Click:Connect(validateKey)
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        validateKey()
    end
end)

closeButton.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local dragging = false
local dragStart
local panelStart

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        panelStart = panel.Position
    end
end)

header.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(panelStart.X.Scale, panelStart.X.Offset + delta.X, panelStart.Y.Scale, panelStart.Y.Offset + delta.Y)
    end
end)

loadSavedKey()
TweenService:Create(shade, TweenInfo.new(0.2), { BackgroundTransparency = 0.35 }):Play()
TweenService:Create(panel, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.fromOffset(430, 320),
}):Play()
