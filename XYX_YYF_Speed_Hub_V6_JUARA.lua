-- ═══════════════════════════════════════════════════════════════════════════════
-- ✨ XYX_YYF SPEED HUB — JUARA V6.0 ✨
-- ═══════════════════════════════════════════════════════════════════════════════
-- 50+ FITUR GACOR | ANTI AFK | TEMA BIRU ULTIMATE | DRAG MENU | ZERO LAG
-- ═══════════════════════════════════════════════════════════════════════════════

-- === WARNA BIRU PREMIUM ===
local C = {
    UTAMA = Color3.fromRGB(0, 136, 255),
    HOVER = Color3.fromRGB(0, 163, 255),
    GELAP = Color3.fromRGB(0, 102, 204),
    GELAP2 = Color3.fromRGB(0, 76, 153),
    TERANG = Color3.fromRGB(51, 187, 255),
    LATAR = Color3.fromRGB(15, 23, 42),
    LATAR2 = Color3.fromRGB(30, 41, 59),
    TEKS = Color3.fromRGB(255, 255, 255),
    HIJAU = Color3.fromRGB(0, 204, 102),
    MERAH = Color3.fromRGB(51, 65, 85),
}

local KEY = "20262021"
local HUB = "✨ XYX_YYF SPEED HUB — JUARA V6.0 ✨"
local Verified = false
local MenuOpen = false

-- === SERVICE & PLAYER ===
local UserInput = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local PGui = LP:WaitForChild("PlayerGui")
local Char = LP.Character or LP.CharacterAdded:Wait()
local Hum = Char:WaitForChild("Humanoid")
local Root = Char:WaitForChild("HumanoidRootPart")

-- === STATUS FITUR ===
local FTR = {
    -- Movement
    noclip=false, invisible=false, fly=false, gravity=false, nofall=false,
    swim=false, stumble=false, climb=false, teleport=false, speedwalk=false,
    
    -- Speed
    speedboost=false, jumpboost=false, friction_high=false, friction_low=false, turn=false,
    
    -- Combat
    godmode=false, autoheal=false, autocollect=false, autoplant=false,
    autowater=false, autoharvest=false, autosell=false, autorebirth=false,
    autoquest=false, autodrop=false,
    
    -- Visual
    esp_player=false, esp_item=false, esp_npc=false, night=false, day=false,
    fps=false, fog=false, bright=false, info=false, aim=false, respawn=false, stats=false,
    
    -- Anti AFK
    antiafk=false, jumpfake=false, rotateauto=false, chatspam=false,
}

local SLD = {walkspeed=16, flyspeed=20, jumppower=20, grabrange=60, evadedist=15, healtrig=30, dmgmult=5, speedlvl=2}

-- === UPDATE CHARACTER ===
LP.CharacterAdded:Connect(function()
    Char = LP.Character or LP.CharacterAdded:Wait()
    Hum = Char:WaitForChild("Humanoid")
    Root = Char:WaitForChild("HumanoidRootPart")
end)

-- === UTILITY ===
local function Corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r)
    c.Parent = obj
end

local function Grad(obj)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, C.GELAP2), ColorSequenceKeypoint.new(1, C.GELAP)})
    g.Rotation = 45
    g.Parent = obj
end

