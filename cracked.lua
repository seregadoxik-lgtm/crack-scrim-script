-- filename: 
-- version: lua51
-- line: [0, 0] id: 0
local r0_0 = game:GetService("TweenService")
local r2_0 = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local r3_0 = Instance.new("ScreenGui")
r3_0.Parent = r2_0
r3_0.Name = "LoadingGui"
local r4_0 = Instance.new("TextLabel")
r4_0.Parent = r3_0
r4_0.Text = "EXECUTED ZENWARE CRIMINALITY PAID SCRIPT SUCCESFULLY LOADING..."
r4_0.TextColor3 = Color3.fromRGB(255, 255, 255)
r4_0.TextSize = 48
r4_0.Font = Enum.Font.SourceSansBold
r4_0.BackgroundTransparency = 1
r4_0.Position = UDim2.new(0.5, -100, 0.5, -25)
r4_0.Size = UDim2.new(0, 200, 0, 50)
local r5_0 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
local r6_0 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.In)
local r7_0 = r0_0:Create(r4_0, r5_0, {
  TextTransparency = 0,
  TextSize = 48,
  Position = UDim2.new(0.5, -100, 0.5, -25),
})
local r8_0 = r0_0:Create(r4_0, r6_0, {
  TextTransparency = 1,
  TextSize = 36,
  Position = UDim2.new(0.5, -100, 0.5, -50),
})
local function r10_0()
  -- line: [0, 0] id: 57
  r8_0:Play()
  r8_0.Completed:Connect(function()
    -- line: [0, 0] id: 58
    r3_0:Destroy()
  end)
