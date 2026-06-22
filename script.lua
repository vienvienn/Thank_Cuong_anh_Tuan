--// ORIGINAL MENU + FULL ESP + BYPASS SPEED FOR SOLARA

-- Sửa lỗi giật/lỗi khi tăng WalkSpeed bằng cơ chế đẩy Vector vật lý



local Players = game:GetService("Players")

local UIS = game:GetService("UserInputService")

local RS = game:GetService("RunService")

local TS = game:GetService("TweenService")

local LP = Players.LocalPlayer

local Camera = workspace.CurrentCamera



-- Ảnh nền (Đặt trong hàm an toàn để tránh crash Solara)

local Asset = "rbxthumb://type=Asset&id=11778372953&w=420&h=420"



local CFG = {

Run = true,

Spd = 16,

Jmp = 50, -- Điều khiển nhảy cao vật lý

Fly = false,

FlySpd = 50,

ESP = false,

ItemESP = false,

UnlockZoom = false

}



local ItemKeywords = {

"Card", "Key", "Gun", "Fruit", "Wood", "Gold", "Coin", "Knife", "Chest",

"Diamond", "Gem", "Box", "Gift", "Trash", "Bone", "Scroll", "Sword"

}



-- Tách phân vùng chứa GUI

local G = Instance.new("ScreenGui")

G.Name = "PowerFullSolaraFix"

G.ResetOnSpawn = false

G.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

G.Parent = LP:WaitForChild("PlayerGui") -- Đưa thẳng vào màn hình người chơi



-- KHUNG MENU CHÍNH CỦA BẠN (Màu tối)

local M = Instance.new("Frame")

M.Parent = G

M.Size = UDim2.new(0, 550, 0, 380)

M.Position = UDim2.new(0.5, -275, 0.5, -190)

M.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

M.ClipsDescendants = true

M.Active = true

M.Draggable = true -- Sử dụng hàm kéo thả gốc của Roblox để chống crash

Instance.new("UICorner", M)



-- XỬ LÝ AN TOÀN ẢNH NỀN: Tải chạy ngầm, lỗi ảnh vẫn hiện Menu

task.spawn(function()

pcall(function()

local BGImage = Instance.new("ImageLabel")

BGImage.Parent = M

BGImage.Size = UDim2.new(1, 0, 1, 0)

BGImage.Image = Asset

BGImage.ImageTransparency = 0.6

BGImage.BackgroundTransparency = 1

BGImage.ZIndex = 1

Instance.new("UICorner", BGImage)

end)

end)



-- NÚT ĐÓNG X (Giữ nguyên)

local CloseBtn = Instance.new("TextButton")

CloseBtn.Parent = M

CloseBtn.Size = UDim2.new(0, 30, 0, 30)

CloseBtn.Position = UDim2.new(1, -35, 0, 5)

CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)

CloseBtn.Text = "X"

CloseBtn.TextColor3 = Color3.new(1, 1, 1)

CloseBtn.Font = Enum.Font.SourceSansBold

CloseBtn.TextSize = 18

CloseBtn.ZIndex = 5

Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)



-- THANH SIDEBAR BÊN TRÁI (Giữ nguyên)

local Side = Instance.new("Frame")

Side.Parent = M

Side.Size = UDim2.new(0, 130, 1, 0)

Side.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

Side.BackgroundTransparency = 0.5

Side.ZIndex = 2



-- LOGO TRÊN SIDEBAR (Tải an toàn ngầm)

task.spawn(function()

pcall(function()

local Logo = Instance.new("ImageLabel")

Logo.Parent = Side

Logo.Size = UDim2.new(0, 70, 0, 70)

Logo.Position = UDim2.new(0.5, -35, 0, 10)

Logo.Image = Asset

Logo.BackgroundTransparency = 1

Logo.ZIndex = 3

Instance.new("UICorner", Logo).CornerRadius = UDim.new(1, 0)

end)

end)



local Cont = Instance.new("Frame")

Cont.Parent = M

Cont.Size = UDim2.new(1, -140, 1, -10)

Cont.Position = UDim2.new(0, 135, 0, 5)

Cont.BackgroundTransparency = 1

Cont.ZIndex = 2



-- NÚT TRÒN THU NHỎ/MỞ MENU TRÊN MÀN HÌNH (Tải an toàn ngầm)

local PBtn = Instance.new("ImageButton")

PBtn.Parent = G

PBtn.Size = UDim2.new(0, 55, 0, 55)

PBtn.Position = UDim2.new(0, 20, 0.5, -25)

PBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)

PBtn.Active = true

PBtn.Draggable = true