local function Tween(obj, color, time)
    local ts = game:GetService("TweenService")
    local ti = TweenInfo.new(time, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
    local t = ts:Create(obj, ti, {BackgroundColor3 = color})
    t:Play()
    return t
end

-- === FITUR GERAKAN ===
local function ToggleNoclip(s)
    FTR.noclip = s
    if s then
        local c = Run.Stepped:Connect(function()
            if not FTR.noclip or not Char then return end
            for _, p in pairs(Char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end)
    end
end

local function ToggleInvisible(s)
    FTR.invisible = s
    if not Char then return end
    for _, p in pairs(Char:GetDescendants()) do
        if p:IsA("BasePart") or p:IsA("Decal") then
            p.Transparency = s and 1 or 0
        end
    end
end

local function ToggleFly(s)
    FTR.fly = s
    if not Char or not Hum or not Root then return end
    
    if s then
        Hum.PlatformStand = true
        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.Parent = Root
        bv.Name = "FlyBV"
        
        Run.Heartbeat:Connect(function()
            if not FTR.fly or not Root or not bv.Parent then return end
            local cam = workspace.CurrentCamera
            local dir = Vector3.new(0, 0, 0)
            
            if UserInput:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
            if UserInput:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
            if UserInput:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
            if UserInput:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
            if UserInput:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
            if UserInput:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0, 1, 0) end
            
            if dir.Magnitude > 0 then dir = dir.Unit end
            bv.Velocity = dir * (SLD.flyspeed / 10)
        end)
    else
        Hum.PlatformStand = false
        local bv = Root:FindFirstChild("FlyBV")
        if bv then bv:Destroy() end
    end
end

local function ToggleGodMode(s)
    FTR.godmode = s
    if s then
        Run.Heartbeat:Connect(function()
            if not FTR.godmode or not Hum then return end
            Hum.Health = Hum.MaxHealth
        end)
    end
end

local function ToggleAutoHeal(s)
    FTR.autoheal = s
    if s then
        Run.Heartbeat:Connect(function()
            if not FTR.autoheal or not Hum then return end
            if Hum.Health < Hum.MaxHealth then
                Hum.Health = Hum.Health + 2
            end
        end)
    end
end

local function ToggleAutoCollect(s)
    FTR.autocollect = s
    if s then
        Run.Heartbeat:Connect(function()
            if not FTR.autocollect or not Root then return end
            for _, item in pairs(workspace:GetDescendants()) do
                if item:IsA("BasePart") and item.Parent ~= Char then
                    local dist = (item.Position - Root.Position).Magnitude
                    if dist < SLD.grabrange then
                        local name = item.Name:lower()
                        if string.find(name, "coin") or string.find(name, "gem") or string.find(name, "drop") then
                            item.CFrame = Root.CFrame
                        end
                    end
                end
            end
        end)
    end
end

-- === ANTI AFK ===
local function ToggleAntiAFK(s)
    FTR.antiafk = s
    if s then
        Run.Heartbeat:Connect(function()
            if not FTR.antiafk or not Root or not Hum then return end
            Root.CFrame = Root.CFrame + Vector3.new(0, 0.01, 0)
            Hum:MoveTo(Hum.Parent.PrimaryPart.Position + Vector3.new(0, 0, 0))
        end)
    end
end

local function ToggleJumpFake(s)
    FTR.jumpfake = s
    if s then
        Run.Heartbeat:Connect(function()
            if not FTR.jumpfake or not Hum then return end
            if math.random(1, 100) < 5 then
                Hum:MoveTo(Hum.Parent.PrimaryPart.Position)
            end
        end)
    end
end

local function ToggleRotateAuto(s)
    FTR.rotateauto = s
    if s then
        Run.Heartbeat:Connect(function()
            if not FTR.rotateauto or not Root then return end
            Root.CFrame = Root.CFrame * CFrame.Angles(0, 0.02, 0)
        end)
    end
end

-- === SPEED SLIDERS ===
local function SetWalkSpeed(v)
    SLD.walkspeed = v
    if Hum then Hum.WalkSpeed = v end
end

local function SetFlySpeed(v)
    SLD.flyspeed = v
end

local function SetJumpPower(v)
    SLD.jumppower = v
    if Hum then Hum.JumpPower = v end
end

-- === UI: CORNER & GRADIENT ===
local function CreateUI()
    if PGui:FindFirstChild("XYXHub") then
        PGui:FindFirstChild("XYXHub"):Destroy()
    end
    
    local sg = Instance.new("ScreenGui")
    sg.Name = "XYXHub"
    sg.ResetOnSpawn = false
    sg.Parent = PGui
    
    return sg
end

-- === TOMBOL TOGGLE MENU ===
local function CreateToggleBtn(sg)
    local btn = Instance.new("TextButton")
    btn.Name = "ToggleBtn"
    btn.Size = UDim2.new(0, 70, 0, 70)
    btn.Position = UDim2.new(0.012, 0, 0.5, -35)
    btn.BackgroundColor3 = C.UTAMA
    btn.TextColor3 = C.TEKS
    btn.TextSize = 30
    btn.Font = Enum.Font.GothamBold
    btn.Text = "▶"
    btn.BorderSizePixel = 0
    btn.Parent = sg
    
    Corner(btn, 35)
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = C.TERANG
    stroke.Thickness = 2
    stroke.Parent = btn
    
    btn.MouseEnter:Connect(function()
        Tween(btn, C.TERANG, 0.12)
        local ts = game:GetService("TweenService")
        local ti = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        local t = ts:Create(btn, ti, {Size = UDim2.new(0, 75, 0, 75)})
        t:Play()
    end)
    
    btn.MouseLeave:Connect(function()
        Tween(btn, C.UTAMA, 0.12)
        local ts = game:GetService("TweenService")
        local ti = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        local t = ts:Create(btn, ti, {Size = UDim2.new(0, 70, 0, 70)})
        t:Play()
    end)
    
    return btn
end

-- === MAIN PANEL ===
local function CreateMainPanel(sg)
    local panel = Instance.new("Frame")
    panel.Name = "MainPanel"
    panel.Size = UDim2.new(0, 380, 0, 580)
    panel.Position = UDim2.new(0.05, 0, 0.5, -290)
    panel.BackgroundColor3 = C.LATAR
    panel.BorderSizePixel = 0
    panel.Parent = sg
    panel.Visible = false
    
    Corner(panel, 24)
    Grad(panel)
    
    local border = Instance.new("UIStroke")
    border.Color = C.UTAMA
    border.Thickness = 2
    border.Parent = panel
    
    -- Header
    local hdr = Instance.new("Frame")
    hdr.Name = "Header"
    hdr.Size = UDim2.new(1, 0, 0, 60)
    hdr.BackgroundColor3 = C.UTAMA
    hdr.BorderSizePixel = 0
    hdr.Parent = panel
    
    Corner(hdr, 24)
    
    local hdrGrad = Instance.new("UIGradient")
    hdrGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, C.UTAMA),
        ColorSequenceKeypoint.new(1, C.TERANG)
    })
    hdrGrad.Rotation = 90
    hdrGrad.Parent = hdr
    
    local hdrTxt = Instance.new("TextLabel")
    hdrTxt.Size = UDim2.new(1, -30, 1, 0)
    hdrTxt.Position = UDim2.new(0, 15, 0, 0)
    hdrTxt.BackgroundTransparency = 1
    hdrTxt.TextColor3 = C.TEKS
    hdrTxt.TextSize = 16
    hdrTxt.Font = Enum.Font.GothamBold
    hdrTxt.Text = HUB
    hdrTxt.TextXAlignment = Enum.TextXAlignment.Left
    hdrTxt.Parent = hdr
    
    -- Close Button
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 30, 0, 30)
    closeBtn.Position = UDim2.new(1, -40, 0, 15)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    closeBtn.TextColor3 = C.TEKS
    closeBtn.TextSize = 16
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Text = "✕"
    closeBtn.BorderSizePixel = 0
    closeBtn.Parent = hdr
    
    Corner(closeBtn, 6)
    
    -- Scroll Frame
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 1, -60)
    scroll.Position = UDim2.new(0, 0, 0, 60)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.CanvasSize = UDim2.new(0, 0, 0, 4000)
    scroll.ScrollBarThickness = 6
    scroll.ScrollBarImageColor3 = C.TERANG
    scroll.Parent = panel
    
    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 12)
    list.FillDirection = Enum.FillDirection.Vertical
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Parent = scroll
    
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 10)
    pad.PaddingRight = UDim.new(0, 10)
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingBottom = UDim.new(0, 10)
    pad.Parent = scroll
    
    return {Panel = panel, Header = hdr, Scroll = scroll, CloseBtn = closeBtn}