end
(function()
  -- line: [0, 0] id: 55
  r4_0.TextTransparency = 1
  r4_0.TextSize = 36
  r4_0.Position = UDim2.new(0.5, -100, 0.5, -25)
  r7_0:Play()
end)()
wait(5)
r10_0()
local r12_0 = loadstring(game:HttpGet("https://sirius.menu/rayfield"))():CreateWindow({
  Name = "ZenWare Premium | Criminality",
  LoadingTitle = "ZenWare Paid Premium Loading...",
  LoadingSubtitle = "By ZenWare",
  ConfigurationSaving = {
    Enabled = false,
    FolderName = Femmy,
    FileName = "Big Hub",
  },
  Discord = {
    Enabled = True,
    Invite = "zenwarebylars",
    RememberJoins = true,
  },
  KeySystem = true,
  KeySettings = {
    Title = "ZenWare Paid Premium Version",
    Subtitle = "Key System",
    Note = "Key is in the Discord!",
    FileName = "Key123",
    SaveKey = false,
    GrabKeyFromSite = false,
    Key = "Newkeyomg",
  },
})
local r13_0 = r12_0:CreateTab("ZenWare Main", nil)
local r14_0 = r13_0:CreateSection("ZenWare Aimbot")
getgenv().TeamCheck = false
getgenv().AimPart = "Head"
getgenv().AimRadius = 25
getgenv().FirstPerson = true
getgenv().PredictionVelocity = 16
getgenv().PredictMovement = false
getgenv().IgnoredUser = ""
local r15_0 = false
local r16_0 = nil
local r17_0 = false
local r18_0 = false
local r19_0 = nil
local r20_0 = r13_0:CreateToggle({
  Name = "Aimlock",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_28)
    -- line: [0, 0] id: 28
    r15_0 = r0_28
    getgenv().TeamCheck = getgenv().TeamCheck
    getgenv().PredictMovement = getgenv().PredictMovement
    local r1_28 = game:GetService("Players")
    local r2_28 = r1_28.LocalPlayer
    local r3_28 = r2_28:GetMouse()
    local r4_28 = workspace.CurrentCamera
    local r5_28 = game:GetService("UserInputService")
    local r6_28 = game:GetService("RunService")
    local r7_28 = game:GetService("StarterGui")
    local function r8_28(r0_30, r1_30, r2_30, r3_30)
      -- line: [0, 0] id: 30
      if r18_0 then
        local r4_30 = r7_28
        local r6_30 = "SendNotification"
        local r7_30 = {
          Title = r0_30,
          Text = r1_30,
          Duration = r3_30 or 3,
        }
        r4_30:SetCore(r6_30, r7_30)
      end
    end
    local function r9_28()
      -- line: [0, 0] id: 31
      local r0_31 = {}
      local r1_31 = {}
      local r2_31 = {}
      for r6_31, r7_31 in pairs(r1_28:GetPlayers()) do
        if r7_31 ~= r2_28 and r7_31.Name ~= getgenv().IgnoredUser then
          table.insert(r0_31, r7_31)
        end
      end
      for r6_31, r7_31 in pairs(r0_31) do
        if r7_31.Character and r7_31.Character:FindFirstChild("Head") and r7_31.Character:FindFirstChild("Humanoid") and 0 < r7_31.Character.Humanoid.Health then
          local r8_31 = r7_31.Character.Head
          if getgenv().TeamCheck == true and r2_28.Team ~= r7_31.Team then
            local r9_31 = (r7_31.Character.Head.Position - r4_28.CFrame.p).magnitude
            local r11_31, r12_31 = workspace:FindPartOnRay(Ray.new(r4_28.CFrame.p, ((r3_28.Hit.p - r4_28.CFrame.p)).unit * r9_31), workspace)
            local r13_31 = math.floor((r12_31 - r8_31.Position).magnitude)
            r1_31[r7_31.Name] = {
              dist = r9_31,
              plr = r7_31,
              diff = r13_31,
            }
            table.insert(r2_31, r13_31)
          elseif getgenv().TeamCheck == false then
            local r9_31 = (r7_31.Character.Head.Position - r4_28.CFrame.p).magnitude
            local r11_31, r12_31 = workspace:FindPartOnRay(Ray.new(r4_28.CFrame.p, ((r3_28.Hit.p - r4_28.CFrame.p)).unit * r9_31), workspace)
            local r13_31 = math.floor((r12_31 - r8_31.Position).magnitude)
            r1_31[r7_31.Name] = {
              dist = r9_31,
              plr = r7_31,
              diff = r13_31,
            }
            table.insert(r2_31, r13_31)
          end
        end
      end
      if #r2_31 == 0 then
        return nil
      end
      local r3_31 = math.min(unpack(r2_31))
      if getgenv().AimRadius < r3_31 then
        return nil
      end
      for r7_31, r8_31 in pairs(r1_31) do
        if r8_31.diff == r3_31 then
          return r8_31.plr
        end
      end
      return nil
    end
    local r10_28 = r5_28.InputBegan:Connect(function(r0_32)
      -- line: [0, 0] id: 32
      if not r5_28:GetFocusedTextBox() and r0_32.UserInputType == Enum.UserInputType.MouseButton2 then
        r17_0 = true
        local r1_32 = r9_28()
        if r1_32 then
          r16_0 = r1_32
          r8_28("ZenWare", "Aimlock Target: " .. tostring(r16_0), "", 3)
        end
      end
    end)
    local r11_28 = r5_28.InputEnded:Connect(function(r0_29)
      -- line: [0, 0] id: 29
      if r0_29.UserInputType == Enum.UserInputType.MouseButton2 then
        r16_0 = nil
        r17_0 = false
      end
    end)
    if r0_28 then
      r19_0 = r6_28.RenderStepped:Connect(function()
        -- line: [0, 0] id: 33
        if r15_0 and r16_0 and r16_0.Character and r16_0.Character:FindFirstChild(getgenv().AimPart) then
          local r0_33 = r16_0.Character[getgenv().AimPart]
          if getgenv().FirstPerson == true then
            if getgenv().PredictMovement then
              r4_28.CFrame = CFrame.new(r4_28.CFrame.p, r0_33.Position + r16_0.Character.HumanoidRootPart.Velocity / getgenv().PredictionVelocity)
            else
              r4_28.CFrame = CFrame.new(r4_28.CFrame.p, r0_33.Position)
            end
          end
        end
      end)
    else
      if r19_0 then
        r19_0:Disconnect()
      end
      r10_28:Disconnect()
      r11_28:Disconnect()
    end
  end,
})
local r21_0 = r13_0:CreateSection("Aimbot Settings")
local r22_0 = r13_0:CreateToggle({
  Name = "Predict movement",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_61)
    -- line: [0, 0] id: 61
    getgenv().PredictMovement = r0_61
  end,
})
local r23_0 = r13_0:CreateToggle({
  Name = "Notify aimlock\'s target",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_67)
    -- line: [0, 0] id: 67
    r18_0 = r0_67
  end,
})
local r24_0 = r13_0:CreateToggle({
  Name = "Enable Teamcheck",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_51)
    -- line: [0, 0] id: 51
    getgenv().TeamCheck = r0_51
  end,
})
local r25_0 = r13_0:CreateSlider({
  Name = "Prediction Velocity",
  Range = {
    1,
    50
  },
  Increment = 1,
  Suffix = "",
  CurrentValue = getgenv().PredictionVelocity,
  Flag = "PredictionVelocity",
  Callback = function(r0_15)
    -- line: [0, 0] id: 15
    getgenv().PredictionVelocity = r0_15
  end,
})
local r26_0 = r13_0:CreateSlider({
  Name = "Aim Radius",
  Range = {
    1,
    50
  },
  Increment = 1,
  Suffix = "",
  CurrentValue = getgenv().AimRadius,
  Flag = "AimRadius",
  Callback = function(r0_45)
    -- line: [0, 0] id: 45
    getgenv().AimRadius = r0_45
  end,
})
local r27_0 = r13_0:CreateDropdown({
  Name = "AimPart",
  Options = {
    "Head",
    "HumanoidRootPart"
  },
  CurrentOption = {
    "Head"
  },
  MultipleOptions = false,
  Flag = "Dropdown1",
  Callback = function(r0_66)
    -- line: [0, 0] id: 66
    getgenv().AimPart = r0_66[1]
  end,
})
local r28_0 = r13_0:CreateInput({
  Name = "Ignored User",
  CurrentValue = "",
  PlaceholderText = "Enter username to ignore",
  RemoveTextAfterFocusLost = false,
  Flag = "Input1",
  Callback = function(r0_89)
    -- line: [0, 0] id: 89
    getgenv().IgnoredUser = r0_89
  end,
})
local r29_0 = r13_0:CreateSection("ZenWare Melee Aura")
local r30_0 = r13_0:CreateButton({
  Name = "Open ZenWare Melee Aura GUI (Wait 10 Seconds after click)",
  Callback = function()
    -- line: [0, 0] id: 14
    loadstring(game:HttpGet("https://pastebin.com/raw/qFUsp4Np", true))()
  end,
})
local r31_0 = r12_0:CreateTab("ZenWare ESP", nil)
local r32_0 = r31_0:CreateSection("ESP")
local r33_0 = 14
local r34_0 = Color3.fromRGB(255, 255, 255)
local r35_0 = false
local r36_0 = false
local r37_0 = false
local r38_0 = false
local r39_0 = 0.5
local r40_0 = r31_0:CreateToggle({
  Name = "Player ESP",
  CurrentValue = r35_0,
  Flag = "Toggle1",
  Callback = function(r0_44)
    -- line: [0, 0] id: 44
    r35_0 = r0_44
    for r4_44, r5_44 in pairs(game.Players:GetPlayers()) do
      if r5_44.Character and r5_44.Character:FindFirstChild("Head") then
        local r6_44 = r5_44.Character.Head:FindFirstChild("UsernameBillboard")
        if r6_44 then
          r6_44.Enabled = r0_44
          local r7_44 = r6_44:FindFirstChild("InfoLabel")
          if r7_44 then
            r7_44.Visible = r0_44
          end
        end
      end
    end
  end,
})
local r41_0 = r31_0:CreateSection("Settings")
local r42_0 = r31_0:CreateToggle({
  Name = "Show Health",
  CurrentValue = false,
  Flag = "Toggle2",
  Callback = function(r0_63)
    -- line: [0, 0] id: 63
    r36_0 = r0_63
    for r4_63, r5_63 in pairs(game.Players:GetPlayers()) do
      if r5_63.Character and r5_63.Character:FindFirstChild("Head") then
        local r6_63 = r5_63.Character.Head:FindFirstChild("UsernameBillboard")
        if r6_63 then
          local r7_63 = r6_63:FindFirstChild("InfoLabel")
          if r7_63 then
            local r8_63 = r36_0
            if r8_63 then
              r8_63 = "Name: " .. r5_63.Name .. " | Health: " .. math.floor(r5_63.Character.Humanoid.Health) or "Name: " .. r5_63.Name
            else
              goto label_44	-- block#7 is visited secondly
            end
            r7_63.Text = r8_63
          end
        end
      end
    end
  end,
})
local r43_0 = r31_0:CreateToggle({
  Name = "Highlight",
  CurrentValue = r38_0,
  Flag = "Toggle4",
  Callback = function(r0_62)
    -- line: [0, 0] id: 62
    r38_0 = r0_62
    for r4_62, r5_62 in pairs(game.Players:GetPlayers()) do
      if r5_62.Character then
        local r6_62 = r5_62.Character
        local r7_62 = r6_62:FindFirstChild("Highlight")
        if r38_0 then
          if not r7_62 then
            r7_62 = Instance.new("Highlight")
            r7_62.Name = "Highlight"
            r7_62.Adornee = r6_62
            r7_62.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            r7_62.Parent = r6_62
          end
          local r8_62 = r37_0
          if r8_62 then
            r8_62 = Color3.fromHSV(tick() % 360 / 360, 1, 1) or r34_0
          else
            goto label_46	-- block#7 is visited secondly
          end
          r7_62.OutlineColor = r8_62
          r7_62.FillColor = r7_62.OutlineColor
          r7_62.FillTransparency = r39_0
        elseif r7_62 then
          r7_62:Destroy()
        end
      end
    end
  end,
})
local r44_0 = r31_0:CreateColorPicker({
  Name = "Text Color Picker",
  Color = r34_0,
  Flag = "ColorPicker1",
  Callback = function(r0_43)
    -- line: [0, 0] id: 43
    r34_0 = r0_43
    if not r37_0 then
      for r4_43, r5_43 in pairs(game.Players:GetPlayers()) do
        if r5_43.Character and r5_43.Character:FindFirstChild("Head") then
          local r6_43 = r5_43.Character.Head:FindFirstChild("UsernameBillboard")
          if r6_43 then
            local r7_43 = r6_43:FindFirstChild("InfoLabel")
            if r7_43 then
              r7_43.TextColor3 = r0_43
            end
          end
        end
      end
    end
    for r4_43, r5_43 in pairs(game.Players:GetPlayers()) do
      if r5_43.Character then
        local r7_43 = r5_43.Character:FindFirstChild("Highlight")
        if r7_43 then
          local r8_43 = r37_0
          if r8_43 then
            r8_43 = Color3.fromHSV(tick() % 360 / 360, 1, 1) or r34_0
          else
            goto label_65	-- block#13 is visited secondly
          end
          r7_43.OutlineColor = r8_43
          r7_43.FillColor = r7_43.OutlineColor
        end
      end
    end
  end,
})
local r45_0 = r31_0:CreateSlider({
  Name = "Text Size",
  Range = {
    10,
    20
  },
  Increment = 1,
  Suffix = "Size",
  CurrentValue = r33_0,
  Flag = "Slider1",
  Callback = function(r0_72)
    -- line: [0, 0] id: 72
    r33_0 = r0_72
    for r4_72, r5_72 in pairs(game.Players:GetPlayers()) do
      if r5_72.Character and r5_72.Character:FindFirstChild("Head") then
        local r6_72 = r5_72.Character.Head:FindFirstChild("UsernameBillboard")
        if r6_72 then
          local r7_72 = r6_72:FindFirstChild("InfoLabel")
          if r7_72 then
            r7_72.TextSize = r33_0
          end
        end
      end
    end
  end,
})
local r46_0 = r31_0:CreateSlider({
  Name = "Highlight Fill Transparency",
  Range = {
    0,
    1
  },
  Increment = 0.05,
  Suffix = "Transparency",
  CurrentValue = r39_0,
  Flag = "Slider2",
  Callback = function(r0_71)
    -- line: [0, 0] id: 71
    r39_0 = r0_71
    for r4_71, r5_71 in pairs(game.Players:GetPlayers()) do
      if r5_71.Character then
        local r7_71 = r5_71.Character:FindFirstChild("Highlight")
        if r7_71 then
          r7_71.FillTransparency = r39_0
        end
      end
    end
  end,
})
local function r47_0(r0_69)
  -- line: [0, 0] id: 69
  if r0_69 == game.Players.LocalPlayer then
    return 
  end
  local r1_69 = r0_69.Character
  if not r1_69 then
    return 
  end
  local r2_69 = r1_69:WaitForChild("Head")
  if not r2_69 then
    return 
  end
  local r3_69 = r2_69:FindFirstChild("UsernameBillboard")
  if r3_69 then
    r3_69:Destroy()
  end
  local r4_69 = Instance.new("BillboardGui")
  r4_69.Name = "UsernameBillboard"
  r4_69.Adornee = r2_69
  r4_69.Size = UDim2.new(6, 0, 1, 0)
  r4_69.StudsOffset = Vector3.new(0, 3, 0)
  r4_69.AlwaysOnTop = true
  r4_69.Enabled = r35_0
  local r5_69 = Instance.new("TextLabel")
  r5_69.Name = "InfoLabel"
  r5_69.Parent = r4_69
  r5_69.Size = UDim2.new(1, 0, 1, 0)
  r5_69.BackgroundTransparency = 1
  r5_69.TextColor3 = r34_0
  r5_69.TextStrokeTransparency = 0.5
  r5_69.Font = Enum.Font.SourceSansBold
  r5_69.TextSize = r33_0
  r5_69.TextWrapped = false
  r5_69.TextTruncate = Enum.TextTruncate.None
  local r6_69 = r36_0
  if r6_69 then
    r6_69 = "Name: " .. r0_69.Name .. " | Health: " .. math.floor(r1_69.Humanoid.Health) or "Name: " .. r0_69.Name
  else
    goto label_90	-- block#10 is visited secondly
  end
  r5_69.Text = r6_69
  r4_69.Parent = r2_69
  if r36_0 then
    r1_69.Humanoid.HealthChanged:Connect(function()
      -- line: [0, 0] id: 70
      if r5_69 then
        r5_69.Text = "Name: " .. r0_69.Name .. " | Health: " .. math.floor(r1_69.Humanoid.Health)
      end
    end)
  end
  if r38_0 then
    r6_69 = r1_69:FindFirstChild("Highlight")
    if not r6_69 then
      r6_69 = Instance.new("Highlight")
      r6_69.Name = "Highlight"
      r6_69.Adornee = r1_69
      r6_69.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
      r6_69.Parent = r1_69
    end
    local r7_69 = r37_0
    if r7_69 then
      r7_69 = Color3.fromHSV(tick() % 360 / 360, 1, 1) or r34_0
    else
      goto label_140	-- block#18 is visited secondly
    end
    r6_69.OutlineColor = r7_69
    r6_69.FillColor = r6_69.OutlineColor
    r6_69.FillTransparency = r39_0
  end