Instance.new("UICorner", PBtn).CornerRadius = UDim.new(1, 0)



task.spawn(function()

pcall(function() PBtn.Image = Asset end)

end)



local isMenuOpen = true

PBtn.MouseButton1Click:Connect(function()

isMenuOpen = not isMenuOpen

local targetSize = isMenuOpen and UDim2.new(0, 550, 0, 380) or UDim2.new(0, 550, 0, 0)

TS:Create(M, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = targetSize}):Play()

end)



CloseBtn.MouseButton1Click:Connect(function()

CFG.Run = false

G:Destroy()

end)



-- PHÂN CHIA TAB (Giữ nguyên)

local Tabs = {}

local function Tab(name, order)

local b = Instance.new("TextButton")

b.Parent = Side

b.Size = UDim2.new(1, -10, 0, 35)

b.Position = UDim2.new(0, 5, 0, 90 + order * 40)

b.Text = name

b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)

b.TextColor3 = Color3.new(1, 1, 1)

b.ZIndex = 3

Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)


local p = Instance.new("ScrollingFrame")

p.Parent = Cont

p.Size = UDim2.new(1, 0, 1, 0)

p.Visible = (order == 0)

p.BackgroundTransparency = 1

p.BorderSizePixel = 0

p.CanvasSize = UDim2.new(0, 0, 2, 0)

p.ScrollBarThickness = 4

p.ZIndex = 3


local layout = Instance.new("UIListLayout")

layout.Parent = p

layout.Padding = UDim.new(0,


b.MouseButton1Click:Connect(function()

for _, v in pairs(Tabs) do v.Visible = false end

p.Visible = true

end)

Tabs[name] = p

return p

end



local T1 = Tab("Player", 0)

local T2 = Tab("Visual", 1)

local T3 = Tab("System", 2)



-- ĐỊNH DẠNG THANH TRƯỢT SLIDER GỐC CỦA BẠN (Giữ nguyên)

local function Slider(parent, text, min, max, def, callback)

local f = Instance.new("Frame")

f.Parent = parent

f.Size = UDim2.new(1, -10, 0, 50)

f.BackgroundTransparency = 1

f.ZIndex = 3


local l = Instance.new("TextLabel")

l.Parent = f

l.Size = UDim2.new(1, 0, 0, 20)

l.BackgroundTransparency = 1

l.Text = text .. ": " .. def

l.TextColor3 = Color3.new(1, 1, 1)

l.TextXAlignment = Enum.TextXAlignment.Left

l.ZIndex = 4


local b = Instance.new("Frame")

b.Parent = f

b.Size = UDim2.new(1, 0, 0,

b.Position = UDim2.new(0, 0, 0, 25)

b.BackgroundColor3 = Color3.fromRGB(50, 50, 50)

b.ZIndex = 4

Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)


local fill = Instance.new("Frame")

fill.Parent = b

fill.Size = UDim2.new((def - min) / (max - min), 0, 1, 0)

fill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)

fill.ZIndex = 4

Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)


local s = Instance.new("TextButton")

s.Parent = b

s.Size = UDim2.new(0, 14, 0, 14)

s.Position = UDim2.new((def - min) / (max - min), -7, 0.5, -7)

s.Text = ""

s.BackgroundColor3 = Color3.new(1, 1, 1)

s.ZIndex = 5

Instance.new("UICorner", s).CornerRadius = UDim.new(1, 0)


local dragging = false


local function UpdateSlider()

local mousePos = UIS:GetMouseLocation().X

local barPos = b.AbsolutePosition.X

local barWidth = b.AbsoluteSize.X

local percent = math.clamp((mousePos - barPos) / barWidth, 0, 1)

local value = math.floor(min + ((max - min) * percent))


fill.Size = UDim2.new(percent, 0, 1, 0)

s.Position = UDim2.new(percent, -7, 0.5, -7)

l.Text = text .. ": " .. value

callback(value)

end


s.InputBegan:Connect(function(input)

if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end

end)

UIS.InputEnded:Connect(function(input)

if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end

end)

UIS.InputChanged:Connect(function(input)

if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then UpdateSlider() end

end)

end



-- KHỞI TẠO NÚT TRƯỢT VÀ NÚT BẤM (Giữ nguyên)

Slider(T1, "WalkSpeed", 16, 300, 16, function(v) CFG.Spd = v end)

Slider(T1, "JumpPower", 50, 400, 50, function(v) CFG.Jmp = v end)

Slider(T1, "Fly Speed", 10, 200, 50, function(v) CFG.FlySpd = v end)



local ToggleESPBtn = Instance.new("TextButton")

ToggleESPBtn.Parent = T2

