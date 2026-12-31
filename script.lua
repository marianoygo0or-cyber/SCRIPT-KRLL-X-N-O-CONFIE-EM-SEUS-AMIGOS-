-- KRLL X V18.28 - BLOCO 1/13
local P = game:GetService("Players")
local R = game:GetService("RunService")
local U = game:GetService("UserInputService")
local T = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local MarketplaceService = game:GetService("MarketplaceService")
local lp = P.LocalPlayer
local pg = lp:WaitForChild("PlayerGui")
local Camera = workspace.CurrentCamera
local Conexoes = {}
local rodando = true
local function Conectar(ev, fn) local c = ev:Connect(fn) table.insert(Conexoes, c) return c end
local function LimparConexoes() rodando = false for _, c in ipairs(Conexoes) do pcall(function() if c and typeof(c)=="RBXScriptConnection" then c:Disconnect() end end) end Conexoes = {} end
pcall(function() if pg:FindFirstChild("KRLLX_UI") then pg.KRLLX_UI:Destroy() end local h = gethui and gethui() if h and h:FindFirstChild("KRLLX_UI") then h.KRLLX_UI:Destroy() end end)
sg = Instance.new("ScreenGui")
sg.Name = "KRLLX_UI" sg.IgnoreGuiInset = true sg.ResetOnSpawn = false sg.DisplayOrder = 100
pcall(function() sg.ScreenInsets = Enum.ScreenInsets.None sg.ClipToDeviceSafeArea = false end)
sg.Parent = pg
function C(cl, pr, pa) local o = Instance.new(cl) for k, v in pairs(pr) do o[k] = v end o.Parent = pa return o end
TC = Color3.fromRGB(140,75,255) TC_LIGHT = Color3.fromRGB(210,185,255) TC_GLOW = Color3.fromRGB(175,95,255)
W = Color3.new(1,1,1) DB = Color3.fromRGB(4,4,7) WIN_BG = Color3.fromRGB(6,6,9)
WIN_BG_TOP = Color3.fromRGB(11,9,18) WIN_BG_BOT = Color3.fromRGB(4,4,7) WIN_TRANS = 0.04
TAB_BG = Color3.fromRGB(14,13,22) HOVER_BG = Color3.fromRGB(32,24,54) BOX_BG = Color3.fromRGB(11,11,17)
ACCENT = Color3.fromRGB(196,47,240) PURPLE_MAIN = Color3.fromRGB(157,78,221) PURPLE_BRIGHT = Color3.fromRGB(192,132,252)
SCROLL_COL = Color3.fromRGB(157,78,221) LINK_BLUE = Color3.fromRGB(88,160,255) JOIN_GREEN = Color3.fromRGB(82,224,112)
JOIN_HOVER = Color3.fromRGB(110,240,140) TEXT_MUTED = Color3.fromRGB(152,156,174)
AMARELO = Color3.fromRGB(255,220,50) VERMELHO = Color3.fromRGB(255,80,80) VERDE = Color3.fromRGB(80,255,120) DOURADO = Color3.fromRGB(255,180,40)
WIN_W, WIN_H = 540, 310 BAR_W, BAR_H = 380, 16 BAR_TRANS = 0.12 HDR_H = 42
estado = "fechado" savedMbPos = UDim2.new(0.5,-BAR_W/2,0,42) savedMfPos = nil mfTween = nil animToken = 0
velocidadeAtual = 13.2 puloAtual = 50 autoFarmAtivo = false slotsMaximo = 8 noclipAtivo = false antiJumpscareAtivo = false
mapName = game.Name gameId = game.PlaceId if gameId == 0 then gameId = game.GameId end
local ok, gi = pcall(function() return MarketplaceService:GetProductInfo(gameId) end)
if ok and gi and gi.Name and gi.Name ~= "" then mapName = gi.Name end
if not mapName or mapName == "" then mapName = nil end
POKE_ID = "rbxassetid://130448597748330" TOP_PANEL_ID = "rbxassetid://114859229892990" BOT_PANEL_ID = "rbxassetid://100138237680155"
INVITE = "https://discord.gg/krllx"
Lang = "pt"
L_UI = {
pt = {creditos="Creditos",principal="Principal",esp="ESP",autofarm="Auto Farm",teleporte="Teleporte",tempo="INFORMACOES",desc="Hub pra varios mapas em desenvolvimento. Equipe KRLL X fazendo updait por semana. Bem vindo a KRLL X",online="Jogadores online",loading="Carregando...",vel="Velocidade",pulo="Pulo",fullbright="Fullbright",fullbright_d="Ilumina tudo",antileg="Anti Lag",antileg_d="Remove efeitos para performance",noclip="Noclip",noclip_d="Atravessa paredes",antiJump="ANTI JUMPSCARE",antiJumpDesc="Bloqueia sustos (GUI + rosto 3D + som)",espPlayers="ESP Players",espPlayers_d="Destaca outros jogadores",espStalker="ESP Stalker",espStalker_d="Destaca o Stalker",espObjetos="ESP Objetos",espObjetos_d="Destaca itens (amarelo)",rayx="Ray-X",rayx_d="Transparencia das paredes",autoFarmItens="Auto Farm Itens",autoFarmItensDesc="Pega itens, larga no elevador, para na meta",slotsMax="Slots Maximo",slotsDesc="8 slots (itens grandes = 2)"},
en = {creditos="Credits",principal="Main",esp="ESP",autofarm="Auto Farm",teleporte="Teleport",tempo="INFO",desc="Hub for multiple maps. KRLL X team.",online="Players online",loading="Loading...",vel="Speed",pulo="Jump",fullbright="Fullbright",fullbright_d="Light up map",antileg="Anti Lag",antileg_d="Remove effects",noclip="Noclip",noclip_d="Clip walls",antiJump="ANTI JUMPSCARE",antiJumpDesc="Blocks scares",espPlayers="ESP Players",espPlayers_d="Mark players",espStalker="ESP Stalker",espStalker_d="Mark Stalker",espObjetos="ESP Objects",espObjetos_d="Mark items",rayx="X-Ray",rayx_d="Wall transparency",autoFarmItens="Auto Farm Items",autoFarmItensDesc="Grabs, drops, stops at goal",slotsMax="Max Slots",slotsDesc="8 slots"}
}
function getT(k) return L_UI[Lang][k] or k end
local frames = 0 local lastTime = os.clock()
tabIcons = {creditos="rbxassetid://108257502910949",principal="rbxassetid://73672364355291",esp="rbxassetid://109715023501388",autofarm="rbxassetid://112583377525392",teleporte="rbxassetid://112583377525392"}
tabNames = {"creditos","principal","esp","autofarm","teleporte"}
function PressScale(btn, alvo) local sc = C("UIScale",{Scale=1},btn) Conectar(btn.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then T:Create(sc,TweenInfo.new(0.08,Enum.EasingStyle.Sine),{Scale=alvo or 0.96}):Play() end end) Conectar(btn.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then T:Create(sc,TweenInfo.new(0.12,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play() end end) end
function AddPurpleStroke(obj, trans, thick) local st = C("UIStroke",{Color=PURPLE_MAIN,Thickness=thick or 1,Transparency=trans or 0.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},obj) local g = Instance.new("UIGradient") g.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,PURPLE_BRIGHT),ColorSequenceKeypoint.new(0.5,PURPLE_MAIN),ColorSequenceKeypoint.new(1,ACCENT)}) g.Rotation = 45 g.Parent = st return st end
-- KRLL X V18.28 - BLOCO 2/13
ig = C("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(24,10,48),BackgroundTransparency=1,ZIndex=10000},sg)
function makeEdgeGlow(rot, height, isBottom)
    local f = C("Frame",{Size=UDim2.new(1,0,0,height),Position=isBottom and UDim2.new(0,0,1,0) or UDim2.new(0,0,0,0),AnchorPoint=isBottom and Vector2.new(0,1) or Vector2.new(0,0),BackgroundColor3=W,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=10001},ig)
    local g = Instance.new("UIGradient") g.Rotation = rot
    g.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,TC_LIGHT),ColorSequenceKeypoint.new(0.45,TC),ColorSequenceKeypoint.new(1,TC_GLOW)})
    g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.35,0.45),NumberSequenceKeypoint.new(1,1)})
    g.Parent = f
    local core = C("Frame",{Size=UDim2.new(1,0,0,4),Position=isBottom and UDim2.new(0,0,1,-4) or UDim2.new(0,0,0,0),BackgroundColor3=TC_LIGHT,BackgroundTransparency=0.25,BorderSizePixel=0,ZIndex=10002},f)
    return f, core