end
local function r48_0(r0_41)
  -- line: [0, 0] id: 41
  r0_41.CharacterAdded:Connect(function(r0_42)
    -- line: [0, 0] id: 42
    r47_0(r0_41)
  end)
end
for r52_0, r53_0 in pairs(game.Players:GetPlayers()) do
  r47_0(r53_0)
  r53_0.CharacterAdded:Connect(function()
    -- line: [0, 0] id: 64
    r47_0(r53_0)
  end)
  -- close: r52_0
end
game.Players.PlayerAdded:Connect(r48_0)
local r49_0 = game.Players.LocalPlayer
local r50_0 = game:GetService("Workspace").CurrentCamera
local r53_0 = "RunService"
local r51_0 = game:GetService(r53_0)
local r52_0 = {}
r53_0 = false
local function r54_0(r0_2)
  -- line: [0, 0] id: 2
  local r1_2 = Drawing.new("Line")
  r1_2.Visible = false
  r1_2.Color = Color3.new(1, 1, 1)
  r1_2.Thickness = 1
  r1_2.Transparency = 1
  r52_0[r0_2.UserId] = r1_2
end
local function r55_0()
  -- line: [0, 0] id: 24
  if not r53_0 then
    for r3_24, r4_24 in pairs(r52_0) do
      r4_24.Visible = false
    end
    return 
  end
  for r3_24, r4_24 in pairs(game.Players:GetPlayers()) do
    local r5_24 = r52_0[r4_24.UserId]
    if not r5_24 then
      r54_0(r4_24)
      r5_24 = r52_0[r4_24.UserId]
    end
    if r4_24.Character and r4_24.Character:FindFirstChild("Humanoid") and r4_24.Character:FindFirstChild("HumanoidRootPart") and r4_24 ~= r49_0 and 0 < r4_24.Character.Humanoid.Health then
      local r6_24, r7_24 = r50_0:worldToViewportPoint(r4_24.Character.HumanoidRootPart.Position)
      if r7_24 then
        r5_24.From = Vector2.new(r50_0.ViewportSize.X / 2, r50_0.ViewportSize.Y / 1)
        r5_24.To = Vector2.new(r6_24.X, r6_24.Y)
        if _G.TeamCheck and r4_24.TeamColor == r49_0.TeamColor then
          r5_24.Visible = false
        else
          r5_24.Visible = true
        end
      else
        r5_24.Visible = false
      end
    else
      r5_24.Visible = false
    end
  end
end
r51_0.RenderStepped:Connect(r55_0)
game.Players.PlayerAdded:Connect(function(r0_59)
  -- line: [0, 0] id: 59
  r54_0(r0_59)
end)
game.Players.PlayerRemoving:Connect(function(r0_90)
  -- line: [0, 0] id: 90
  if r52_0[r0_90.UserId] then
    r52_0[r0_90.UserId]:Remove()
    r52_0[r0_90.UserId] = nil
  end
end)
for r59_0, r60_0 in pairs(game.Players:GetPlayers()) do
  r54_0(r60_0)
