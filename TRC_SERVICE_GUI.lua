--[[
    TRC SERVICE - GUI (copia del video) + Eclipsed Real Equip
    Los remotes SOLO se disparan al pulsar el boton "Change" de cada personaje.
]]

local CONFIG = {
	Title      = "TRC SERVICE",
	Subtitle   = "SONIC.EXE ECLIPSED",
	Version    = "v1.0.0",
	Author     = "Scripterblabla",
	Credit     = "Cleiver",
	ToggleKey  = Enum.KeyCode.RightShift,
	SectionTag = "ECLIPSED CHARACTERS",
	NoteText   = "Pick a character and press Change to equip it. If it doesn't work, rejoin and try again.",

	-- Imagenes: pon aqui tus assets "rbxassetid://123456" (en el video son imagenes subidas)
	LogoId     = "",   -- gato TRC (loading, sidebar, boton flotante, banners)
	BannerId   = "",   -- fondo "TRC SERVICE" (About y Community)

	Discord     = "https://discord.gg/",
	ProfileLink = "https://notgunslol-lol.github.io/NotGunsLol.Offcial/scripterblabla-notgunslol-Gold.html",
	PayPal      = "https://paypal.me/",
}

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer

---------------------------------------------------------------------
-- Personajes
---------------------------------------------------------------------
local Characters = {
	{Display = "Tails", Args = {"tails", "Tails"}},
	{Display = "Knuckles", Args = {"knuckles", "Knuckles"}},
	{Display = "Eggman", Args = {"eggman", "Eggman"}},
	{Display = "Amy", Args = {"amy", "Amy"}},
	{Display = "Cream", Args = {"cream", "Cream"}},
	{Display = "Sally", Args = {"sally", "Sally"}},
	{Display = "Shadow", Args = {"shadow", "Shadow"}},
	{Display = "Rouge", Args = {"rouge", "Rouge"}},
	{Display = "Metal Sonic", Args = {"metalsonic", "MetalSonic", "Metal Sonic"}},
	{Display = "Metal Knuckles", Args = {"metalknuckles", "MetalKnuckles"}},
	{Display = "Silver", Args = {"silver", "Silver"}},
	{Display = "Blaze", Args = {"blaze", "Blaze"}},
	{Display = "Espio", Args = {"espio", "Espio"}},
	{Display = "Vector", Args = {"vector", "Vector"}},
	{Display = "Charmy", Args = {"charmy", "Charmy"}},
	{Display = "Sonic", Args = {"sonic", "Sonic"}},

	{Display = "Sonic.EXE", Args = {"sonicexe", "SonicEXE", "Sonic.EXE", "sonic.exe"}},
	{Display = "Kolossos", Args = {"kolossos", "Kolossos"}},
	{Display = "Kolossos (Baston)", Args = {"kolossosbaston", "KolossosBaston", "kolossos baston", "Kolossos (Baston)", "baston", "Baston"}},
	{Display = "Tails Doll", Args = {"tailsdoll", "TailsDoll", "Tails Doll"}},
	{Display = "Nexus", Args = {"nexus", "Nexus", "furnace", "Furnace"}},
	{Display = "Lord X", Args = {"lordx", "LordX", "Lord X"}},

	{Display = "Super Sonic", Args = {"supersonic", "SuperSonic", "Super Sonic", "super sonic"}},
	{Display = "Fleetway", Args = {"fleetway", "Fleetway", "fleetwaysupersonic", "FleetwaySuperSonic"}},
	{Display = "2011x", Args = {"2011x", "2011X", "x", "X"}},
	{Display = "Meal", Args = {"meal", "Meal"}},
	{Display = "OM Knuckles", Args = {"omknuckles", "OMKnuckles", "OM Knuckles", "om knuckles"}},
	{Display = "OM Eggman", Args = {"omeggman", "OMEggman", "OM Eggman", "om eggman"}},
	{Display = "Tetanus", Args = {"tetanus", "Tetanus"}},
	{Display = "Doll", Args = {"doll", "Doll"}},
	{Display = "Furnace", Args = {"furnace", "Furnace"}},
	{Display = "Sonic (Private)", Args = {"sonic", "Sonic"}},

	{Display = "Tikal", Args = {"tikal", "Tikal"}},
	{Display = "Crazed Tails", Args = {"crazedtails", "CrazedTails", "Crazed Tails", "crazed tails"}},
	{Display = "Crazed Amy", Args = {"crazedamy", "CrazedAmy", "Crazed Amy", "crazed amy"}},
	{Display = "Crazy Amy", Args = {"crazyamy", "CrazyAmy", "Crazy Amy", "crazy amy"}},
	{Display = "Exetior", Args = {"exetior", "Exetior"}},
	{Display = "Fleetway Amy", Args = {"fleetwayamy", "FleetwayAmy", "Fleetway Amy", "fleetway amy"}},
	{Display = "Vanilla", Args = {"vanilla", "Vanilla"}},
	{Display = "Cheese", Args = {"cheese", "Cheese"}},
	{Display = "Chocola", Args = {"chocola", "Chocola"}},
	{Display = "Orbot", Args = {"orbot", "Orbot"}},
	{Display = "Cubot", Args = {"cubot", "Cubot"}},
	{Display = "Sonic (Admin)", Args = {"sonic", "Sonic", "adminsonic", "AdminSonic"}},
	{Display = "Normal EXE", Args = {"normalexe", "NormalEXE", "Normal EXE", "normal.exe"}},

	{Display = "Freddy", Args = {"freddy", "Freddy"}},
	{Display = "Mario", Args = {"mario", "Mario"}},
	{Display = "Kit", Args = {"kit", "Kit", "a kit"}},
	{Display = "Hyper Sonic", Args = {"hypersonic", "HyperSonic", "Hyper Sonic", "hyper sonic"}},
	{Display = "Super Tails", Args = {"supertails", "SuperTails", "Super Tails", "super tails"}},
	{Display = "Among Us", Args = {"amongus", "AmongUs", "Among Us", "among us"}},
	{Display = "Tails Doll Superviviente", Args = {"tailsdollsuperviviente", "TailsDollSuperviviente", "Tails Doll Superviviente", "tails doll survivor"}},
	{Display = "Crimson X", Args = {"crimsonx", "CrimsonX", "Crimson X", "crimsom x", "crimsomx"}},
	{Display = "Rewrite", Args = {"rewrite", "Rewrite"}},
	{Display = "La Silla de la Abuela", Args = {"lasilladelaabuela", "LaSillaDeLaAbuela", "La Silla de la Abuela", "grandma chair", "silla abuela"}},
	{Display = "EYX", Args = {"eyx", "EYX"}},
	{Display = "Pistola de Sombras", Args = {"pistolasombras", "PistolaSombras", "Pistola de Sombras", "shadowpistol", "ShadowPistol", "pistola sombras", "shadow gun"}},
	{Display = "Resurgimiento", Args = {"resurgimiento", "Resurgimiento", "resurgence", "Resurgence"}},
	{Display = "Gato", Args = {"gato", "Gato", "cat", "Cat"}},
	{Display = "Super Kolossos", Args = {"superkolossos", "SuperKolossos", "super kolossos", "Super Kolossos"}},
	{Display = "Neo Metal Sonic", Args = {"neometalsonic", "NeoMetalSonic", "neo metal sonic", "Neo Metal Sonic"}},
	{Display = "MJ", Args = {"mj", "MJ", "michaeljackson", "MichaelJackson"}},
	{Display = "Soniku", Args = {"soniku", "Soniku"}},
	{Display = "Colmillo", Args = {"colmillo", "Colmillo", "fang", "Fang"}},
	{Display = "Miau", Args = {"miau", "Miau", "meow", "Meow"}},
	{Display = "Encantador", Args = {"encantador", "Encantador", "charmer", "Charmer"}},
	{Display = "Enredo", Args = {"enredo", "Enredo", "tangle", "Tangle"}},
	{Display = "Susurro", Args = {"susurro", "Susurro", "whisper", "Whisper"}},

	{Display = "Mephiles", Args = {"mephiles", "Mephiles", "mephiles the dark", "MephilesTheDark"}},
	{Display = "Infinite", Args = {"infinite", "Infinite"}},
	{Display = "Sonic Caballero", Args = {"soniccaballero", "SonicCaballero", "Sonic Caballero", "knightsonic", "KnightSonic", "sirsonic", "SirSonic"}},
	{Display = "Steve", Args = {"steve", "Steve"}},
	{Display = "Sans", Args = {"sans", "Sans"}},
	{Display = "Green", Args = {"green", "Green"}},
	{Display = "Sad", Args = {"sad", "Sad"}},
}

---------------------------------------------------------------------
-- Equipar (SOLO se llama desde el boton Change)
---------------------------------------------------------------------
local possibleRemotes = {
	{"remotes", "morphs"}, {"Remotes", "Morphs"}, {"remotes", "Morphs"}, {"Remotes", "morphs"},
	{"remotes", "SelectCharacter"}, {"Remotes", "SelectCharacter"},
	{"remotes", "ChangeCharacter"}, {"Remotes", "ChangeCharacter"},
	{"remotes", "CharacterSelect"}, {"Remotes", "CharacterSelect"},
	{"Events", "SelectCharacter"}, {"Events", "Morph"},
	{"Network", "SelectCharacter"}, {"Controllers", "SelectCharacter"},
}