end
auraTop, coreTop = makeEdgeGlow(90,90,false)
auraBot, coreBot = makeEdgeGlow(270,90,true)
panelSize = UDim2.fromOffset(350,190)
topTargetPos = UDim2.new(0.24,0,0.28,0) botTargetPos = UDim2.new(0.76,0,0.72,0)
topPanelImg = C("ImageLabel",{Size=panelSize,Position=UDim2.new(0.24,0,2.5,0),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Image=TOP_PANEL_ID,ScaleType=Enum.ScaleType.Fit,ZIndex=10001},ig)
botPanelImg = C("ImageLabel",{Size=panelSize,Position=UDim2.new(0.76,0,2.8,0),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Image=BOT_PANEL_ID,ScaleType=Enum.ScaleType.Fit,ZIndex=10001},ig)
lc = C("Frame",{Size=UDim2.fromOffset(450,170),Position=UDim2.new(0.5,0,2.2,0),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,ZIndex=10002},ig)
tvTitle = C("TextLabel",{Size=UDim2.new(1,0,0,105),BackgroundTransparency=1,Text="KRLL X",TextColor3=W,Font=Enum.Font.GothamBlack,TextSize=95,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=10003},lc)
tvStroke = C("UIStroke",{Color=TC_LIGHT,Thickness=2,Transparency=1},tvTitle)
splashShine = Instance.new("UIGradient")
splashShine.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,TC),ColorSequenceKeypoint.new(0.42,TC),ColorSequenceKeypoint.new(0.50,W),ColorSequenceKeypoint.new(0.58,TC),ColorSequenceKeypoint.new(1,TC)})
splashShine.Offset = Vector2.new(-1,0) splashShine.Parent = tvTitle
C("TextLabel",{Size=UDim2.new(1,0,0,60),Position=UDim2.new(0,0,0,95),BackgroundTransparency=1,Text="V18.28",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=52,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=10003},lc)
-- KRLL X V18.28 - BLOCO 3/13
FLOAT_SIZE = 46 FLOAT_HALF = 23
pokeFloatBtn = C("ImageButton",{Size=UDim2.fromOffset(FLOAT_SIZE,FLOAT_SIZE),Position=UDim2.new(0,12,0.5,-FLOAT_HALF),BackgroundTransparency=1,Image=POKE_ID,ScaleType=Enum.ScaleType.Fit,ImageColor3=W,AutoButtonColor=false,ZIndex=500,Visible=false},sg)
pokeBtnDrag, pokeBtnStart, pokeBtnOrig, pokeBtnMoved = false, nil, nil, false
Conectar(pokeFloatBtn.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then pokeBtnDrag=true pokeBtnMoved=false pokeBtnStart=i.Position pokeBtnOrig=pokeFloatBtn.Position end end)
Conectar(U.InputChanged,function(i)
    if pokeBtnDrag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d = i.Position - pokeBtnStart if d.Magnitude > 6 then pokeBtnMoved = true end
        if pokeBtnMoved then local cam = workspace.CurrentCamera if not cam then return end local vps = cam.ViewportSize
            local sx, sy = pokeBtnOrig.X.Scale, pokeBtnOrig.Y.Scale
            local ax = math.clamp((vps.X*sx)+pokeBtnOrig.X.Offset+d.X,0,math.max(0,vps.X-FLOAT_SIZE))
            local ay = math.clamp((vps.Y*sy)+pokeBtnOrig.Y.Offset+d.Y,0,math.max(0,vps.Y-FLOAT_SIZE))
            pokeFloatBtn.Position = UDim2.new(sx,ax-(vps.X*sx),sy,ay-(vps.Y*sy))
        end
    end
end)
Conectar(U.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then if pokeBtnDrag then pokeBtnDrag=false if not pokeBtnMoved then if _G_KrllxTogglePainel then _G_KrllxTogglePainel() end end end end end)
fpsBox = C("Frame",{Size=UDim2.fromOffset(118,50),Position=UDim2.new(1,-132,0,10),BackgroundColor3=DB,BackgroundTransparency=0.10,ZIndex=10000},sg)
C("UICorner",{CornerRadius=UDim.new(0,14)},fpsBox) AddPurpleStroke(fpsBox,0.3,1.2)
fpsLabel = C("TextLabel",{Size=UDim2.new(1,-10,1,0),Position=UDim2.fromOffset(10,0),BackgroundTransparency=1,Text="FPS: --\nPLAYERS: --",TextColor3=TC_LIGHT,Font=Enum.Font.GothamBold,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=10001},fpsBox)
fpsDrag, fpsStart, fpsOrig = false, nil, nil
Conectar(fpsBox.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then fpsDrag=true fpsStart=i.Position fpsOrig=fpsBox.Position end end)
Conectar(U.InputChanged,function(i)
    if fpsDrag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d = i.Position - fpsStart local cam = workspace.CurrentCamera if not cam then return end local vps = cam.ViewportSize
        local sx, sy = fpsOrig.X.Scale, fpsOrig.Y.Scale
        local ax = math.clamp((vps.X*sx)+fpsOrig.X.Offset+d.X,0,math.max(0,vps.X-fpsBox.AbsoluteSize.X))
        local ay = math.clamp((vps.Y*sy)+fpsOrig.Y.Offset+d.Y,0,math.max(0,vps.Y-fpsBox.AbsoluteSize.Y))
        fpsBox.Position = UDim2.new(sx,ax-(vps.X*sx),sy,ay-(vps.Y*sy))
    end
end)
Conectar(U.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then fpsDrag=false end end)
Conectar(R.RenderStepped,function() if not rodando then return end frames = frames + 1 if os.clock() - lastTime >= 1 then fpsLabel.Text = "FPS: "..frames.."\nPLAYERS: "..#P:GetPlayers() frames = 0 lastTime = os.clock() end end)
-- KRLL X V18.28 - BLOCO 4/13
mf = C("Frame",{Size=UDim2.fromOffset(WIN_W,WIN_H),Position=UDim2.new(.5,-WIN_W/2,.5,-WIN_H/2),BackgroundColor3=WIN_BG,BackgroundTransparency=WIN_TRANS,Visible=false,ClipsDescendants=true,ZIndex=10},sg)
mfCorner = C("UICorner",{CornerRadius=UDim.new(0,18)},mf)
mfGrad = Instance.new("UIGradient") mfGrad.Rotation = 90
mfGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,WIN_BG_TOP),ColorSequenceKeypoint.new(0.45,WIN_BG),ColorSequenceKeypoint.new(1,WIN_BG_BOT)})
mfGrad.Parent = mf
mfScale = C("UIScale",{Scale=1},mf)
tb = C("Frame",{Size=UDim2.new(1,0,0,HDR_H),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=11},mf)
barShine = C("Frame",{Size=UDim2.new(0,95,1,0),Position=UDim2.new(-1,0,0,0),BackgroundColor3=TC_LIGHT,BackgroundTransparency=0.35,BorderSizePixel=0,Visible=false,ZIndex=12},tb)
barShineGrad = Instance.new("UIGradient") barShineGrad.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)}) barShineGrad.Parent = barShine
task.spawn(function() while rodando and barShine and barShine.Parent do barShine.Position = UDim2.new(-0.5,0,0,0) local tw = T:Create(barShine,TweenInfo.new(1.6,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Position=UDim2.new(1.2,0,0,0)}) tw:Play() tw.Completed:Wait() task.wait(0.5) end end)
hdLine = C("Frame",{Size=UDim2.new(1,-28,0,2),Position=UDim2.new(0,14,1,-2),BackgroundColor3=PURPLE_MAIN,BorderSizePixel=0,ZIndex=11},tb)
hdLineGrad = Instance.new("UIGradient") hdLineGrad.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.25,0.25),NumberSequenceKeypoint.new(0.5,0.05),NumberSequenceKeypoint.new(0.75,0.25),NumberSequenceKeypoint.new(1,1)}) hdLineGrad.Parent = hdLine
hdLogo = C("ImageLabel",{Size=UDim2.fromOffset(26,26),Position=UDim2.fromOffset(14,8),BackgroundTransparency=1,Image=POKE_ID,ScaleType=Enum.ScaleType.Fit,ImageColor3=W,ZIndex=13},tb)
hdTitle = C("TextLabel",{Size=UDim2.fromOffset(100,22),Position=UDim2.fromOffset(46,10),BackgroundTransparency=1,Text="KRLL X",TextColor3=W,Font=Enum.Font.GothamBlack,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=13},tb)
hdTitleGrad = Instance.new("UIGradient") hdTitleGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,TC),ColorSequenceKeypoint.new(0.40,TC),ColorSequenceKeypoint.new(0.50,W),ColorSequenceKeypoint.new(0.60,TC),ColorSequenceKeypoint.new(1,TC)}) hdTitleGrad.Offset = Vector2.new(-1,0) hdTitleGrad.Parent = hdTitle
task.spawn(function() while rodando and hdTitle and hdTitle.Parent do hdTitleGrad.Offset = Vector2.new(-1,0) local tw = T:Create(hdTitleGrad,TweenInfo.new(1.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Offset=Vector2.new(1,0)}) tw:Play() tw.Completed:Wait() task.wait(0.35) end end)
subText = mapName and (mapName .. " | By KRLL X") or "By KRLL X"
hdSub = C("TextLabel",{Size=UDim2.fromOffset(250,16),Position=UDim2.fromOffset(134,14),BackgroundTransparency=1,Text=subText,TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=13},tb)
barVer = C("TextLabel",{Size=UDim2.fromOffset(60,BAR_H),Position=UDim2.fromOffset(18,0),BackgroundTransparency=1,Text="V18.28",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,Visible=false,ZIndex=14},tb)
barName = C("TextLabel",{Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(0,0),BackgroundTransparency=1,Text="K R L L X",TextColor3=W,Font=Enum.Font.GothamBlack,TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,Visible=false,ZIndex=14},tb)
barNameGrad = Instance.new("UIGradient") barNameGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,TC),ColorSequenceKeypoint.new(0.40,TC),ColorSequenceKeypoint.new(0.50,W),ColorSequenceKeypoint.new(0.60,TC),ColorSequenceKeypoint.new(1,TC)}) barNameGrad.Offset = Vector2.new(-1,0) barNameGrad.Parent = barName
task.spawn(function() while rodando and barName and barName.Parent do barNameGrad.Offset = Vector2.new(-1,0) local tw = T:Create(barNameGrad,TweenInfo.new(1.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Offset=Vector2.new(1,0)}) tw:Play() tw.Completed:Wait() task.wait(0.35) end end)
mp = C("TextButton",{Size=UDim2.fromOffset(40,BAR_H),Position=UDim2.new(1,-44,0,0),BackgroundTransparency=1,Text="=",TextColor3=TC,Font=Enum.Font.GothamBold,TextSize=17,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,Visible=false,ZIndex=15},tb)
mBtn = C("TextButton",{Size=UDim2.fromOffset(36,36),Position=UDim2.new(1,-80,0,3),BackgroundColor3=PURPLE_MAIN,BackgroundTransparency=1,Text="-",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=23,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=12},tb)
C("UICorner",{CornerRadius=UDim.new(0,10)},mBtn)
cBtn = C("TextButton",{Size=UDim2.fromOffset(36,36),Position=UDim2.new(1,-42,0,3),BackgroundColor3=Color3.fromRGB(235,85,90),BackgroundTransparency=1,Text="X",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=16,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=12},tb)
C("UICorner",{CornerRadius=UDim.new(0,10)},cBtn)
dr, ds2, dp, drMoved = false, nil, nil, false
Conectar(tb.InputBegan,function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
        local pos = i.Position
        if estado=="minimizado" then local p0=mp.AbsolutePosition local ps=mp.AbsoluteSize if pos.X>=p0.X and pos.X<=p0.X+ps.X and pos.Y>=p0.Y and pos.Y<=p0.Y+ps.Y then return end
        else if pos.X > mBtn.AbsolutePosition.X - 4 then return end end
        dr=true drMoved=false ds2=i.Position dp=Vector2.new(mf.AbsolutePosition.X,mf.AbsolutePosition.Y)
        if mfTween then pcall(function() mfTween:Cancel() end) mfTween=nil end
    end
end)
Conectar(U.InputChanged,function(i)
    if dr and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d = i.Position - ds2 if d.Magnitude > 6 then drMoved = true end
        if drMoved then local cam = workspace.CurrentCamera if not cam then return end local vps = cam.ViewportSize
            local nx = math.clamp(dp.X+d.X,0,math.max(0,vps.X-mf.AbsoluteSize.X))
            local ny = math.clamp(dp.Y+d.Y,0,math.max(0,vps.Y-mf.AbsoluteSize.Y))
            mf.Position = UDim2.fromOffset(nx,ny)
            if estado=="minimizado" then savedMbPos = mf.Position else savedMfPos = mf.Position end
        end
    end
end)
Conectar(U.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then if dr then dr=false if estado=="minimizado" and not drMoved then AbrirDaBarrinha() end end end end)
-- KRLL X V18.28 - BLOCO 5/13
SB_W = 158
sb = C("Frame",{Size=UDim2.new(0,SB_W,1,-(HDR_H+12)),Position=UDim2.fromOffset(10,HDR_H+6),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=11},mf)
divisorGlow = C("Frame",{Size=UDim2.new(0,7,1,-(HDR_H+24)),Position=UDim2.fromOffset(10+SB_W+2,HDR_H+8),BackgroundColor3=PURPLE_MAIN,BackgroundTransparency=0.8,BorderSizePixel=0,ZIndex=13},mf)
C("UICorner",{CornerRadius=UDim.new(1,0)},divisorGlow)
divisorRoxo = C("Frame",{Size=UDim2.new(0,3,1,-(HDR_H+24)),Position=UDim2.fromOffset(10+SB_W+4,HDR_H+8),BackgroundColor3=ACCENT,BorderSizePixel=0,ZIndex=14},mf)
C("UICorner",{CornerRadius=UDim.new(1,0)},divisorRoxo)
divGrad = Instance.new("UIGradient") divGrad.Rotation = 90 divGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,PURPLE_BRIGHT),ColorSequenceKeypoint.new(0.5,PURPLE_MAIN),ColorSequenceKeypoint.new(1,ACCENT)}) divGrad.Parent = divisorRoxo
CA_X = 178
ca = C("Frame",{Size=UDim2.new(1,-(CA_X+10),1,-(HDR_H+12)),Position=UDim2.fromOffset(CA_X,HDR_H+6),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=11},mf)
tabs = {} tabIconObjs = {} tabTextObjs = {} abaAtual = 1
function rowY(i) return 6 + (i - 1) * 44 end
for i, key in ipairs(tabNames) do
    local btn = C("TextButton",{Size=UDim2.new(1,0,0,38),Position=UDim2.fromOffset(0,rowY(i)),BackgroundColor3=TAB_BG,Text="",ZIndex=13},sb)
    C("UICorner",{CornerRadius=UDim.new(0,12)},btn)
    if tabIcons[key] then tabIconObjs[i] = C("ImageLabel",{Size=UDim2.fromOffset(20,20),Position=UDim2.fromOffset(12,9),BackgroundTransparency=1,Image=tabIcons[key],ImageColor3=W,ScaleType=Enum.ScaleType.Fit,ZIndex=14},btn) end
    local txt = C("TextLabel",{Size=UDim2.new(1,-46,1,0),Position=UDim2.fromOffset(40,0),BackgroundTransparency=1,Text=getT(key),TextColor3=W,Font=Enum.Font.GothamMedium,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=14},btn)
    tabTextObjs[i] = txt
    Conectar(btn.MouseEnter,function() T:Create(btn,TweenInfo.new(0.12,Enum.EasingStyle.Sine),{BackgroundColor3=HOVER_BG}):Play() end)
    Conectar(btn.MouseLeave,function() T:Create(btn,TweenInfo.new(0.12,Enum.EasingStyle.Sine),{BackgroundColor3=TAB_BG}):Play() end)
    PressScale(btn,0.96)
    tabs[i] = btn