end
local r56_0 = r31_0:CreateToggle({
  Name = "Tracers",
  CurrentValue = false,
  Flag = "Toggle1",
  Callback = function(r0_40)
    -- line: [0, 0] id: 40
    r53_0 = r0_40
    r55_0()
  end,
})
local r57_0 = r31_0:CreateSection("Other Settings")
local r58_0 = false
local r59_0 = r31_0:CreateToggle({
  Name = "Tool ESP",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_91)
    -- line: [0, 0] id: 91
    r58_0 = r0_91
    local function r1_91(r0_92)
      -- line: [0, 0] id: 92
      for r4_92, r5_92 in pairs(r0_92:GetChildren()) do
        if r5_92:IsA("Tool") then
          return tostring(r5_92.Name)
        end
      end
      return ""
    end
    if r0_91 then
      while r58_0 do
        wait(0)
        local r2_91 = r58_0
        if r2_91 then
          r2_91 = next
          local r3_91, r4_91 = game:GetService("Players"):GetPlayers()
          for r5_91, r6_91 in r2_91, r3_91, r4_91 do
            if r6_91 ~= game:GetService("Players").LocalPlayer and r6_91 and r6_91.Character and r6_91.Character:FindFirstChild("HumanoidRootPart") and r6_91.Character:FindFirstChild("Humanoid") and r6_91.Character:FindFirstChild("Head") then
              if not r6_91.Character.Head:FindFirstChild("ToolsESP") then
                local r7_91 = Instance.new("BillboardGui", r6_91.Character.Head)
                r7_91.Name = "ToolsESP"
                r7_91.AlwaysOnTop = true
                r7_91.Size = UDim2.new(1.2, 0, 1.2, 0)
                local r8_91 = Instance.new("TextLabel", r7_91)
                r8_91.Size = UDim2.new(1, 0, 0.3, 0)
                r8_91.Font = Enum.Font.SourceSans
                r8_91.FontSize = Enum.FontSize.Size18
                r8_91.TextStrokeTransparency = 0
                r8_91.TextStrokeColor3 = Color3.new(0, 0, 0)
                r8_91.BackgroundTransparency = 1
                r8_91.Text = r1_91(r6_91.Character)
                r8_91.TextColor3 = Color3.new(1, 0.6470588235294118, 0)
              elseif r6_91 and r6_91.Character and r6_91.Character:FindFirstChild("HumanoidRootPart") and r6_91.Character:FindFirstChild("Humanoid") and r6_91.Character:FindFirstChild("Head") and r6_91.Character:FindFirstChild("Head"):FindFirstChild("ToolsESP") then
                r6_91.Character:FindFirstChild("Head"):FindFirstChild("ToolsESP").TextLabel.Text = r1_91(r6_91.Character)
              end
            end
          end
        end
      end
    elseif not r0_91 and not r58_0 then
      local r2_91 = next
      local r3_91, r4_91 = game:GetService("Players"):GetPlayers()
      for r5_91, r6_91 in r2_91, r3_91, r4_91 do
        if r6_91 ~= game:GetService("Players").LocalPlayer and r6_91 and r6_91.Character and r6_91.Character:FindFirstChild("HumanoidRootPart") and r6_91.Character:FindFirstChild("Humanoid") and r6_91.Character:FindFirstChild("Head") and r6_91.Character.Head:FindFirstChild("ToolsESP") then
          r6_91.Character.Head.ToolsESP:Destroy()
        end
      end
    end
  end,
})
local r60_0 = false
local r61_0 = r31_0:CreateToggle({
  Name = "Safe ESP",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_17)
    -- line: [0, 0] id: 17
    r60_0 = r0_17
    local function r1_17(r0_18)
      -- line: [0, 0] id: 18
      pcall(function()
        -- line: [0, 0] id: 19
        if r0_18:FindFirstChild("SafeESP") then
          if r0_18:FindFirstChild("Values") and r0_18:FindFirstChild("Values"):FindFirstChild("Broken") and r0_18:FindFirstChild("SafeESP"):FindFirstChild("name") then
            if r0_18.Values.Broken.Value == true then
              r0_18:FindFirstChild("SafeESP"):FindFirstChild("name").TextColor3 = Color3.fromRGB(255, 0, 0)
              r0_18:FindFirstChild("SafeESP"):FindFirstChild("health").Visible = false
            else
              r0_18:FindFirstChild("SafeESP"):FindFirstChild("health").Text = "Health: " .. r0_18:FindFirstChild("Values"):FindFirstChild("Health").Value
              r0_18:FindFirstChild("SafeESP"):FindFirstChild("health").Visible = true
              r0_18:FindFirstChild("SafeESP"):FindFirstChild("name").TextColor3 = Color3.fromRGB(0, 255, 0)
            end
          end
        else
          local r0_19 = Instance.new("BillboardGui", r0_18)
          r0_19.Name = "SafeESP"
          r0_19.AlwaysOnTop = true
          r0_19.Size = UDim2.new(1.2, 0, 1.2, 0)
          local r1_19 = Instance.new("TextLabel", r0_19)
          r1_19.Size = UDim2.new(1, 0, 0.3, 0)
          r1_19.Name = "name"
          r1_19.Font = Enum.Font.SourceSans
          r1_19.FontSize = Enum.FontSize.Size18
          r1_19.TextStrokeTransparency = 0
          r1_19.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
          r1_19.BackgroundTransparency = 1
          local r2_19 = Instance.new("TextLabel", r0_19)
          r2_19.Size = UDim2.new(1, 0, 0.3, 0)
          r2_19.Name = "health"
          r2_19.Font = Enum.Font.SourceSans
          r2_19.FontSize = Enum.FontSize.Size18
          r2_19.TextStrokeTransparency = 0
          r2_19.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
          r2_19.Position = UDim2.new()
          r2_19.BackgroundTransparency = 1
          r2_19.TextColor3 = Color3.fromRGB(0, 255, 0)
          r2_19.Position = UDim2.new(0, 0, 0, 17)
          r2_19.Text = "Health: "
          if r0_18:FindFirstChild("Values") and r0_18:FindFirstChild("Values"):FindFirstChild("Broken") then
            if r0_18.Values.Broken.Value == true then
              r1_19.TextColor3 = Color3.fromRGB(255, 0, 0)
            else
              r1_19.TextColor3 = Color3.fromRGB(0, 255, 0)
            end
          end
          if r0_18.Name:lower():find("smallsafe") then
            r1_19.Text = "Small Safe"
          elseif r0_18.Name:lower():find("mediumsafe") then
            r1_19.Text = "Medium Safe"
          elseif r0_18.Name:lower():find("register") then
            r1_19.Text = "Register"
          elseif r0_18.Name:lower():find("cash") then
            r1_19.Text = "Register"
          end
        end
      end)
    end
    if r0_17 then
      while r60_0 do
        wait(1)
        local r2_17 = r60_0
        if r2_17 then
          r2_17 = pairs
          for r5_17, r6_17 in r2_17(game:GetService("Workspace").Map.BredMakurz:GetChildren()) do
            if r6_17 then
              r1_17(r6_17)
            end
          end
        end
      end
    elseif not r0_17 and not r60_0 then
      for r5_17, r6_17 in pairs(game:GetService("Workspace").Map.BredMakurz:GetChildren()) do
        if r6_17:FindFirstChild("SafeESP") then
          r6_17.SafeESP:Destroy()
        end
      end
    end
  end,
})
local r62_0 = false
local r63_0 = r31_0:CreateToggle({
  Name = "Crate ESP",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_25)
    -- line: [0, 0] id: 25
    r62_0 = r0_25
    if r0_25 then
      while r62_0 do
        wait(1)
        local r1_25 = r62_0
        if r1_25 then
          r1_25 = {}
          local r2_25 = ColorSequenceKeypoint.new(0, Color3.new(1, 0.666667, 0))
          ... = ColorSequenceKeypoint.new(0, Color3.new(1, 0.666667, 0)) -- error: untaken top expr
          -- setlist for #1 failed
          for r5_25, r6_25 in pairs(game.Workspace.Filter.SpawnedPiles:GetChildren()) do
            if r6_25.Name == "C1" and r6_25:FindFirstChild("MeshPart") then
              if r6_25.MeshPart.TextureID == "rbxassetid://11157911882" and not r6_25:FindFirstChild("ESP") then
                local r7_25 = Instance.new("Highlight")
                r7_25.Name = "ESP"
                r7_25.FillColor = Color3.fromRGB(0, 255, 0)
                r7_25.OutlineColor = Color3.fromRGB(0, 255, 0)
                r7_25.Parent = r6_25
              elseif tostring(r6_25.MeshPart.Particle.Color) == "0 1 0.666667 0 0 1 1 0.666667 0 0 " and not r6_25:FindFirstChild("ESP") then
                local r7_25 = Instance.new("Highlight")
                r7_25.Name = "ESP"
                r7_25.FillColor = Color3.fromRGB(255, 255, 0)
                r7_25.OutlineColor = Color3.fromRGB(255, 255, 0)
                r7_25.Parent = r6_25
              end
            end
          end
          for r5_25, r6_25 in pairs(workspace.Debris.VParts:GetChildren()) do
            if r6_25 and r6_25.Name == "SupplyCrate" and r6_25 and not r6_25:FindFirstChild("ESP") then
              local r7_25 = Instance.new("Highlight")
              r7_25.Name = "ESP"
              r7_25.FillColor = Color3.fromRGB(255, 255, 0)
              r7_25.OutlineColor = Color3.fromRGB(255, 255, 0)
              r7_25.Parent = r6_25
            end
          end
          for r5_25, r6_25 in pairs(workspace.Map.MysteryBoxes:GetChildren()) do
            if r6_25 and r6_25.Name == "MysteryBox" and r6_25 and not r6_25:FindFirstChild("ESP") then
              local r7_25 = Instance.new("Highlight")
              r7_25.Name = "ESP"
              r7_25.FillColor = Color3.fromRGB(0, 255, 255)
              r7_25.OutlineColor = Color3.fromRGB(0, 255, 255)
              r7_25.Parent = r6_25
            end
          end
        end
      end
    elseif not r62_0 and not r0_25 then
      for r4_25, r5_25 in pairs(game.Workspace.Filter.SpawnedPiles:GetChildren()) do
        if r5_25.Name == "C1" and r5_25:FindFirstChild("ESP") then
          r5_25.ESP:Destroy()
        end
      end
      for r4_25, r5_25 in pairs(workspace.Debris.VParts:GetChildren()) do
        if r5_25 and r5_25.Name == "SupplyCrate" and r5_25 and r5_25:FindFirstChild("ESP") then
          r5_25.ESP:Destroy()
        end
      end
      for r4_25, r5_25 in pairs(workspace.Map.MysteryBoxes:GetChildren()) do
        if r5_25 and r5_25.Name == "MysteryBox" and r5_25 and r5_25:FindFirstChild("ESP") then
          r5_25.ESP:Destroy()
        end
      end
    end
    -- warn: not visited block [8]
    -- block#8:
    -- r7_25 = Instance.new("Highlight")
    -- r7_25.Name = "ESP"
    -- r7_25.FillColor = Color3.fromRGB(255, 0, 0)
    -- r7_25.OutlineColor = Color3.fromRGB(255, 0, 0)
    -- r7_25.Parent = r6_25
    -- goto label_143
  end,
})
local r64_0 = false
local r65_0 = r31_0:CreateToggle({
  Name = "Dealer ESP",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_46)
    -- line: [0, 0] id: 46
    r64_0 = r0_46
    local function r1_46(r0_47)
      -- line: [0, 0] id: 47
      if r64_0 and r0_46 and not r0_47:FindFirstChild("DealerESP") then
        local r1_47 = Instance.new("Highlight")
        r1_47.Parent = r0_47
        r1_47.FillColor = Color3.new(1, 1, 1)
        r1_47.Name = "DealerESP"
        if r0_47.Name == "ArmoryDealer" then
          r1_47.FillColor = Color3.fromRGB(153, 204, 255)
          r1_47.OutlineColor = Color3.fromRGB(153, 204, 255)
        elseif r0_47.Name == "Dealer" then
          r1_47.FillColor = Color3.fromRGB(153, 255, 153)
          r1_47.OutlineColor = Color3.fromRGB(153, 255, 153)
        end
      end
    end
    if r0_46 then
      while r64_0 do
        wait(0.01)
        if r0_46 then
          local r2_46 = pairs
          for r5_46, r6_46 in r2_46(workspace.Map.Shopz:GetChildren()) do
            if r6_46.Name == "Dealer" or r6_46.Name == "ArmoryDealer" then
              r1_46(r6_46)
            end
          end
        end
      end
    else
      for r5_46, r6_46 in pairs(workspace.Map.Shopz:GetChildren()) do
        if (r6_46.Name == "Dealer" or r6_46.Name == "ArmoryDealer") and r6_46:FindFirstChild("DealerESP") then
          r6_46:FindFirstChild("DealerESP"):Destroy()
        end
      end
    end
  end,
})
local r66_0 = r12_0:CreateTab("ZenWare Misc", nil)
local r67_0 = r66_0:CreateSection("ZenWare Movement")
local r68_0 = 1.1
local r69_0 = false
local r70_0 = r66_0:CreateToggle({
  Name = "Speed",
  CurrentValue = false,
  Flag = "",
  Callback = function(r0_11)
    -- line: [0, 0] id: 11
    r69_0 = r0_11
    getgenv().Speed = r68_0
    local r1_11 = game:GetService("Players").LocalPlayer
    local r2_11 = r1_11.Character
    local r3_11 = r2_11 and r2_11:FindFirstChildWhichIsA("Humanoid")
    local r4_11 = game:GetService("RunService").Heartbeat
    if r0_11 then
      while r69_0 and r2_11 and r3_11 do
        local r5_11 = r3_11.Parent
        if r5_11 then
          wait()
          r5_11 = r69_0
          if r5_11 and r0_11 then
            r5_11 = getgenv()
            r5_11.Speed = r68_0
            r5_11 = r1_11.Character
            if r5_11 then
              r5_11 = r1_11.Character:FindFirstChildWhichIsA("Humanoid")
              if r5_11 then
                r2_11 = r1_11.Character
              end
            end
            r5_11 = r4_11:Wait()
            if r3_11.MoveDirection.Magnitude > 0 then
              r2_11:TranslateBy(r3_11.MoveDirection * tonumber(getgenv().Speed) * r5_11 * 10)
            else
              r2_11:TranslateBy(r3_11.MoveDirection * r5_11 * 10)
            end
          end
        else
          break
        end
      end
    end
  end,
})
local r71_0 = r66_0:CreateSlider({
  Name = "Speed",
  Range = {
    1,
    7
  },
  Increment = 0.1,
  Suffix = "Speed",
  CurrentValue = 1.1,
  Flag = "",
  Callback = function(r0_1)
    -- line: [0, 0] id: 1
    r68_0 = r0_1
  end,
})
local r72_0 = r66_0:CreateSlider({
  Name = "Gravity",
  Range = {
    25,
    196
  },
  Increment = 1,
  Suffix = "Gravity",
  CurrentValue = 196,
  Flag = "SliderGravity",
  Callback = function(r0_20)
    -- line: [0, 0] id: 20
    print("Slider Callback Triggered!")
    print("Slider adjusted to Gravity value: " .. tostring(r0_20))
    local r1_20, r2_20 = pcall(function()
      -- line: [0, 0] id: 21
      game.Workspace.Gravity = r0_20
    end)
    if not r1_20 then
      print("Error setting gravity: " .. r2_20)
    else
      print("Gravity successfully set to: " .. tostring(r0_20))
    end
  end,
})
local r75_0 = game:GetService("ReplicatedStorage"):FindFirstChild("Values"):FindFirstChild("FinishSpeedMulti")
local r76_0 = r66_0:CreateSlider({
  Name = "Finish/Stomp Speed",
  Range = {
    0,
    1.8
  },
  Increment = 0.1,
  Suffix = "Speed",
  CurrentValue = r75_0.Value,
  Flag = "FinishSpeedMultiplier",
  Callback = function(r0_22)
    -- line: [0, 0] id: 22
    r75_0.Value = r0_22
  end,
})
local r77_0 = r66_0:CreateSection("Strafe")
local r78_0 = game:GetService("Players")
local r79_0 = game:GetService("RunService")
local r80_0 = r78_0.LocalPlayer
local r81_0 = 4
local r82_0 = 5
local r83_0 = false
local r84_0 = nil
local r85_0 = nil
local function r86_0()
  -- line: [0, 0] id: 60
  local r1_60 = math.huge
  local r0_60 = nil	-- notice: implicit variable refs by block#[7]
  for r5_60, r6_60 in ipairs(r78_0:GetPlayers()) do
    if r6_60 ~= r80_0 and r6_60.Character and r6_60.Character:FindFirstChild("HumanoidRootPart") then
      local r7_60 = (r80_0.Character.HumanoidRootPart.Position - r6_60.Character.HumanoidRootPart.Position).magnitude
      if r7_60 < r1_60 then
        r1_60 = r7_60
        r0_60 = r6_60
      end
    end
  end
  return r0_60