ToggleESPBtn.Size = UDim2.new(1, -10, 0, 40)

ToggleESPBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)

ToggleESPBtn.Text = "Toggle Player ESP (Status: OFF)"

ToggleESPBtn.TextColor3 = Color3.new(1, 1, 1)

ToggleESPBtn.Font = Enum.Font.SourceSansBold

ToggleESPBtn.TextSize = 16

ToggleESPBtn.ZIndex = 3

Instance.new("UICorner", ToggleESPBtn).CornerRadius = UDim.new(0, 5)

ToggleESPBtn.MouseButton1Click:Connect(function()

CFG.ESP = not CFG.ESP

ToggleESPBtn.Text = "Toggle Player ESP (Status: " .. (CFG.ESP and "ON" or "OFF") .. ")"

end)



local ToggleItemESPBtn = Instance.new("TextButton")

ToggleItemESPBtn.Parent = T2

ToggleItemESPBtn.Size = UDim2.new(1, -10, 0, 40)

ToggleItemESPBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)

ToggleItemESPBtn.Text = "Toggle Item ESP (Status: OFF)"

ToggleItemESPBtn.TextColor3 = Color3.new(1, 1, 1)

ToggleItemESPBtn.Font = Enum.Font.SourceSansBold

ToggleItemESPBtn.TextSize = 16

ToggleItemESPBtn.ZIndex = 3

Instance.new("UICorner", ToggleItemESPBtn).CornerRadius = UDim.new(0, 5)

ToggleItemESPBtn.MouseButton1Click:Connect(function()

CFG.ItemESP = not CFG.ItemESP

ToggleItemESPBtn.Text = "Toggle Item ESP (Status: " .. (CFG.ItemESP and "ON" or "OFF") .. ")"

end)



local ToggleZoomBtn = Instance.new("TextButton")

ToggleZoomBtn.Parent = T3

ToggleZoomBtn.Size = UDim2.new(1, -10, 0, 40)

ToggleZoomBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)

ToggleZoomBtn.Text = "Unlock Max Zoom (Status: OFF)"

ToggleZoomBtn.TextColor3 = Color3.new(1, 1, 1)

ToggleZoomBtn.Font = Enum.Font.SourceSansBold

ToggleZoomBtn.TextSize = 16

ToggleZoomBtn.ZIndex = 3

Instance.new("UICorner", ToggleZoomBtn).CornerRadius = UDim.new(0, 5)

ToggleZoomBtn.MouseButton1Click:Connect(function()

CFG.UnlockZoom = not CFG.UnlockZoom

ToggleZoomBtn.Text = "Unlock Max Zoom (Status: " .. (CFG.UnlockZoom and "ON" or "OFF") .. ")"

if not CFG.UnlockZoom then LP.CameraMaxZoomDistance = 400 end

end)



--// LOGIC BYPASS DI CHUYỂN VÀ JUMP CAO

UIS.InputBegan:Connect(function(input, gameProcessed)

if gameProcessed then return end

if input.KeyCode == Enum.KeyCode.R and CFG.Run then CFG.Fly = not CFG.Fly end

if input.KeyCode == Enum.KeyCode.Space and CFG.Run and not CFG.Fly then

local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")

if root and CFG.Jmp > 52 then

root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, CFG.Jmp, root.AssemblyLinearVelocity.Z)

end

end

end)



local lVel