local function fireRemote(remote, args)
	for _, arg in ipairs(args) do
		local ok = pcall(function()
			if remote:IsA("RemoteEvent") then
				remote:FireServer(arg)
			else
				remote:InvokeServer(arg)
			end
		end)
		if ok then return true end
	end
	return false
end

local toast -- definido mas abajo

local function EquipRealCharacter(displayName, args)
	local fired = false

	for _, path in ipairs(possibleRemotes) do
		local current = ReplicatedStorage
		for _, name in ipairs(path) do
			current = current and current:FindFirstChild(name)
		end
		if current and (current:IsA("RemoteEvent") or current:IsA("RemoteFunction")) then
			if fireRemote(current, args) then fired = true end
		end
	end

	if not fired then
		for _, r in ipairs(ReplicatedStorage:GetDescendants()) do
			if r:IsA("RemoteEvent") or r:IsA("RemoteFunction") then
				local l = string.lower(r.Name)
				if l:find("morph") or l:find("char") or l:find("select") or l:find("pick") then
					if fireRemote(r, args) then fired = true end
				end
			end
		end
	end

	toast(fired and ("Trying to equip: " .. displayName) or ("No remote found for: " .. displayName))
end

---------------------------------------------------------------------
-- Colores (sacados del video)
---------------------------------------------------------------------
local C = {
	win    = Color3.fromRGB(14, 14, 17),
	side   = Color3.fromRGB(10, 10, 12),
	card   = Color3.fromRGB(18, 18, 22),
	row    = Color3.fromRGB(22, 22, 27),
	tile   = Color3.fromRGB(13, 13, 16),
	pill   = Color3.fromRGB(40, 40, 46),
	text   = Color3.fromRGB(240, 240, 245),
	sub    = Color3.fromRGB(110, 110, 120),
	dim    = Color3.fromRGB(150, 150, 160),
	white  = Color3.fromRGB(255, 255, 255),
	orange = Color3.fromRGB(230, 120, 50),
	green  = Color3.fromRGB(60, 200, 120),
	blue   = Color3.fromRGB(70, 120, 230),
}

local F = {
	reg  = Enum.Font.Montserrat,
	med  = Enum.Font.MontserratMedium,
	semi = Enum.Font.MontserratSemiBold,
	bold = Enum.Font.MontserratBold,
}

---------------------------------------------------------------------
-- Utilidades
---------------------------------------------------------------------
local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end

local function tween(o, t, props, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

local function corner(o, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 8)}, o) end

local function stroke(o, color, transp, thick)
	return new("UIStroke", {
		Color = color or C.white, Transparency = transp or 0.9, Thickness = thick or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, o)
end

local function gradient(o, c0, c1, rot, t0, t1)
	return new("UIGradient", {
		Color = ColorSequence.new(c0, c1), Rotation = rot or 90,
		Transparency = NumberSequence.new(t0 or 0, t1 or 0),
	}, o)
end

local function label(parent, props)
	local d = {
		BackgroundTransparency = 1, Font = F.med, TextColor3 = C.text, TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, Text = "",
	}
	for k, v in pairs(props) do d[k] = v end
	return new("TextLabel", d, parent)
end

local function frame(parent, props)
	local d = {BackgroundColor3 = C.card, BorderSizePixel = 0}
	for k, v in pairs(props) do d[k] = v end
	return new("Frame", d, parent)
end

local function spaced(s)
	local out = {}
	for ch in s:gmatch(".") do out[#out + 1] = ch end
	return table.concat(out, " ")
end

local connections = {}
local function connect(sig, fn)
	local c = sig:Connect(fn)
	connections[#connections + 1] = c
	return c
end

local function logoImage(parent, size, pos, radius)
	local tile = frame(parent, {Size = size, Position = pos or UDim2.new(), BackgroundColor3 = C.white})
	corner(tile, radius or 12)
	if CONFIG.LogoId ~= "" then
		new("ImageLabel", {
			Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = CONFIG.LogoId, ScaleType = Enum.ScaleType.Crop,
		}, tile)
		corner(tile:FindFirstChildOfClass("ImageLabel"), radius or 12)
	else
		tile.BackgroundColor3 = Color3.fromRGB(235, 235, 238)
		label(tile, {Size = UDim2.new(1, 0, 1, 0), Text = "TRC", Font = F.bold, TextScaled = true,
			TextColor3 = Color3.fromRGB(15, 15, 18), TextXAlignment = Enum.TextXAlignment.Center})
		new("UIPadding", {PaddingTop = UDim.new(0.3, 0), PaddingBottom = UDim.new(0.3, 0), PaddingLeft = UDim.new(0.18, 0), PaddingRight = UDim.new(0.18, 0)},
			tile:FindFirstChildOfClass("TextLabel"))
	end
	return tile
end

local function bannerBackground(parent, h)
	local b = frame(parent, {Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = Color3.fromRGB(26, 26, 30), ClipsDescendants = true})
	corner(b, 14)
	if CONFIG.BannerId ~= "" then
		new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = CONFIG.BannerId, ScaleType = Enum.ScaleType.Crop}, b)
	else
		gradient(b, Color3.fromRGB(38, 38, 44), Color3.fromRGB(8, 8, 10), 20)
		label(b, {Size = UDim2.new(1, 0, 0.6, 0), Position = UDim2.new(0, 0, 0.35, 0), Text = "TRC SERVICE", Font = F.bold,
			TextSize = 70, TextColor3 = Color3.fromRGB(120, 120, 128), TextTransparency = 0.65, TextXAlignment = Enum.TextXAlignment.Center})
	end
	return b
end

local function copy(text, msg)
	local ok = pcall(function() (setclipboard or toclipboard or set_clipboard)(text) end)
	toast(ok and (msg or "Copied to clipboard") or "Your executor can't copy to clipboard")
end

---------------------------------------------------------------------
-- ScreenGui
---------------------------------------------------------------------
local parentGui = LocalPlayer:WaitForChild("PlayerGui")
pcall(function() if gethui then parentGui = gethui() end end)

pcall(function()
	local old = parentGui:FindFirstChild("TRC_Service")
	if old then old:Destroy() end
end)

local Gui = new("ScreenGui", {
	Name = "TRC_Service", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
}, parentGui)

-- Contenedor con escala fija (el video esta grabado en un lienzo de 1568x688)
local function makeHolder(w, h, parent)
	local holder = new("Frame", {
		Size = UDim2.new(0, w, 0, h), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
		BackgroundTransparency = 1,
	}, parent)
	local us = new("UIScale", {}, holder)
	local function upd()
		local v = Gui.AbsoluteSize
		us.Scale = math.clamp(math.min(v.X / 1568, v.Y / 688), 0.35, 1.8)
	end
	upd()
	connect(Gui:GetPropertyChangedSignal("AbsoluteSize"), upd)
	return holder, us
end

---------------------------------------------------------------------
-- Info del jugador
---------------------------------------------------------------------
local DisplayName = LocalPlayer.DisplayName
local UserName = LocalPlayer.Name
local executorName = "Delta"
pcall(function() if identifyexecutor then executorName = tostring((identifyexecutor())) end end)

local startTick = tick()
local executions = 0

---------------------------------------------------------------------
-- VENTANA PRINCIPAL
---------------------------------------------------------------------
local WIN_W, WIN_H, HEAD_H, SIDE_W = 1048, 652, 95, 250

local MainHolder = makeHolder(WIN_W, WIN_H, Gui)
MainHolder.Visible = false

local Main = new("CanvasGroup", {
	Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = C.win, BorderSizePixel = 0, GroupTransparency = 1,
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
}, MainHolder)
corner(Main, 22)
stroke(Main, C.white, 0.35, 1.5)
local MainScale = new("UIScale", {Scale = 0.94}, Main)

-- Sidebar
local Sidebar = frame(Main, {Size = UDim2.new(0, SIDE_W, 1, 0), BackgroundColor3 = C.side})
frame(Sidebar, {Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0), BackgroundColor3 = C.white, BackgroundTransparency = 0.94})

logoImage(Sidebar, UDim2.new(0, 50, 0, 50), UDim2.new(0, 20, 0, 16), 12)
label(Sidebar, {Position = UDim2.new(0, 81, 0, 20), Size = UDim2.new(0, 160, 0, 20), Text = CONFIG.Title, Font = F.bold, TextSize = 15})
label(Sidebar, {Position = UDim2.new(0, 81, 0, 42), Size = UDim2.new(0, 160, 0, 18), Text = CONFIG.Version, Font = F.med, TextSize = 12, TextColor3 = C.sub})
frame(Sidebar, {Size = UDim2.new(0, 210, 0, 1), Position = UDim2.new(0, 20, 0, 83), BackgroundColor3 = C.white, BackgroundTransparency = 0.93})