end
local function r87_0()
  -- line: [0, 0] id: 6
  if r85_0 then
    r85_0:Disconnect()
  end
  local r0_6 = 0
  r85_0 = r79_0.RenderStepped:Connect(function(r0_7)
    -- line: [0, 0] id: 7
    if r83_0 and r84_0 and r84_0.Character and r84_0.Character:FindFirstChild("HumanoidRootPart") then
      local r2_7 = r84_0.Character.HumanoidRootPart.Position
      r0_6 = r0_6 + r82_0 * r0_7
      r80_0.Character.HumanoidRootPart.CFrame = CFrame.new(r2_7 + Vector3.new(r81_0 * math.cos(r0_6), 0, r81_0 * math.sin(r0_6)), r2_7)
      local r5_7 = r80_0.Character:FindFirstChildOfClass("Humanoid")
      if r5_7 then
        r5_7.PlatformStand = true
      end
      local r6_7 = r84_0.Character:FindFirstChildOfClass("Humanoid")
      if r6_7 and r6_7.Health < 15 then
        r83_0 = false
        r84_0 = nil
        print("Target player\'s health is below 15. Stopping.")
      end
    else
      local r1_7 = r80_0.Character:FindFirstChildOfClass("Humanoid")
      if r1_7 then
        r1_7.PlatformStand = false
      end
      if r85_0 then
        r85_0:Disconnect()
        r85_0 = nil
      end
    end
  end)