RS.Heartbeat:Connect(function()

if not CFG.Run then return end

local char = LP.Character

local hum = char and char:FindFirstChildOfClass("Humanoid")

local root = char and char:FindFirstChild("HumanoidRootPart")


if hum and root then

if CFG.UnlockZoom then LP.CameraMaxZoomDistance = 999999 end


-- HỆ THỐNG FLY CONTROL

if CFG.Fly then

hum.PlatformStand = true

if not lVel or lVel.Parent ~= root then

if lVel then lVel:Destroy() end

lVel = Instance.new("LinearVelocity", root)

lVel.MaxForce = 9e9

lVel.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector

lVel.Attachment0 = root:FindFirstChildOfClass("Attachment") or Instance.new("Attachment", root)

end

local flyVec = Vector3.new(0,0,0)

if UIS:IsKeyDown(Enum.KeyCode.W) then flyVec = flyVec + Camera.CFrame.LookVector end

if UIS:IsKeyDown(Enum.KeyCode.S) then flyVec = flyVec - Camera.CFrame.LookVector end

if UIS:IsKeyDown(Enum.KeyCode.A) then flyVec = flyVec - Camera.CFrame.RightVector end

if UIS:IsKeyDown(Enum.KeyCode.D) then flyVec = flyVec + Camera.CFrame.RightVector end

if UIS:IsKeyDown(Enum.KeyCode.Space) then flyVec = flyVec + Vector3.new(0, 1, 0) end

if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then flyVec = flyVec - Vector3.new(0, 1, 0) end

lVel.VectorVelocity = flyVec.Magnitude > 0 and flyVec.Unit * CFG.FlySpd or Vector3.new(0,0,0)

root.CFrame = CFrame.new(root.Position, root.Position + Camera.CFrame.LookVector * Vector3.new(1, 0, 1))

else

-- HỆ THỐNG BYPASS WALKSPEED (Sử dụng vận tốc Vector thay vì gán trực tiếp Hum.WalkSpeed)

if lVel then lVel:Destroy() lVel = nil end

hum.PlatformStand = false


-- Trả lại tốc độ mặc định cho game quản lý, ta chỉ can thiệp khi người dùng muốn chạy nhanh (>16)

if CFG.Spd > 17 then

local moveDir = hum.MoveDirection

if moveDir.Magnitude > 0 then

-- Tạo một xung lực đẩy nhân vật đi theo hướng di chuyển hiện tại với tốc độ mong muốn

root.AssemblyLinearVelocity = Vector3.new(moveDir.X * CFG.Spd, root.AssemblyLinearVelocity.Y, moveDir.Z * CFG.Spd)

end

else

hum.WalkSpeed = CFG.Spd

end

end

end

end)



--// HỆ THỐNG VẼ ESP CHẠY NGẦM CHO SOLARA

local function CreateTag(adornee, text, color, offset)

local tag = Instance.new("BillboardGui")

tag.Size = UDim2.new(0, 140, 0, 22)

tag.AlwaysOnTop = true

tag.StudsOffset = offset

tag.Adornee = adornee

tag.Enabled = false


local tl = Instance.new("TextLabel", tag)

tl.Size = UDim2.new(1, 0, 1, 0)

tl.BackgroundTransparency = 1

tl.TextColor3 = color

tl.Font = Enum.Font.SourceSansBold

tl.TextSize = 13

tl.TextStrokeTransparency = 0

tl.Text = text

tag.Parent = G

return tag

end



local P_Storage = {}

local I_Storage = {}



RS.RenderStepped:Connect(function()

local myChar = LP.Character

local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")

if not myRoot then return end


-- 1. XỬ LÝ PLAYER ESP

if CFG.Run and CFG.ESP then

for _, p in pairs(Players:GetPlayers()) do

if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character:FindFirstChildOfClass("Humanoid").Health > 0 then

local tRoot = p.Character.HumanoidRootPart

if not P_Storage[p] then

P_Storage[p] = CreateTag(tRoot, p.Name, Color3.fromRGB(255, 50, 50), Vector3.new(0, 3, 0))

end

local dist = math.floor((myRoot.Position - tRoot.Position).Magnitude)

P_Storage[p].Adornee = tRoot

P_Storage[p].TextLabel.Text = p.Name .. " [" .. dist .. "m]"

P_Storage[p].Enabled = true

elseif P_Storage[p] then

P_Storage[p].Enabled = false

end

end

else

for _, tag in pairs(P_Storage) do tag.Enabled = false end

end


-- 2. XỬ LÝ ITEM ESP

if CFG.Run and CFG.ItemESP then

for _, desc in pairs(workspace:GetDescendants()) do

local isItem = desc:IsA("Tool")

if not isItem and (desc:IsA("MeshPart") or desc:IsA("Part")) then

if desc:FindFirstChildOfClass("TouchTransmitter") then

isItem = true

else

for _, k in pairs(ItemKeywords) do

if string.find(string.lower(desc.Name), string.lower(k)) then isItem = true break end

end

end

end


if isItem then

local part = desc:IsA("Model") and (desc:FindFirstChild("Handle") or desc:FindFirstChildOfClass("Part")) or desc

if part and part:IsA("BasePart") then

if not I_Storage[desc] then

I_Storage[desc] = CreateTag(part, " " .. desc.Name, Color3.fromRGB(0, 255, 150), Vector3.new(0, 1, 0))

end

if part.Parent then

local dist = math.floor((myRoot.Position - part.Position).Magnitude)

I_Storage[desc].Adornee = part

I_Storage[desc].TextLabel.Text = " " .. desc.Name .. " [" .. dist .. "m]"

I_Storage[desc].Enabled = true

else

I_Storage[desc]:Destroy()

I_Storage[desc] = nil

end

end

end

end

else

for _, tag in pairs(I_Storage) do tag.Enabled = false end

end

end) 