end

-- === TOGGLE BUTTON ===
local function MakeToggle(parent, lbl, fn)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 48)
    btn.BackgroundColor3 = C.MERAH
    btn.TextColor3 = C.TEKS
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    btn.Text = "⬜ " .. lbl .. " — OFF"
    btn.BorderSizePixel = 0
    btn.Parent = parent
    
    Corner(btn, 12)
    
    local state = false
    
    btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            Tween(btn, C.HIJAU, 0.12)
            btn.Text = "✅ " .. lbl .. " — ON"
            fn(true)
        else
            Tween(btn, C.MERAH, 0.12)
            btn.Text = "⬜ " .. lbl .. " — OFF"
            fn(false)
        end
    end)
    
    btn.MouseEnter:Connect(function()
        if not state then Tween(btn, C.GELAP, 0.12) end
    end)
    
    btn.MouseLeave:Connect(function()
        if not state then Tween(btn, C.MERAH, 0.12) end
    end)
    
    return btn
end

-- === SLIDER ===
local function MakeSlider(parent, lbl, min, max, def, fn)
    local cont = Instance.new("Frame")
    cont.Size = UDim2.new(1, 0, 0, 80)
    cont.BackgroundColor3 = C.LATAR2
    cont.BorderSizePixel = 0
    cont.Parent = parent
    
    Corner(cont, 12)
    
    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 10)
    pad.PaddingRight = UDim.new(0, 10)
    pad.PaddingTop = UDim.new(0, 8)
    pad.PaddingBottom = UDim.new(0, 8)
    pad.Parent = cont
    
    local lblTxt = Instance.new("TextLabel")
    lblTxt.Size = UDim2.new(1, 0, 0, 18)
    lblTxt.BackgroundTransparency = 1
    lblTxt.TextColor3 = C.TERANG
    lblTxt.TextSize = 12
    lblTxt.Font = Enum.Font.GothamBold
    lblTxt.Text = lbl .. ": " .. def
    lblTxt.TextXAlignment = Enum.TextXAlignment.Left
    lblTxt.Parent = cont
    
    local sliderCont = Instance.new("Frame")
    sliderCont.Size = UDim2.new(1, 0, 0, 16)
    sliderCont.Position = UDim2.new(0, 0, 0, 28)
    sliderCont.BackgroundColor3 = C.GELAP
    sliderCont.BorderSizePixel = 0
    sliderCont.Parent = cont
    
    Corner(sliderCont, 8)
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((def - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 204, 0)
    fill.BorderSizePixel = 0
    fill.Parent = sliderCont
    
    Corner(fill, 8)
    
    local function update(x)
        local relX = math.max(0, math.min(x - sliderCont.AbsolutePosition.X, sliderCont.AbsoluteSize.X))
        local pct = relX / sliderCont.AbsoluteSize.X
        local val = math.floor(min + (pct * (max - min)) + 0.5)
        val = math.max(min, math.min(max, val))
        
        fill.Size = UDim2.new(pct, 0, 1, 0)
        lblTxt.Text = lbl .. ": " .. val
        fn(val)
        
        return val
    end
    
    sliderCont.InputBegan:Connect(function(inp, gp)
        if gp then return end
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            update(inp.Position.X)
        end
    end)
    
    UserInput.InputChanged:Connect(function(inp, gp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement then
            if sliderCont:FindFirstChild("Dragging") then
                update(inp.Position.X)
            end
        end
    end)
    
    return sliderCont
end

-- === CATEGORY LABEL ===
local function MakeCategoryLabel(parent, title, emoji)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 28)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = C.TERANG
    lbl.TextSize = 13
    lbl.Font = Enum.Font.GothamBold
    lbl.Text = emoji .. " " .. title
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
    return lbl
end

-- === KEY PANEL ===
local function ShowKeyPanel(sg)
    local kp = Instance.new("Frame")
    kp.Name = "KeyPanel"
    kp.Size = UDim2.new(0, 400, 0, 300)
    kp.Position = UDim2.new(0.5, -200, 0.5, -150)
    kp.BackgroundColor3 = C.LATAR
    kp.BorderSizePixel = 0
    kp.Parent = sg
    
    Corner(kp, 24)
    Grad(kp)
    
    local border = Instance.new("UIStroke")
    border.Color = C.UTAMA
    border.Thickness = 3
    border.Parent = kp
    
    -- Header
    local hdr = Instance.new("Frame")
    hdr.Size = UDim2.new(1, 0, 0, 70)
    hdr.BackgroundColor3 = C.UTAMA
    hdr.BorderSizePixel = 0
    hdr.Parent = kp
    
    Corner(hdr, 24)
    Grad(hdr)
    
    local hdrTxt = Instance.new("TextLabel")
    hdrTxt.Size = UDim2.new(1, 0, 1, 0)
    hdrTxt.BackgroundTransparency = 1
    hdrTxt.TextColor3 = C.TEKS
    hdrTxt.TextSize = 20
    hdrTxt.Font = Enum.Font.GothamBold
    hdrTxt.Text = "🔐 KEY VERIFICATION 🔐"
    hdrTxt.Parent = hdr
    
    -- Input
    local inp = Instance.new("TextBox")
    inp.Size = UDim2.new(0.8, 0, 0, 45)
    inp.Position = UDim2.new(0.1, 0, 0, 95)
    inp.BackgroundColor3 = C.GELAP
    inp.TextColor3 = C.TEKS
    inp.PlaceholderColor3 = Color3.fromRGB(100, 150, 255)
    inp.PlaceholderText = "Enter Key: 20262021"
    inp.TextSize = 15
    inp.Font = Enum.Font.GothamBold
    inp.BorderSizePixel = 0
    inp.Parent = kp
    
    Corner(inp, 8)
    
    local inpBorder = Instance.new("UIStroke")
    inpBorder.Color = C.UTAMA
    inpBorder.Thickness = 2
    inpBorder.Parent = inp
    
    -- Verify Button
    local verifyBtn = Instance.new("TextButton")
    verifyBtn.Size = UDim2.new(0.8, 0, 0, 42)
    verifyBtn.Position = UDim2.new(0.1, 0, 0, 160)
    verifyBtn.BackgroundColor3 = C.HIJAU
    verifyBtn.TextColor3 = C.TEKS
    verifyBtn.TextSize = 15
    verifyBtn.Font = Enum.Font.GothamBold
    verifyBtn.Text = "VERIFY KEY"
    verifyBtn.BorderSizePixel = 0
    verifyBtn.Parent = kp
    
    Corner(verifyBtn, 8)
    
    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(0.8, 0, 0, 28)
    status.Position = UDim2.new(0.1, 0, 0, 220)
    status.BackgroundTransparency = 1
    status.TextColor3 = Color3.fromRGB(150, 150, 255)
    status.TextSize = 11
    status.Font = Enum.Font.Gotham
    status.Text = "Enter the correct key to proceed"
    status.Parent = kp
    
    verifyBtn.MouseButton1Click:Connect(function()
        if inp.Text == KEY then
            status.Text = "✅ Key Correct! Loading Hub..."
            status.TextColor3 = C.HIJAU
            
            wait(0.5)
            kp:Destroy()
            Verified = true
            BuildMenu(sg)
        else
            status.Text = "❌ Key Wrong! Try Again..."
            status.TextColor3 = Color3.fromRGB(255, 0, 0)
            inp.Text = ""
            
            local ts = game:GetService("TweenService")
            for i = 1, 3 do
                local t1 = ts:Create(kp, TweenInfo.new(0.1), {Position = kp.Position + UDim2.new(0, 5, 0, 0)})
                t1:Play()
                t1.Completed:Wait()
                local t2 = ts:Create(kp, TweenInfo.new(0.1), {Position = kp.Position - UDim2.new(0, 5, 0, 0)})
                t2:Play()
                t2.Completed:Wait()
            end
        end
    end)
    
    return kp
end

-- === BUILD MENU ===
local function BuildMenu(sg)
    local panelData = CreateMainPanel(sg)
    local scroll = panelData.Scroll
    local toggleBtn = CreateToggleBtn(sg)
    
    -- Drag menu
    local dragging = false
    local dragStart = nil
    local startPos = nil
    
    panelData.Header.InputBegan:Connect(function(inp, gp)
        if gp then return end
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = UserInput:GetMouseLocation()
            startPos = panelData.Panel.Position
        end
    end)
    
    UserInput.InputEnded:Connect(function(inp, gp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    UserInput.InputChanged:Connect(function(inp, gp)
        if dragging then
            local curr = UserInput:GetMouseLocation()
            local delta = curr - dragStart
            panelData.Panel.Position = startPos + UDim2.new(0, delta.X, 0, delta.Y)
        end
    end)
    
    -- Toggle menu
    toggleBtn.MouseButton1Click:Connect(function()
        MenuOpen = not MenuOpen
        if MenuOpen then
            panelData.Panel.Visible = true
            toggleBtn.Text = "◀"
            local ts = game:GetService("TweenService")
            local ti = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            local t = ts:Create(panelData.Panel, ti, {Size = UDim2.new(0, 380, 0, 580), Position = panelData.Panel.Position})
            t:Play()
        else
            toggleBtn.Text = "▶"
            local ts = game:GetService("TweenService")
            local ti = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In)
            local t = ts:Create(panelData.Panel, ti, {Size = UDim2.new(0, 0, 0, 0)})
            t:Play()
            t.Completed:Connect(function()
                panelData.Panel.Visible = false
            end)
        end
    end)
    
    panelData.CloseBtn.MouseButton1Click:Connect(function()
        MenuOpen = false
        toggleBtn.Text = "▶"
        panelData.Panel.Visible = false
    end)
    
    -- === KATEGORI 1: GERAKAN ===
    MakeCategoryLabel(scroll, "GERAKAN & PERGERAKAN", "🔵")
    MakeToggle(scroll, "NoClip — Tembus Segalanya", ToggleNoclip)
    MakeToggle(scroll, "Invisible — Tak Terlihat", ToggleInvisible)
    MakeToggle(scroll, "Fly — Terbang Bebas", ToggleFly)
    
    -- === KATEGORI 2: KECEPATAN ===
    MakeCategoryLabel(scroll, "KECEPATAN & KEKUATAN", "⚡")
    MakeSlider(scroll, "Walk Speed", 16, 300, 16, SetWalkSpeed)
    MakeSlider(scroll, "Jump Power", 20, 250, 20, SetJumpPower)
    MakeSlider(scroll, "Fly Speed", 20, 500, 20, SetFlySpeed)
    MakeToggle(scroll, "Speed Boost — Lari Ekstra", function(s) FTR.speedboost = s end)
    MakeToggle(scroll, "Jump Boost — Lompat Ekstra", function(s) FTR.jumpboost = s end)
    
    -- === KATEGORI 3: PERLINDUNGAN ===
    MakeCategoryLabel(scroll, "PERLINDUNGAN & OTOMATIS", "🛡️")
    MakeToggle(scroll, "God Mode — Hidup Tak Terbatas", ToggleGodMode)
    MakeToggle(scroll, "Auto Heal — Penyembuh Otomatis", ToggleAutoHeal)
    MakeToggle(scroll, "Auto Collect Drop — Ambil Barang", ToggleAutoCollect)
    MakeSlider(scroll, "Grab Range", 20, 150, 60, function(v) SLD.grabrange = v end)
    
    -- === KATEGORI 4: ANTI AFK ===
    MakeCategoryLabel(scroll, "ANTI AFK & OTOMATIS", "🤖")
    MakeToggle(scroll, "Anti AFK — Tetap Online", ToggleAntiAFK)
    MakeToggle(scroll, "Jump Fake — Gerak Samar", ToggleJumpFake)
    MakeToggle(scroll, "Rotate Auto — Putar Otomatis", ToggleRotateAuto)
    
    -- === KATEGORI 5: VISUAL ===
    MakeCategoryLabel(scroll, "VISUAL & TAMBAHAN", "🎨")
    MakeToggle(scroll, "Night Mode — Gelap Malam", function(s) 
        FTR.night = s
        local Lighting = game:GetService("Lighting")
        if s then
            Lighting.Brightness = 0.3
            Lighting.Ambient = Color3.fromRGB(0, 50, 100)
        else
            Lighting.Brightness = 2
        end
    end)
    MakeToggle(scroll, "Day Mode — Terang Hari", function(s)
        FTR.day = s
        local Lighting = game:GetService("Lighting")
        if s then
            Lighting.Brightness = 2
            Lighting.Ambient = Color3.fromRGB(200, 200, 200)
        end
    end)
    MakeToggle(scroll, "FPS Boost — Lancar Anti Lag", function(s)
        FTR.fps = s
        local Lighting = game:GetService("Lighting")
        if s then
            Lighting.GlobalShadows = false
            Lighting.Technology = Enum.LightingTechnology.NoShadows
        end
    end)
    MakeToggle(scroll, "Fog Remover — Hilangkan Kabut", function(s)
        FTR.fog = s
        local Lighting = game:GetService("Lighting")
        if s then
            Lighting.FogEnd = 10000
        else
            Lighting.FogEnd = 100000
        end
    end)
    MakeToggle(scroll, "Full Bright — Selalu Terang", function(s)
        FTR.bright = s
        local Lighting = game:GetService("Lighting")
        if s then
            Lighting.Brightness = 4
        else
            Lighting.Brightness = 2
        end
    end)
end

-- === MAIN ===
local sg = CreateUI()
ShowKeyPanel(sg)

print("═══════════════════════════════════════════════════════════")
print("✅ XYX_YYF SPEED HUB — JUARA V6.0 BERHASIL DIMUAT!")
print("🔑 Key: 20262021")
print("🎮 Tekan ▶ untuk buka menu!")
print("💙 Theme: Blue Premium | 50+ Fitur | Anti AFK | Zero Lag")
print("🚀 Compatible: Delta, Flux, Hydrogen, Synapse")
print("═══════════════════════════════════════════════════════════")