end
local r88_0 = r66_0:CreateToggle({
  Name = "Strafe Around Nearest Player",
  CurrentValue = false,
  Flag = "Toggle1",
  Callback = function(r0_35)
    -- line: [0, 0] id: 35
    r83_0 = r0_35
    print("Strafing around nearest player:", r83_0)
    if r83_0 then
      r84_0 = r86_0()
      if r84_0 then
        r87_0()
      else
        r83_0 = false
        print("No valid target player found.")
      end
    elseif r85_0 then
      r85_0:Disconnect()
      r85_0 = nil
    end
  end,
})
local r89_0 = r66_0:CreateSlider({
  Name = "Strafe Radius",
  Range = {
    1,
    10
  },
  Increment = 1,
  Suffix = "Units",
  CurrentValue = r81_0,
  Flag = "RadiusSlider",
  Callback = function(r0_65)
    -- line: [0, 0] id: 65
    r81_0 = r0_65
    print("Strafe radius set to:", r81_0)
  end,
})
local r90_0 = r66_0:CreateSlider({
  Name = "Strafe Speed",
  Range = {
    1,
    10
  },
  Increment = 1,
  Suffix = "Speed",
  CurrentValue = r82_0,
  Flag = "SpeedSlider",
  Callback = function(r0_5)
    -- line: [0, 0] id: 5
    r82_0 = r0_5
    print("Strafe speed set to:", r82_0)
  end,
})
r80_0.CharacterAdded:Connect(function(r0_53)
  -- line: [0, 0] id: 53
  r0_53:WaitForChild("HumanoidRootPart")
  if r83_0 then
    r84_0 = r86_0()
    if r84_0 then
      r87_0()
    end
  end
end)
print("Strafe script with toggle and sliders loaded")
local r91_0 = r66_0:CreateSection("FollowPlayer")
local r92_0 = 3
local r93_0 = r66_0:CreateSlider({
  Name = "Follow Distance",
  Range = {
    1,
    5
  },
  Increment = 0.1,
  Suffix = "Units",
  CurrentValue = r92_0,
  Flag = "Slider1",
  Callback = function(r0_37)
    -- line: [0, 0] id: 37
    r92_0 = r0_37
  end,
})
local r94_0 = game.Players.LocalPlayer
local r95_0 = r94_0.Character or r94_0.CharacterAdded:Wait()
local r96_0 = r95_0:WaitForChild("HumanoidRootPart")
local r97_0 = false
local r98_0 = 0.001
local r99_0 = nil
r94_0.CharacterAdded:Connect(function(r0_68)
  -- line: [0, 0] id: 68
  r95_0 = r0_68
  r96_0 = r95_0:WaitForChild("HumanoidRootPart")
end)
local function r101_0()
  -- line: [0, 0] id: 52
  local r1_52 = math.huge
  local r0_52 = nil	-- notice: implicit variable refs by block#[9, 10]
  for r5_52, r6_52 in ipairs(game.Players:GetPlayers()) do
    if r6_52 ~= r94_0 and r6_52.Character and r6_52.Character:FindFirstChild("HumanoidRootPart") then
      local r7_52 = r6_52.Character:FindFirstChild("HumanoidRootPart")
      local r8_52 = r6_52.Character:FindFirstChildOfClass("Humanoid")
      if r8_52 and 15 <= r8_52.Health then
        local r9_52 = (r96_0.Position - r7_52.Position).magnitude
        if r9_52 < r1_52 then
          r1_52 = r9_52
          r0_52 = r6_52
        end
      end
    end
  end
  if r0_52 then
    r99_0 = r0_52
    local r2_52 = r0_52.Character:FindFirstChild("HumanoidRootPart")
    r96_0.CFrame = CFrame.new(r2_52.Position - r2_52.CFrame.LookVector * r92_0, r2_52.Position)
  end
end
local function r102_0()
  -- line: [0, 0] id: 54
  if r99_0 and r99_0.Character and r99_0.Character:FindFirstChild("HumanoidRootPart") then
    local r0_54 = r99_0.Character:FindFirstChild("HumanoidRootPart")
    local r1_54 = r99_0.Character:FindFirstChild("Head")
    if r1_54 then
      r96_0.CFrame = CFrame.new(r1_54.Position + Vector3.new(0, 3, 0), r0_54.Position)
    end
  end
end
local r103_0 = r66_0:CreateToggle({
  Name = "Enable Follow from Behind",
  CurrentValue = false,
  Flag = "Toggle1",
  Callback = function(r0_73)
    -- line: [0, 0] id: 73
    if r0_73 then
      r97_0 = true
      while r97_0 do
        local r1_73 = r99_0
        if r1_73 then
          r1_73 = r99_0.Character
          if r1_73 then
            r1_73 = r99_0.Character:FindFirstChildOfClass("Humanoid")
            if r1_73 then
              r1_73 = r99_0.Character:FindFirstChildOfClass("Humanoid")
              if r1_73 and r1_73.Health < 15 then
                r97_0 = false
                r102_0()
              else
                r101_0()
              end
            end
          end
        else
          r101_0()
        end
        wait(r98_0)
      end
    else
      r97_0 = false
    end
  end,
})
game:GetService("RunService").RenderStepped:Connect(function()
  -- line: [0, 0] id: 26
  if r97_0 and r99_0 and r99_0.Character and r99_0.Character:FindFirstChildOfClass("Humanoid") then
    local r0_26 = r99_0.Character:FindFirstChildOfClass("Humanoid")
    if r0_26 and r0_26.Health < 15 then
      r97_0 = false
      r102_0()
    else
      r101_0()
    end
  end
end)
local r104_0 = r66_0:CreateSection("Bang")
local r105_0 = 3
local r106_0 = 1.3
local r107_0 = 4
local r108_0 = game.Players.LocalPlayer
local r109_0 = r108_0.Character or r108_0.CharacterAdded:Wait()
local r110_0 = r109_0:WaitForChild("HumanoidRootPart")
local r111_0 = false
local r112_0 = nil
local r113_0 = false
local r114_0 = 1
local r115_0 = 0.1
local r116_0 = Instance.new("Sound")
r116_0.SoundId = "rbxassetid://6892830182"
r116_0.Volume = 1
r116_0.Parent = r109_0
local r117_0 = Instance.new("Sound")
r117_0.SoundId = "rbxassetid://9125702141"
r117_0.Volume = 1
r117_0.Parent = r109_0
r108_0.CharacterAdded:Connect(function(r0_16)
  -- line: [0, 0] id: 16
  r109_0 = r0_16
  r110_0 = r109_0:WaitForChild("HumanoidRootPart")
  r116_0.Parent = r109_0
  r117_0.Parent = r109_0
end)
local function r119_0()
  -- line: [0, 0] id: 13
  if r112_0 and r112_0.Character and r112_0.Character:FindFirstChild("HumanoidRootPart") then
    local r0_13 = r112_0.Character:FindFirstChild("HumanoidRootPart")
    r110_0.CFrame = CFrame.new(r0_13.Position - r0_13.CFrame.LookVector * r105_0, r0_13.Position)
  end