end
hlSlide = C("Frame",{Size=UDim2.new(0,4,0,26),Position=UDim2.fromOffset(0,rowY(1)+6),BackgroundColor3=ACCENT,BorderSizePixel=0,ZIndex=15},sb)
C("UICorner",{CornerRadius=UDim.new(0,2)},hlSlide)
hlGrad = Instance.new("UIGradient") hlGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,PURPLE_BRIGHT),ColorSequenceKeypoint.new(1,ACCENT)}) hlGrad.Rotation = 90 hlGrad.Parent = hlSlide
pages = {} for i = 1, #tabNames do pages[i] = C("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Visible=(i==1),ZIndex=12},ca) end
function ChangeTab(index, semAnim)
    abaAtual = index
    for i, btn in ipairs(tabs) do
        local active = (i == index)
        T:Create(btn,TweenInfo.new(0.18,Enum.EasingStyle.Sine),{BackgroundColor3=TAB_BG}):Play()
        if tabTextObjs[i] then tabTextObjs[i].Font = active and Enum.Font.GothamBold or Enum.Font.GothamMedium tabTextObjs[i].TextColor3 = W end
        if tabIconObjs[i] then tabIconObjs[i].ImageColor3 = W end
        pages[i].Visible = active
    end
    T:Create(hlSlide,TweenInfo.new(0.28,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Position=UDim2.fromOffset(0,rowY(index)+6)}):Play()
    local pv = pages[index] if pv and not semAnim then pv.Position = UDim2.fromOffset(0,10) T:Create(pv,TweenInfo.new(0.22,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=UDim2.fromOffset(0,0)}):Play() end
end
for i, btn in ipairs(tabs) do Conectar(btn.MouseButton1Click,function() ChangeTab(i) end) end
aS = nil
Conectar(U.InputChanged,function(i) if aS and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local sx = math.clamp((i.Position.X-aS.b.AbsolutePosition.X)/aS.b.AbsoluteSize.X,0,1) aS.f.Size = UDim2.new(sx,0,1,0) local v = math.floor(aS.m+(aS.x-aS.m)*sx) aS.l.Text = aS.t..": "..v aS.c(v) end end)
Conectar(U.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then aS = nil end end)
function Ctg(p, tk, dk, y, cb, defOn)
    local f = C("Frame",{Size=UDim2.new(1,-16,0,54),Position=UDim2.fromOffset(8,y),BackgroundTransparency=1,ZIndex=12},p)
    C("TextLabel",{Size=UDim2.new(1,-68,0,19),Position=UDim2.fromOffset(0,3),BackgroundTransparency=1,Text=getT(tk),TextColor3=W,Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},f)
    C("TextLabel",{Size=UDim2.new(1,-68,0,22),Position=UDim2.fromOffset(0,23),BackgroundTransparency=1,Text=getT(dk),TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},f)
    local s = C("TextButton",{Size=UDim2.fromOffset(44,22),Position=UDim2.new(1,-48,0.5,-11),BackgroundColor3=Color3.fromRGB(36,38,52),Text="",ZIndex=13},f) C("UICorner",{CornerRadius=UDim.new(1,0)},s)
    local c = C("Frame",{Size=UDim2.fromOffset(18,18),Position=UDim2.new(0,2,0.5,-9),BackgroundColor3=W,ZIndex=14},s) C("UICorner",{CornerRadius=UDim.new(1,0)},c)
    local o = defOn or false if o then s.BackgroundColor3 = ACCENT c.Position = UDim2.new(1,-20,0.5,-9) end cb(o)
    Conectar(s.MouseButton1Click,function() o = not o T:Create(s,TweenInfo.new(.2,Enum.EasingStyle.Sine),{BackgroundColor3=o and ACCENT or Color3.fromRGB(36,38,52)}):Play() T:Create(c,TweenInfo.new(.2,Enum.EasingStyle.Sine),{Position=o and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9)}):Play() cb(o) end)
end
function Csl(p, tk, y, mn, mx, df, cb)
    local f = C("Frame",{Size=UDim2.new(1,-16,0,56),Position=UDim2.fromOffset(8,y),BackgroundTransparency=1,ZIndex=12},p)
    local l = C("TextLabel",{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,Text=getT(tk)..": "..df,TextColor3=W,Font=Enum.Font.GothamBold,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},f)
    local b = C("Frame",{Size=UDim2.new(1,0,0,12),Position=UDim2.fromOffset(0,28),BackgroundColor3=Color3.fromRGB(36,38,52),ZIndex=13},f) C("UICorner",{CornerRadius=UDim.new(1,0)},b)
    local fl = C("Frame",{Size=UDim2.new((df-mn)/(mx-mn),0,1,0),BackgroundColor3=ACCENT,ZIndex=14},b) C("UICorner",{CornerRadius=UDim.new(1,0)},fl)
    Conectar(b.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then aS = {b=b,f=fl,l=l,m=mn,x=mx,t=getT(tk),c=cb,key=tk} local sx = math.clamp((i.Position.X-b.AbsolutePosition.X)/b.AbsoluteSize.X,0,1) fl.Size = UDim2.new(sx,0,1,0) local v = math.floor(mn+(mx-mn)*sx) l.Text = getT(tk)..": "..v cb(v) end end)
