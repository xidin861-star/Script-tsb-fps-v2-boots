--// UI FPS V2 (ANIMATION + THEME + NO RESET)

local SCRIPT_URL = "https://raw.githubusercontent.com/xidin861-star/Script-tsb-fps-v2-/refs/heads/main/Script.lua"

local player = game.Players.LocalPlayer

-- 🧠 ป้องกันซ้ำ
if game.CoreGui:FindFirstChild("FPS_UI_V2") then
    game.CoreGui:FindFirstChild("FPS_UI_V2"):Destroy()
end

-- 🔊 sound
local function click()
    local s = Instance.new("Sound")
    s.SoundId = "rbxassetid://12221967"
    s.Volume = 2
    s.Parent = game.CoreGui
    s:Play()
    game.Debris:AddItem(s,1)
end

-- 🎨 THEMES
local themes = {
    Dark = Color3.fromRGB(20,20,20),
    Red = Color3.fromRGB(120,0,0),
    Purple = Color3.fromRGB(60,0,120)
}
local currentTheme = "Dark"

-- 🎬 GUI
local gui = Instance.new("ScreenGui")
gui.Name = "FPS_UI_V2"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

-- 🔘 circle
local circle = Instance.new("TextButton", gui)
circle.Size = UDim2.new(0,60,0,60)
circle.Position = UDim2.new(0,20,0.5,0)
circle.Text = "FPS"
circle.BackgroundColor3 = Color3.fromRGB(0,170,255)
circle.TextColor3 = Color3.new(1,1,1)
circle.Draggable = true

-- 📱 main
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,260,0,170)
main.Position = UDim2.new(0.5,-130,0.5,-85)
main.BackgroundColor3 = themes[currentTheme]
main.Visible = false
main.Active = true
main.Draggable = true

-- 🌀 animation
local TweenService = game:GetService("TweenService")

local function showUI()
    main.Visible = true
    main.Size = UDim2.new(0,0,0,0)
    TweenService:Create(main, TweenInfo.new(0.3), {
        Size = UDim2.new(0,260,0,170)
    }):Play()
end

local function hideUI()
    local tween = TweenService:Create(main, TweenInfo.new(0.25), {
        Size = UDim2.new(0,0,0,0)
    })
    tween:Play()
    tween.Completed:Wait()
    main.Visible = false
end

-- ❌ close
local close = Instance.new("TextButton", main)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-30,0,0)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(255,50,50)

-- 📊 FPS
local fpsLabel = Instance.new("TextLabel", main)
fpsLabel.Size = UDim2.new(1,0,0,30)
fpsLabel.Position = UDim2.new(0,0,0.3,0)
fpsLabel.TextColor3 = Color3.fromRGB(0,255,0)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = "FPS: ..."

-- 🎨 theme btn
local themeBtn = Instance.new("TextButton", main)
themeBtn.Size = UDim2.new(1,-20,0,30)
themeBtn.Position = UDim2.new(0,10,0.55,0)
themeBtn.Text = "Theme: Dark"

-- 🚀 run script btn
local runBtn = Instance.new("TextButton", main)
runBtn.Size = UDim2.new(1,-20,0,40)
runBtn.Position = UDim2.new(0,10,0.75,0)
runBtn.Text = "RUN"
runBtn.BackgroundColor3 = Color3.fromRGB(0,170,255)

-- 🔘 toggle
circle.MouseButton1Click:Connect(function()
    click()
    circle.Visible = false
    showUI()
end)

close.MouseButton1Click:Connect(function()
    click()
    hideUI()
    circle.Visible = true
end)

-- 📊 FPS update
local rs = game:GetService("RunService")
rs.RenderStepped:Connect(function(dt)
    fpsLabel.Text = "FPS: "..math.floor(1/dt)
end)

-- 🎨 change theme
themeBtn.MouseButton1Click:Connect(function()
    click()
    if currentTheme == "Dark" then
        currentTheme = "Red"
    elseif currentTheme == "Red" then
        currentTheme = "Purple"
    else
        currentTheme = "Dark"
    end
    
    main.BackgroundColor3 = themes[currentTheme]
    themeBtn.Text = "Theme: "..currentTheme
end)

-- 🚀 load script มึง
runBtn.MouseButton1Click:Connect(function()
    click()
    runBtn.Text = "Loading..."
    
    pcall(function()
        loadstring(game:HttpGet(SCRIPT_URL))()
    end)
    
    runBtn.Text = "Success!"
    runBtn.BackgroundColor3 = Color3.fromRGB(0,255,0)
end)