end
local function r120_0()
  -- line: [0, 0] id: 79
  if r112_0 and r112_0.Character and r112_0.Character:FindFirstChild("HumanoidRootPart") then
    local r0_79 = r112_0.Character:FindFirstChild("HumanoidRootPart")
    local r1_79 = r112_0.Character:FindFirstChild("Head")
    if r1_79 then
      r110_0.CFrame = CFrame.new(r1_79.Position + Vector3.new(0, 3, 0), r0_79.Position)
    end
  end
end
local r121_0 = r66_0:CreateToggle({
  Name = "Bang",
  CurrentValue = false,
  Flag = "Toggle1",
  Callback = function(r0_3)
    -- line: [0, 0] id: 3
    if r0_3 then
      r111_0 = true
      r113_0 = true
      local r1_3 = nil
      local r2_3 = math.huge
      for r6_3, r7_3 in ipairs(game.Players:GetPlayers()) do
        if r7_3 ~= r108_0 and r7_3.Character and r7_3.Character:FindFirstChild("HumanoidRootPart") then
          local r8_3 = r7_3.Character:FindFirstChild("HumanoidRootPart")
          local r9_3 = r7_3.Character:FindFirstChildOfClass("Humanoid")
          if r9_3 and 15 <= r9_3.Health then
            local r10_3 = (r110_0.Position - r8_3.Position).magnitude
            if r10_3 < r2_3 then
              r2_3 = r10_3
              r1_3 = r7_3
            end
          end
        end
      end
      r112_0 = r1_3
      coroutine.wrap(function()
        -- line: [0, 0] id: 4
        while r113_0 do
          local r0_4 = r111_0
          if r0_4 then
            r105_0 = r105_0 + r115_0 * r114_0
            r0_4 = r105_0
            if r107_0 <= r0_4 then
              r105_0 = r107_0
              r0_4 = -1
              r114_0 = r0_4
            else
              r0_4 = r105_0
              if r0_4 <= r106_0 then
                r105_0 = r106_0
                r114_0 = 1
                r117_0:Play()
                r116_0:Play()
              end
            end
          end
          wait(0.001)
        end
      end)()
    else
      r111_0 = false
      r113_0 = false
    end
  end,
})
local r122_0 = r66_0:CreateSlider({
  Name = "Bang Speed",
  Range = {
    0.1,
    1
  },
  Increment = 0.1,
  Suffix = "Speed",
  CurrentValue = r115_0,
  Flag = "Slider1",
  Callback = function(r0_49)
    -- line: [0, 0] id: 49
    r115_0 = r0_49
  end,
})
game:GetService("RunService").RenderStepped:Connect(function()
  -- line: [0, 0] id: 39
  if r111_0 then
    if r112_0 and r112_0.Character and r112_0.Character:FindFirstChildOfClass("Humanoid") then
      local r0_39 = r112_0.Character:FindFirstChildOfClass("Humanoid")
      if r0_39 and r0_39.Health < 15 then
        r111_0 = false
        r120_0()
      else
        r119_0()
      end
    else
      r111_0 = false
    end
  end
end)
local r123_0 = r66_0:CreateSection("Spin")
local r124_0 = game:GetService("Players")
local r125_0 = game:GetService("RunService")
local r126_0 = r124_0.LocalPlayer
local r127_0 = 30
local r128_0 = false
local function r129_0()
  -- line: [0, 0] id: 76
  local r0_76 = r126_0.Character or r126_0.CharacterAdded:Wait()
  local r1_76 = r0_76:WaitForChild("HumanoidRootPart")
  local r2_76 = r0_76:WaitForChild("Humanoid")
  local r3_76 = 0
  print("Initializing spinning logic...")
  local r4_76 = nil
  r4_76 = r125_0.RenderStepped:Connect(function(r0_77)
    -- line: [0, 0] id: 77
    if r128_0 then
      r3_76 = r3_76 + r127_0 * r0_77
      r1_76.CFrame = CFrame.new(r1_76.Position) * CFrame.Angles(0, r3_76, 0)
    end
    if r2_76.Health < 15 then
      r128_0 = false
    end
  end)
  r0_76.AncestryChanged:Connect(function(r0_78, r1_78)
    -- line: [0, 0] id: 78
    if not r1_78 then
      r4_76:Disconnect()
    end
  end)
end
local function r130_0(r0_88)
  -- line: [0, 0] id: 88
  print("Character added, initializing spinning...")
  local r1_88 = r0_88:WaitForChild("HumanoidRootPart")
  r129_0()
end
r126_0.CharacterAdded:Connect(r130_0)
if r126_0.Character then
  r130_0(r126_0.Character)
end
local r131_0 = r66_0:CreateToggle({
  Name = "Spin Toggle",
  CurrentValue = false,
  Flag = "Toggle1",
  Callback = function(r0_48)
    -- line: [0, 0] id: 48
    r128_0 = r0_48
    print("Spinning set to:", r128_0)
  end,
})
local r132_0 = r66_0:CreateSlider({
  Name = "Spin Speed",
  Range = {
    1,
    100
  },
  Increment = 1,
  Suffix = "degrees/sec",
  CurrentValue = r127_0,
  Flag = "Slider1",
  Callback = function(r0_34)
    -- line: [0, 0] id: 34
    r127_0 = r0_34
    print("Spin speed set to:", r127_0)
  end,
})
local r133_0 = r66_0:CreateSection("ZenWare Vision")
local r134_0 = r66_0:CreateSlider({
  Name = "Custom Day Time",
  Range = {
    1,
    24
  },
  Increment = 1,
  Suffix = ": 00",
  CurrentValue = 12,
  Flag = "Slider1",
  Callback = function(r0_38)
    -- line: [0, 0] id: 38
    local r3_38 = game:GetService("ReplicatedStorage"):FindFirstChild("Values"):FindFirstChild("TimeState")
    r3_38.Value = r0_38
    r3_38.Enabled.Value = true
  end,
})
local r135_0 = r66_0:CreateSlider({
  Name = "Max CameraZoom Distance",
  Range = {
    10,
    250
  },
  Increment = 2,
  Suffix = "Distance",
  CurrentValue = 10,
  Flag = "Slider1",
  Callback = function(r0_23)
    -- line: [0, 0] id: 23
    game.Players.LocalPlayer.CameraMaxZoomDistance = r0_23
  end,
})
local r136_0 = r66_0:CreateDropdown({
  Name = "Camera Mode",
  Options = {
    "Zoom",
    "Invisicam"
  },
  CurrentOption = {
    "Zoom"
  },
  MultipleOptions = false,
  Flag = "Dropdown1",
  Callback = function(r0_12)
    -- line: [0, 0] id: 12
    for r4_12, r5_12 in r0_12, nil, nil do
      game.Players.LocalPlayer.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode[r5_12]
    end
  end,
})
local r137_0 = r66_0:CreateSection("ZenWare Combat")
local r138_0 = r66_0:CreateButton({
  Name = "WallBang",
  Callback = function()
    -- line: [0, 0] id: 27
    game:service("Workspace"):FindFirstChild("Map"):FindFirstChild("Parts"):FindFirstChild("M_Parts").Parent = game:service("Workspace"):FindFirstChild("Characters")
  end,
})
local r139_0 = r66_0:CreateButton({
  Name = "Admin Protection (Auto leave when Staff joins the server)",
  Callback = function()
    -- line: [0, 0] id: 8
    local r0_8 = {
      "tabootvcat",
      "Revenantic",
      "Saabor",
      "MoIitor",
      "IAmUnderAMask",
      "SheriffGorji",
      "xXFireyScorpionXx",
      "LoChips",
      "DeliverCreations",
      "TDXiswinning",
      "TZZV",
      "FelixVenue",
      "SIEGFRlED",
      "ARRYvvv",
      "z_papermoon",
      "Malpheasance",
      "ModHandIer",
      "valphex",
      "J_anday",
      "tvdisko",
      "yIlehs",
      "DeliverCreations",
      "COLOSSUSBUILTOFSTEEL",
      "SeizedHolder",
      "r3shape",
      "RVVZ",
      "adurize",
      "codedcosmetics",
      "QuantumCaterpillar",
      "FractalHarmonics",
      "GalacticSculptor",
      "oTheSilver",
      "Kretacaous",
      "icarus_xs1goliath",
      "GlamorousDradon",
      "rainjeremy",
      "parachuter2000",
      "faintermercury",
      "harht",
      "Sansek1252",
      "Snorpuwu",
      "BenAzoten",
      "Cand1ebox",
      "KeenlyAware",
      "mrzued",
      "BruhmanVIII",
      "Nystesia",
      "fausties",
      "zateopp",
      "Iordnabi",
      "ReviveTheDevil",
      "jake_jpeg",
      "UncrossedMeat3888",
      "realpenyy",
      "karateeeh",
      "JayyMlg",
      "Lo_Chips",
      "Avelosky",
      "king_ab09",
      "TigerLe123",
      "Dalvanuis",
      "MoIitor",
      "FelixVenue",
      "iSonMillions"
    }
    for r4_8 = 1, #r0_8, 1 do
      r0_8[r4_8] = string.lower(r0_8[r4_8])
    end
    local function r1_8(r0_9)
      -- line: [0, 0] id: 9
      if table.find(r0_8, string.lower(r0_9.Name)) then
        game.Players.LocalPlayer:Kick("Stinky Staff joined the server - ZenWare")
      end
    end
    local function r2_8()
      -- line: [0, 0] id: 10
      for r3_10, r4_10 in ipairs(game.Players:GetPlayers()) do
        r1_8(r4_10)
      end
    end
    game.Players.PlayerAdded:Connect(r1_8)
    r2_8()
  end,
})
local function r140_0(r0_36)
  -- line: [0, 0] id: 36
  local r1_36 = {}
  for r5_36, r6_36 in ipairs(r0_36:GetDescendants()) do
    if r6_36:IsA("BasePart") then
      if not r1_36[r6_36] then
        r1_36[r6_36] = r6_36.Material
      end
      r6_36.Transparency = 0.5
      r6_36.Material = Enum.Material.SmoothPlastic
      r6_36.CanCollide = false
      if r6_36.Name == "DFrame" then
        r6_36.Transparency = 1
        r6_36.CanCollide = false
      end
    end
  end
  for r5_36, r6_36 in pairs(r1_36) do
    if r5_36 and r5_36:IsA("BasePart") then
      r5_36.Material = r6_36
    end
  end