-- Perfil abajo
local Profile = frame(Sidebar, {Size = UDim2.new(0, 223, 0, 76), Position = UDim2.new(0, 14, 1, -92), BackgroundColor3 = C.card})
corner(Profile, 18)
stroke(Profile, C.white, 0.94, 1)
local Avatar = frame(Profile, {Size = UDim2.new(0, 52, 0, 52), Position = UDim2.new(0, 12, 0, 12), BackgroundColor3 = C.orange})
corner(Avatar, 26)
local avatarImg = new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = ""}, Avatar)
corner(avatarImg, 26)
task.spawn(function()
	pcall(function()
		avatarImg.Image = Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
	end)
end)
label(Profile, {Position = UDim2.new(0, 75, 0, 20), Size = UDim2.new(0, 140, 0, 18), Text = string.upper(DisplayName), Font = F.bold, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd})
label(Profile, {Position = UDim2.new(0, 75, 0, 40), Size = UDim2.new(0, 140, 0, 16), Text = "@" .. string.upper(UserName), Font = F.med, TextSize = 11, TextColor3 = C.sub, TextTruncate = Enum.TextTruncate.AtEnd})

-- Header
local Header = frame(Main, {Size = UDim2.new(1, -SIDE_W, 0, HEAD_H), Position = UDim2.new(0, SIDE_W, 0, 0), BackgroundColor3 = C.win, ZIndex = 5})
frame(Header, {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = C.white, BackgroundTransparency = 0.94, ZIndex = 5})
local PageTitle = label(Header, {Position = UDim2.new(0, 28, 0, 22), Size = UDim2.new(0, 400, 0, 28), Text = "Scripts", Font = F.bold, TextSize = 22, ZIndex = 6})
local PageSub = label(Header, {Position = UDim2.new(0, 28, 0, 52), Size = UDim2.new(0, 400, 0, 18), Text = "Execute your scripts", Font = F.med, TextSize = 13, TextColor3 = C.sub, ZIndex = 6})

local Whitelist = frame(Header, {Size = UDim2.new(0, 192, 0, 41), Position = UDim2.new(1, -329, 0, 19), BackgroundColor3 = C.pill, ZIndex = 6})
corner(Whitelist, 20)
local WDot = frame(Whitelist, {Size = UDim2.new(0, 11, 0, 11), Position = UDim2.new(0, 20, 0.5, -5), BackgroundColor3 = C.dim, ZIndex = 7})
corner(WDot, 6)
label(Whitelist, {Position = UDim2.new(0, 46, 0, 0), Size = UDim2.new(1, -50, 1, 0), Text = "WHITELISTED", Font = F.bold, TextSize = 12, ZIndex = 7})
task.spawn(function() -- el punto "respira"
	while Gui.Parent do
		tween(WDot, 1.1, {BackgroundColor3 = C.white}, Enum.EasingStyle.Sine)
		task.wait(1.1)
		tween(WDot, 1.1, {BackgroundColor3 = C.dim}, Enum.EasingStyle.Sine)
		task.wait(1.1)
	end
end)

local function headerButton(xOff, glyph)
	local b = new("TextButton", {
		Size = UDim2.new(0, 44, 0, 44), Position = UDim2.new(1, xOff, 0, 17), BackgroundColor3 = C.pill,
		Text = "", AutoButtonColor = false, ZIndex = 6,
	}, Header)
	corner(b, 14)
	local g = label(b, {Size = UDim2.new(1, 0, 1, 0), Text = glyph, Font = F.bold, TextSize = 18, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = C.dim, ZIndex = 7})
	b.MouseEnter:Connect(function() tween(b, 0.15, {BackgroundColor3 = Color3.fromRGB(58, 58, 66)}); tween(g, 0.15, {TextColor3 = C.white}) end)
	b.MouseLeave:Connect(function() tween(b, 0.15, {BackgroundColor3 = C.pill}); tween(g, 0.15, {TextColor3 = C.dim}) end)
	return b
end
local MinBtn = headerButton(-119, "–")
local CloseBtn = headerButton(-66, "×")

-- Contenido
local Content = frame(Main, {Size = UDim2.new(1, -SIDE_W, 1, -HEAD_H), Position = UDim2.new(0, SIDE_W, 0, HEAD_H), BackgroundColor3 = C.win, ClipsDescendants = true})
local Cover = frame(Main, {Size = UDim2.new(1, -SIDE_W, 1, -HEAD_H), Position = UDim2.new(0, SIDE_W, 0, HEAD_H), BackgroundColor3 = C.win, BackgroundTransparency = 1, ZIndex = 20, Active = false})

local pages, tabs, currentPage = {}, {}, nil
local titles = {
	Scripts = {"Scripts", "Execute your scripts"},
	Credit = {"Credit", "Meet the team behind " .. CONFIG.Title},
	["FPS & RTX"] = {"FPS & RTX", "Performance and visuals"},
}

local function showPage(name, instant)
	if currentPage == name then return end
	currentPage = name
	for n, t in pairs(tabs) do
		local active = (n == name)
		tween(t.bg, 0.25, {BackgroundTransparency = active and 0 or 1})
		tween(t.text, 0.25, {TextColor3 = active and Color3.fromRGB(15, 15, 18) or C.sub})
		tween(t.icon, 0.25, {ImageColor3 = active and Color3.fromRGB(15, 15, 18) or C.sub})
	end
	PageTitle.Text, PageSub.Text = titles[name][1], titles[name][2]
	if instant then
		for n, p in pairs(pages) do p.Visible = (n == name) end
		return
	end
	Cover.BackgroundTransparency = 0.05
	for n, p in pairs(pages) do p.Visible = (n == name) end
	pages[name].CanvasPosition = Vector2.new(0, 0)
	tween(Cover, 0.35, {BackgroundTransparency = 1})
end