end
-- KRLL X V18.28 - BLOCO 6/13
p0 = C("ScrollingFrame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=12,ScrollBarThickness=3,ScrollBarImageColor3=SCROLL_COL,ScrollBarImageTransparency=0.15,CanvasSize=UDim2.new(0,0,0,480),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y},pages[1])
C("TextLabel",{Size=UDim2.new(1,-20,0,18),Position=UDim2.fromOffset(10,4),BackgroundTransparency=1,Text=INVITE,TextColor3=LINK_BLUE,Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},p0)
discCard = C("Frame",{Size=UDim2.new(1,-20,0,96),Position=UDim2.fromOffset(10,28),BackgroundColor3=BOX_BG,ZIndex=13},p0)
C("UICorner",{CornerRadius=UDim.new(0,14)},discCard) AddPurpleStroke(discCard,0.65,1)
C("ImageLabel",{Size=UDim2.fromOffset(34,34),Position=UDim2.fromOffset(12,10),BackgroundTransparency=1,Image=POKE_ID,ScaleType=Enum.ScaleType.Fit,ZIndex=14},discCard)
C("TextLabel",{Size=UDim2.new(1,-60,0,20),Position=UDim2.fromOffset(52,9),BackgroundTransparency=1,Text="KRLL X",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},discCard)
C("TextLabel",{Size=UDim2.new(1,-60,0,16),Position=UDim2.fromOffset(52,29),BackgroundTransparency=1,Text="Discord invite link.",TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},discCard)
joinBtn = C("TextButton",{Size=UDim2.new(1,-24,0,30),Position=UDim2.fromOffset(12,54),BackgroundColor3=JOIN_GREEN,Text="Join",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=14,ZIndex=14},discCard)
C("UICorner",{CornerRadius=UDim.new(0,10)},joinBtn) PressScale(joinBtn,0.97)
Conectar(joinBtn.MouseEnter,function() T:Create(joinBtn,TweenInfo.new(0.12),{BackgroundColor3=JOIN_HOVER}):Play() end)
Conectar(joinBtn.MouseLeave,function() T:Create(joinBtn,TweenInfo.new(0.12),{BackgroundColor3=JOIN_GREEN}):Play() end)
Conectar(joinBtn.MouseButton1Click,function() pcall(function() if setclipboard then setclipboard(INVITE) end end) joinBtn.Text = "Link copiado!" task.delay(1.2,function() if joinBtn and joinBtn.Parent then joinBtn.Text = "Join" end end) end)
ownCard = C("Frame",{Size=UDim2.new(1,-20,0,50),Position=UDim2.fromOffset(10,132),BackgroundColor3=BOX_BG,ZIndex=13},p0)
C("UICorner",{CornerRadius=UDim.new(0,14)},ownCard) AddPurpleStroke(ownCard,0.72,1)
C("TextLabel",{Size=UDim2.new(1,-24,0,20),Position=UDim2.fromOffset(12,6),BackgroundTransparency=1,Text="Owner e Developer",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},ownCard)
C("TextLabel",{Size=UDim2.new(1,-24,0,16),Position=UDim2.fromOffset(12,26),BackgroundTransparency=1,Text="KRLL X",TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},ownCard)
ccCard = C("Frame",{Size=UDim2.new(1,-20,0,68),Position=UDim2.fromOffset(10,190),BackgroundColor3=BOX_BG,ZIndex=13},p0)
C("UICorner",{CornerRadius=UDim.new(0,14)},ccCard) AddPurpleStroke(ccCard,0.72,1)
C("TextLabel",{Size=UDim2.new(1,-24,0,20),Position=UDim2.fromOffset(12,6),BackgroundTransparency=1,Text="Content Creators",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},ccCard)
C("TextLabel",{Size=UDim2.new(1,-24,0,16),Position=UDim2.fromOffset(12,26),BackgroundTransparency=1,Text="DEVR 777",TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},ccCard)
C("TextLabel",{Size=UDim2.new(1,-24,0,16),Position=UDim2.fromOffset(12,43),BackgroundTransparency=1,Text="KRHG SCRIPTS",TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},ccCard)
verCard = C("Frame",{Size=UDim2.new(1,-20,0,68),Position=UDim2.fromOffset(10,266),BackgroundColor3=BOX_BG,ZIndex=13},p0)
C("UICorner",{CornerRadius=UDim.new(0,14)},verCard) AddPurpleStroke(verCard,0.72,1)
C("TextLabel",{Size=UDim2.new(1,-24,0,20),Position=UDim2.fromOffset(12,6),BackgroundTransparency=1,Text="Versao:",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},verCard)
C("TextLabel",{Size=UDim2.new(1,-24,0,16),Position=UDim2.fromOffset(12,26),BackgroundTransparency=1,Text="V18.28",TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},verCard)
C("TextLabel",{Size=UDim2.new(1,-24,0,14),Position=UDim2.fromOffset(12,43),BackgroundTransparency=1,Text="Hub multi-mapas em desenvolvimento",TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=10.5,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},verCard)
tmpBox = C("Frame",{Size=UDim2.new(1,-20,0,118),Position=UDim2.fromOffset(10,342),BackgroundColor3=BOX_BG,ZIndex=13},p0)
C("UICorner",{CornerRadius=UDim.new(0,14)},tmpBox) AddPurpleStroke(tmpBox,0.72,1)
C("TextLabel",{Size=UDim2.new(1,-24,0,20),Position=UDim2.fromOffset(12,8),BackgroundTransparency=1,Text=getT("tempo"),TextColor3=W,Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=14},tmpBox)
C("TextLabel",{Size=UDim2.new(1,-24,0,82),Position=UDim2.fromOffset(12,28),BackgroundTransparency=1,Text=getT("desc"),TextColor3=TEXT_MUTED,Font=Enum.Font.GothamMedium,TextSize=11,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,ZIndex=14},tmpBox)
-- KRLL X V18.28 - BLOCO 7/13
scMain = C("ScrollingFrame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=12,ScrollBarThickness=3,ScrollBarImageColor3=SCROLL_COL,CanvasSize=UDim2.new(0,0,0,420),AutomaticCanvasSize=Enum.AutomaticSize.Y},pages[2])
Csl(scMain,"vel",8,13,150,13,function(v) velocidadeAtual = v end)
Csl(scMain,"pulo",70,50,150,50,function(v) puloAtual = v end)
Conectar(R.Heartbeat,function() if not rodando then return end local char = lp.Character if char then local hum = char:FindFirstChildOfClass("Humanoid") if hum then hum.UseJumpPower = true hum.JumpPower = puloAtual hum.WalkSpeed = autoFarmAtivo and math.max(velocidadeAtual,25) or velocidadeAtual end end end)
fbOriginal = {Brightness=Lighting.Brightness,ClockTime=Lighting.ClockTime,Ambient=Lighting.Ambient,OutdoorAmbient=Lighting.OutdoorAmbient,GlobalShadows=Lighting.GlobalShadows,FogEnd=Lighting.FogEnd}
Ctg(scMain,"fullbright","fullbright_d",132,function(v) if v then Lighting.Brightness=2 Lighting.ClockTime=14 Lighting.Ambient=Color3.new(1,1,1) Lighting.OutdoorAmbient=Color3.new(1,1,1) Lighting.GlobalShadows=false Lighting.FogEnd=100000 else Lighting.Brightness=fbOriginal.Brightness Lighting.ClockTime=fbOriginal.ClockTime Lighting.Ambient=fbOriginal.Ambient Lighting.OutdoorAmbient=fbOriginal.OutdoorAmbient Lighting.GlobalShadows=fbOriginal.GlobalShadows Lighting.FogEnd=fbOriginal.FogEnd end end,false)
particulasDesativadas = {}
Ctg(scMain,"antileg","antileg_d",192,function(v) if v then local function des(p) for _,c in ipairs(p:GetChildren()) do if c:IsA("ParticleEmitter") or c:IsA("Sparkles") or c:IsA("Beam") or c:IsA("Trail") or c:IsA("Fire") or c:IsA("Smoke") then if not particulasDesativadas[c] then particulasDesativadas[c]=c.Enabled c.Enabled=false end end pcall(function() des(c) end) end end des(workspace) else for pt,e in pairs(particulasDesativadas) do if pt and pt.Parent then pt.Enabled=e end end particulasDesativadas = {} end end,false) pcall(function() des(c) end) end end des(workspace) else for pt,e in pairs(particulasDesativadas) do if pt and pt.Parent then pt.Enabled=e end end particulasDesativadas = {} end end,false)
Ctg(scMain,"noclip","noclip_d",252,function(v) noclipAtivo = v if not v then local char = lp.Character if char then for _,pt in ipairs(char:GetChildren()) do if pt:IsA("BasePart") then pcall(function() pt.CanCollide=true end) end end end end,false)
Conectar(R.Stepped,function() if noclipAtivo and lp.Character then for _,pt in ipairs(lp.Character:GetChildren()) do if pt:IsA("BasePart") then pcall(function() pt.CanCollide=false end) end end end end)
jumpscareBloqueados = 0 jumpInfoLabel = nil
nomesSuspeitos = {"JUMPSCARE","SCARE","SUSTO","MONSTERFACE","FEAR","HORROR","STALKERFACE","JUMPFACE","SCREAM","FACEMESH","MONSTERHEAD"}
nomesSomSuspeito = {"JUMPSCARE","SCREAM","SUSTO","HORROR","SCARE","MONSTER","STALKER","FACEMESH"}
function nomeSuspeito(n) n = (n or ""):upper() for _,s in ipairs(nomesSuspeitos) do if n:find(s) then return true end end return false end
function somSuspeito(n) n = (n or ""):upper() for _,s in ipairs(nomesSomSuspeito) do if n:find(s) then return true end end return false end
function contarBloqueio() jumpscareBloqueados = jumpscareBloqueados + 1 if jumpInfoLabel and jumpInfoLabel.Parent then jumpInfoLabel.Text = "Bloqueados: "..jumpscareBloqueados end end
function deveBloquearGUI(gui)
    if not gui or not gui.Parent then return false end
    if gui.Name=="KRLLX_UI" or gui.Name=="TopbarPlus" then return false end
    if nomeSuspeito(gui.Name) then return true end
    if gui:IsA("LayerCollector") then
        for _,d in ipairs(gui:GetDescendants()) do if d:IsA("ImageLabel") or d:IsA("Image") then
            local ok1,sx = pcall(function() return d.AbsoluteSize.X end) local ok2,sy = pcall(function() return d.AbsoluteSize.Y end)
            if ok1 and ok2 and sx and sy then local cam = workspace.CurrentCamera local vw = cam and cam.ViewportSize.X or 1000 local vh = cam and cam.ViewportSize.Y or 1000 if sx>vw*0.5 and sy>vh*0.5 then return true end end
        end end
    end
    return false
end
function bloquearGUI(gui) pcall(function() gui.Enabled=false end) pcall(function() for _,d in ipairs(gui:GetDescendants()) do if d:IsA("Sound") then d:Stop() d:Destroy() end end end) pcall(function() gui:Destroy() end) contarBloqueio() end
function deveBloquearPart3D(part)
    local cam = workspace.CurrentCamera if not cam then return false end
    local cp = cam.CFrame.Position local pp = part.Position local dist = (pp-cp).Magnitude
    if dist > 12 then return false end
    local sz = part.Size if math.max(sz.X,sz.Y) < 6 then return false end
    local char = lp.Character if char and part:IsDescendantOf(char) then return false end
    local tex = false pcall(function() for _,d in ipairs(part:GetChildren()) do if d:IsA("Texture") or d:IsA("Decal") then tex = true end end end)
    if nomeSuspeito(part.Name) then return true end
    if tex and dist < 10 then return true end
    if part:IsA("MeshPart") and dist < 8 and math.max(sz.X,sz.Y) > 8 then return true end
    return false
end
function bloquearPart3D(part) pcall(function() part.CFrame=CFrame.new(0,-1000,0) part.Transparency=1 part.CanCollide=false end) pcall(function() for _,d in ipairs(part:GetDescendants()) do if d:IsA("Sound") then d:Stop() end end end) contarBloqueio() end
function bloquearSom(sd) pcall(function() sd:Stop() sd.Volume=0 sd:Destroy() end) contarBloqueio() end
jumpConns = {}
Ctg(scMain,"antiJump","antiJumpDesc",312,function(v)
    antiJumpscareAtivo = v for _,c in ipairs(jumpConns) do pcall(function() c:Disconnect() end) end jumpConns = {}
    if v then
        table.insert(jumpConns,pg.ChildAdded:Connect(function(gui) if not antiJumpscareAtivo then return end task.wait(0.05) if gui:IsA("LayerCollector") and deveBloquearGUI(gui) then bloquearGUI(gui) end end))
        pcall(function() table.insert(jumpConns,game:GetService("CoreGui").ChildAdded:Connect(function(gui) if not antiJumpscareAtivo then return end task.wait(0.05) if gui:IsA("LayerCollector") and gui.Name~="KRLLX_UI" and nomeSuspeito(gui.Name) then pcall(function() gui.Enabled=false end) pcall(function() gui:Destroy() end) contarBloqueio() end end)) end)
        table.insert(jumpConns,workspace.DescendantAdded:Connect(function(obj) if not antiJumpscareAtivo then return end if obj:IsA("BasePart") then task.wait(0.05) if obj.Parent and deveBloquearPart3D(obj) then bloquearPart3D(obj) elseif obj:IsA("Sound") and somSuspeito(obj.Name) then task.wait(0.05) if obj.Parent then bloquearSom(obj) end end end end))
        for _,gui in ipairs(pg:GetChildren()) do if gui:IsA("LayerCollector") and deveBloquearGUI(gui) then bloquearGUI(gui) end end
    end
end,false)
jumpInfoLabel = C("TextLabel",{Size=UDim2.new(1,-16,0,18),Position=UDim2.fromOffset(8,372),BackgroundTransparency=1,Text="Bloqueados: 0",TextColor3=VERDE,Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=12},scMain)
-- KRLL X V18.28 - BLOCO 8/13
scESP = C("ScrollingFrame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=12,ScrollBarThickness=3,ScrollBarImageColor3=SCROLL_COL,CanvasSize=UDim2.new(0,0,0,300),AutomaticCanvasSize=Enum.AutomaticSize.Y},pages[3])
itensSet = {} for _,n in ipairs({"Keyboard","Phone_Keys","MusicBox_Key","Typewriter_Keys","Teeth_Key","Laptop_Keys","Calculator_Keys","CashBox_Keyhole"}) do itensSet[n]=true end
todosEsp = {}
function criarHighlightComNome(model,root,cor,nome,ft)
    if not model or not root or todosEsp[model] then return end
    local ok, data = pcall(function()
        local hl = Instance.new("Highlight") hl.FillColor=cor hl.FillTransparency=ft hl.OutlineColor=cor hl.OutlineTransparency=0 hl.Parent=model
        local bb = Instance.new("BillboardGui") bb.Size=UDim2.fromOffset(160,26) bb.StudsOffset=Vector3.new(0,3,0) bb.AlwaysOnTop=true bb.Parent=root
        local lbl = Instance.new("TextLabel") lbl.Size=UDim2.fromScale(1,1) lbl.BackgroundTransparency=1 lbl.Text=nome lbl.TextColor3=cor lbl.Font=Enum.Font.GothamBlack lbl.TextSize=14 lbl.TextStrokeColor3=Color3.new(0,0,0) lbl.TextStrokeTransparency=0 lbl.Parent=bb
        return {hl=hl,bb=bb,lbl=lbl,root=root,nome=nome,model=model}
    end)
    if ok and data then todosEsp[model] = data end
end
function destruirEsp(model) local d = todosEsp[model] if not d then return end pcall(function() if d.hl then d.hl:Destroy() end end) pcall(function() if d.bb then d.bb:Destroy() end end) todosEsp[model] = nil end
espPlayersAtivo = false
function aplicarESPPlayer(pl) if not espPlayersAtivo then return end local char = pl.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart") if not root then return end criarHighlightComNome(char,root,TC,pl.Name,0.7) end
Ctg(scESP,"espPlayers","espPlayers_d",8,function(v) espPlayersAtivo = v if not v then for _,pl in ipairs(P:GetPlayers()) do if pl~=lp then destruirEsp(pl.Character) end end else for _,pl in ipairs(P:GetPlayers()) do if pl~=lp then aplicarESPPlayer(pl) end end end end,false)
Conectar(P.PlayerAdded,function(pl) pl.CharacterAdded:Connect(function() if espPlayersAtivo and pl~=lp then task.wait(0.5) aplicarESPPlayer(pl) end end) end)
Conectar(P.PlayerRemoving,function(pl) if pl.Character then destruirEsp(pl.Character) end end)
for _,pl in ipairs(P:GetPlayers()) do if pl~=lp then pl.CharacterAdded:Connect(function() if espPlayersAtivo then task.wait(0.5) aplicarESPPlayer(pl) end end) end end
espStalkerAtivo = false stalkerCache = {}
function acharStalkers() local lista = {} local function scan(pa,dp) if dp>4 then return end for _,ch in ipairs(pa:GetChildren()) do if ch:IsA("Model") then local hum = ch:FindFirstChildOfClass("Humanoid") local root = ch:FindFirstChild("HumanoidRootPart") if hum and root and not P:GetPlayerFromCharacter(ch) and root.Position.Y>-50 then table.insert(lista,ch) end end scan(ch,dp+1) end end scan(workspace,0) return lista end
function atualizarStalker() if not espStalkerAtivo then return end local at = {} for _,m in ipairs(acharStalkers()) do at[m]=true if not todosEsp[m] then local root = m:FindFirstChild("HumanoidRootPart") if root then criarHighlightComNome(m,root,VERMELHO,"STALKER",0.5) end end end for m,_ in pairs(stalkerCache) do if not at[m] then destruirEsp(m) end end stalkerCache = at end
Ctg(scESP,"espStalker","espStalker_d",68,function(v) espStalkerAtivo = v if not v then for m,_ in pairs(stalkerCache) do destruirEsp(m) end stalkerCache = {} else atualizarStalker() end end,false)
task.spawn(function() while rodando do if espStalkerAtivo then atualizarStalker() end task.wait(2) end end)
espObjetosAtivo = false pickupsCache = {} keysCache = {}
function processarPickup(model) if not model or not model:IsA("Model") or todosEsp[model] then return end local pr = model.PrimaryPart if pr then criarHighlightComNome(model,pr,AMARELO,model.Name,0.4) pickupsCache[model]=true end end
function processarKey(part) if not part or not (part:IsA("BasePart") or part:IsA("MeshPart")) or todosEsp[part] then return end if itensSet[part.Name] then criarHighlightComNome(part,part,AMARELO,part.Name,0.4) keysCache[part]=true end end
function scanItensInicial() local pk = workspace:FindFirstChild("Pickups") if pk then for _,it in ipairs(pk:GetChildren()) do if it:IsA("Model") then processarPickup(it) end end end local function scan(pa,dp) if dp>6 then return end for _,ch in ipairs(pa:GetChildren()) do if ch:IsA("BasePart") or ch:IsA("MeshPart") then if itensSet[ch.Name] then processarKey(ch) end end pcall(function() scan(ch,dp+1) end) end end pcall(function() scan(workspace,0) end) end
function limparRemovidos() for m,_ in pairs(pickupsCache) do if not m or not m.Parent then destruirEsp(m) pickupsCache[m]=nil end end for pt,_ in pairs(keysCache) do if not pt or not pt.Parent then destruirEsp(pt) keysCache[pt]=nil end end end
Conectar(workspace.DescendantAdded,function(obj) if not espObjetosAtivo then return end if obj:IsA("Model") then local pa = obj.Parent if pa and pa.Name=="Pickups" then task.wait(0.2) processarPickup(obj) elseif obj:IsA("BasePart") or obj:IsA("MeshPart") then if itensSet[obj.Name] then processarKey(obj) end end end)
Ctg(scESP,"espObjetos","espObjetos_d",128,function(v) espObjetosAtivo = v if not v then for m,_ in pairs(pickupsCache) do destruirEsp(m) end for pt,_ in pairs(keysCache) do destruirEsp(pt) end pickupsCache = {} keysCache = {} else scanItensInicial() end end,false)
task.spawn(function() while rodando do if espObjetosAtivo then limparRemovidos() end task.wait(3) end end)
task.spawn(function() while rodando do if Camera then local cp = Camera.CFrame.Position for _,d in pairs(todosEsp) do pcall(function() if d.root and d.root.Parent and d.lbl and d.lbl.Parent then d.lbl.Text = d.nome.." ["..math.floor((d.root.Position-cp).Magnitude).."m]" end end) end end task.wait(0.5) end end)
paredesOriginais = {} paredesAfetadas = {} ultimoTransp = -1
function coletarParedes() if #paredesAfetadas>0 then return end local function proc(pa) for _,ch in ipairs(pa:GetChildren()) do if ch:IsA("BasePart") then local nm = ch.Name:lower() if nm:find("wall") or nm:find("door") or nm:find("frame") or nm:find("ceiling") or nm:find("pillar") or nm:find("column") then if not paredesOriginais[ch] then paredesOriginais[ch]={Transparency=ch.Transparency,Material=ch.Material} end table.insert(paredesAfetadas,ch) end end pcall(function() proc(ch) end) end end proc(workspace) end
Csl(scESP,"rayx",188,0,100,0,function(v) local tr = v/100 if tr==ultimoTransp then return end ultimoTransp = tr if tr<=0.01 then for _,pt in ipairs(paredesAfetadas) do pcall(function() local d = paredesOriginais[pt] if d and pt and pt.Parent then pt.Transparency=d.Transparency pt.Material=d.Material end end) end paredesAfetadas = {} else coletarParedes() for _,pt in ipairs(paredesAfetadas) do pcall(function() if pt and pt.Parent then pt.Transparency=tr pt.Material=Enum.Material.Glass end end) end end end)
-- KRLL X V18.28 - BLOCO 9/13
scAF = C("ScrollingFrame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=12,ScrollBarThickness=3,ScrollBarImageColor3=SCROLL_COL,CanvasSize=UDim2.new(0,0,0,520),AutomaticCanvasSize=Enum.AutomaticSize.Y},pages[4])
ELEVADOR_POS = Vector3.new(222.99,2.99,365.64)
safeZones = {{nome="Elevador",pos=ELEVADOR_POS,raio=18},{nome="Loja",pos=Vector3.new(370,2.5,270),raio=20}}
function itemEmSafeZone(pos) for _,z in ipairs(safeZones) do if (pos-z.pos).Magnitude<=z.raio then return true end end return false end
valoresItens = {GoldBar=800,CashBox=500,Safe=150,Trophy=400,Statue=350,Briefcase=300,Maleta=300,Suitcase=300,Laptop=120,Notebook=104,Typewriter=100,Radio=60,Teeth=50,Extinguisher=45,AirHorn=40,Clock=35,Polaroid=35,Lamp=32,Phone=30,SnowGlobe=30,Medkit=25,Fan=25,Cactus=26,Calculator=24,Stapler=20,Flare=20,Mug=18,Duck=6,Toolbox=22,Watch=80}
slotsPorItem = {GoldBar=2,CashBox=2,Briefcase=2,Maleta=2,Suitcase=2,Safe=2,Statue=2,Trophy=2,Typewriter=2,Laptop=2,Notebook=2,Radio=2,Extinguisher=2,AirHorn=2,Cactus=2,Fan=2,Lamp=2,SnowGlobe=2}
ciclosFeitos = 0 lucroTotal = 0
statusFrame = C("Frame",{Size=UDim2.new(1,-16,0,130),Position=UDim2.fromOffset(8,6),BackgroundColor3=BOX_BG,ZIndex=12},scAF)
C("UICorner",{CornerRadius=UDim.new(0,14)},statusFrame) AddPurpleStroke(statusFrame,0.72,1)
C("TextLabel",{Size=UDim2.new(1,-16,0,16),Position=UDim2.fromOffset(10,6),BackgroundTransparency=1,Text="STATUS",TextColor3=ACCENT,Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},statusFrame)
statusLabel = C("TextLabel",{Size=UDim2.new(1,-16,0,20),Position=UDim2.fromOffset(10,24),BackgroundTransparency=1,Text="Parado",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},statusFrame)
debugLabel = C("TextLabel",{Size=UDim2.new(1,-16,0,20),Position=UDim2.fromOffset(10,44),BackgroundTransparency=1,Text="Aguardando...",TextColor3=TEXT_MUTED,Font=Enum.Font.Code,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=13},statusFrame)
radarLabel = C("TextLabel",{Size=UDim2.new(1,-16,0,16),Position=UDim2.fromOffset(10,62),BackgroundTransparency=1,Text="Radar: Seguro",TextColor3=VERDE,Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},statusFrame)
metaLabel = C("TextLabel",{Size=UDim2.new(1,-16,0,16),Position=UDim2.fromOffset(10,80),BackgroundTransparency=1,Text="Meta: $0 / $0",TextColor3=DOURADO,Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},statusFrame)
ciclosLabel = C("TextLabel",{Size=UDim2.new(0.5,-10,0,16),Position=UDim2.fromOffset(10,100),BackgroundTransparency=1,Text="Ciclos: 0",TextColor3=AMARELO,Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},statusFrame)
lucroLabel = C("TextLabel",{Size=UDim2.new(0.5,-10,0,16),Position=UDim2.fromOffset(190,100),BackgroundTransparency=1,Text="Lucro: $0",TextColor3=VERDE,Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=13},statusFrame)
function atualizarStatus(t) if statusLabel then statusLabel.Text = t end end
function atualizarDebug(t) if debugLabel then debugLabel.Text = t end end
function atualizarRadar(t,c) if radarLabel then radarLabel.Text = "Radar: "..t radarLabel.TextColor3 = c or VERDE end end
function atualizarMeta(d,m) if metaLabel then metaLabel.Text = "Meta: $"..d.." / $"..m end end
itensFalhos = {}
function itemEstaBloqueado(it) local d = itensFalhos[it] if not d then return false end if os.clock()>d.expira then itensFalhos[it]=nil return false end return true end
function marcarItemFalho(it) local d = itensFalhos[it] if not d then itensFalhos[it]={t=1,expira=os.clock()+5} else d.t=d.t+1 d.expira=os.clock()+(d.t>=2 and 10 or 5) end end
function limparCooldowns() local now = os.clock() for it,d in pairs(itensFalhos) do if now>d.expira then itensFalhos[it]=nil end end end
dinheiroAtual = 0 metaAtual = 0 pisoAtual = 0 metaBatida = false
function lerMetaFase() local pg2 = lp:FindFirstChild("PlayerGui") if not pg2 then return end for _,gui in ipairs(pg2:GetDescendants()) do if gui:IsA("TextLabel") and gui.Text then local tx = gui.Text local dn,mt = tx:match("%$(%d+)%s*/%s*%$(%d+)") if dn and mt then dinheiroAtual = tonumber(dn) or 0 metaAtual = tonumber(mt) or 0 end local ps = tx:match("Piso%s+(%d+)") if ps then pisoAtual = tonumber(ps) or 0 end end end atualizarMeta(dinheiroAtual,metaAtual) if metaAtual>0 and dinheiroAtual>=metaAtual then if not metaBatida then metaBatida=true atualizarStatus("META BATIDA!") atualizarDebug("$"..dinheiroAtual.." >= $"..metaAtual) end else metaBatida = false end end
function verificarBotoesMobile() local pg2 = lp:FindFirstChild("PlayerGui") if not pg2 then return end for _,gui in ipairs(pg2:GetDescendants()) do if gui:IsA("ScreenGui") then pcall(function() gui.Enabled=true end) end if gui:IsA("TextButton") or gui:IsA("ImageButton") then local tx = "" pcall(function() tx = gui.Text end) if tx:upper():find("CORRER") or tx:upper():find("USAR") or tx:upper():find("LOJA") then pcall(function() gui.Visible=true end) pcall(function() gui.Parent.Visible=true end) end end end end
stalkerPerto = false
function verificarStalkerPerto() local char = lp.Character if not char then return false end local root = char:FindFirstChild("HumanoidRootPart") if not root then return false end local mp = root.Position local dm = 999 local function scan(pa,dp) if dp>4 then return end for _,ch in ipairs(pa:GetChildren()) do if ch:IsA("Model") then local hum = ch:FindFirstChildOfClass("Humanoid") local hrp = ch:FindFirstChild("HumanoidRootPart") if hum and hrp and not P:GetPlayerFromCharacter(ch) and hrp.Position.Y>-50 then local ds = (hrp.Position-mp).Magnitude if ds<dm then dm = ds end end end scan(ch,dp+1) end end scan(workspace,0) local pt = dm<40 if pt then atualizarRadar("STALKER A "..math.floor(dm).."m!",VERMELHO) else atualizarRadar("Seguro",VERDE) end stalkerPerto = pt return pt end
ALTURA_SEGURA = 5
function teleportarSimples(pos) local char = lp.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart") if root then root.CFrame = CFrame.new(pos.X,pos.Y+ALTURA_SEGURA,pos.Z) end end
function teleportarElevador() local char = lp.Character if not char then return end local root = char:FindFirstChild("HumanoidRootPart") if root then root.CFrame = CFrame.new(ELEVADOR_POS.X,ELEVADOR_POS.Y+ALTURA_SEGURA,ELEVADOR_POS.Z) end end
function verificarVoidAgressivo() local char = lp.Character if not char then return false end local root = char:FindFirstChild("HumanoidRootPart") if not root then return false end if root.Position.Y<-15 then atualizarDebug("VOID! Resgatando...") teleportarElevador() task.wait(1.5) return true end local rp = RaycastParams.new() rp.FilterDescendantsInstances = {char} rp.FilterType = Enum.RaycastFilterType.Exclude local rr = workspace:Raycast(root.Position,Vector3.new(0,-10,0),rp) if not rr then atualizarDebug("Sem chao! Teleportando...") teleportarElevador() task.wait(1) return true end return false end
function acharItemMaisCaro() local pk = workspace:FindFirstChild("Pickups") if not pk then return nil,-1 end local ml = nil local mv = -1 for _,it in ipairs(pk:GetChildren()) do if it:IsA("Model") and it.PrimaryPart and not itemEstaBloqueado(it) then local pos = it.PrimaryPart.Position if not itemEmSafeZone(pos) then local vl = valoresItens[it.Name] or 0 if vl>mv then mv = vl ml = it end end end end return ml,mv end
function contarSlotsOcupados() local bp = lp:FindFirstChild("Backpack") if not bp then return 0 end local tt = 0 for _,it in ipairs(bp:GetChildren()) do if it:IsA("Tool") then tt = tt + (slotsPorItem[it.Name] or 1) end end local char = lp.Character if char then local tm = char:FindFirstChildOfClass("Tool") if tm then tt = tt + (slotsPorItem[tm.Name] or 1) end end return tt end
function garantirColisaoAtiva() local char = lp.Character if not char then return end for _,pt in ipairs(char:GetChildren()) do if pt:IsA("BasePart") then pt.CanCollide = true end end end
function pegarItem(item)
    if not item or not item.PrimaryPart then return false end
    garantirColisaoAtiva()
    local prompt = nil for _,d in ipairs(item:GetDescendants()) do if d:IsA("ProximityPrompt") then prompt = d break end end
    if not prompt then atualizarDebug("Sem prompt em "..item.Name) return false end
    local char = lp.Character local root = char and char:FindFirstChild("HumanoidRootPart") if not root then return false end
    local posItem = item.PrimaryPart.Position local slotsAntes = contarSlotsOcupados()
    local ds = stalkerPerto and 5 or 3 local dir = (root.Position-posItem) if dir.Magnitude<0.1 then dir = Vector3.new(ds,0,0) else dir = dir.Unit end
    local pf = posItem + dir*ds pf = Vector3.new(pf.X,pf.Y+ALTURA_SEGURA,pf.Z)
    root.CFrame = CFrame.new(pf) task.wait(0.6)
    if verificarVoidAgressivo() then return false end
    atualizarDebug("Tentando pegar "..item.Name)
    local fp = fireproximityprompt or (getgenv and getgenv().fireproximityprompt)
    if fp then pcall(function() fp(prompt) end) task.wait(0.8) if contarSlotsOcupados()>slotsAntes then atualizarDebug("Pegou "..item.Name) return true end end
    pcall(function() prompt:InputHoldBegin() end) task.wait(prompt.HoldDuration+0.5) pcall(function() prompt:InputHoldEnd() end) task.wait(0.6)
    local pg = contarSlotsOcupados()>slotsAntes atualizarDebug(pg and ("Pegou "..item.Name) or ("Falhou em "..item.Name)) return pg
end
-- KRLL X V18.28 - BLOCO 10/13
function acharBotaoLargarUI() local pg2 = lp:FindFirstChild("PlayerGui") if not pg2 then return nil end for _,gui in ipairs(pg2:GetDescendants()) do if (gui:IsA("TextButton") or gui:IsA("ImageButton")) and gui.Visible then local tx = "" pcall(function() tx = gui.Text end) tx = (tx or ""):upper() if tx=="LARGAR" or tx=="DROP" or tx=="SOLTAR" then return gui end end end return nil end
function largarItemAtual()
    local char = lp.Character if not char then return false end
    local tm = char:FindFirstChildOfClass("Tool") if not tm then return false end
    atualizarDebug("Largando: "..tm.Name)
    local bl = acharBotaoLargarUI()
    if bl then pcall(function() bl.MouseButton1Click:Fire() end) pcall(function() bl:Activate() end) pcall(function() bl:Fire() end) task.wait(1) if not char:FindFirstChildOfClass("Tool") then atualizarDebug("Largou com botao UI!") verificarBotoesMobile() return true end end
    pcall(function() tm:Activate() end) task.wait(1) if not char:FindFirstChildOfClass("Tool") then atualizarDebug("Largou com Activate!") verificarBotoesMobile() return true end
    pcall(function() if keypress then keypress(0x51) task.wait(0.1) keyrelease(0x51) end end) task.wait(1) if not char:FindFirstChildOfClass("Tool") then atualizarDebug("Largou com tecla Q!") verificarBotoesMobile() return true end
    local bp = lp:FindFirstChild("Backpack") if bp then pcall(function() tm.Parent = bp end) task.wait(0.5) if not char:FindFirstChildOfClass("Tool") then atualizarDebug("Guardou no Backpack!") verificarBotoesMobile() return true end end
    atualizarDebug("Falhou em largar "..tm.Name) verificarBotoesMobile() return false
end
function largarTudo()
    local char = lp.Character if not char then atualizarDebug("Sem personagem!") return false end
    garantirColisaoAtiva() teleportarElevador() task.wait(2)
    if verificarVoidAgressivo() then return false end
    local bp = lp:FindFirstChild("Backpack") if not bp then atualizarDebug("Sem backpack!") return false end
    local il = 0 atualizarDebug("Largando no elevador...")
    for i = 1,15 do
        if not autoFarmAtivo then break end
        local tbk = nil for _,it in ipairs(bp:GetChildren()) do if it:IsA("Tool") then tbk = it break end end
        if tbk then pcall(function() tbk.Parent = char end) task.wait(0.6) end
        local tm = char:FindFirstChildOfClass("Tool")
        if not tm then atualizarDebug("Esvaziou!") verificarBotoesMobile() return true end
        if largarItemAtual() then il = il + 1 atualizarDebug("Largados: "..il) else if il==0 and i>=3 then atualizarDebug("Falhou 3x, saindo...") break end end
        task.wait(0.6)
    end
    verificarBotoesMobile()
    local at = false for _,it in ipairs(bp:GetChildren()) do if it:IsA("Tool") then at = true break end end
    if char:FindFirstChildOfClass("Tool") then at = true end
    return not at
end
Ctg(scAF,"autoFarmItens","autoFarmItensDesc",146,function(v) autoFarmAtivo = v metaBatida = false if v then atualizarStatus("Iniciando farm...") atualizarDebug("Comecando...") garantirColisaoAtiva() else atualizarStatus("Parado") atualizarDebug("Parado") end end,false)
Csl(scAF,"slotsMax",206,5,8,8,function(v) slotsMaximo = v end)
resetBtn = C("TextButton",{Size=UDim2.new(1,-16,0,40),Position=UDim2.fromOffset(8,268),BackgroundColor3=Color3.fromRGB(36,38,52),Text="RESETAR ESTATISTICAS",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=12,ZIndex=13},scAF)
C("UICorner",{CornerRadius=UDim.new(0,12)},resetBtn) AddPurpleStroke(resetBtn,0.6,1) PressScale(resetBtn,0.97)
resetBtn.MouseButton1Click:Connect(function() ciclosFeitos=0 lucroTotal=0 itensFalhos={} metaBatida=false if ciclosLabel then ciclosLabel.Text="Ciclos: 0" end if lucroLabel then lucroLabel.Text="Lucro: $0" end atualizarDebug("Resetado") end)
task.spawn(function()
    local up = os.clock() local sa = -1 local ml = false local csi = 0 local fl = 0 local ee = false local pam = 0
    while rodando do
        lerMetaFase()
        if autoFarmAtivo and math.floor(os.clock())%5==0 then verificarBotoesMobile() end
        if autoFarmAtivo then
            garantirColisaoAtiva() verificarStalkerPerto()
            local char = lp.Character local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                verificarVoidAgressivo()
                if metaBatida and not ee then ee=true pam=pisoAtual autoFarmAtivo=false atualizarStatus("Meta batida! Voltando ao elevador...") teleportarElevador() task.wait(3) end
                if ee then
                    lerMetaFase()
                    if pisoAtual>pam or pisoAtual==0 then ee=false metaBatida=false autoFarmAtivo=true itensFalhos={} atualizarStatus("Elevador abriu! Continuando...") atualizarDebug("Piso "..pam.." -> "..pisoAtual) task.wait(2) else atualizarStatus("Aguardando elevador (Piso "..pisoAtual..")...") task.wait(2) end
                    task.wait(0.5)
                else
                    limparCooldowns()
                    local so = contarSlotsOcupados()
                    if so~=sa then up = os.clock() sa = so end
                    if os.clock()-up>30 then itensFalhos={} ml=false fl=0 up=os.clock() atualizarStatus("Resetando (30s)") atualizarDebug("Watchdog") task.wait(2) end
                    if so>=slotsMaximo or ml then
                        ml=true atualizarStatus("Cheio! Largando...")
                        if largarTudo() then ml=false fl=0 ciclosFeitos=ciclosFeitos+1 lucroTotal=lucroTotal+100 if ciclosLabel then ciclosLabel.Text="Ciclos: "..ciclosFeitos end if lucroLabel then lucroLabel.Text="Lucro: ~$"..lucroTotal end atualizarStatus("Largou! Ciclo "..ciclosFeitos) up=os.clock() else fl=fl+1 atualizarStatus("Falhou em largar ("..fl..")") if fl>=3 then ml=false fl=0 itensFalhos={} end task.wait(2) end
                        task.wait(1)
                    else
                        local it,vl = acharItemMaisCaro()
                        if it then csi=0 atualizarStatus("Pegando "..it.Name.." ($"..vl..")") if pegarItem(it) then up=os.clock() else marcarItemFalho(it) atualizarStatus("Falhou em "..it.Name) end task.wait(0.4) else csi=csi+1 atualizarStatus("Sem itens ("..csi..")") if csi>5 then itensFalhos={} csi=0 end task.wait(3) end
                    end
                end
            else atualizarStatus("Aguardando spawn...") task.wait(2) end
        else if not ee then ml=false csi=0 fl=0 end task.wait(1) end
        task.wait(0.3)
    end
end)
-- KRLL X V18.28 - BLOCO 11/13
scTP = C("ScrollingFrame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex=12,ScrollBarThickness=3,ScrollBarImageColor3=SCROLL_COL,CanvasSize=UDim2.new(0,0,0,300),AutomaticCanvasSize=Enum.AutomaticSize.Y},pages[5])
function teleportarParaElevador() local char = lp.Character if char then local root = char:FindFirstChild("HumanoidRootPart") if root then root.CFrame = CFrame.new(222.99313354492188,2.9980249404907227,365.6459655761719) end end end
function teleportarItemCaro() local it = acharItemMaisCaro() if it and it.PrimaryPart then teleportarSimples(it.PrimaryPart.Position) end end
function criarBotaoElegante(pa,tx,ct,y,cb)
    local btn = C("TextButton",{Size=UDim2.new(1,-16,0,48),Position=UDim2.fromOffset(8,y),BackgroundColor3=Color3.fromRGB(36,38,52),Text=tx,TextColor3=ct or W,Font=Enum.Font.GothamBold,TextSize=14,ZIndex=13},pa)
    C("UICorner",{CornerRadius=UDim.new(0,12)},btn) AddPurpleStroke(btn,0.6,1) PressScale(btn,0.97)
    btn.MouseEnter:Connect(function() pcall(function() T:Create(btn,TweenInfo.new(0.15),{BackgroundColor3=HOVER_BG}):Play() end) end)
    btn.MouseLeave:Connect(function() pcall(function() T:Create(btn,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(36,38,52)}):Play() end) end)
    btn.MouseButton1Click:Connect(cb) return btn
end
criarBotaoElegante(scTP,"TELEPORTAR PARA ELEVADOR",TC_LIGHT,8,teleportarParaElevador)
criarBotaoElegante(scTP,"TP ITEM MAIS CARO",DOURADO,64,teleportarItemCaro)
painelItemCaro = C("Frame",{Size=UDim2.fromOffset(220,70),Position=UDim2.new(0,10,0,170),BackgroundColor3=DB,BackgroundTransparency=0.1,Visible=false,ZIndex=900,Active=false},sg)
C("UICorner",{CornerRadius=UDim.new(0,14)},painelItemCaro) AddPurpleStroke(painelItemCaro,0.5,1)
dragHandleItem = C("Frame",{Size=UDim2.new(1,0,0,14),Position=UDim2.new(0,0,0,0),BackgroundTransparency=1,ZIndex=905,Active=true},painelItemCaro)
itemCaroLabel = C("TextLabel",{Size=UDim2.new(1,-16,0,26),Position=UDim2.fromOffset(8,6),BackgroundTransparency=1,Text="Procurando...",TextColor3=DOURADO,Font=Enum.Font.GothamBlack,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=901},painelItemCaro)
itemCaroInfo = C("TextLabel",{Size=UDim2.new(1,-16,0,22),Position=UDim2.new(0,8,0,32),BackgroundTransparency=1,Text="Valor: $0 | Dist: --m",TextColor3=W,Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=901},painelItemCaro)
itemCaroBtn = C("TextButton",{Size=UDim2.new(1,-16,0,18),Position=UDim2.fromOffset(8,50),BackgroundColor3=Color3.fromRGB(36,38,52),Text="IR AGORA",TextColor3=DOURADO,Font=Enum.Font.GothamBold,TextSize=10,ZIndex=902,Active=true},painelItemCaro)
C("UICorner",{CornerRadius=UDim.new(0,6)},itemCaroBtn)
itemCaroBtn.MouseButton1Click:Connect(teleportarItemCaro)
function criarPainelDragavel(pn,dh)
    local dg,ds,do2 = false,nil,nil
    Conectar(dh.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=true ds=i.Position do2=pn.Position i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dg=false end end) end end)
    Conectar(U.InputChanged,function(i) if dg and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d = i.Position-ds local cam = workspace.CurrentCamera if cam then local vps = cam.ViewportSize pn.Position = UDim2.fromOffset(math.clamp(do2.X.Offset+d.X,0,vps.X-pn.AbsoluteSize.X),math.clamp(do2.Y.Offset+d.Y,0,vps.Y-pn.AbsoluteSize.Y)) end end end)
    Conectar(U.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=false end end)
end
criarPainelDragavel(painelItemCaro,dragHandleItem)
task.spawn(function() while rodando do if painelItemCaro.Visible then local it,vl = acharItemMaisCaro() if it and it.PrimaryPart then itemCaroLabel.Text = it.Name local ds = "?" local char = lp.Character if char then local root = char:FindFirstChild("HumanoidRootPart") if root then ds = tostring(math.floor((root.Position-it.PrimaryPart.Position).Magnitude)).."m" end end itemCaroInfo.Text = "Valor: $"..vl.." | Dist: "..ds else itemCaroLabel.Text = "Nenhum item" itemCaroInfo.Text = "Valor: $0 | Dist: ---" end end task.wait(1) end end)
painelItemVisivel = false
toggleItemBtn = criarBotaoElegante(scTP,"MOSTRAR ITEM MAIS CARO",W,120,function() painelItemVisivel = not painelItemVisivel if painelItemCaro and painelItemCaro.Parent then painelItemCaro.Visible = painelItemVisivel end if toggleItemBtn and toggleItemBtn.Parent then toggleItemBtn.Text = painelItemVisivel and "OCULTAR ITEM MAIS CARO" or "MOSTRAR ITEM MAIS CARO" end end)
painelTp = C("Frame",{Size=UDim2.fromOffset(180,60),Position=UDim2.new(0,10,0,100),BackgroundColor3=DB,BackgroundTransparency=0.1,Visible=false,ZIndex=900,Active=false},sg)
C("UICorner",{CornerRadius=UDim.new(0,14)},painelTp) AddPurpleStroke(painelTp,0.5,1)
dragHandleTp = C("Frame",{Size=UDim2.new(1,0,0,14),Position=UDim2.new(0,0,0,0),BackgroundTransparency=1,ZIndex=905,Active=true},painelTp)
tpRapidoBtn = C("TextButton",{Size=UDim2.new(1,-16,1,-16),Position=UDim2.fromOffset(8,8),BackgroundColor3=Color3.fromRGB(36,38,52),Text="TP ELEVADOR",TextColor3=TC_LIGHT,Font=Enum.Font.GothamBlack,TextSize=14,ZIndex=901,Active=true},painelTp)
C("UICorner",{CornerRadius=UDim.new(0,10)},tpRapidoBtn)
tpRapidoBtn.MouseButton1Click:Connect(teleportarParaElevador)
criarPainelDragavel(painelTp,dragHandleTp)
painelVisivel = false
togglePainelBtn = criarBotaoElegante(scTP,"MOSTRAR TP RAPIDO",W,176,function() painelVisivel = not painelVisivel if painelTp and painelTp.Parent then painelTp.Visible = painelVisivel end if togglePainelBtn and togglePainelBtn.Parent then togglePainelBtn.Text = painelVisivel and "OCULTAR TP RAPIDO" or "MOSTRAR TP RAPIDO" end end)
-- KRLL X V18.28 - BLOCO 12/13
function PosCentro() local cam = workspace.CurrentCamera local vps = cam and cam.ViewportSize or Vector2.new(1280,720) return UDim2.fromOffset(math.clamp((vps.X-WIN_W)/2,0,math.max(0,vps.X-WIN_W)),math.clamp((vps.Y-WIN_H)/2,0,math.max(0,vps.Y-WIN_H))) end
function SetElementosInternosVisiveis(v) sb.Visible=v ca.Visible=v divisorRoxo.Visible=v divisorGlow.Visible=v end
function MostrarCabecalho() hdLogo.Visible=true hdTitle.Visible=true hdSub.Visible=true hdLine.Visible=true mBtn.Visible=true cBtn.Visible=true barShine.Visible=false barVer.Visible=false barName.Visible=false mp.Visible=false end
function MostrarBarrinha() hdLogo.Visible=false hdTitle.Visible=false hdSub.Visible=false hdLine.Visible=false mBtn.Visible=false cBtn.Visible=false barShine.Visible=true barVer.Visible=true barName.Visible=true mp.Visible=true end
function AbrirDeCima(ti)
    if estado=="aberto" then return end estado="aberto" animToken=animToken+1
    if ti and pages[ti] then ChangeTab(ti,true) end
    mf.BackgroundColor3=WIN_BG mf.BackgroundTransparency=WIN_TRANS mfGrad.Enabled=true
    mf.Size=UDim2.fromOffset(WIN_W,WIN_H) tb.Size=UDim2.new(1,0,0,HDR_H) mfCorner.CornerRadius=UDim.new(0,18) mfScale.Scale=1
    SetElementosInternosVisiveis(true) MostrarCabecalho()
    if not savedMfPos then savedMfPos=PosCentro() end
    mf.Position=UDim2.new(savedMfPos.X.Scale,savedMfPos.X.Offset,0,-(WIN_H+20)) mf.Visible=true
    mfTween=T:Create(mf,TweenInfo.new(0.45,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=savedMfPos}) mfTween:Play()
end
function MinimizarNova()
    if estado~="aberto" then return end estado="minimizado" animToken=animToken+1 local mt=animToken local px=mf.Position.X
    mfTween=T:Create(mf,TweenInfo.new(0.24,Enum.EasingStyle.Sine,Enum.EasingDirection.In),{Position=UDim2.new(px.Scale,px.Offset,0,-(WIN_H+30))}) mfTween:Play()
    task.delay(0.24,function()
        if mt~=animToken then return end if not mf or not mf.Parent then return end
        SetElementosInternosVisiveis(false) mfGrad.Enabled=false
        mf.BackgroundColor3=DB mf.BackgroundTransparency=BAR_TRANS mf.Size=UDim2.fromOffset(BAR_W,BAR_H) tb.Size=UDim2.new(1,0,0,BAR_H) mfCorner.CornerRadius=UDim.new(1,0)
        MostrarBarrinha() mf.Position=UDim2.new(savedMbPos.X.Scale,savedMbPos.X.Offset,0,-(BAR_H+20))
        mfTween=T:Create(mf,TweenInfo.new(0.24,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=savedMbPos}) mfTween:Play()
    end)
end
function AbrirDaBarrinha(ti)
    if estado~="minimizado" then return end estado="aberto" animToken=animToken+1 local mt=animToken local px=mf.Position.X
    mfTween=T:Create(mf,TweenInfo.new(0.18,Enum.EasingStyle.Sine,Enum.EasingDirection.In),{Position=UDim2.new(px.Scale,px.Offset,0,-(BAR_H+30))}) mfTween:Play()
    task.delay(0.18,function()
        if mt~=animToken then return end if not mf or not mf.Parent then return end
        if ti and pages[ti] then ChangeTab(ti,true) end
        mf.BackgroundColor3=WIN_BG mf.BackgroundTransparency=WIN_TRANS mfGrad.Enabled=true
        mf.Size=UDim2.fromOffset(WIN_W,WIN_H) tb.Size=UDim2.new(1,0,0,HDR_H) mfCorner.CornerRadius=UDim.new(0,18) mfScale.Scale=1
        SetElementosInternosVisiveis(true) MostrarCabecalho()
        if not savedMfPos then savedMfPos=PosCentro() end
        mf.Position=UDim2.new(savedMfPos.X.Scale,savedMfPos.X.Offset,0,-(WIN_H+20))
        mfTween=T:Create(mf,TweenInfo.new(0.32,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=savedMfPos}) mfTween:Play()
    end)
end
function FecharK()
    if estado=="fechado" then return end local alt=mf.Size.Y.Offset estado="fechado" animToken=animToken+1 local mt=animToken local px=mf.Position.X
    mfTween=T:Create(mf,TweenInfo.new(0.24,Enum.EasingStyle.Sine,Enum.EasingDirection.In),{Position=UDim2.new(px.Scale,px.Offset,0,-(alt+30))}) mfTween:Play()
    task.delay(0.24,function() if mt~=animToken then return end if not mf or not mf.Parent then return end mf.Visible=false mfScale.Scale=1 mfTween=nil end)
end
function DestruirTudo() LimparConexoes() _G_KrllxTogglePainel=nil _G_KrllxAbrirNaAba=nil pcall(function() if sg and sg.Parent then sg:Destroy() end end) end
function AbrirPainel(ti) if estado=="minimizado" then AbrirDaBarrinha(ti) else AbrirDeCima(ti) end end
_G_KrllxTogglePainel = function() if estado=="aberto" then FecharK() elseif estado=="minimizado" then AbrirDaBarrinha() else AbrirDeCima() end end
_G_KrllxAbrirNaAba = function(ti) AbrirPainel(ti) end
Conectar(mp.MouseButton1Click,function() AbrirDaBarrinha() end)
Conectar(mBtn.MouseButton1Click,function() MinimizarNova() end)
Conectar(cBtn.MouseButton1Click,function() DestruirTudo() end)
PressScale(mp,0.9) PressScale(mBtn,0.9) PressScale(cBtn,0.9)
-- KRLL X V18.28 - BLOCO 13/13
task.delay(28,function() pcall(function() if ig and ig.Parent then ig:Destroy() end end) end)
task.spawn(function()
    local sa = true local tf, bf, tfl = false, false, false local tfs, bfs, tis = 0, 0, 0
    Conectar(R.RenderStepped,function()
        if not rodando or not sa or not ig or not ig.Parent then return end
        local el = os.clock()
        if tf then local dt = el-tfs topPanelImg.Position = UDim2.new(topTargetPos.X.Scale,topTargetPos.X.Offset,topTargetPos.Y.Scale,topTargetPos.Y.Offset+math.sin(dt*1.8)*8) topPanelImg.Rotation = math.sin(dt*1.4)*1.5 end
        if bf then local dt = el-bfs botPanelImg.Position = UDim2.new(botTargetPos.X.Scale,botTargetPos.X.Offset,botTargetPos.Y.Scale,botTargetPos.Y.Offset+math.sin(dt*1.8+1.2)*8) botPanelImg.Rotation = math.sin(dt*1.4+0.8)*1.5 end
        if tfl then local dt = el-tis lc.Position = UDim2.new(0.5,0,0.5,math.sin(dt*1.8)*7) lc.Rotation = math.sin(dt*1.4)*1.2 end
    end)
    pcall(function()
        T:Create(ig,TweenInfo.new(1.4,Enum.EasingStyle.Sine),{BackgroundTransparency=0.30}):Play() task.wait(1.4)
        T:Create(auraTop,TweenInfo.new(1.4,Enum.EasingStyle.Sine),{BackgroundTransparency=0.1}):Play()
        T:Create(auraBot,TweenInfo.new(1.4,Enum.EasingStyle.Sine),{BackgroundTransparency=0.1}):Play() task.wait(1.0)
        task.spawn(function() while rodando and ig and ig.Parent and sa do T:Create(auraTop,TweenInfo.new(1.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{BackgroundTransparency=0.35}):Play() T:Create(auraBot,TweenInfo.new(1.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{BackgroundTransparency=0.35}):Play() task.wait(1.7) if not sa then break end T:Create(auraTop,TweenInfo.new(1.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{BackgroundTransparency=0.1}):Play() T:Create(auraBot,TweenInfo.new(1.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{BackgroundTransparency=0.1}):Play() task.wait(1.7) end end)
        local t1 = T:Create(topPanelImg,TweenInfo.new(1.1,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=topTargetPos}) t1:Play() t1.Completed:Wait() tf=true tfs=os.clock() task.wait(0.15)
        local t2 = T:Create(botPanelImg,TweenInfo.new(1.1,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=botTargetPos}) t2:Play() t2.Completed:Wait() bf=true bfs=os.clock() task.wait(0.3)
        local t3 = T:Create(lc,TweenInfo.new(1.1,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=UDim2.new(0.5,0,0.5,0)}) t3:Play() t3.Completed:Wait() tfl=true tis=os.clock() task.wait(0.2)
        T:Create(splashShine,TweenInfo.new(1.0,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Offset=Vector2.new(1,0)}):Play()
        T:Create(tvStroke,TweenInfo.new(0.4,Enum.EasingStyle.Sine),{Transparency=0,Thickness=5}):Play()
        T:Create(tvTitle,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{TextSize=105}):Play()
        task.delay(0.45,function() if tvStroke and tvStroke.Parent then T:Create(tvStroke,TweenInfo.new(0.8,Enum.EasingStyle.Sine),{Transparency=1,Thickness=2}):Play() end if tvTitle and tvTitle.Parent then T:Create(tvTitle,TweenInfo.new(0.6,Enum.EasingStyle.Sine),{TextSize=95}):Play() end end)
        task.wait(2.8) tf=false bf=false tfl=false
        T:Create(topPanelImg,TweenInfo.new(1.0,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Position=UDim2.new(0.24,0,2.5,0),Rotation=0}):Play() task.wait(0.22)
        T:Create(botPanelImg,TweenInfo.new(1.0,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Position=UDim2.new(0.76,0,2.8,0),Rotation=0}):Play()
        T:Create(lc,TweenInfo.new(1.0,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Position=UDim2.new(0.5,0,-0.6,0),Rotation=0}):Play() task.wait(1.0)
        sa=false
        T:Create(auraTop,TweenInfo.new(1.2,Enum.EasingStyle.Sine),{BackgroundTransparency=1}):Play()
        T:Create(auraBot,TweenInfo.new(1.2,Enum.EasingStyle.Sine),{BackgroundTransparency=1}):Play()
        T:Create(coreTop,TweenInfo.new(1.2,Enum.EasingStyle.Sine),{BackgroundTransparency=1}):Play()
        T:Create(coreBot,TweenInfo.new(1.2,Enum.EasingStyle.Sine),{BackgroundTransparency=1}):Play()
        T:Create(ig,TweenInfo.new(1.2,Enum.EasingStyle.Sine),{BackgroundTransparency=1}):Play() task.wait(1.2)
        if ig and ig.Parent then ig:Destroy() end
    end)
    pcall(function() if ig and ig.Parent then ig:Destroy() end end)
    if pokeFloatBtn and pokeFloatBtn.Parent then pokeFloatBtn.Visible = true end
    if mf and mf.Parent and estado=="fechado" then AbrirDeCima() end
end)
