local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local BrowserRequest = ReplicatedStorage:WaitForChild("BrowserRequest")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local history = {}
local historyIndex = 0

local function pushHistory(url)
    for i = #history, historyIndex + 1, -1 do
        table.remove(history, i)
    end

    table.insert(history, url)
    historyIndex = #history
end

local function getHistory(delta)
    local newIndex = math.clamp(historyIndex + delta, 1, #history)
    historyIndex = newIndex
    return history[historyIndex]
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BrowserGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0.8, 0, 0.7, 0)
frame.Position = UDim2.new(0.1, 0, 0.15, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local urlBox = Instance.new("TextBox")
urlBox.Size = UDim2.new(0.7, -10, 0, 32)
urlBox.Position = UDim2.new(0, 10, 0, 10)
urlBox.PlaceholderText = "Enter URL (example.com)"
urlBox.Text = ""
urlBox.TextColor3 = Color3.new(1, 1, 1)
urlBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
urlBox.BorderSizePixel = 0
urlBox.ClearTextOnFocus = false
urlBox.Parent = frame

local goButton = Instance.new("TextButton")
goButton.Size = UDim2.new(0, 60, 0, 32)
goButton.Position = UDim2.new(0.7, 10, 0, 10)
goButton.Text = "Go"
goButton.TextColor3 = Color3.new(1, 1, 1)
goButton.BackgroundColor3 = Color3.fromRGB(0, 110, 190)
goButton.BorderSizePixel = 0
goButton.Parent = frame

local backButton = Instance.new("TextButton")
backButton.Size = UDim2.new(0, 60, 0, 32)
backButton.Position = UDim2.new(0.7, 80, 0, 10)
backButton.Text = "Back"
backButton.TextColor3 = Color3.new(1, 1, 1)
backButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
backButton.BorderSizePixel = 0
backButton.Parent = frame

local forwardButton = Instance.new("TextButton")
forwardButton.Size = UDim2.new(0, 80, 0, 32)
forwardButton.Position = UDim2.new(0.7, 150, 0, 10)
forwardButton.Text = "Forward"
forwardButton.TextColor3 = Color3.new(1, 1, 1)
forwardButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
forwardButton.BorderSizePixel = 0
forwardButton.Parent = frame

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0.95, 0, 0, 24)
statusLabel.Position = UDim2.new(0, 10, 0, 50)
statusLabel.Text = "Ready"
statusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
statusLabel.BackgroundTransparency = 1
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = frame

local outputBox = Instance.new("TextBox")
outputBox.Size = UDim2.new(0.95, 0, 0.75, 0)
outputBox.Position = UDim2.new(0, 10, 0, 80)
outputBox.Text = ""
outputBox.TextColor3 = Color3.new(1, 1, 1)
outputBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
outputBox.BorderSizePixel = 0
outputBox.ClearTextOnFocus = false
outputBox.MultiLine = true
outputBox.TextXAlignment = Enum.TextXAlignment.Left
outputBox.TextYAlignment = Enum.TextYAlignment.Top
outputBox.TextWrapped = true
outputBox.Parent = frame

local function toDisplayText(payload)
    if typeof(payload) == "table" then
        if payload.html then
            return payload.html
        end

        return payload.text or ""
    end

    return tostring(payload)
end

local function requestUrl(url)
    statusLabel.Text = "Loading..."

    local success, response = pcall(function()
        return BrowserRequest:InvokeServer(url)
    end)

    if not success then
        statusLabel.Text = "Request failed."
        outputBox.Text = tostring(response)
        return
    end

    if response.success then
        statusLabel.Text = "Loaded"
        outputBox.Text = toDisplayText(response.data)
        pushHistory(url)
    else
        statusLabel.Text = "Error"
        outputBox.Text = toDisplayText(response.data)
    end
end

goButton.MouseButton1Click:Connect(function()
    if urlBox.Text == "" then
        return
    end

    requestUrl(urlBox.Text)
end)

backButton.MouseButton1Click:Connect(function()
    if #history == 0 then
        return
    end

    local url = getHistory(-1)
    urlBox.Text = url
    requestUrl(url)
end)

forwardButton.MouseButton1Click:Connect(function()
    if #history == 0 then
        return
    end

    local url = getHistory(1)
    urlBox.Text = url
    requestUrl(url)
end)