local function addTab(name, order, drawIcon)
	local b = new("TextButton", {
		Size = UDim2.new(0, 220, 0, 53), Position = UDim2.new(0, 15, 0, 100 + (order - 1) * 62),
		BackgroundColor3 = C.white, BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
	}, Sidebar)
	corner(b, 15)
	gradient(b, Color3.fromRGB(255, 255, 255), Color3.fromRGB(200, 202, 210), 90)
	local icon = drawIcon(b)
	local t = label(b, {Position = UDim2.new(0, 61, 0, 0), Size = UDim2.new(1, -70, 1, 0), Text = name, Font = F.semi, TextSize = 16, TextColor3 = C.sub})

	local page = new("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
		ScrollBarThickness = 4, ScrollBarImageColor3 = Color3.fromRGB(200, 200, 205), ScrollBarImageTransparency = 0.3,
		AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
		ElasticBehavior = Enum.ElasticBehavior.Never,
	}, Content)
	new("UIListLayout", {Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder}, page)
	new("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 18), PaddingLeft = UDim.new(0, 19), PaddingRight = UDim.new(0, 22)}, page)

	pages[name] = page
	tabs[name] = {bg = b, text = t, icon = icon}
	b.MouseEnter:Connect(function() if currentPage ~= name then tween(t, 0.15, {TextColor3 = C.text}) end end)
	b.MouseLeave:Connect(function() if currentPage ~= name then tween(t, 0.15, {TextColor3 = C.sub}) end end)
	b.MouseButton1Click:Connect(function() showPage(name) end)
	return page
end

-- Iconos de las pestañas (dibujados con frames, como los vectores del video)
local function iconWrapper(parent)
	local img = new("ImageLabel", {Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(0, 20, 0.5, -11), BackgroundTransparency = 1, ImageColor3 = C.sub, Image = ""}, parent)
	return img
end
local function iconScripts(parent)
	local img = iconWrapper(parent)
	local l = label(img, {Size = UDim2.new(1, 8, 1, 0), Position = UDim2.new(0, -4, 0, 0), Text = "</>", Font = F.bold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = C.white})
	img:GetPropertyChangedSignal("ImageColor3"):Connect(function() l.TextColor3 = img.ImageColor3 end)
	return img
end
local function iconUser(parent)
	local img = iconWrapper(parent)
	local head = frame(img, {Size = UDim2.new(0, 9, 0, 9), Position = UDim2.new(0.5, -4, 0, 1), BackgroundTransparency = 1})
	corner(head, 5)
	local hs = stroke(head, C.white, 0, 1.6)
	local body = frame(img, {Size = UDim2.new(0, 18, 0, 8), Position = UDim2.new(0.5, -9, 1, -9), BackgroundTransparency = 1})
	corner(body, 5)
	local bs = stroke(body, C.white, 0, 1.6)
	img:GetPropertyChangedSignal("ImageColor3"):Connect(function() hs.Color = img.ImageColor3; bs.Color = img.ImageColor3 end)
	hs.Color, bs.Color = C.sub, C.sub
	return img
end
local function iconBars(parent)
	local img = iconWrapper(parent)
	local bars = {}
	for i, h in ipairs({10, 18, 13}) do
		local f = frame(img, {Size = UDim2.new(0, 3, 0, h), Position = UDim2.new(0, 3 + (i - 1) * 7, 1, -h - 2), BackgroundColor3 = C.sub})
		corner(f, 2)
		bars[#bars + 1] = f
	end
	img:GetPropertyChangedSignal("ImageColor3"):Connect(function() for _, f in ipairs(bars) do f.BackgroundColor3 = img.ImageColor3 end end)
	return img
end

local ScriptsPage = addTab("Scripts", 1, iconScripts)
local CreditPage = addTab("Credit", 2, iconUser)
local FxPage = addTab("FPS & RTX", 3, iconBars)

---------------------------------------------------------------------
-- Componentes de UI
---------------------------------------------------------------------
local function card(parent, order, title, tint)
	local f = frame(parent, {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = tint or C.card, LayoutOrder = order})
	corner(f, 18)
	stroke(f, C.white, 0.93, 1)
	new("UIPadding", {PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 17), PaddingRight = UDim.new(0, 17)}, f)
	new("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, f)
	if title then
		label(f, {Size = UDim2.new(1, 0, 0, 24), Text = title, Font = F.bold, TextSize = 11, TextColor3 = C.sub, LayoutOrder = 0})
	end
	return f
end

local function row(parent, order, h)
	local r = frame(parent, {Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = C.row, LayoutOrder = order})
	corner(r, 14)
	return r
end

local function lightButton(parent, text, size, pos, onClick, dark)
	local b = new("TextButton", {
		Size = size, Position = pos, BackgroundColor3 = C.white, Text = text, Font = F.bold, TextSize = 14,
		TextColor3 = dark and C.text or Color3.fromRGB(20, 20, 24), AutoButtonColor = false, BorderSizePixel = 0,
	}, parent)
	corner(b, 12)
	if dark then
		b.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
		stroke(b, C.white, 0.9, 1)
	else
		gradient(b, Color3.fromRGB(215, 218, 226), Color3.fromRGB(150, 155, 168), 90)
	end
	local us = new("UIScale", {}, b)
	b.MouseEnter:Connect(function() tween(b, 0.15, {BackgroundColor3 = dark and Color3.fromRGB(44, 44, 52) or Color3.fromRGB(255, 255, 255)}) end)
	b.MouseLeave:Connect(function() tween(b, 0.15, {BackgroundColor3 = dark and Color3.fromRGB(30, 30, 35) or C.white}) end)
	b.MouseButton1Down:Connect(function() tween(us, 0.08, {Scale = 0.94}) end)
	b.MouseButton1Up:Connect(function() tween(us, 0.12, {Scale = 1}, Enum.EasingStyle.Back) end)
	b.MouseButton1Click:Connect(function() if onClick then onClick() end end)
	return b
end

local function toggle(parent, default, cb)
	local state = default
	local sw = new("TextButton", {
		Size = UDim2.new(0, 58, 0, 34), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0),
		BackgroundColor3 = state and Color3.fromRGB(88, 88, 96) or Color3.fromRGB(36, 36, 42), Text = "", AutoButtonColor = false,
	}, parent)
	corner(sw, 17)
	stroke(sw, C.white, 0.92, 1)
	local knob = frame(sw, {
		Size = UDim2.new(0, 24, 0, 24), AnchorPoint = Vector2.new(0, 0.5),
		Position = state and UDim2.new(1, -29, 0.5, 0) or UDim2.new(0, 5, 0.5, 0),
		BackgroundColor3 = state and Color3.fromRGB(16, 16, 20) or Color3.fromRGB(95, 95, 104),
	})
	corner(knob, 12)
	local function set(v, silent)
		state = v
		tween(sw, 0.22, {BackgroundColor3 = v and Color3.fromRGB(88, 88, 96) or Color3.fromRGB(36, 36, 42)})
		tween(knob, 0.25, {
			Position = v and UDim2.new(1, -29, 0.5, 0) or UDim2.new(0, 5, 0.5, 0),
			BackgroundColor3 = v and Color3.fromRGB(16, 16, 20) or Color3.fromRGB(95, 95, 104),
		}, Enum.EasingStyle.Back)
		if not silent and cb then cb(v) end
	end
	sw.MouseButton1Click:Connect(function() set(not state) end)
	return {Set = set, Get = function() return state end}
end

local function settingRow(parent, order, title, sub, h)
	local r = row(parent, order, h or 76)
	label(r, {Position = UDim2.new(0, 20, 0, 16), Size = UDim2.new(1, -100, 0, 22), Text = title, Font = F.bold, TextSize = 15})
	label(r, {Position = UDim2.new(0, 20, 0, 40), Size = UDim2.new(1, -100, 0, 18), Text = sub, Font = F.med, TextSize = 12, TextColor3 = C.sub})
	return r
end

local function slider(parent, order, title, minV, maxV, default, onChange)
	local r = row(parent, order, 84)
	label(r, {Position = UDim2.new(0, 20, 0, 12), Size = UDim2.new(0.6, 0, 0, 20), Text = title, Font = F.semi, TextSize = 13, TextColor3 = C.dim})
	local val = label(r, {Position = UDim2.new(1, -100, 0, 12), Size = UDim2.new(0, 80, 0, 20), Text = string.format("%.2f", default), Font = F.bold, TextSize = 13, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Right})
	local track = new("TextButton", {
		Size = UDim2.new(1, -40, 0, 8), Position = UDim2.new(0, 20, 0, 52), BackgroundColor3 = Color3.fromRGB(34, 34, 40), Text = "", AutoButtonColor = false,
	}, r)
	corner(track, 4)
	local fill = frame(track, {Size = UDim2.new((default - minV) / (maxV - minV), 0, 1, 0), BackgroundColor3 = Color3.fromRGB(110, 110, 120)})
	corner(fill, 4)
	local knob = frame(track, {Size = UDim2.new(0, 22, 0, 22), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new((default - minV) / (maxV - minV), 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(150, 150, 160)})
	corner(knob, 11)
	local dragging = false
	local function setFromX(x)
		local a = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
		fill.Size = UDim2.new(a, 0, 1, 0)
		knob.Position = UDim2.new(a, 0, 0.5, 0)
		local v = minV + (maxV - minV) * a
		val.Text = string.format("%.2f", v)
		onChange(v)
	end
	track.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			tween(knob, 0.12, {Size = UDim2.new(0, 26, 0, 26), BackgroundColor3 = C.white})
			setFromX(i.Position.X)
		end
	end)
	connect(UserInputService.InputChanged, function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			setFromX(i.Position.X)
		end
	end)
	connect(UserInputService.InputEnded, function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
			tween(knob, 0.15, {Size = UDim2.new(0, 22, 0, 22), BackgroundColor3 = Color3.fromRGB(150, 150, 160)})
		end
	end)
	return r
end

local function pill(parent, text, size, pos)
	local p = frame(parent, {Size = size, Position = pos, BackgroundColor3 = C.pill})
	corner(p, 13)
	label(p, {Size = UDim2.new(1, 0, 1, 0), Text = text, Font = F.bold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center})
	return p
end

---------------------------------------------------------------------
-- PAGINA: SCRIPTS
---------------------------------------------------------------------
local charCard = card(ScriptsPage, 1, CONFIG.SectionTag)
local note = row(charCard, 1, 75)
pill(note, "NOTE", UDim2.new(0, 64, 0, 25), UDim2.new(0, 18, 0.5, -12))
label(note, {Position = UDim2.new(0, 96, 0, 0), Size = UDim2.new(1, -112, 1, 0), Text = CONFIG.NoteText, Font = F.med, TextSize = 12, TextColor3 = C.dim, TextWrapped = true})

for i, data in ipairs(Characters) do
	local r = row(charCard, i + 1, 77)
	local tile = frame(r, {Size = UDim2.new(0, 54, 0, 54), Position = UDim2.new(0, 16, 0.5, -27), BackgroundColor3 = C.tile})
	corner(tile, 14)
	stroke(tile, C.white, 0.9, 1)
	label(tile, {Size = UDim2.new(1, 0, 1, 0), Text = string.upper(string.sub(data.Display, 1, 1)), Font = F.bold, TextSize = 22, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Center})
	label(r, {Position = UDim2.new(0, 82, 0, 17), Size = UDim2.new(1, -240, 0, 22), Text = data.Display, Font = F.bold, TextSize = 16, TextTruncate = Enum.TextTruncate.AtEnd})
	label(r, {Position = UDim2.new(0, 82, 0, 41), Size = UDim2.new(1, -240, 0, 18), Text = data.Args[1], Font = F.med, TextSize = 13, TextColor3 = C.sub, TextTruncate = Enum.TextTruncate.AtEnd})
	-- El remote SOLO se activa aqui
	lightButton(r, "Change", UDim2.new(0, 110, 0, 42), UDim2.new(1, -125, 0.5, -21), function()
		executions += 1
		EquipRealCharacter(data.Display, data.Args)
	end)
end

-- SESSION
local sess = card(ScriptsPage, 2, "SESSION")
local pingVal, upVal, execVal
local function infoRow(parent, order, name, defaultVal)
	local r = row(parent, order, 48)
	label(r, {Position = UDim2.new(0, 20, 0, 0), Size = UDim2.new(0.5, 0, 1, 0), Text = name, Font = F.med, TextSize = 13, TextColor3 = C.sub})
	return label(r, {Position = UDim2.new(0.4, 0, 0, 0), Size = UDim2.new(0.6, -20, 1, 0), Text = defaultVal, Font = F.bold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right})
end
pingVal = infoRow(sess, 1, "Ping", "-- ms")
upVal = infoRow(sess, 2, "Uptime", "00:00:00")
execVal = infoRow(sess, 3, "Executions", "0")
infoRow(sess, 4, "Executor", executorName)

local barRow = frame(sess, {Size = UDim2.new(1, 0, 0, 96), BackgroundTransparency = 1, LayoutOrder = 5})
local miniBars = {}
for i = 1, 10 do
	local b = frame(barRow, {Size = UDim2.new(0.1, -10, 0, 40), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new((i - 1) / 10, 0, 1, -4), BackgroundColor3 = Color3.fromRGB(44, 44, 50)})
	corner(b, 6)
	miniBars[i] = b
end
miniBars[10].BackgroundColor3 = Color3.fromRGB(238, 238, 242)

-- MY ACCESS
local access = card(ScriptsPage, 3, "MY ACCESS")
local aInfo = row(access, 1, 118)
label(aInfo, {Position = UDim2.new(0, 20, 0, 14), Size = UDim2.new(0.6, 0, 0, 20), Text = CONFIG.Title, Font = F.bold, TextSize = 13})
label(aInfo, {Position = UDim2.new(0, 20, 0, 34), Size = UDim2.new(0.6, 0, 0, 16), Text = "Whitelisted user", Font = F.med, TextSize = 11, TextColor3 = C.sub})
label(aInfo, {Position = UDim2.new(0, 20, 0, 62), Size = UDim2.new(0.8, 0, 0, 28), Text = string.upper(UserName), Font = F.bold, TextSize = 19, TextTruncate = Enum.TextTruncate.AtEnd})
local aIcon = frame(aInfo, {Size = UDim2.new(0, 32, 0, 22), Position = UDim2.new(1, -52, 0, 14), BackgroundColor3 = Color3.fromRGB(205, 205, 212)})
corner(aIcon, 7)
local active = frame(aInfo, {Size = UDim2.new(0, 66, 0, 24), Position = UDim2.new(1, -86, 1, -36), BackgroundColor3 = C.pill})
corner(active, 12)
label(active, {Size = UDim2.new(1, 0, 1, 0), Text = "ACTIVE", Font = F.bold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center})
local disc = settingRow(access, 2, "Discord", "Copy the invite link", 76)
lightButton(disc, "Copy", UDim2.new(0, 110, 0, 42), UDim2.new(1, -125, 0.5, -21), function() copy(CONFIG.Discord, "Discord link copied") end)

-- RECENT ACTIVITY
local recent = card(ScriptsPage, 4, "RECENT ACTIVITY")
local rdot = frame(recent:FindFirstChildOfClass("TextLabel"), {Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(1, -12, 0.5, -5), BackgroundColor3 = C.white})
corner(rdot, 5)
local function activityRow(order, title, value)
	local r = row(recent, order, 58)
	local t = frame(r, {Size = UDim2.new(0, 40, 0, 40), Position = UDim2.new(0, 12, 0.5, -20), BackgroundColor3 = Color3.fromRGB(34, 34, 40)})
	corner(t, 12)
	local d = frame(t, {Size = UDim2.new(0, 11, 0, 11), Position = UDim2.new(0.5, -5, 0.5, -5), BackgroundColor3 = Color3.fromRGB(235, 235, 240)})
	corner(d, 6)
	label(r, {Position = UDim2.new(0, 64, 0, 10), Size = UDim2.new(0.6, 0, 0, 18), Text = title, Font = F.bold, TextSize = 12})
	label(r, {Position = UDim2.new(0, 64, 0, 30), Size = UDim2.new(0.6, 0, 0, 16), Text = os.date("%H:%M:%S"), Font = F.med, TextSize = 11, TextColor3 = C.sub})
	label(r, {Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.new(0.5, -18, 1, 0), Text = value, Font = F.bold, TextSize = 12, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Right})
end
activityRow(1, "Whitelist verified", "OK")
activityRow(2, "UI loaded", CONFIG.Version)

-- COMMUNITY
local comm = card(ScriptsPage, 5, "COMMUNITY")
local cb = bannerBackground(comm, 160)
cb.LayoutOrder = 1
label(cb, {Position = UDim2.new(0, 26, 0, 14), Size = UDim2.new(0.7, 0, 0, 52), Text = "Trusted by Thousands\nJoin Us Today!", Font = F.bold, TextSize = 19, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top})
label(cb, {Position = UDim2.new(0, 26, 0, 74), Size = UDim2.new(0.8, 0, 0, 16), Text = "Secure, reliable and trusted by customers worldwide", Font = F.med, TextSize = 11, TextColor3 = C.dim})
lightButton(cb, "Join Discord", UDim2.new(0, 198, 0, 42), UDim2.new(0, 26, 1, -56), function() copy(CONFIG.Discord, "Discord link copied") end)

---------------------------------------------------------------------
-- PAGINA: CREDIT
---------------------------------------------------------------------
local topRow = frame(CreditPage, {Size = UDim2.new(1, 0, 0, 224), BackgroundTransparency = 1, LayoutOrder = 1})
local function bigCard(x, accent, bottom, icon, title, desc, action)
	local c = frame(topRow, {Size = UDim2.new(0.3176, 0, 1, 0), Position = UDim2.new(x, 0, 0, 0), BackgroundColor3 = C.white})
	corner(c, 22)
	gradient(c, Color3.fromRGB(16, 14, 14), bottom, 90)
	stroke(c, accent, 0.45, 1.2)
	local t = frame(c, {Size = UDim2.new(0, 50, 0, 50), Position = UDim2.new(0, 20, 0, 20), BackgroundColor3 = Color3.fromRGB(14, 14, 16), BackgroundTransparency = 0.15})
	corner(t, 14)
	stroke(t, accent, 0.5, 1.2)
	label(t, {Size = UDim2.new(1, 0, 1, 0), Text = icon, Font = F.bold, TextSize = 20, TextColor3 = accent, TextXAlignment = Enum.TextXAlignment.Center})
	label(c, {Position = UDim2.new(0, 20, 0, 94), Size = UDim2.new(1, -30, 0, 24), Text = title, Font = F.bold, TextSize = 17})
	label(c, {Position = UDim2.new(0, 20, 0, 122), Size = UDim2.new(1, -34, 0, 40), Text = desc, Font = F.med, TextSize = 11, TextColor3 = C.dim, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top})
	label(c, {Position = UDim2.new(0, 20, 1, -36), Size = UDim2.new(1, -30, 0, 20), Text = action .. "  ›", Font = F.bold, TextSize = 13})
	local hit = new("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = ""}, c)
	local us = new("UIScale", {}, c)
	hit.MouseEnter:Connect(function() tween(us, 0.2, {Scale = 1.02}) end)
	hit.MouseLeave:Connect(function() tween(us, 0.2, {Scale = 1}) end)
	return hit
end
bigCard(0, C.orange, Color3.fromRGB(200, 100, 40), "☻", "Meet the Team", "Scripterblabla and Redsky, the people behind " .. CONFIG.Title .. ".", "View Team")
	.MouseButton1Click:Connect(function() copy(CONFIG.ProfileLink, "Profile link copied") end)
bigCard(0.3412, C.blue, Color3.fromRGB(60, 100, 210), "▭", "Social Links", "Copy our profile links and paste them in your browser.", "Get Links")
	.MouseButton1Click:Connect(function() copy(CONFIG.Discord, "Discord link copied") end)
bigCard(0.6824, C.green, Color3.fromRGB(40, 175, 100), "♥", "Support Us", "Support the owner and developer with a PayPal donation.", "Donate Now")
	.MouseButton1Click:Connect(function() copy(CONFIG.PayPal, "PayPal link copied") end)

local credits = card(CreditPage, 2, nil, Color3.fromRGB(25, 19, 16))
stroke(credits, C.orange, 0.7, 1.2)
local cHead = frame(credits, {Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, LayoutOrder = 1})
logoImage(cHead, UDim2.new(0, 40, 0, 40), UDim2.new(0, 0, 0, 2), 11)
label(cHead, {Position = UDim2.new(0, 56, 0, 0), Size = UDim2.new(0.5, 0, 1, 0), Text = "Credits", Font = F.semi, TextSize = 15, TextColor3 = C.dim})
pill(cHead, CONFIG.Version, UDim2.new(0, 90, 0, 28), UDim2.new(1, -90, 0, 8))

local cUser = row(credits, 2, 178)
cUser.BackgroundColor3 = Color3.fromRGB(18, 16, 15)
local uTile = frame(cUser, {Size = UDim2.new(0, 46, 0, 46), Position = UDim2.new(0, 18, 0, 14), BackgroundColor3 = Color3.fromRGB(30, 22, 18)})
corner(uTile, 13)
stroke(uTile, C.orange, 0.6, 1)
label(uTile, {Size = UDim2.new(1, 0, 1, 0), Text = "</>", Font = F.bold, TextSize = 13, TextColor3 = C.orange, TextXAlignment = Enum.TextXAlignment.Center})
label(cUser, {Position = UDim2.new(0, 78, 0, 16), Size = UDim2.new(0.6, 0, 0, 20), Text = CONFIG.Author, Font = F.bold, TextSize = 13, TextColor3 = C.orange})
label(cUser, {Position = UDim2.new(0, 78, 0, 38), Size = UDim2.new(0.6, 0, 0, 16), Text = "Developer  |  " .. CONFIG.Title, Font = F.med, TextSize = 11, TextColor3 = C.sub})
frame(cUser, {Size = UDim2.new(1, -36, 0, 1), Position = UDim2.new(0, 18, 0, 78), BackgroundColor3 = C.white, BackgroundTransparency = 0.94})
local function infoCell(x, icon, big, small)
	local t = frame(cUser, {Size = UDim2.new(0, 46, 0, 46), Position = UDim2.new(x, 18, 0, 100), BackgroundColor3 = Color3.fromRGB(28, 28, 33)})
	corner(t, 13)
	label(t, {Size = UDim2.new(1, 0, 1, 0), Text = icon, Font = F.bold, TextSize = 12, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Center})
	label(cUser, {Position = UDim2.new(x, 76, 0, 102), Size = UDim2.new(0.3, 0, 0, 22), Text = big, Font = F.bold, TextSize = 14, TextColor3 = C.dim})
	label(cUser, {Position = UDim2.new(x, 76, 0, 126), Size = UDim2.new(0.3, 0, 0, 16), Text = small, Font = F.med, TextSize = 11, TextColor3 = C.sub})
end
infoCell(0, "</>", "Developer", "Role")
infoCell(0.42, "▭", "Notgunslol", "Profile")
label(cUser, {Position = UDim2.new(1, -110, 0, 98), Size = UDim2.new(0, 90, 0, 16), Text = "Build", Font = F.med, TextSize = 10, TextColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Right})
label(cUser, {Position = UDim2.new(1, -110, 0, 118), Size = UDim2.new(0, 90, 0, 22), Text = CONFIG.Version, Font = F.bold, TextSize = 13, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Right})

label(credits, {Size = UDim2.new(1, 0, 0, 40), Text = "Credit Details", Font = F.semi, TextSize = 16, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 3})

local tabRow = frame(credits, {Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1, LayoutOrder = 4})
local details = {
	Developer = {"Scripterblabla is the developer of " .. CONFIG.Title .. ".", CONFIG.ProfileLink},
	Founder   = {"Redsky is the founder of " .. CONFIG.Title .. ".", CONFIG.ProfileLink},
	Social    = {"Follow our profiles and join the community.", CONFIG.Discord},
	Donate    = {"Support the owner and developer with a PayPal donation.", CONFIG.PayPal},
}
local detailOrder = {"Developer", "Founder", "Social", "Donate"}
local detailBox = frame(credits, {Size = UDim2.new(1, 0, 0, 74), BackgroundTransparency = 1, LayoutOrder = 5})
local descLbl = label(detailBox, {Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, -20, 0, 18), Text = "", Font = F.med, TextSize = 12, RichText = true, TextColor3 = C.dim})
local linkLbl = label(detailBox, {Position = UDim2.new(0, 14, 0, 28), Size = UDim2.new(1, -20, 0, 42), Text = "", Font = F.med, TextSize = 11, RichText = true, TextColor3 = C.dim, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top})
local currentDetail = "Developer"
local detailBtns = {}
local function setDetail(name)
	currentDetail = name
	for n, b in pairs(detailBtns) do
		local on = (n == name)
		tween(b, 0.2, {BackgroundColor3 = on and Color3.fromRGB(50, 50, 58) or Color3.fromRGB(24, 24, 29), TextColor3 = on and C.white or C.sub})
		b.UIStroke.Transparency = on and 0.2 or 1
	end
	descLbl.Text = "<b>Description:</b>  " .. details[name][1]
	linkLbl.Text = "<b>Profile Link:</b>  " .. details[name][2]
end
for i, n in ipairs(detailOrder) do
	local b = new("TextButton", {
		Size = UDim2.new(0.2425, 0, 1, 0), Position = UDim2.new((i - 1) * 0.2525, 0, 0, 0), BackgroundColor3 = Color3.fromRGB(24, 24, 29),
		Text = n, Font = F.semi, TextSize = 12, TextColor3 = C.sub, AutoButtonColor = false,
	}, tabRow)
	corner(b, 14)
	new("UIStroke", {Color = C.orange, Transparency = 1, Thickness = 1.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, b)
	detailBtns[n] = b
	b.MouseButton1Click:Connect(function() setDetail(n) end)
end
setDetail("Developer")

local copyRow = new("TextButton", {Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = Color3.fromRGB(20, 20, 24), Text = "", AutoButtonColor = false, LayoutOrder = 6}, credits)
corner(copyRow, 28)
label(copyRow, {Position = UDim2.new(0, 66, 0, 0), Size = UDim2.new(1, -120, 1, 0), Text = "Copy Profile Link", Font = F.semi, TextSize = 13})
label(copyRow, {Position = UDim2.new(0, 26, 0, 0), Size = UDim2.new(0, 24, 1, 0), Text = "▯", Font = F.bold, TextSize = 16, TextColor3 = C.dim})
label(copyRow, {Position = UDim2.new(1, -40, 0, 0), Size = UDim2.new(0, 24, 1, 0), Text = "›", Font = F.bold, TextSize = 20, TextColor3 = C.sub})
copyRow.MouseEnter:Connect(function() tween(copyRow, 0.15, {BackgroundColor3 = Color3.fromRGB(30, 30, 36)}) end)
copyRow.MouseLeave:Connect(function() tween(copyRow, 0.15, {BackgroundColor3 = Color3.fromRGB(20, 20, 24)}) end)
copyRow.MouseButton1Click:Connect(function() copy(details[currentDetail][2], "Link copied") end)

local about = card(CreditPage, 3, "ABOUT")
local ab = bannerBackground(about, 158)
ab.LayoutOrder = 1
logoImage(ab, UDim2.new(0, 90, 0, 90), UDim2.new(0, 26, 0.5, -45), 22)
label(ab, {Position = UDim2.new(0, 132, 0, 36), Size = UDim2.new(0.6, 0, 0, 30), Text = CONFIG.Title, Font = F.bold, TextSize = 24})
label(ab, {Position = UDim2.new(0, 132, 0, 70), Size = UDim2.new(0.7, 0, 0, 16), Text = "Thank you for using our script!", Font = F.med, TextSize = 12, TextColor3 = C.dim})
pill(ab, CONFIG.Version, UDim2.new(0, 90, 0, 28), UDim2.new(0, 132, 0, 96))

local links = card(CreditPage, 4, "LINKS")
local lDisc = settingRow(links, 1, "Join Discord", "Copy the invite link", 76)
lightButton(lDisc, "Copy", UDim2.new(0, 110, 0, 42), UDim2.new(1, -125, 0.5, -21), function() copy(CONFIG.Discord, "Discord link copied") end)
local lUnload = settingRow(links, 2, "Unload UI", "Remove the interface and RTX shaders", 76)

---------------------------------------------------------------------
-- PAGINA: FPS & RTX
---------------------------------------------------------------------
local fpsCard = card(FxPage, 1, "FPS COUNTER")
local fpsTop = row(fpsCard, 1, 100)
label(fpsTop, {Position = UDim2.new(0, 20, 0, 12), Size = UDim2.new(0, 200, 0, 18), Text = "Current", Font = F.med, TextSize = 13, TextColor3 = C.sub})
local fpsBig = label(fpsTop, {Position = UDim2.new(0, 20, 0, 34), Size = UDim2.new(0, 70, 0, 50), Text = "--", Font = F.bold, TextSize = 38})
label(fpsTop, {Position = UDim2.new(0, 94, 0, 52), Size = UDim2.new(0, 60, 0, 24), Text = "FPS", Font = F.semi, TextSize = 17, TextColor3 = C.dim})
local fpsBadge = pill(fpsTop, "Good", UDim2.new(0, 138, 0, 34), UDim2.new(1, -158, 0, 33))
fpsBadge.BackgroundColor3 = Color3.fromRGB(38, 38, 44)

local fpsStats = row(fpsCard, 2, 72)
local statVals = {}
for i, n in ipairs({"AVG", "MIN", "MAX", "PING"}) do
	label(fpsStats, {Position = UDim2.new((i - 1) * 0.25, 20, 0, 10), Size = UDim2.new(0.25, -20, 0, 16), Text = n, Font = F.semi, TextSize = 10, TextColor3 = C.sub})
	statVals[n] = label(fpsStats, {Position = UDim2.new((i - 1) * 0.25, 20, 0, 32), Size = UDim2.new(0.25, -20, 0, 24), Text = "--", Font = F.bold, TextSize = 15})
end

local chart = row(fpsCard, 3, 232)
label(chart, {Position = UDim2.new(0, 20, 0, 14), Size = UDim2.new(0, 60, 0, 14), Text = "60", Font = F.med, TextSize = 10, TextColor3 = C.sub})
frame(chart, {Size = UDim2.new(1, -40, 0, 1), Position = UDim2.new(0, 20, 0, 34), BackgroundColor3 = C.white, BackgroundTransparency = 0.92})
label(chart, {Position = UDim2.new(0, 20, 1, -26), Size = UDim2.new(0, 80, 0, 14), Text = "15s ago", Font = F.med, TextSize = 10, TextColor3 = C.sub})
label(chart, {Position = UDim2.new(1, -100, 1, -26), Size = UDim2.new(0, 80, 0, 14), Text = "now", Font = F.med, TextSize = 10, TextColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Right})
local plot = frame(chart, {Size = UDim2.new(1, -40, 0, 152), Position = UDim2.new(0, 20, 0, 40), BackgroundTransparency = 1})
local BARS = 30
local bars = {}
for i = 1, BARS do
	local b = frame(plot, {Size = UDim2.new(1 / BARS, -4, 0, 4), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new((i - 1) / BARS, 0, 1, 0), BackgroundColor3 = C.white})
	corner(b, 3)
	gradient(b, Color3.fromRGB(215, 215, 222), Color3.fromRGB(90, 90, 98), 90)
	bars[i] = b
end

local overlayCard = card(FxPage, 2, "FPS OVERLAY")
local floatRow = settingRow(overlayCard, 1, "Floating counter", "Shows a live FPS counter on screen", 76)

local FpsLabel = new("TextLabel", {
	Size = UDim2.new(0, 96, 0, 30), Position = UDim2.new(0, 110, 0, 60), BackgroundColor3 = C.win, BackgroundTransparency = 0.1,
	Text = "FPS: --", TextColor3 = C.white, Font = F.bold, TextSize = 13, Visible = false, Active = true, ZIndex = 30,
}, Gui)
corner(FpsLabel, 15)
stroke(FpsLabel, C.white, 0.7, 1)

local function makeDraggable(handle, target, onlyOnMove)
	local dragging, dragStart, startPos, moved
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, moved = true, false
			dragStart = i.Position
			startPos = target.Position
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
connect(UserInputService.InputChanged, function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - dragStart
			if d.Magnitude > 4 then moved = true end
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	return function() return moved end
end

makeDraggable(FpsLabel, FpsLabel)
local floatToggle = toggle(floatRow, false, function(on) FpsLabel.Visible = on end)

local rtxCard = card(FxPage, 3, "RTX SHADER")
local rtxRow = settingRow(rtxCard, 1, "Enable RTX Shader", "Cinematic lighting and visuals", 76)

local fxCard = card(FxPage, 4, "EFFECTS")
local fxState = {Bloom = true, SunRays = true, ColorGrading = true, DepthOfField = false, FutureLighting = true}
local fxValues = {Bloom = 0.8, Saturation = 0.25, Contrast = 0.15}
local rtxOn = false
local fxObjects = {}
local originalTech

local function clearFx()
	for _, o in pairs(fxObjects) do pcall(function() o:Destroy() end) end
	fxObjects = {}
	if originalTech then
		pcall(function() sethiddenproperty(Lighting, "Technology", originalTech) end)
		originalTech = nil
	end
end

local function applyFx()
	clearFx()
	if not rtxOn then return end
	if fxState.Bloom then fxObjects.Bloom = new("BloomEffect", {Name = "TRC_Bloom", Intensity = fxValues.Bloom, Size = 30, Threshold = 1.6}, Lighting) end
	if fxState.SunRays then fxObjects.Rays = new("SunRaysEffect", {Name = "TRC_Rays", Intensity = 0.15, Spread = 0.7}, Lighting) end
	if fxState.ColorGrading then fxObjects.CC = new("ColorCorrectionEffect", {Name = "TRC_CC", Saturation = fxValues.Saturation, Contrast = fxValues.Contrast, Brightness = 0.02}, Lighting) end
	if fxState.DepthOfField then fxObjects.DoF = new("DepthOfFieldEffect", {Name = "TRC_DoF", FarIntensity = 0.25, FocusDistance = 40, InFocusRadius = 30, NearIntensity = 0}, Lighting) end
	if fxState.FutureLighting then
		pcall(function()
			originalTech = originalTech or Lighting.Technology
			sethiddenproperty(Lighting, "Technology", Enum.Technology.Future)
		end)
	end
end

local rtxToggle = toggle(rtxRow, false, function(on) rtxOn = on; applyFx() end)

local function fxRow(order, key, title, sub)
	local r = settingRow(fxCard, order, title, sub, 76)
	toggle(r, fxState[key], function(on) fxState[key] = on; applyFx() end)
end
fxRow(1, "Bloom", "Bloom", "Soft glow around bright lights")
fxRow(2, "SunRays", "Sun Rays", "Light rays coming from the sun")
fxRow(3, "ColorGrading", "Color Grading", "Cinematic tone and contrast")
fxRow(4, "DepthOfField", "Depth of Field", "Blurs the far background")
fxRow(5, "FutureLighting", "Future Lighting", "Atmosphere and sharper shadows")

local adjCard = card(FxPage, 5, "ADJUSTMENTS")
slider(adjCard, 1, "Bloom Intensity", 0, 2, 0.8, function(v) fxValues.Bloom = v; if fxObjects.Bloom then fxObjects.Bloom.Intensity = v end end)
slider(adjCard, 2, "Saturation", 0, 0.5, 0.25, function(v) fxValues.Saturation = v; if fxObjects.CC then fxObjects.CC.Saturation = v end end)
slider(adjCard, 3, "Contrast", 0, 0.5, 0.15, function(v) fxValues.Contrast = v; if fxObjects.CC then fxObjects.CC.Contrast = v end end)

---------------------------------------------------------------------
-- Datos en vivo (FPS, ping, uptime, barras)
---------------------------------------------------------------------
local history = {}
local frames, last = 0, tick()
local minF, maxF, sumF, countF = math.huge, 0, 0, 0
local pingHist = {}

local function getPing()
	local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
	return ok and math.floor(v) or 0
end

connect(RunService.RenderStepped, function()
	frames += 1
	local now = tick()
	if now - last >= 0.5 then
		local fps = math.floor(frames / (now - last))
		frames, last = 0, now
		FpsLabel.Text = "FPS: " .. fps
		fpsBig.Text = tostring(fps)
		table.insert(history, fps)
		if #history > BARS then table.remove(history, 1) end
		minF, maxF = math.min(minF, fps), math.max(maxF, fps)
		sumF += fps
		countF += 1
		statVals.AVG.Text = tostring(math.floor(sumF / countF))
		statVals.MIN.Text = tostring(minF)
		statVals.MAX.Text = tostring(maxF)
		local ping = getPing()
		statVals.PING.Text = ping .. "ms"
		fpsBadge:FindFirstChildOfClass("TextLabel").Text = fps >= 45 and "Good" or (fps >= 25 and "Moderate" or "Poor")

		for i = 1, BARS do
			local v = history[#history - (BARS - i)]
			if v then
				tween(bars[i], 0.4, {Size = UDim2.new(1 / BARS, -4, 0, math.clamp(v / 60, 0.03, 1) * 152)})
				bars[i].BackgroundTransparency = (i == BARS) and 0 or 0.12
			end
		end
	end
end)

task.spawn(function()
	while Gui.Parent do
		local el = math.floor(tick() - startTick)
		upVal.Text = string.format("%02d:%02d:%02d", el // 3600, (el % 3600) // 60, el % 60)
		local p = getPing()
		pingVal.Text = p .. " ms"
		execVal.Text = tostring(executions)
		table.insert(pingHist, p)
		if #pingHist > 10 then table.remove(pingHist, 1) end
		for i = 1, 10 do
			local v = pingHist[#pingHist - (10 - i)]
			if v then tween(miniBars[i], 0.5, {Size = UDim2.new(0.1, -10, 0, math.clamp(30 + v / 4, 30, 80))}) end
		end
		task.wait(1)
	end
end)

---------------------------------------------------------------------
-- Toast (pildora de bienvenida)
---------------------------------------------------------------------
local ToastFrame = frame(Main, {
	Size = UDim2.new(0, 469, 0, 54), Position = UDim2.new(0, 289, 1, 0), BackgroundColor3 = Color3.fromRGB(14, 14, 17),
	BackgroundTransparency = 1, ZIndex = 40,
})
corner(ToastFrame, 27)
local ToastStroke = stroke(ToastFrame, C.white, 1, 1.2)
local ToastDot = frame(ToastFrame, {Size = UDim2.new(0, 11, 0, 11), Position = UDim2.new(0, 26, 0.5, -5), BackgroundColor3 = C.white, BackgroundTransparency = 1, ZIndex = 41})
corner(ToastDot, 6)
local ToastText = label(ToastFrame, {Position = UDim2.new(0, 50, 0, 0), Size = UDim2.new(1, -60, 1, 0), Text = "", Font = F.semi, TextSize = 13, TextTransparency = 1, ZIndex = 41, TextTruncate = Enum.TextTruncate.AtEnd})
local toastId = 0

toast = function(text)
	toastId += 1
	local id = toastId
	ToastText.Text = text
	ToastFrame.Position = UDim2.new(0, 289, 1, -30)
	tween(ToastFrame, 0.35, {Position = UDim2.new(0, 289, 1, -78), BackgroundTransparency = 0.05}, Enum.EasingStyle.Back)
	tween(ToastStroke, 0.35, {Transparency = 0.45})
	tween(ToastDot, 0.35, {BackgroundTransparency = 0})
	tween(ToastText, 0.35, {TextTransparency = 0})
	task.delay(4, function()
		if id ~= toastId then return end
		tween(ToastFrame, 0.4, {Position = UDim2.new(0, 289, 1, -50), BackgroundTransparency = 1})
		tween(ToastStroke, 0.4, {Transparency = 1})
		tween(ToastDot, 0.4, {BackgroundTransparency = 1})
		tween(ToastText, 0.4, {TextTransparency = 1})
	end)
end

---------------------------------------------------------------------
-- Boton flotante (logo) + abrir/cerrar/minimizar
---------------------------------------------------------------------
local Float = new("TextButton", {
	Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0, 143, 0.455, 0), AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundColor3 = C.white, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 25,
}, Gui)
corner(Float, 24)
stroke(Float, Color3.fromRGB(190, 190, 200), 0.1, 2)
if CONFIG.LogoId ~= "" then
	local li = new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = CONFIG.LogoId, ScaleType = Enum.ScaleType.Crop}, Float)
	corner(li, 24)
else
	label(Float, {Size = UDim2.new(1, 0, 1, 0), Text = "TRC", Font = F.bold, TextSize = 24, TextColor3 = Color3.fromRGB(15, 15, 18), TextXAlignment = Enum.TextXAlignment.Center})
end

local opened, minimized = false, false

local function openMain()
	opened = true
	MainHolder.Visible = true
	Main.GroupTransparency = 1
	MainScale.Scale = 0.94
	tween(Main, 0.4, {GroupTransparency = 0})
	tween(MainScale, 0.45, {Scale = 1}, Enum.EasingStyle.Back)
end
local function closeMain()
	opened = false
	tween(Main, 0.25, {GroupTransparency = 1})
	tween(MainScale, 0.25, {Scale = 0.94}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	task.delay(0.26, function() if not opened then MainHolder.Visible = false end end)
end
local function toggleMain() if opened then closeMain() else openMain() end end

local floatMoved = makeDraggable(Float, Float)
Float.MouseButton1Up:Connect(function() if not floatMoved() then toggleMain() end end)
Float.MouseEnter:Connect(function() tween(Float, 0.15, {Size = UDim2.new(0, 100, 0, 100)}) end)
Float.MouseLeave:Connect(function() tween(Float, 0.15, {Size = UDim2.new(0, 94, 0, 94)}) end)

CloseBtn.MouseButton1Click:Connect(closeMain)
MinBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	tween(MainHolder, 0.3, {Size = UDim2.new(0, WIN_W, 0, minimized and HEAD_H or WIN_H)}, Enum.EasingStyle.Quart)
end)
makeDraggable(Header, MainHolder)
connect(UserInputService.InputBegan, function(i, gp)
	if not gp and i.KeyCode == CONFIG.ToggleKey then toggleMain() end
end)

-- Unload UI
lightButton(lUnload, "Unload", UDim2.new(0, 110, 0, 42), UDim2.new(1, -125, 0.5, -21), function()
	clearFx()
	for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
	Gui:Destroy()
end, true)

---------------------------------------------------------------------
-- PANTALLA DE CARGA (blur + tarjeta con barra de progreso)
---------------------------------------------------------------------
local Blur = new("BlurEffect", {Name = "TRC_LoadBlur", Size = 0}, Lighting)
local Dim = frame(Gui, {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, ZIndex = 60})
tween(Blur, 0.6, {Size = 18})
tween(Dim, 0.6, {BackgroundTransparency = 0.45})

local LHolder = makeHolder(690, 498, Gui)
LHolder.ZIndex = 61
local LCard = new("CanvasGroup", {
	Size = UDim2.new(1, 0, 1, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
	BackgroundColor3 = C.white, BorderSizePixel = 0, GroupTransparency = 1, ZIndex = 61,
}, LHolder)
corner(LCard, 36)
gradient(LCard, Color3.fromRGB(24, 24, 28), Color3.fromRGB(4, 4, 5), 90)
stroke(LCard, C.white, 0.1, 2)
local LScale = new("UIScale", {Scale = 0.92}, LCard)

-- logo con anillo brillante
local ring = frame(LCard, {Size = UDim2.new(0, 154, 0, 154), Position = UDim2.new(0.5, -77, 0, 62), BackgroundTransparency = 1})
corner(ring, 40)
local ringStroke = stroke(ring, C.white, 0.5, 2)
logoImage(LCard, UDim2.new(0, 124, 0, 124), UDim2.new(0.5, -62, 0, 77), 28)

label(LCard, {Size = UDim2.new(1, 0, 0, 40), Position = UDim2.new(0, 0, 0, 232), Text = spaced(CONFIG.Title), Font = F.bold, TextSize = 28, TextXAlignment = Enum.TextXAlignment.Center})
label(LCard, {Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0, 285), Text = spaced(CONFIG.Subtitle), Font = F.med, TextSize = 13, TextColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Center})

local LStatus = label(LCard, {Position = UDim2.new(0, 95, 0, 377), Size = UDim2.new(0, 360, 0, 20), Text = "Initializing", Font = F.med, TextSize = 15, TextColor3 = C.dim})
local LPercent = label(LCard, {Position = UDim2.new(1, -195, 0, 377), Size = UDim2.new(0, 100, 0, 20), Text = "0%", Font = F.med, TextSize = 15, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Right})
local BarBg = frame(LCard, {Size = UDim2.new(0, 498, 0, 6), Position = UDim2.new(0, 95, 0, 411), BackgroundColor3 = Color3.fromRGB(40, 40, 46)})
corner(BarBg, 3)
local Bar = frame(BarBg, {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.white})
corner(Bar, 3)
gradient(Bar, Color3.fromRGB(150, 150, 160), Color3.fromRGB(255, 255, 255), 0)
label(LCard, {Size = UDim2.new(1, 0, 0, 18), Position = UDim2.new(0, 0, 0, 446), Text = CONFIG.Version .. "  |  by " .. CONFIG.Author, Font = F.med, TextSize = 12, TextColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Center})

tween(LCard, 0.5, {GroupTransparency = 0})
tween(LScale, 0.6, {Scale = 1}, Enum.EasingStyle.Back)

local pulse = true
task.spawn(function()
	while pulse and Gui.Parent do
		tween(ringStroke, 1, {Transparency = 0.15}, Enum.EasingStyle.Sine)
		task.wait(1)
		tween(ringStroke, 1, {Transparency = 0.6}, Enum.EasingStyle.Sine)
		task.wait(1)
	end
end)

local pct = new("NumberValue", {Value = 0})
pct.Changed:Connect(function(v) LPercent.Text = math.floor(v) .. "%" end)

local function step(text, target, dur)
	LStatus.Text = text
	tween(Bar, dur, {Size = UDim2.new(target / 100, 0, 1, 0)}, Enum.EasingStyle.Quad)
	tween(pct, dur, {Value = target}, Enum.EasingStyle.Quad)
	task.wait(dur + 0.1)
end

task.spawn(function()
	task.wait(0.7)
	step("Initializing", 24, 0.7)
	step("Verifying access", 52, 0.7)
	step("Welcome, " .. string.upper(DisplayName), 80, 0.7)
	step("Loading interface", 100, 0.6)
	step("Ready", 100, 0.1)
	task.wait(0.4)

	pulse = false
	tween(LCard, 0.45, {GroupTransparency = 1})
	tween(LScale, 0.45, {Scale = 1.06}, Enum.EasingStyle.Quad)
	tween(Blur, 0.5, {Size = 0})
	tween(Dim, 0.5, {BackgroundTransparency = 1})
	task.wait(0.55)
	LHolder:Destroy()
	Dim:Destroy()
	Blur:Destroy()

	-- el logo aparece a la izquierda, luego se abre la ventana
	Float.Visible = true
	tween(Float, 0.45, {Size = UDim2.new(0, 94, 0, 94)}, Enum.EasingStyle.Back)
	task.wait(0.3)
	showPage("Scripts", true)
	openMain()
	task.wait(0.6)
	toast("Welcome, " .. string.upper(DisplayName) .. "  |  RightShift to hide")
end)