end
local function r141_0(r0_74)
  -- line: [0, 0] id: 74
  if r0_74:IsA("Model") then
    r140_0(r0_74)
  end
end
local r142_0 = r66_0:CreateButton({
  Name = "Anti Doors",
  Callback = function()
    -- line: [0, 0] id: 50
    local r0_50 = game.Workspace.Map:FindFirstChild("Doors")
    if r0_50 then
      for r4_50, r5_50 in ipairs(r0_50:GetChildren()) do
        if r5_50:IsA("Model") then
          r140_0(r5_50)
        end
      end
      r0_50.ChildAdded:Connect(r141_0)
      print("Existing and new doors will now be semi-transparent, non-collidable, and DFrame parts will be invisible.")
    else
      print("No Doors folder found in Map.")
    end
  end,
})
local r143_0 = r66_0:CreateButton({
  Name = "Remove BarbedWire",
  Callback = function()
    -- line: [0, 0] id: 75
    local r0_75 = game.Workspace.Filter.Parts.F_Parts
    if r0_75 and r0_75:IsA("Folder") then
      for r4_75, r5_75 in ipairs(r0_75:GetChildren()) do
        if r5_75:IsA("Folder") then
          r5_75:Destroy()
        end
      end
      print("Folders in F_Parts have been deleted.")
    else
      warn("F_Parts folder does not exist or is not a folder.")
    end
  end,
})
local r144_0 = r66_0:CreateButton({
  Name = "Fullbright",
  Callback = function()
    -- line: [0, 0] id: 80
    pcall(function()
      -- line: [0, 0] id: 81
      local r0_81 = game:GetService("Lighting")
      r0_81.Ambient = Color3.fromRGB(255, 255, 255)
      r0_81.Brightness = 1
      r0_81.FogEnd = 10000000000
      for r4_81, r5_81 in pairs(r0_81:GetDescendants()) do
        if r5_81:IsA("BloomEffect") or r5_81:IsA("BlurEffect") or r5_81:IsA("ColorCorrectionEffect") or r5_81:IsA("SunRaysEffect") then
          r5_81.Enabled = false
        end
      end
      r0_81.Changed:Connect(function()
        -- line: [0, 0] id: 83
        r0_81.Ambient = Color3.fromRGB(255, 255, 255)
        r0_81.Brightness = 1
        r0_81.FogEnd = 10000000000
      end)
      spawn(function()
        -- line: [0, 0] id: 82
        local r0_82 = game:GetService("Players").LocalPlayer.Character
        while wait() do
          repeat
            wait()
          until r0_82 ~= nil
          local r1_82 = r0_82.HumanoidRootPart:FindFirstChildWhichIsA("PointLight")
          if not r1_82 then
            r1_82 = Instance.new("PointLight", r0_82.HumanoidRootPart)
            r1_82.Brightness = 1
            r1_82.Range = 60
          end
        end
      end)
    end)
  end,
})
local r145_0 = r66_0:CreateButton({
  Name = "Auto Lockpick",
  Callback = function()
    -- line: [0, 0] id: 93
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Iceyze/crim-autolockpick/main/main.lua"))()
  end,
})
local r146_0 = game:GetService("TweenService")
local r147_0 = functions or {}
r147_0.nofalldamageF = r147_0.nofalldamageF or false
local r148_0 = r66_0:CreateToggle({
  Name = "No Fall Damage Toggle",
  CurrentValue = false,
  Flag = "Toggle1",
  Callback = function(r0_84)
    -- line: [0, 0] id: 84
    local r1_84 = game.Players.LocalPlayer
    local r2_84 = r1_84.Character or r1_84.CharacterAdded:Wait()
    local r3_84 = nil	-- notice: implicit variable refs by block#[5, 6]
    if r0_84 then
      r3_84 = r147_0.nofalldamageF
      if not r3_84 then
        r147_0.nofalldamageF = true
        r3_84 = Instance.new("Frame")
        nofalldamegeinfo1 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
        nofalldamageanim1 = r146_0:Create(r3_84, nofalldamegeinfo1, {
          Position = UDim2.new(0.59, 0, 0.071, 0),
        })
        nofalldamageanim1:Play()
        nofalldamageanim1.Completed:Connect(function()
          -- line: [0, 0] id: 86
          r3_84.BackgroundColor3 = Color3.new(0.14902, 1, 0)
        end)
        local r4_84 = Instance.new("ForceField")
        r4_84.Parent = r2_84
        r4_84.Visible = false
        r1_84.CharacterAdded:Connect(function(r0_85)
          -- line: [0, 0] id: 85
          if r147_0.nofalldamageF then
            local r1_85 = Instance.new("ForceField")
            r1_85.Parent = r0_85
            r1_85.Visible = false
          end
        end)
        -- close: r3_84
      end
    else
      r3_84 = r147_0
      r3_84 = r3_84.nofalldamageF
      if r3_84 then
        r3_84 = r147_0
        r3_84.nofalldamageF = false
        r3_84 = Instance
        r3_84 = r3_84.new
        r3_84 = r3_84("Frame")
        local r5_84 = r146_0:Create(r3_84, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
          Position = UDim2.new(0.046, 0, 0.071, 0),
        })
        r5_84:Play()
        r5_84.Completed:Connect(function()
          -- line: [0, 0] id: 87
          r3_84.BackgroundColor3 = Color3.new(1, 0, 0)
        end)
        local r6_84 = r2_84:FindFirstChildOfClass("ForceField")
        if r6_84 then
          r6_84:Destroy()
        end
        -- close: r3_84
      end
    end
  end,
})
local r149_0 = r66_0:CreateButton({
  Name = "Fling (Credits to scripter)",
  Callback = function()
    -- line: [0, 0] id: 56
    loadstring(game:HttpGet("https://raw.githubusercontent.com/sauga77kjk/RobloxExploitRepository/main/TouchFLING"))()
  end,
})
local r150_0 = r12_0:CreateTab("Credits", nil)
