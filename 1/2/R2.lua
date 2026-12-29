-- TES INFOS : remplis seulement cette partie
local LANG = game:GetService("LocalizationService").RobloxLocaleId:lower()
local function L(t)
	return t[LANG] or t[LANG:sub(1, 2)] or t.en
end

local NOIR_CONFIG = {
	Icon = "83579988776081",                 -- ID de ton image ou decal, ex. "1234567890"
	Discord = "https://discord.gg/bGkA7Sbzae",              -- ex. "https://discord.gg/moncode"
	YouTube = "https://www.youtube.com/@ZNRHB",              -- lien de ta chaîne
	YouTubeNom = L({
		en = "ZNRXHB┃YouTube channel",
		fr = "ZNRXHB┃chaîne YouTube",
		es = "ZNRXHB┃canal de YouTube",
		pt = "ZNRXHB┃canal do YouTube",
		de = "ZNRXHB┃ YouTube-Kanal",
		it = "ZNRXHB┃ canale YouTube",
		ru = "ZNRXHB┃YouTube-канал",
		pl = "ZNRXHB┃kanał YouTube",
		tr = "ZNRXHB┃YouTube kanalı",
		ar = "ZNRXHB┃قناة يوتيوب",
		id = "ZNRXHB┃Saluran YouTube",
		th = "ZNRXHB┃ช่อง YouTube",
		vi = "ZNRXHB┃Kênh YouTube",
		ja = "ZNRXHB┃YouTubeチャンネル",
		ko = "ZNRXHB┃유튜브 채널",
		["zh-cn"] = "ZNRXHB┃YouTube 频道",
		["zh-tw"] = "ZNRXHB┃YouTube 频道",
	}),
	YouTubeDescription = L({
		en = "Click to copy my channel link, then paste it in your browser to join!",
		fr = "Clique pour copier le lien de ma chaîne, puis colle-le dans ton navigateur !",
		es = "Haz clic para copiar el enlace de mi canal y pégalo en tu navegador.",
		pt = "Clique para copiar o link do meu canal e cole no seu navegador!",
		de = "Klicke, um meinen Kanal-Link zu kopieren, und füge ihn im Browser ein!",
		it = "Clicca per copiare il link del mio canale e incollalo nel browser!",
		ru = "Нажми, чтобы скопировать ссылку на мой канал, и вставь её в браузер!",
		pl = "Kliknij, aby skopiować link do mojego kanału, i wklej go w przeglądarce!",
		tr = "Kanalımın bağlantısını kopyalamak için tıkla, sonra tarayıcına yapıştır!",
		ar = "انقر لنسخ رابط قناتي ثم الصقه في متصفحك!",
		id = "Klik untuk menyalin tautan channel saya, lalu tempel di browser!",
		th = "คลิกเพื่อคัดลอกลิงก์ช่องของฉัน แล้ววางในเบราว์เซอร์!",
		vi = "Nhấn để sao chép liên kết kênh của tôi, rồi dán vào trình duyệt!",
		ja = "クリックしてチャンネルのリンクをコピーし、ブラウザに貼り付けてね！",
		ko = "클릭해서 내 채널 링크를 복사한 뒤 브라우저에 붙여넣으세요!",
		["zh-cn"] = "点击复制我的频道链接，然后粘贴到浏览器打开！",
		["zh-tw"] = "點擊複製我的頻道連結，然後貼到瀏覽器開啟！",
	}),
	YouTubeIcone = "127834571883834",        -- secours : ID Roblox de ton icône (vide = automatique)
	YouTubeBanniere = "73620732594631",     -- secours : ID Roblox de ta bannière (vide = automatique)
	Site = "https://znrxhb.store",                 -- ex. "https://mon-site.fr"
	SiteNom = L({
		en = "ZNRXHB Website", fr = "Site ZNRXHB", es = "Sitio ZNRXHB",
		pt = "Site ZNRXHB", de = "ZNRXHB-Website", it = "Sito ZNRXHB",
		ru = "Сайт ZNRXHB", pl = "Strona ZNRXHB", tr = "ZNRXHB Sitesi",
		ar = "موقع ZNRXHB", id = "Situs ZNRXHB", th = "เว็บไซต์ ZNRXHB",
		vi = "Trang web ZNRXHB", ja = "ZNRXHBサイト", ko = "ZNRXHB 사이트",
		["zh-cn"] = "ZNRXHB网站", ["zh-tw"] = "ZNRXHB網站",
	}),
	SiteDescription = L({
		en = "Come and discover the ZNRXHB website",
		fr = "Viens découvrir le site ZNRXHB",
		es = "Ven a descubrir el sitio web de ZNRXHB",
		pt = "Venha conhecer o site ZNRXHB",
		de = "Entdecke die ZNRXHB-Website",
		it = "Vieni a scoprire il sito ZNRXHB",
		ru = "Загляни на сайт ZNRXHB",
		pl = "Odkryj stronę ZNRXHB",
		tr = "Gel, ZNRXHB sitesini keşfet",
		ar = "تعال واكتشف موقع ZNRXHB",
		id = "Ayo jelajahi situs ZNRXHB",
		th = "มาสำรวจเว็บไซต์ ZNRXHB กัน",
		vi = "Hãy khám phá trang web ZNRXHB",
		ja = "ZNRXHBのサイトをチェックしよう",
		ko = "ZNRXHB 사이트를 구경해 보세요",
		["zh-cn"] = "快来看看ZNRXHB网站",
		["zh-tw"] = "快來看看ZNRXHB網站",
	}),
	SiteImages = {"78840552225465", "79013679613910", "123324846956732"},           -- aperçus, ex. { "111111", "222222" }
	AntiAFK = false,           -- true = activé dès le lancement
}

--[[
	NoirUI — bibliothèque d'interface sombre, open source (licence MIT)
	Compatible Roblox Studio (LocalScript / ModuleScript) et exécuteurs.

	USAGE
	  Studio    : mets ce fichier dans un ModuleScript -> local Library = require(module)
	  Exécuteur : local Library = loadstring(game:HttpGet("URL_DU_FICHIER"))()

	  local Win = Library:CreateWindow({ Title = "Mon Hub", Accent = "Orchid", Side = "Left" })
	  local Tab = Win:AddTab("Main", "⚡")
	  Tab:AddToggle({ Text = "Speed", Callback = function(v) end })

	ÉLÉMENTS (Tab ou Box) :
	  AddSection(text)   AddLabel(text)   AddParagraph{Title,Text}   AddSeparator()
	  AddButton{Text,Desc,Callback}            AddToggle{Text,Desc,Default,Flag,Callback}
	  AddCheckbox{...}                         AddSlider{Text,Min,Max,Step,Default,Suffix,Callback}
	  AddDropdown{Text,Options,Default,Multi,Callback}   AddTextbox{Text,Default,Placeholder,Callback}
	  AddKeybind{Text,Default,Callback}        AddImageButton{Text,Desc,Image,Callback}
	  AddImageGrid{Size,Items={{Text,Image,Callback}}}
	  AddBox{Title,Desc,Image,Switch,Default,Callback,Folded} -> carte qui contient les mêmes éléments
	  Tous les éléments acceptent Icon = image (id ou fichier) affichée à gauche de la ligne.
	  CreateWindow{Icon=...} : ton icône dans la barre de titre et la bulle. AddTab(nom, icone, tint) : icône d'onglet.
	  CLIC DROIT : RightClick = { {Text="...", Callback=function() end} }   Win:AddContextAction{Text,Callback}
	FENÊTRE : win:Notify{Title,Text,Duration}  win:SetStyle{...}  win:SetAccent(name)  win:Toggle()  win:Destroy()
]]
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local lp = Players.LocalPlayer
local IS_STUDIO = RunService:IsStudio()

local Library = { Flags = {}, Windows = {}, Version = "1.0.0" }
local Window = {}
Window.__index = Window

---------------------------------------------------------------------
-- Palette & couleurs
---------------------------------------------------------------------
local SW = {
	{ "Sky", "8EC5FF", "6C9DFF" }, { "Rose", "FFA3C7", "FF7FAE" }, { "Mint", "93E5B4", "5FD0A0" },
	{ "Amber", "FFD27A", "FFB547" }, { "Periwinkle", "BFAEFF", "8F80FF" }, { "Coral", "FFA182", "FF7A5C" },
	{ "Cobalt", "7DB6FF", "4F8BFF" }, { "Aqua", "7DE3D3", "5CC6EA" }, { "Peach", "FFBBA0", "FF9A7A" },
	{ "Sunset", "FFB35E", "FF7E5C" }, { "Orchid", "F28FCB", "A98BFF" }, { "Honey", "FFE08A", "FFC24B" },
	{ "Chrome", "FFFFFF", "B4B4C2" },
}
local SWI = {}
for _, s in ipairs(SW) do SWI[s[1]] = s end
Library.Palette = SW

local RAD = { Rounded = 1, Soft = 0.5, Sharp = 0 } -- Sharp = coins "pointus"

local K = {
	bg = Color3.fromRGB(11, 11, 15), panel = Color3.fromRGB(16, 16, 21), item = Color3.fromRGB(24, 24, 31),
	item2 = Color3.fromRGB(34, 34, 44), off = Color3.fromRGB(52, 52, 64), track = Color3.fromRGB(14, 14, 18),
	text = Color3.fromRGB(245, 245, 250), sub = Color3.fromRGB(140, 140, 156), dark = Color3.fromRGB(18, 18, 24),
	white = Color3.new(1, 1, 1), line = Color3.new(1, 1, 1),
}
local LEFT, CENTER, RIGHT = Enum.TextXAlignment.Left, Enum.TextXAlignment.Center, Enum.TextXAlignment.Right
local FONT, FONTM, FONTB = Enum.Font.Gotham, Enum.Font.GothamMedium, Enum.Font.GothamBold

---------------------------------------------------------------------
-- Outils
---------------------------------------------------------------------
local function hex(h) return Color3.fromHex(h) end
local function new(cls, props, par)
	local o = Instance.new(cls)
	for k, v in pairs(props) do o[k] = v end
	if par then o.Parent = par end
	return o
end
local function stroke(o, color, th, tr)
	return new("UIStroke", { Color = color, Thickness = th or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
end
local function lbl(par, text, size, color, font, props)
	local o = new("TextLabel", {
		Text = text, TextSize = size, TextColor3 = color, Font = font or FONT, BackgroundTransparency = 1,
		BorderSizePixel = 0, TextXAlignment = LEFT, TextYAlignment = Enum.TextYAlignment.Center, TextWrapped = false,
	})
	if props then for k, v in pairs(props) do o[k] = v end end
	o.Parent = par
	return o
end
local function tween(o, t, props, style)
	TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end
local function safe(fn, ...)
	if type(fn) ~= "function" then return end
	local args = table.pack(...)
	task.spawn(function()
		local ok, err = pcall(fn, table.unpack(args, 1, args.n))
		if not ok then warn("[NoirUI] " .. tostring(err)) end
	end)
end
local function isPointer(i)
	return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
local function clamp(v, a, b) return math.max(a, math.min(b, v)) end

-- Icônes dessinées avec des formes (aucune police nécessaire) : x, check, chevron, minus, grip
local function drawIcon(par, kind, size, color, props)
	local h = new("Frame", { Name = "Icon_" .. kind, BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size) })
	if props then for k, v in pairs(props) do h[k] = v end end
	local bars = {}
	local th = math.max(1.5, size / 8)
	local function bar(len, rot, x, y)
		local b = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, x, 0.5, y), Size = UDim2.fromOffset(len, th),
			Rotation = rot, BackgroundColor3 = color, BorderSizePixel = 0,
		}, h)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, b)
		bars[#bars + 1] = b
	end
	if kind == "x" then
		bar(size * 1.15, 45, 0, 0) bar(size * 1.15, -45, 0, 0)
	elseif kind == "check" then
		bar(size * 0.5, 45, -size * 0.34, size * 0.07) bar(size * 0.95, -45, size * 0.17, -size * 0.09)
	elseif kind == "chevron" then
		bar(size * 0.62, 45, -size * 0.17, 0) bar(size * 0.62, -45, size * 0.17, 0)
	elseif kind == "minus" then
		bar(size, 0, 0, 0)
	elseif kind == "grip" then
		bar(size * 0.95, -45, 0, 0) bar(size * 0.5, -45, size * 0.24, size * 0.24)
	end
	h.Parent = par
	local function setColor(c) for _, b in ipairs(bars) do b.BackgroundColor3 = c end end
	return h, setColor
end

local function getParent()
	if not IS_STUDIO then
		if gethui then
			local ok, h = pcall(gethui)
			if ok and h then return h end
		end
		local ok, cg = pcall(function() return game:GetService("CoreGui") end)
		if ok and cg then
			local t = pcall(function()
				local f = Instance.new("Folder")
				f.Parent = cg
				f:Destroy()
			end)
			if t then return cg end
		end
	end
	return lp:WaitForChild("PlayerGui")
end

local function resolveImage(v)
	v = tostring(v or "")
	if v == "" then return "" end
	if v:match("^%d+$") then return "rbxassetid://" .. v end
	if v:find("rbxasset", 1, true) or v:find("http", 1, true) then return v end
	local f = getcustomasset or getsynasset
	if f then
		local ok, r = pcall(f, v)
		if ok and r then return r end
	end
	return ""
end

local function platform()
	if UIS.TouchEnabled and not UIS.KeyboardEnabled then return "Mobile" end
	if UIS.GamepadEnabled and not UIS.KeyboardEnabled then return "Console" end
	return "PC"
end
local function getPing()
	local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
	if ok and type(v) == "number" then return math.floor(v + 0.5) end
	local ok2, p = pcall(function() return lp:GetNetworkPing() end)
	if ok2 and type(p) == "number" then return math.floor(p * 1000 + 0.5) end
	return 0
end

---------------------------------------------------------------------
-- FENÊTRE
---------------------------------------------------------------------
function Library:CreateWindow(o)
	o = o or {}
	local title = o.Title or "Noir UI"
	local win = setmetatable({ Tabs = {}, _conns = {}, _binds = {}, Flags = Library.Flags }, Window)
	local conns = win._conns
	local function bind(sig, fn) conns[#conns + 1] = sig:Connect(fn) end

	-- thème (modifiable en direct via l'onglet Settings ou win:SetStyle)
	local T = {
		accent = o.Accent or "Orchid", corners = o.Corners or "Rounded", buttons = o.Buttons or "Soft",
		toggles = o.Toggles or "Switch", sliders = o.Sliders or "Line", side = o.Side or "Left",
		opacity = o.Opacity or 1, toggleKey = o.ToggleKey or "RightShift",
		chips = { Platform = true, Ping = true, FPS = true },
	}
	win.Theme = T
	local cfgName = "NoirUI_" .. (title:gsub("[^%w]", "")) .. ".json"
	if o.SaveTheme ~= false and isfile and readfile then
		local ok, data = pcall(function()
			if isfile(cfgName) then return HttpService:JSONDecode(readfile(cfgName)) end
		end)
		if ok and type(data) == "table" then
			for _, k in ipairs({ "accent", "corners", "buttons", "toggles", "sliders", "side", "opacity", "toggleKey" }) do
				if data[k] ~= nil and type(data[k]) == type(T[k]) then T[k] = data[k] end
			end
			if type(data.chips) == "table" then
				for k in pairs(T.chips) do
					if type(data.chips[k]) == "boolean" then T.chips[k] = data.chips[k] end
				end
			end
		end
	end
	if not SWI[T.accent] then T.accent = "Orchid" end
	if not RAD[T.corners] then T.corners = "Rounded" end
	T.opacity = clamp(tonumber(T.opacity) or 1, 0.5, 1)

	local themed = {}
	local function reg(fn)
		themed[#themed + 1] = fn
		fn()
	end
	local function applyTheme() for _, fn in ipairs(themed) do fn() end end
	local function acc()
		local s = SWI[T.accent]
		return hex(s[2]), hex(s[3])
	end
	local function rad(base) return math.floor(base * RAD[T.corners] + 0.5) end
	local function corner(obj, base)
		local c = new("UICorner", {}, obj)
		reg(function() c.CornerRadius = UDim.new(0, rad(base)) end)
		return c
	end
	local function accentGrad(obj, rot)
		local g = new("UIGradient", { Rotation = rot or 0 }, obj)
		reg(function()
			local a, b = acc()
			g.Color = ColorSequence.new(a, b)
		end)
		return g
	end
	local function saveTheme()
		if o.SaveTheme == false or not writefile then return end
		pcall(function() writefile(cfgName, HttpService:JSONEncode(T)) end)
	end

	---------------------------------------------------------------- fenêtre principale
	local parent = getParent()
	local guiName = "NoirUI_" .. (title:gsub("[^%w]", ""))
	local oldGui = parent:FindFirstChild(guiName)
	if oldGui then oldGui:Destroy() end
	local gui = new("ScreenGui", {
		Name = guiName, ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = o.DisplayOrder or 5000,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, parent)
	win.Gui = gui

	local vp = workspace.CurrentCamera.ViewportSize
	local W = math.floor(math.min(o.Width or 600, vp.X - 24))
	local H = math.floor(math.min(o.Height or 400, vp.Y - 24))
	local MINW, MINH = 380, 260

	local main = new("Frame", {
		Name = "Window", Position = UDim2.fromOffset(math.floor((vp.X - W) / 2), math.floor((vp.Y - H) / 2)),
		Size = UDim2.fromOffset(W, H), BackgroundColor3 = K.bg, BorderSizePixel = 0, Active = true,
	}, gui)
	corner(main, 16)
	stroke(main, K.line, 1, 0.9)

	-- barre de titre
	local bar = new("Frame", { Name = "TitleBar", Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Active = true }, main)
	local tx = 16
	local winIcon = resolveImage(o.Icon)
	if winIcon ~= "" then
		new("ImageLabel", { Position = UDim2.fromOffset(12, 8), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Image = winIcon, ScaleType = Enum.ScaleType.Fit }, bar)
		tx = 46
	end
	lbl(bar, title, 13, K.text, FONTB, { Position = UDim2.fromOffset(tx, o.Subtitle and 5 or 0), Size = UDim2.fromOffset(220, o.Subtitle and 17 or 40) })
	if o.Subtitle then lbl(bar, o.Subtitle, 10, K.sub, FONT, { Position = UDim2.fromOffset(tx, 22), Size = UDim2.fromOffset(220, 13) }) end
	new("Frame", { Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = K.line, BackgroundTransparency = 0.93, BorderSizePixel = 0 }, bar)

	-- puces d'info (plateforme / ping / FPS)
	local chips = new("Frame", {
		Name = "Chips", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -118, 0.5, 0), Size = UDim2.fromOffset(0, 22),
		AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
	}, bar)
	new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, chips)
	local function chip(text, order)
		local f = new("Frame", { Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = K.item, BorderSizePixel = 0, LayoutOrder = order }, chips)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, f)
		new("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, f)
		local l = lbl(f, text, 11, K.sub, FONTM, { Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, TextXAlignment = CENTER })
		return f, l
	end
	local chipP, chipPL = chip(platform(), 1)
	local chipG, chipGL = chip("-- ms", 2)
	local chipF, chipFL = chip("-- FPS", 3)
	win._wide = true
	reg(function()
		chipP.Visible = T.chips.Platform and win._wide
		chipG.Visible = T.chips.Ping and win._wide
		chipF.Visible = T.chips.FPS and win._wide
	end)

	-- boutons de contrôle : réduire / agrandir / fermer (=> bulle)
	local function ctl(x, kind)
		local b = new("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundColor3 = K.white, BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, x, 0.5, 0), Size = UDim2.fromOffset(28, 28),
		}, bar)
		new("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
		local setC
		if kind then
			local _
			_, setC = drawIcon(b, kind, 11, K.sub, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5) })
		end
		b.MouseEnter:Connect(function() tween(b, 0.12, { BackgroundTransparency = 0.9 }) if setC then setC(K.text) end end)
		b.MouseLeave:Connect(function() tween(b, 0.12, { BackgroundTransparency = 1 }) if setC then setC(K.sub) end end)
		return b
	end
	local btnClose = ctl(-10, "x")
	local btnMax = ctl(-42, nil)
	local btnMin = ctl(-74, "minus")
	-- icône agrandir : 1 carré (normal) / 2 carrés (agrandi)
	local sqBack = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 2, 0.5, -2), Size = UDim2.fromOffset(9, 9), BackgroundTransparency = 1, Visible = false }, btnMax)
	stroke(sqBack, K.sub, 1.5, 0)
	local sqFront = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1, BorderSizePixel = 0 }, btnMax)
	stroke(sqFront, K.sub, 1.5, 0)
	new("UICorner", { CornerRadius = UDim.new(0, 2) }, sqFront)
	new("UICorner", { CornerRadius = UDim.new(0, 2) }, sqBack)
	local function setMaxIcon(maxed)
		sqBack.Visible = maxed
		sqFront.BackgroundColor3 = main.BackgroundColor3
		sqFront.BackgroundTransparency = maxed and 0 or 1
		sqFront.Position = maxed and UDim2.new(0.5, -2, 0.5, 2) or UDim2.new(0.5, 0, 0.5, 0)
	end

	-- corps
	local body = new("Frame", { Name = "Body", Position = UDim2.fromOffset(0, 41), Size = UDim2.new(1, 0, 1, -41), BackgroundTransparency = 1 }, main)
	local sidebar = new("ScrollingFrame", {
		Name = "Sidebar", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, body)
	local sideList = new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, sidebar)
	local sidePad = new("UIPadding", {}, sidebar)
	local sideLine = new("Frame", { BackgroundColor3 = K.line, BackgroundTransparency = 0.93, BorderSizePixel = 0 }, body)
	local pages = new("Frame", { Name = "Pages", BackgroundTransparency = 1, ClipsDescendants = true }, body)

	local function layout()
		local s = T.side
		local top = (s == "Top")
		local SWD = 148
		sideList.FillDirection = top and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
		sidebar.ScrollingDirection = top and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
		sidebar.AutomaticCanvasSize = top and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
		sidePad.PaddingLeft, sidePad.PaddingRight = UDim.new(0, 8), UDim.new(0, 8)
		sidePad.PaddingTop, sidePad.PaddingBottom = UDim.new(0, top and 6 or 10), UDim.new(0, 6)
		if top then
			sidebar.Position, sidebar.Size = UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 42)
			pages.Position, pages.Size = UDim2.fromOffset(0, 43), UDim2.new(1, 0, 1, -43)
			sideLine.Position, sideLine.Size = UDim2.fromOffset(0, 42), UDim2.new(1, 0, 0, 1)
		elseif s == "Right" then
			sidebar.Position, sidebar.Size = UDim2.new(1, -SWD, 0, 0), UDim2.new(0, SWD, 1, 0)
			pages.Position, pages.Size = UDim2.fromOffset(0, 0), UDim2.new(1, -SWD - 1, 1, 0)
			sideLine.Position, sideLine.Size = UDim2.new(1, -SWD - 1, 0, 0), UDim2.new(0, 1, 1, 0)
		else
			sidebar.Position, sidebar.Size = UDim2.fromOffset(0, 0), UDim2.new(0, SWD, 1, 0)
			pages.Position, pages.Size = UDim2.fromOffset(SWD + 1, 0), UDim2.new(1, -SWD - 1, 1, 0)
			sideLine.Position, sideLine.Size = UDim2.fromOffset(SWD, 0), UDim2.new(0, 1, 1, 0)
		end
		for _, t in ipairs(win.Tabs) do t:_layout(top) end
	end

	---------------------------------------------------------------- bulle (fenêtre "rentrée")
	local bubble = new("TextButton", {
		Name = "Bubble", Text = "", AutoButtonColor = false, BackgroundColor3 = K.white, BorderSizePixel = 0,
		Position = UDim2.new(0, 41, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(46, 46), Visible = false,
	}, gui)
	new("UICorner", { CornerRadius = UDim.new(1, 0) }, bubble)
	stroke(bubble, K.white, 1, 0.7)
	accentGrad(bubble, 45)
	if winIcon ~= "" then
		new("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 1, Image = winIcon, ScaleType = Enum.ScaleType.Fit }, bubble)
	else
		local ring = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1 }, bubble)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, ring)
		stroke(ring, K.dark, 3, 0)
	end

	---------------------------------------------------------------- état fenêtre
	local collapsed, maxed = false, false
	local prevPos, prevSize
	local grip -- poignée de redimensionnement

	local shown = { pos = main.Position, size = main.Size }
	win._shown = true
	function win:SetVisible(v)
		if v == win._shown then return end
		win._shown = v
		if v then
			local pos, size = shown.pos, shown.size
			local sw, sh = size.X.Offset, size.Y.Offset
			main.Position = UDim2.fromOffset(pos.X.Offset + sw * 0.03, pos.Y.Offset + sh * 0.03)
			main.Size = UDim2.fromOffset(sw * 0.94, sh * 0.94)
			main.Visible = true
			bubble.Visible = false
			tween(main, 0.24, { Position = pos, Size = size }, Enum.EasingStyle.Back)
		else
			shown.pos, shown.size = main.Position, main.Size
			local pos, size = shown.pos, shown.size
			tween(main, 0.16, { Position = UDim2.fromOffset(pos.X.Offset + size.X.Offset * 0.03, pos.Y.Offset + size.Y.Offset * 0.03), Size = UDim2.fromOffset(size.X.Offset * 0.94, size.Y.Offset * 0.94) })
			task.delay(0.16, function()
				if not win._shown then
					main.Visible = false
					main.Position, main.Size = shown.pos, shown.size
				end
			end)
			bubble.Size = UDim2.fromOffset(0, 0)
			bubble.Visible = true
			tween(bubble, 0.28, { Size = UDim2.fromOffset(46, 46) }, Enum.EasingStyle.Back)
		end
	end
	function win:Toggle() win:SetVisible(not win._shown) end

	btnClose.MouseButton1Click:Connect(function() win:SetVisible(false) end)

	btnMin.MouseButton1Click:Connect(function()
		collapsed = not collapsed
		if collapsed then
			win._fullH = main.Size.Y.Offset
			body.Visible = false
			if grip then grip.Visible = false end
			tween(main, 0.2, { Size = UDim2.fromOffset(main.Size.X.Offset, 40) })
		else
			tween(main, 0.2, { Size = UDim2.fromOffset(main.Size.X.Offset, win._fullH or H) })
			task.delay(0.18, function()
				if not collapsed then
					body.Visible = true
					if grip and not maxed then grip.Visible = true end
				end
			end)
		end
	end)

	btnMax.MouseButton1Click:Connect(function()
		if collapsed then return end
		maxed = not maxed
		setMaxIcon(maxed)
		local v = workspace.CurrentCamera.ViewportSize
		if maxed then
			prevPos, prevSize = main.Position, main.Size
			tween(main, 0.25, { Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(v.X - 24, v.Y - 24) })
		else
			tween(main, 0.25, { Position = prevPos, Size = prevSize })
		end
		if grip then grip.Visible = not maxed end
	end)

	---------------------------------------------------------------- glisser / redimensionner / sliders
	local dragState
	bar.InputBegan:Connect(function(i)
		if isPointer(i) and not maxed then
			dragState = { kind = "move", mouse = i.Position, pos = main.Position }
		end
	end)
	bubble.InputBegan:Connect(function(i)
		if isPointer(i) then
			dragState = { kind = "bubble", mouse = i.Position, pos = bubble.Position, moved = 0 }
		end
	end)
	grip = new("TextButton", {
		Name = "Grip", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -4, 1, -4), Size = UDim2.fromOffset(18, 18), ZIndex = 20,
	}, main)
	drawIcon(grip, "grip", 10, K.sub, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 21 })
	grip.InputBegan:Connect(function(i)
		if isPointer(i) then
			dragState = { kind = "size", mouse = i.Position, size = main.Size }
		end
	end)

	bind(UIS.InputChanged, function(i)
		if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
		local d = dragState
		if d then
			local dx, dy = i.Position.X - d.mouse.X, i.Position.Y - d.mouse.Y
			if d.kind == "move" then
				main.Position = UDim2.fromOffset(d.pos.X.Offset + dx, d.pos.Y.Offset + dy)
			elseif d.kind == "bubble" then
				d.moved = math.max(d.moved, math.abs(dx) + math.abs(dy))
				bubble.Position = UDim2.new(d.pos.X.Scale, d.pos.X.Offset + dx, d.pos.Y.Scale, d.pos.Y.Offset + dy)
			elseif d.kind == "size" then
				local v = workspace.CurrentCamera.ViewportSize
				main.Size = UDim2.fromOffset(clamp(d.size.X.Offset + dx, MINW, v.X), clamp(d.size.Y.Offset + dy, MINH, v.Y))
			end
		elseif win._sliderDrag then
			win._sliderDrag(i.Position.X)
		end
	end)
	bind(UIS.InputEnded, function(i)
		if not isPointer(i) then return end
		local d = dragState
		dragState = nil
		win._sliderDrag = nil
		if d and d.kind == "bubble" and d.moved < 6 then win:SetVisible(true) end
	end)
	bind(main:GetPropertyChangedSignal("AbsoluteSize"), function()
		local w = main.AbsoluteSize.X
		local wide = w >= 520
		if wide ~= win._wide then
			win._wide = wide
			applyTheme()
		end
	end)

	---------------------------------------------------------------- infos (FPS / ping) : une seule boucle, légère
	do
		local t, frames, n = 0, 0, 0
		bind(RunService.Heartbeat, function(dt)
			if not main.Visible or collapsed or not win._wide then return end
			if not (T.chips.FPS or T.chips.Ping) then return end
			t = t + dt
			frames = frames + 1
			if t >= 0.5 then
				if T.chips.FPS then chipFL.Text = math.floor(frames / t + 0.5) .. " FPS" end
				t, frames = 0, 0
				n = n + 1
				if n >= 2 then
					n = 0
					if T.chips.Ping then chipGL.Text = getPing() .. " ms" end
				end
			end
		end)
	end

	---------------------------------------------------------------- notifications
	local notifHolder = new("Frame", {
		Name = "Notifications", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -16, 1, -16), Size = UDim2.fromOffset(290, 400),
		BackgroundTransparency = 1, ZIndex = 100,
	}, gui)
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Bottom }, notifHolder)

	function win:Notify(n)
		n = n or {}
		local slot = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, notifHolder)
		local slotPad = new("UIPadding", { PaddingLeft = UDim.new(0, 70) }, slot)
		tween(slotPad, 0.32, { PaddingLeft = UDim.new(0, 0) }, Enum.EasingStyle.Back)
		local f = new("CanvasGroup", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = K.panel, BorderSizePixel = 0,
			GroupTransparency = 1,
		}, slot)
		corner(f, 12)
		stroke(f, K.line, 1, 0.9)
		local ab = new("Frame", { Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = K.white, BorderSizePixel = 0 }, f)
		accentGrad(ab, 90)
		local inner = new("Frame", { Position = UDim2.fromOffset(3, 0), Size = UDim2.new(1, -3, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, f)
		new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10) }, inner)
		new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, inner)
		lbl(inner, n.Title or "Notice", 13, K.text, FONTB, { Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1 })
		if n.Text then
			lbl(inner, n.Text, 12, K.sub, FONT, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2 })
		end
		tween(f, 0.25, { GroupTransparency = 0 })
		task.delay(n.Duration or 4, function()
			tween(f, 0.3, { GroupTransparency = 1 })
			task.delay(0.35, function() slot:Destroy() end)
		end)
	end

	---------------------------------------------------------------- BRIQUES (éléments)
	local B = {}
	local function nextOrder(self)
		self._n = self._n + 1
		return self._n
	end
	local function allowed(self)
		local e = self._enabled
		return (not e) or e()
	end
	local function rowColor(self) return (self._d > 0) and K.item2 or K.item end
	local function rowFrame(self, h)
		local f = new("Frame", { Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = rowColor(self), BorderSizePixel = 0, LayoutOrder = nextOrder(self) }, self._c)
		corner(f, 10)
		stroke(f, K.line, 1, 0.94)
		return f
	end
	local function setFlag(o2, v) if o2.Flag then Library.Flags[o2.Flag] = v end end
	local function hover(btn, radiusBase)
		local hv = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = K.white, BackgroundTransparency = 1, BorderSizePixel = 0, Active = false }, btn)
		corner(hv, radiusBase or 10)
		btn.MouseEnter:Connect(function() tween(hv, 0.12, { BackgroundTransparency = 0.93 }) end)
		btn.MouseLeave:Connect(function() tween(hv, 0.12, { BackgroundTransparency = 1 }) end)
		return hv
	end

	local function rowIcon(r, icon)
		local id = resolveImage(icon)
		if id == "" then return 14 end
		new("ImageLabel", { Position = UDim2.new(0, 12, 0.5, -9), Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, Image = id, ScaleType = Enum.ScaleType.Fit }, r)
		return 40
	end
	local function squish(btn)
		local sc = new("UIScale", { Scale = 1 }, btn)
		btn.MouseButton1Down:Connect(function() tween(sc, 0.08, { Scale = 0.975 }) end)
		local function up() tween(sc, 0.14, { Scale = 1 }, Enum.EasingStyle.Back) end
		btn.MouseButton1Up:Connect(up)
		btn.MouseLeave:Connect(up)
	end

	local ACCENTS = { ["é"] = "É", ["è"] = "È", ["ê"] = "Ê", ["à"] = "À", ["â"] = "Â", ["î"] = "Î", ["ô"] = "Ô", ["û"] = "Û", ["ù"] = "Ù", ["ç"] = "Ç" }
	local function maj(t)
		t = string.upper(t or "")
		for a, b in pairs(ACCENTS) do t = t:gsub(a, b) end
		return t
	end
	function B.AddSection(self, text)
		local f = new("Frame", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, LayoutOrder = nextOrder(self) }, self._c)
		local l = lbl(f, maj(text), 11, K.sub, FONTB, { Size = UDim2.new(1, 0, 1, 0), TextYAlignment = Enum.TextYAlignment.Bottom })
		return { Set = function(_, t) l.Text = maj(t) end }
	end

	function B.AddSeparator(self)
		new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = K.line, BackgroundTransparency = 0.93, BorderSizePixel = 0, LayoutOrder = nextOrder(self) }, self._c)
	end

	function B.AddLabel(self, text)
		local l = lbl(self._c, text or "", 12, K.sub, FONT, {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = nextOrder(self),
		})
		return { Set = function(_, t) l.Text = t end }
	end

	function B.AddParagraph(self, o2)
		local r = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = rowColor(self), BorderSizePixel = 0, LayoutOrder = nextOrder(self) }, self._c)
		corner(r, 10)
		stroke(r, K.line, 1, 0.94)
		new("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10) }, r)
		new("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, r)
		local t1 = lbl(r, o2.Title or "", 13, K.text, FONTB, { Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1 })
		local t2 = lbl(r, o2.Text or "", 12, K.sub, FONT, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2 })
		return { Set = function(_, a, b2) t1.Text = a or t1.Text t2.Text = b2 or t2.Text end }
	end

	-- BOUTON : styles Filled / Soft / Outline (réglable dans Settings)
	function B.AddButton(self, o2)
		local h = o2.Desc and 54 or 38
		local base = rowColor(self)
		local b = new("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = base, BorderSizePixel = 0, LayoutOrder = nextOrder(self) }, self._c)
		corner(b, 10)
		local st = stroke(b, K.line, 1, 0.94)
		local g = accentGrad(b, 0)
		hover(b, 10)
		squish(b)
		local lx = rowIcon(b, o2.Icon)
		local title2 = lbl(b, o2.Text or "Button", 13, K.text, FONTM, { Position = UDim2.fromOffset(lx, o2.Desc and 8 or 0), Size = UDim2.new(1, -lx - 34, 0, o2.Desc and 20 or h) })
		local desc = o2.Desc and lbl(b, o2.Desc, 11, K.sub, FONT, { Position = UDim2.fromOffset(lx, 28), Size = UDim2.new(1, -lx - 34, 0, 16) })
		local _, arrowSet = drawIcon(b, "chevron", 9, K.sub, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Rotation = -90 })
		reg(function()
			local s2 = T.buttons
			local c1 = acc()
			if s2 == "Filled" then
				b.BackgroundColor3, b.BackgroundTransparency, g.Enabled, st.Transparency = K.white, 0, true, 1
				title2.TextColor3 = K.dark
				arrowSet(K.dark)
				if desc then desc.TextColor3 = Color3.fromRGB(60, 60, 72) end
			elseif s2 == "Outline" then
				b.BackgroundColor3, b.BackgroundTransparency, g.Enabled = base, 1, false
				st.Color, st.Transparency, st.Thickness = c1, 0.1, 1.5
				title2.TextColor3 = K.text
				arrowSet(c1)
				if desc then desc.TextColor3 = K.sub end
			else
				b.BackgroundColor3, b.BackgroundTransparency, g.Enabled = base, 0, false
				st.Color, st.Transparency, st.Thickness = K.line, 0.94, 1
				title2.TextColor3 = K.text
				arrowSet(K.sub)
				if desc then desc.TextColor3 = K.sub end
			end
		end)
		b.MouseButton1Click:Connect(function()
			if allowed(self) then safe(o2.Callback) end
		end)
		local obj = {}
		function obj:SetText(t) title2.Text = t end
		return obj
	end

	-- visuel d'interrupteur : Switch / Checkbox / Dot
	local OFFC = K.off
	local function toggleVisual(par, force)
		local holder = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(40, 22), BackgroundTransparency = 1 }, par)
		local sw = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(38, 20), BackgroundColor3 = OFFC, BorderSizePixel = 0 }, holder)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, sw)
		local swg = accentGrad(sw, 0)
		local knob = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = K.white, BorderSizePixel = 0 }, sw)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

		local cb = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = K.white, BackgroundTransparency = 1, BorderSizePixel = 0 }, holder)
		corner(cb, 6)
		local cbs = stroke(cb, K.sub, 1.5, 0.3)
		local cbg = accentGrad(cb, 45)
		local ck = drawIcon(cb, "check", 12, K.dark, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Visible = false })

		local dot = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -3, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = K.white, BackgroundTransparency = 1, BorderSizePixel = 0 }, holder)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
		local dots = stroke(dot, K.sub, 2, 0.2)
		local dotg = accentGrad(dot, 45)

		local cur = false
		local v = {}
		function v.set(on, instant)
			cur = on
			swg.Enabled = on
			sw.BackgroundColor3 = on and K.white or OFFC
			knob.BackgroundColor3 = on and K.dark or K.white
			local pos = on and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
			if instant then knob.Position = pos else tween(knob, 0.15, { Position = pos }) end
			cbg.Enabled = on
			cb.BackgroundTransparency = on and 0 or 1
			cbs.Transparency = on and 1 or 0.3
			ck.Visible = on
			dotg.Enabled = on
			dot.BackgroundTransparency = on and 0 or 1
			dots.Transparency = on and 1 or 0.2
		end
		reg(function()
			local s = force or T.toggles
			sw.Visible = (s == "Switch")
			cb.Visible = (s == "Checkbox")
			dot.Visible = (s == "Dot")
		end)
		return v
	end

	local function toggleRow(self, o2, force)
		local r = rowFrame(self, o2.Desc and 54 or 38)
		local lx = rowIcon(r, o2.Icon)
		lbl(r, o2.Text or "Toggle", 13, K.text, FONTM, { Position = UDim2.fromOffset(lx, o2.Desc and 8 or 0), Size = UDim2.new(1, -lx - 56, 0, o2.Desc and 20 or 38) })
		if o2.Desc then lbl(r, o2.Desc, 11, K.sub, FONT, { Position = UDim2.fromOffset(lx, 28), Size = UDim2.new(1, -lx - 56, 0, 16) }) end
		local vis = toggleVisual(r, force)
		local obj = { Value = o2.Default == true }
		local function apply(v2, silent, instant)
			obj.Value = v2
			vis.set(v2, instant)
			setFlag(o2, v2)
			if not silent then safe(o2.Callback, v2) end
		end
		local hit = new("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 3 }, r)
		hover(r, 10)
		hit.MouseButton1Click:Connect(function()
			if allowed(self) then apply(not obj.Value) end
		end)
		function obj:Set(v2, silent) apply(v2 and true or false, silent) end
		function obj:Get() return obj.Value end
		apply(obj.Value, not o2.CallOnLoad, true)
		return obj
	end
	function B.AddToggle(self, o2) return toggleRow(self, o2, nil) end
	function B.AddCheckbox(self, o2) return toggleRow(self, o2, "Checkbox") end

	-- SLIDER : styles Line / Bar
	function B.AddSlider(self, o2)
		local mn, mx, step = o2.Min or 0, o2.Max or 100, o2.Step or 1
		local dec = 0
		if step < 1 then dec = #(tostring(step):match("%.(%d+)") or "") end
		local r = rowFrame(self, 54)
		local lx = rowIcon(r, o2.Icon)
		lbl(r, o2.Text or "Slider", 13, K.text, FONTM, { Position = UDim2.fromOffset(lx, 6), Size = UDim2.new(1, -lx - 100, 0, 20) })
		local vl = lbl(r, "", 12, K.sub, FONTM, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 6), Size = UDim2.fromOffset(90, 20), TextXAlignment = RIGHT })
		local track = new("Frame", { Position = UDim2.fromOffset(14, 34), Size = UDim2.new(1, -28, 0, 6), BackgroundColor3 = K.track, BorderSizePixel = 0 }, r)
		local tc = new("UICorner", {}, track)
		local fill = new("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = K.white, BorderSizePixel = 0 }, track)
		local fc = new("UICorner", {}, fill)
		accentGrad(fill, 0)
		local knob = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = K.white, BorderSizePixel = 0, ZIndex = 3 }, track)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)
		stroke(knob, K.bg, 2, 0)
		reg(function()
			if T.sliders == "Bar" then
				track.Position, track.Size = UDim2.fromOffset(14, 28), UDim2.new(1, -28, 0, 18)
				tc.CornerRadius, fc.CornerRadius = UDim.new(0, rad(7)), UDim.new(0, rad(7))
				knob.Visible = false
			else
				track.Position, track.Size = UDim2.fromOffset(14, 34), UDim2.new(1, -28, 0, 6)
				tc.CornerRadius, fc.CornerRadius = UDim.new(1, 0), UDim.new(1, 0)
				knob.Visible = true
			end
		end)
		local hit = new("TextButton", { Text = "", BackgroundTransparency = 1, Position = UDim2.fromOffset(6, 24), Size = UDim2.new(1, -12, 0, 30), ZIndex = 4 }, r)
		local obj = { Value = nil }
		local function setValue(v2, silent)
			v2 = clamp(mn + math.floor((v2 - mn) / step + 0.5) * step, mn, mx)
			v2 = tonumber(string.format("%." .. dec .. "f", v2))
			if v2 == obj.Value then return end
			obj.Value = v2
			local rel = (mx > mn) and (v2 - mn) / (mx - mn) or 0
			tween(fill, 0.07, { Size = UDim2.new(rel, 0, 1, 0) })
			tween(knob, 0.07, { Position = UDim2.new(rel, 0, 0.5, 0) })
			vl.Text = tostring(v2) .. (o2.Suffix or "")
			setFlag(o2, v2)
			if not silent then safe(o2.Callback, v2) end
		end
		local function fromX(x)
			local w = track.AbsoluteSize.X
			if w <= 0 then return end
			setValue(mn + clamp((x - track.AbsolutePosition.X) / w, 0, 1) * (mx - mn))
		end
		hit.InputBegan:Connect(function(i)
			if isPointer(i) and allowed(self) then
				win._sliderDrag = function(x) if allowed(self) then fromX(x) end end
				fromX(i.Position.X)
			end
		end)
		function obj:Set(v2, silent) setValue(v2, silent) end
		function obj:Get() return obj.Value end
		setValue(o2.Default or mn, not o2.CallOnLoad)
		return obj
	end

	-- LISTE DÉROULANTE (simple ou multiple)
	function B.AddDropdown(self, o2)
		local multi = o2.Multi == true
		local opts = o2.Options or {}
		local obj = { Value = multi and {} or nil }
		local c = new("Frame", { Size = UDim2.new(1, 0, 0, 38), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = rowColor(self), BorderSizePixel = 0, LayoutOrder = nextOrder(self) }, self._c)
		corner(c, 10)
		stroke(c, K.line, 1, 0.94)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, c)
		local head = new("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 38), LayoutOrder = 1 }, c)
		hover(head, 10)
		local lx = rowIcon(head, o2.Icon)
		lbl(head, o2.Text or "Dropdown", 13, K.text, FONTM, { Position = UDim2.fromOffset(lx, 0), Size = UDim2.new(0.5, -lx, 1, 0) })
		local vl = lbl(head, "", 12, K.sub, FONTM, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -32, 0, 0), Size = UDim2.new(0.5, -20, 1, 0), TextXAlignment = RIGHT, TextTruncate = Enum.TextTruncate.AtEnd })
		local chev = drawIcon(head, "chevron", 9, K.sub, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0) })
		local wrap = new("ScrollingFrame", {
			BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2, Visible = false,
		}, c)
		new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, wrap)
		new("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, wrap)
		local rows = {}
		local open = false

		local function display()
			if multi then
				local t = {}
				for _, op in ipairs(opts) do if obj.Value[op] then t[#t + 1] = op end end
				vl.Text = (#t > 0) and table.concat(t, ", ") or "None"
			else
				vl.Text = obj.Value and tostring(obj.Value) or "Select"
			end
		end
		local function paint()
			local c1 = acc()
			for op, rw in pairs(rows) do
				local sel = multi and obj.Value[op] or (obj.Value == op)
				rw.chk.Visible = sel and true or false
				rw.set(c1)
				rw.t.TextColor3 = sel and K.text or K.sub
			end
		end
		reg(paint)
		local function emit(silent)
			display()
			paint()
			local out = obj.Value
			if multi then
				out = {}
				for _, op in ipairs(opts) do if obj.Value[op] then out[#out + 1] = op end end
			end
			setFlag(o2, out)
			if not silent then safe(o2.Callback, out) end
		end
		local function setOpen(v2)
			open = v2
			tween(chev, 0.18, { Rotation = v2 and 180 or 0 })
			local hgt = math.min(#opts, 5) * 32 + 6
			if v2 then
				wrap.Size = UDim2.new(1, 0, 0, 0)
				wrap.Visible = true
				tween(wrap, 0.2, { Size = UDim2.new(1, 0, 0, hgt) })
			else
				tween(wrap, 0.14, { Size = UDim2.new(1, 0, 0, 0) })
				task.delay(0.15, function() if not open then wrap.Visible = false end end)
			end
		end
		local function build()
			for _, ch in ipairs(wrap:GetChildren()) do
				if ch:IsA("TextButton") then ch:Destroy() end
			end
			rows = {}
			for idx, op in ipairs(opts) do
				local ob = new("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = K.white, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 30), LayoutOrder = idx, BorderSizePixel = 0 }, wrap)
				corner(ob, 8)
				local t = lbl(ob, tostring(op), 12, K.sub, FONTM, { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -36, 1, 0) })
				local chk, chkSet = drawIcon(ob, "check", 11, K.text, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Visible = false })
				rows[op] = { t = t, chk = chk, set = chkSet }
				ob.MouseEnter:Connect(function() ob.BackgroundTransparency = 0.94 end)
				ob.MouseLeave:Connect(function() ob.BackgroundTransparency = 1 end)
				ob.MouseButton1Click:Connect(function()
					if not allowed(self) then return end
					if multi then
						obj.Value[op] = (not obj.Value[op]) or nil
					else
						obj.Value = op
						setOpen(false)
					end
					emit(false)
				end)
			end
		end
		head.MouseButton1Click:Connect(function() if allowed(self) then setOpen(not open) end end)
		function obj:Set(v2, silent)
			if multi then
				obj.Value = {}
				if type(v2) == "table" then
					for k, x in pairs(v2) do
						if type(k) == "number" then obj.Value[x] = true elseif x then obj.Value[k] = true end
					end
				end
			else
				obj.Value = v2
			end
			emit(silent)
		end
		function obj:Get()
			if multi then
				local out = {}
				for _, op in ipairs(opts) do if obj.Value[op] then out[#out + 1] = op end end
				return out
			end
			return obj.Value
		end
		function obj:Refresh(newOpts)
			opts = newOpts or {}
			build()
			obj:Set(multi and {} or nil, true)
			if open then setOpen(true) end
		end
		build()
		if o2.Default ~= nil then obj:Set(o2.Default, not o2.CallOnLoad) else emit(true) end
		return obj
	end

	-- CHAMP DE TEXTE
	function B.AddTextbox(self, o2)
		local r = rowFrame(self, 38)
		local lx = rowIcon(r, o2.Icon)
		lbl(r, o2.Text or "Textbox", 13, K.text, FONTM, { Position = UDim2.fromOffset(lx, 0), Size = UDim2.new(0.45, -lx, 1, 0) })
		local tb = new("TextBox", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.new(0.55, -12, 0, 26), BackgroundColor3 = K.track,
			BorderSizePixel = 0, Text = o2.Default or "", PlaceholderText = o2.Placeholder or "", PlaceholderColor3 = Color3.fromRGB(100, 100, 114),
			TextColor3 = K.text, Font = FONT, TextSize = 12, ClearTextOnFocus = false, TextXAlignment = LEFT,
		}, r)
		corner(tb, 8)
		new("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, tb)
		local st = stroke(tb, K.line, 1, 0.94)
		tb.Focused:Connect(function() st.Color = (acc()) st.Transparency = 0.3 end)
		local obj = { Value = tb.Text }
		tb.FocusLost:Connect(function(enter)
			st.Color, st.Transparency = K.line, 0.94
			if not allowed(self) then tb.Text = obj.Value return end
			obj.Value = tb.Text
			setFlag(o2, obj.Value)
			safe(o2.Callback, obj.Value, enter)
		end)
		function obj:Set(t, silent)
			tb.Text = t
			obj.Value = t
			setFlag(o2, t)
			if not silent then safe(o2.Callback, t, false) end
		end
		function obj:Get() return obj.Value end
		setFlag(o2, obj.Value)
		return obj
	end

	-- TOUCHE (keybind)
	function B.AddKeybind(self, o2)
		local r = rowFrame(self, 38)
		local lx = rowIcon(r, o2.Icon)
		lbl(r, o2.Text or "Keybind", 13, K.text, FONTM, { Position = UDim2.fromOffset(lx, 0), Size = UDim2.new(1, -lx - 110, 1, 0) })
		local b = new("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundColor3 = K.track, BorderSizePixel = 0, TextColor3 = K.text, Font = FONTM, TextSize = 12,
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X,
		}, r)
		corner(b, 8)
		new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, b)
		stroke(b, K.line, 1, 0.94)
		local def = o2.Default
		if typeof and typeof(def) == "EnumItem" then def = def.Name end
		local obj = { Value = def or "None", Callback = o2.Callback }
		local function show() b.Text = tostring(obj.Value) end
		show()
		b.MouseButton1Click:Connect(function()
			if not allowed(self) then return end
			win._listening = obj
			b.Text = "..."
		end)
		function obj:Set(name, silent)
			obj.Value = name or "None"
			show()
			setFlag(o2, obj.Value)
			if not silent and o2.OnChange then safe(o2.OnChange, obj.Value) end
		end
		function obj:Get() return obj.Value end
		win._binds[obj] = true
		setFlag(o2, obj.Value)
		return obj
	end

	-- BOUTON AVEC IMAGE
	local function imageTile(par, size, image, text, radiusBase)
		local holder = new("Frame", { Size = UDim2.fromOffset(size, size), BackgroundColor3 = K.track, BorderSizePixel = 0 }, par)
		corner(holder, radiusBase or 10)
		local il = new("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, Image = resolveImage(image) }, holder)
		corner(il, radiusBase or 10)
		local fallback = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = K.white, BorderSizePixel = 0, Visible = (il.Image == "") }, holder)
		corner(fallback, radiusBase or 10)
		accentGrad(fallback, 45)
		lbl(fallback, string.upper(string.sub(text or "?", 1, 1)), math.floor(size * 0.42), K.dark, FONTB, { Size = UDim2.fromScale(1, 1), TextXAlignment = CENTER })
		return holder, il, fallback
	end

	function B.AddImageButton(self, o2)
		local b = new("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 64), BackgroundColor3 = rowColor(self), BorderSizePixel = 0, LayoutOrder = nextOrder(self) }, self._c)
		corner(b, 10)
		stroke(b, K.line, 1, 0.94)
		hover(b, 10)
		squish(b)
		local tile, il, fb = imageTile(b, 44, o2.Image, o2.Text, 10)
		tile.Position = UDim2.fromOffset(10, 10)
		lbl(b, o2.Text or "Image", 13, K.text, FONTM, { Position = UDim2.fromOffset(66, o2.Desc and 12 or 0), Size = UDim2.new(1, -96, 0, o2.Desc and 20 or 64) })
		if o2.Desc then lbl(b, o2.Desc, 11, K.sub, FONT, { Position = UDim2.fromOffset(66, 32), Size = UDim2.new(1, -96, 0, 18) }) end
		drawIcon(b, "chevron", 9, K.sub, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Rotation = -90 })
		b.MouseButton1Click:Connect(function()
			if allowed(self) then safe(o2.Callback) end
		end)
		local obj = {}
		function obj:SetImage(v2)
			il.Image = resolveImage(v2)
			fb.Visible = (il.Image == "")
		end
		return obj
	end

	function B.AddImageGrid(self, o2)
		local size = o2.Size or 76
		local g = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = nextOrder(self) }, self._c)
		new("UIGridLayout", { CellSize = UDim2.fromOffset(size + 12, size + 36), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder }, g)
		for idx, it in ipairs(o2.Items or {}) do
			local b = new("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = rowColor(self), BorderSizePixel = 0, LayoutOrder = idx }, g)
			corner(b, 10)
			stroke(b, K.line, 1, 0.94)
			hover(b, 10)
			squish(b)
			local tile = imageTile(b, size, it.Image, it.Text, 8)
			tile.Position = UDim2.fromOffset(6, 6)
			lbl(b, it.Text or "", 11, K.sub, FONTM, { Position = UDim2.fromOffset(4, size + 8), Size = UDim2.new(1, -8, 0, 18), TextXAlignment = CENTER, TextTruncate = Enum.TextTruncate.AtEnd })
			b.MouseButton1Click:Connect(function()
				if allowed(self) then safe(it.Callback or o2.Callback, it) end
			end)
		end
	end

	-- palette d'accent
	function B.AddPalette(self, o2)
		local r = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = rowColor(self), BorderSizePixel = 0, LayoutOrder = nextOrder(self) }, self._c)
		corner(r, 10)
		stroke(r, K.line, 1, 0.94)
		new("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12) }, r)
		new("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, r)
		local head = new("Frame", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = 1 }, r)
		lbl(head, o2.Text or "Accent colour", 13, K.text, FONTM, { Size = UDim2.new(0.6, 0, 1, 0) })
		local nm = lbl(head, "", 12, K.sub, FONTM, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0.4, 0, 1, 0), TextXAlignment = RIGHT })
		local grid = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2 }, r)
		new("UIGridLayout", { CellSize = UDim2.fromOffset(24, 24), CellPadding = UDim2.fromOffset(9, 9), SortOrder = Enum.SortOrder.LayoutOrder }, grid)
		local rings = {}
		for idx, s in ipairs(SW) do
			local b = new("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = K.white, BorderSizePixel = 0, LayoutOrder = idx }, grid)
			new("UICorner", { CornerRadius = UDim.new(1, 0) }, b)
			local g = new("UIGradient", { Rotation = 90, Color = ColorSequence.new(hex(s[2]), hex(s[3])) }, b)
			local ring = stroke(b, K.white, 2, 1)
			rings[s[1]] = ring
			b.MouseButton1Click:Connect(function() safe(o2.Callback, s[1]) end)
		end
		reg(function()
			nm.Text = T.accent
			for name, ring in pairs(rings) do ring.Transparency = (name == T.accent) and 0.1 or 1 end
		end)
	end

	-- BOX : une carte avec image + interrupteur + plusieurs réglages dedans
	local Box = {}
	function B.AddBox(self, o2)
		local box = { _c = nil, _d = self._d + 1, _n = 0, Enabled = true }
		local frame = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = rowColor(self), BorderSizePixel = 0, LayoutOrder = nextOrder(self) }, self._c)
		corner(frame, 12)
		stroke(frame, K.line, 1, 0.92)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, frame)
		local head = new("Frame", { Size = UDim2.new(1, 0, 0, 64), BackgroundTransparency = 1, LayoutOrder = 1 }, frame)
		local tile = imageTile(head, 44, o2.Image, o2.Title, 10)
		tile.Position = UDim2.fromOffset(10, 10)
		local hasSwitch = (o2.Switch ~= false)
		local rightPad = hasSwitch and 110 or 60
		lbl(head, o2.Title or "Box", 14, K.text, FONTB, { Position = UDim2.fromOffset(66, o2.Desc and 11 or 0), Size = UDim2.new(1, -66 - rightPad, 0, o2.Desc and 20 or 64), TextTruncate = Enum.TextTruncate.AtEnd })
		if o2.Desc then lbl(head, o2.Desc, 11, K.sub, FONT, { Position = UDim2.fromOffset(66, 32), Size = UDim2.new(1, -66 - rightPad, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd }) end

		local content = new("CanvasGroup", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2 }, frame)
		new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10) }, content)
		new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, content)
		box._c = content

		-- flèche pour replier
		local chev = new("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, hasSwitch and -62 or -10, 0.5, 0), Size = UDim2.fromOffset(28, 28),
		}, head)
		local chevH = drawIcon(chev, "chevron", 9, K.sub, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5) })
		local folded = false
		local function fold(v2)
			folded = v2
			content.Visible = not v2
			tween(chevH, 0.18, { Rotation = v2 and -90 or 0 })
		end
		chev.MouseButton1Click:Connect(function() fold(not folded) end)

		local master
		if hasSwitch then
			local vis = toggleVisual(head, nil)
			local function setMaster(v2, silent)
				box.Enabled = v2
				vis.set(v2)
				content.GroupTransparency = v2 and 0 or 0.55
				setFlag(o2, v2)
				if not silent then safe(o2.Callback, v2) end
			end
			local hit = new("TextButton", { Text = "", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(56, 36), ZIndex = 3 }, head)
			hit.MouseButton1Click:Connect(function() setMaster(not box.Enabled) end)
			master = setMaster
			setMaster(o2.Default == true, not o2.CallOnLoad)
			box._enabled = function() return box.Enabled end
		end
		for name, fn in pairs(B) do
			if name ~= "AddBox" then box[name] = fn end
		end
		function box:Set(v2, silent) if master then master(v2 and true or false, silent) end end
		function box:Get() return box.Enabled end
		function box:Fold(v2) fold(v2 and true or false) end
		if o2.Folded then fold(true) end
		return box
	end

	---------------------------------------------------------------- ONGLETS
	function win:AddTab(name, icon, tint)
		local tab = { _d = 0, _n = 0, Name = name }
		local order = #win.Tabs + 1
		local iconId = resolveImage(icon)
		local btn = new("TextButton", {
			Text = name, AutoButtonColor = false, BackgroundColor3 = K.item2, BackgroundTransparency = 1,
			TextColor3 = K.sub, Font = FONTM, TextSize = 13, BorderSizePixel = 0, LayoutOrder = order,
		}, sidebar)
		corner(btn, 9)
		local bpad = new("UIPadding", {}, btn)
		local sel = stroke(btn, K.white, 1.5, 1) -- contour de sélection (dégradé d'accent)
		accentGrad(sel, 45)
		local ic
		if iconId ~= "" then
			ic = new("ImageLabel", {
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(16, 16),
				BackgroundTransparency = 1, Image = iconId, ScaleType = Enum.ScaleType.Fit, ImageColor3 = (tint == false) and K.white or K.sub,
			}, btn)
		end
		local page = new("ScrollingFrame", {
			Name = name, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
			ScrollBarImageColor3 = K.item2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
		}, pages)
		new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14), PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12) }, page)
		new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, page)
		tab._c = page
		tab.Button, tab.Page = btn, page

		function tab:_layout(top)
			btn.AutomaticSize = top and Enum.AutomaticSize.X or Enum.AutomaticSize.None
			btn.Size = top and UDim2.fromOffset(0, 30) or UDim2.new(1, 0, 0, 34)
			btn.TextXAlignment = top and CENTER or LEFT
			local extra = ic and 24 or 0
			bpad.PaddingLeft = UDim.new(0, (top and 14 or 16) + extra)
			bpad.PaddingRight = UDim.new(0, top and 14 or 8)
		end
		function tab:_select(on)
			page.Visible = on
			tween(sel, 0.2, { Transparency = on and 0.1 or 1 })
			tween(btn, 0.2, { BackgroundTransparency = on and 0.6 or 1 })
			btn.TextColor3 = on and K.text or K.sub
			if ic and tint ~= false then ic.ImageColor3 = on and K.text or K.sub end
			if on then
				page.Position = UDim2.fromOffset(0, 14)
				tween(page, 0.24, { Position = UDim2.fromOffset(0, 0) })
			end
		end
		function tab:Select()
			if win.CurrentTab == tab then return end
			for _, t in ipairs(win.Tabs) do t:_select(t == tab) end
			win.CurrentTab = tab
		end
		btn.MouseEnter:Connect(function() if win.CurrentTab ~= tab then tween(btn, 0.12, { BackgroundTransparency = 0.82 }) end end)
		btn.MouseLeave:Connect(function() if win.CurrentTab ~= tab then tween(btn, 0.12, { BackgroundTransparency = 1 }) end end)
		btn.MouseButton1Click:Connect(function() tab:Select() end)
		for nm, fn in pairs(B) do tab[nm] = fn end
		win.Tabs[#win.Tabs + 1] = tab
		tab:_layout(T.side == "Top")
		if #win.Tabs == 1 then tab:Select() end
		return tab
	end


	bind(UIS.InputBegan, function(i, gp)
		local L = win._listening
		if L then
			if i.UserInputType == Enum.UserInputType.Keyboard then
				win._listening = nil
				if i.KeyCode == Enum.KeyCode.Escape then L:Set("None") else L:Set(i.KeyCode.Name) end
			end
			return
		end
		if gp or UIS:GetFocusedTextBox() then return end
		if i.UserInputType == Enum.UserInputType.Keyboard then
			local n = i.KeyCode.Name
			if n == T.toggleKey then win:Toggle() end
			for b2 in pairs(win._binds) do
				if b2.Value == n and b2.Callback then safe(b2.Callback, n) end
			end
		end
	end)

	---------------------------------------------------------------- API de style
	function win:SetStyle(t)
		for _, k in ipairs({ "corners", "buttons", "toggles", "sliders", "side", "opacity", "toggleKey" }) do
			if t[k] ~= nil then T[k] = t[k] end
		end
		if t.accent and SWI[t.accent] then T.accent = t.accent end
		if not RAD[T.corners] then T.corners = "Rounded" end
		T.opacity = clamp(tonumber(T.opacity) or 1, 0.5, 1)
		applyTheme()
		layout()
		saveTheme()
	end
	function win:SetAccent(name) win:SetStyle({ accent = name }) end
	function win:Destroy()
		for _, c in ipairs(conns) do c:Disconnect() end
		gui:Destroy()
	end

	reg(function() main.BackgroundTransparency = 1 - T.opacity end)

	---------------------------------------------------------------- ONGLET SETTINGS (automatique)
	if o.Settings ~= false then
		local s = win:AddTab("Settings")
		s.Button.LayoutOrder = 100000
		win._defaults = {}
		local function keep(obj, value) win._defaults[#win._defaults + 1] = { obj, value } end
		s:AddSection("Appearance")
		s:AddPalette({ Text = "Accent colour", Callback = function(n) win:SetStyle({ accent = n }) end })
		keep(s:AddDropdown({ Text = "Corners", Options = { "Rounded", "Soft", "Sharp" }, Default = T.corners, Callback = function(v2) win:SetStyle({ corners = v2 }) end }), "Rounded")
		keep(s:AddDropdown({ Text = "Buttons", Options = { "Soft", "Filled", "Outline" }, Default = T.buttons, Callback = function(v2) win:SetStyle({ buttons = v2 }) end }), "Soft")
		keep(s:AddDropdown({ Text = "Toggles", Options = { "Switch", "Checkbox", "Dot" }, Default = T.toggles, Callback = function(v2) win:SetStyle({ toggles = v2 }) end }), "Switch")
		keep(s:AddDropdown({ Text = "Sliders", Options = { "Line", "Bar" }, Default = T.sliders, Callback = function(v2) win:SetStyle({ sliders = v2 }) end }), "Line")
		keep(s:AddSlider({ Text = "Window opacity", Min = 50, Max = 100, Default = math.floor(T.opacity * 100 + 0.5), Suffix = "%", Callback = function(v2) win:SetStyle({ opacity = v2 / 100 }) end }), 100)
		s:AddSection("Layout")
		s:AddDropdown({ Text = "Tabs position", Options = { "Left", "Right", "Top" }, Default = T.side, Callback = function(v2) win:SetStyle({ side = v2 }) end })
		s:AddToggle({ Text = "Show platform", Default = T.chips.Platform, Callback = function(v2) T.chips.Platform = v2 applyTheme() saveTheme() end })
		s:AddToggle({ Text = "Show ping", Default = T.chips.Ping, Callback = function(v2) T.chips.Ping = v2 applyTheme() saveTheme() end })
		s:AddToggle({ Text = "Show FPS", Default = T.chips.FPS, Callback = function(v2) T.chips.FPS = v2 applyTheme() saveTheme() end })
		s:AddKeybind({ Text = "Toggle UI key", Default = T.toggleKey, OnChange = function(n) if n ~= "None" then T.toggleKey = n saveTheme() end end })
		s:AddSection("Window")
		s:AddButton({ Text = "Unload UI", Desc = "Removes this interface completely", Callback = function() win:Destroy() end })
		win.SettingsTab = s
	end

	layout()
	Library.Windows[#Library.Windows + 1] = win
	win._shown = false
	main.Visible = false
	win:SetVisible(true)
	return win
end

function Library:Notify(n)
	local w = Library.Windows[#Library.Windows]
	if w then w:Notify(n) end
end

---------------------------------------------------------------------
-- AJOUTS NOIRUI
---------------------------------------------------------------------
do
	local CFG = NOIR_CONFIG or {}
	local ENV = (getgenv and getgenv()) or shared
	ENV.NoirUI_Live = ENV.NoirUI_Live or {}
	local threads = setmetatable({}, { __mode = "k" })

	-- chaque callback est suivi, pour pouvoir l'arrêter à la fermeture
	safe = function(fn, ...)
		if type(fn) ~= "function" then return end
		local args = table.pack(...)
		local th = task.spawn(function()
			local ok, err = pcall(fn, table.unpack(args, 1, args.n))
			if not ok then warn("[NoirUI] " .. tostring(err)) end
		end)
		threads[th] = true
	end

	-- un simple numéro marche, que ce soit un ID d'image ou de decal
	local baseResolve = resolveImage
	resolveImage = function(v)
		local s = tostring(v or "")
		if s:match("^%d+$") then return "rbxthumb://type=Asset&id=" .. s .. "&w=420&h=420" end
		return baseResolve(v)
	end

	local function readJSON(name)
		if not (isfile and readfile) then return nil end
		local ok, d = pcall(function()
			if isfile(name) then return HttpService:JSONDecode(readfile(name)) end
		end)
		if ok and type(d) == "table" then return d end
	end
	local function writeJSON(name, d)
		if writefile then pcall(function() writefile(name, HttpService:JSONEncode(d)) end) end
	end

	-- RÉGLAGES : si tu changes une valeur dans le script, c'est le script qui gagne
	local KEYS = { accent = "Accent", corners = "Corners", buttons = "Buttons", toggles = "Toggles",
		sliders = "Sliders", side = "Side", opacity = "Opacity", toggleKey = "ToggleKey" }
	local function syncScript(o, file)
		local saved, base = readJSON(file), readJSON(file .. ".base")
		local now = {}
		for k, opt in pairs(KEYS) do
			now[k] = tostring(o[opt])
			if saved then
				local changed
				if base then changed = base[k] ~= now[k] else changed = o[opt] ~= nil end
				if changed then saved[k] = nil end
			end
		end
		if saved then writeJSON(file, saved) end
		writeJSON(file .. ".base", now)
	end

	local function copy(win, text)
		local f = setclipboard or toclipboard
		if f and pcall(f, text) then
			win:Notify({ Title = "Lien copié", Text = text })
		else
			win:Notify({ Title = "Voici le lien", Text = text, Duration = 10 })
		end
	end

	-----------------------------------------------------------------
	-- Cartes Discord et YouTube
	-----------------------------------------------------------------
	local function card(tab, h)
		tab._n = tab._n + 1
		local c = new("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, h),
			BackgroundColor3 = K.item, BorderSizePixel = 0, LayoutOrder = tab._n }, tab._c)
		new("UICorner", { CornerRadius = UDim.new(0, 12) }, c)
		stroke(c, K.line, 1, 0.92)
		return c
	end

	-- le conteneur permet de grossir depuis le centre (0.5 ; 0.5), donc bien droit
	local function animate(c)
		local holder = new("Frame", { Size = c.Size, BackgroundTransparency = 1, LayoutOrder = c.LayoutOrder }, c.Parent)
		c.AnchorPoint = Vector2.new(0.5, 0.5)
		c.Position = UDim2.fromScale(0.5, 0.5)
		c.Size = UDim2.fromScale(1, 1)
		c.Parent = holder
		return new("UIScale", {}, c)
	end

	-- survol, clic et rond qui part de l'endroit touché
	local function lively(c, sc)
		c.ClipsDescendants = true
		local at
		c.InputBegan:Connect(function(i)
			if isPointer(i) then at = Vector2.new(i.Position.X, i.Position.Y) end
		end)
		c.MouseEnter:Connect(function() tween(sc, 0.15, { Scale = 1.015 }) end)
		c.MouseLeave:Connect(function() tween(sc, 0.15, { Scale = 1 }) end)
		c.MouseButton1Click:Connect(function()
			sc.Scale = 0.95
			tween(sc, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
			local p = at and (at - c.AbsolutePosition) or (c.AbsoluteSize / 2)
			local wave = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(p.X, p.Y),
				Size = UDim2.fromOffset(0, 0), BackgroundColor3 = K.white, BackgroundTransparency = 0.6, BorderSizePixel = 0, ZIndex = 5 }, c)
			new("UICorner", { CornerRadius = UDim.new(1, 0) }, wave)
			tween(wave, 0.6, { Size = UDim2.fromOffset(900, 900), BackgroundTransparency = 1 })
			task.delay(0.65, function() wave:Destroy() end)
		end)
	end

	-- remplace les lettres "stylées" que Roblox affiche en carrés
	local function readable(text, fallback)
		local out = {}
		pcall(function()
			for _, cp in utf8.codes(text) do
				if cp >= 0x1D400 and cp <= 0x1D6A3 then
					local n = (cp - 0x1D400) % 52
					out[#out + 1] = string.char(n < 26 and 65 + n or 97 + n - 26)
				elseif cp >= 0x1D7CE and cp <= 0x1D7FF then
					out[#out + 1] = string.char(48 + (cp - 0x1D7CE) % 10)
				elseif cp >= 0xFF01 and cp <= 0xFF5E then
					out[#out + 1] = string.char(cp - 0xFEE0)
				elseif cp < 0x250 or (cp >= 0x370 and cp < 0x530) then
					out[#out + 1] = utf8.char(cp)
				end
			end
		end)
		local result = table.concat(out):match("^%s*(.-)%s*$")
		return result ~= "" and result or fallback
	end

	local function download(url, file)
		if not (writefile and (getcustomasset or getsynasset)) then return "" end
		local ok = pcall(function() writefile(file, game:HttpGet(url)) end)
		return ok and resolveImage(file) or ""
	end

	local function fetchPage(url)
		local req = request or http_request or (syn and syn.request)
		if req then
			local ok, r = pcall(req, { Url = url, Method = "GET", Headers = {
				["Cookie"] = "SOCS=CAI", -- évite la page de consentement en Europe
				["Accept"] = "text/html,image/png,image/jpeg,*/*;q=0.5",
				["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36",
			} })
			if ok and r and r.Body and r.Body ~= "" then return r.Body end
		end
		local ok, body = pcall(function() return game:HttpGet(url) end)
		return ok and body or ""
	end

	-- télécharge une image et vérifie que Roblox pourra la lire
	local function getImage(url, base)
		if not (writefile and (getcustomasset or getsynasset)) then return "", "ton exécuteur ne peut pas enregistrer d'images" end
		local data = fetchPage(url)
		local ext
		if data:sub(1, 4) == "\137PNG" then ext = "png" elseif data:sub(1, 3) == "\255\216\255" then ext = "jpg" end
		if not ext then
			return "", (data:sub(9, 12) == "WEBP") and "format WEBP non lisible" or "image non reçue"
		end
		local file = base .. "_" .. #data .. "." .. ext
		if not pcall(writefile, file, data) then return "", "écriture du fichier impossible" end
		local asset = resolveImage(file)
		return asset, (asset == "") and "getcustomasset a échoué" or nil
	end

	local function youtubeCard(win, tab, url)
		local c = card(tab, 196)
		local sc = animate(c)
		local banner = new("ImageLabel", { Size = UDim2.new(1, 0, 0, 130), BackgroundTransparency = 1,
			BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop }, c)
		new("UICorner", { CornerRadius = UDim.new(0, 12) }, banner)
		local icon = new("ImageLabel", { Position = UDim2.fromOffset(10, 146), Size = UDim2.fromOffset(36, 36),
			BackgroundColor3 = K.track, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, ZIndex = 2 }, c)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, icon)
		stroke(icon, K.item, 3, 0)
		local name = lbl(c, CFG.YouTubeNom or "Ma chaîne YouTube", 14, K.text, FONTB, { Position = UDim2.fromOffset(54, 146), Size = UDim2.new(1, -62, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd })
		lbl(c, CFG.YouTubeDescription or "Clique pour copier le lien", 11, K.sub, FONT, { Position = UDim2.fromOffset(54, 164), Size = UDim2.new(1, -60, 0, 30), TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.AtEnd })

		lively(c, sc)
		c.MouseButton1Click:Connect(function() copy(win, url) end)

		-- les ID de secours s'affichent d'abord, puis la récupération automatique les remplace si elle réussit
		local manualIcon = resolveImage(CFG.YouTubeIcone)
		local manualBanner = resolveImage(CFG.YouTubeBanniere)
		if manualIcon ~= "" then icon.Image = manualIcon end
		if manualBanner ~= "" then banner.Image = manualBanner end
		if RunService:IsStudio() then return end

		safe(function()
			local html = fetchPage(url):gsub("\\x(%x%x)", function(h) return string.char(tonumber(h, 16)) end)
			html = html:gsub("\\u003d", "="):gsub("\\u0026", "&"):gsub("\\/", "/")
			if not win.Alive then return end
			local problems = {}
			local function fail(text)
				problems[#problems + 1] = text
				warn("[NoirUI] YouTube : " .. text)
			end
			local key = url:gsub("^https?://", ""):gsub("[^%w]", "") -- sans "http", sinon l'image n'est pas chargée


			local avatar = html:match('<meta property="og:image" content="([^"]+)"')
				or html:match('<link rel="image_src" href="([^"]+)"')
				or html:match('"avatar":{"thumbnails":%[{"url":"([^"]+)"')
			if avatar then
				local img, why = getImage((avatar:gsub("=s%d+", "=s176")), "noir_yt_" .. key .. "_icon")
				if img ~= "" then icon.Image = img else fail("icône : " .. why) end
			else
				fail(html == "" and "page non reçue" or "icône introuvable (vérifie le lien)")
			end

			local pos = html:find('"imageBannerViewModel"', 1, true) or html:find('"banner":{"thumbnails"', 1, true)
			local best
			if pos then
				for u in html:sub(pos, pos + 6000):gmatch('"url":"(https://yt3[^"]+)"') do
					best = best or u
					if u:find("=w1060", 1, true) then best = u break end
				end
			end
			if best then
				local img, why = getImage((best:gsub("=w%d+", "=w1024")), "noir_yt_" .. key .. "_banner")
				if img ~= "" then banner.Image = img else fail("bannière : " .. why) end
			else
				fail("bannière introuvable dans la page")
			end

			if #problems > 0 then
				win:Notify({ Title = "YouTube", Text = table.concat(problems, " / "), Duration = 15 })
			end
		end)
	end

	local function discordCard(win, tab, link)
		local code = link:match("discord%.gg/([%w%-]+)") or link:match("invite/([%w%-]+)") or link
		local url = "https://discord.gg/" .. code
		local c = card(tab, 196)
		lively(c, animate(c))
		local banner = new("ImageLabel", { Size = UDim2.new(1, 0, 0, 130), BackgroundColor3 = Color3.fromRGB(88, 101, 242),
			BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop }, c)
		new("UICorner", { CornerRadius = UDim.new(0, 12) }, banner)
		local icon = new("ImageLabel", { Position = UDim2.fromOffset(10, 146), Size = UDim2.fromOffset(36, 36),
			BackgroundColor3 = K.track, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, ZIndex = 2 }, c)
		new("UICorner", { CornerRadius = UDim.new(1, 0) }, icon)
		stroke(icon, K.item, 3, 0)
		local name = lbl(c, "Serveur Discord", 14, K.text, FONTB, { Position = UDim2.fromOffset(54, 146), Size = UDim2.new(1, -150, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd })
		local info = lbl(c, "Clique pour copier l'invitation", 11, K.sub, FONT, { Position = UDim2.fromOffset(54, 166), Size = UDim2.new(1, -150, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd })
		local pill = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0, 164), Size = UDim2.fromOffset(84, 34),
			BackgroundColor3 = Color3.fromRGB(88, 101, 242), BorderSizePixel = 0 }, c)
		new("UICorner", { CornerRadius = UDim.new(0, 12) }, pill)
		local action = lbl(pill, "Rejoindre", 13, K.white, FONTB, { Size = UDim2.fromScale(1, 1), TextXAlignment = CENTER })
		c.MouseButton1Click:Connect(function()
			copy(win, url)
			action.Text = "Lien copié !"
			task.delay(1.5, function() action.Text = "Rejoindre" end)
		end)
		if RunService:IsStudio() then return end -- Studio ne peut pas interroger Discord
		safe(function()
			local data = HttpService:JSONDecode(game:HttpGet("https://discord.com/api/v9/invites/" .. code .. "?with_counts=true"))
			local g = data.guild
			if not (win.Alive and g) then return end
			name.Text = readable(g.name, "Serveur Discord")
			info.Text = (data.approximate_presence_count or 0) .. " en ligne, " .. (data.approximate_member_count or 0) .. " membres"
			local cdn = "https://cdn.discordapp.com/"
			if type(g.icon) == "string" then
				icon.Image = download(cdn .. "icons/" .. g.id .. "/" .. g.icon .. ".png?size=128", "noir_dc_" .. g.id .. "_icon.png")
			end
			local kind, hash = "banners/", g.banner
			if type(hash) ~= "string" then kind, hash = "splashes/", g.splash end
			if type(hash) == "string" then
				banner.Image = download(cdn .. kind .. g.id .. "/" .. hash .. ".png?size=512", "noir_dc_" .. g.id .. "_banner.png")
			end
		end)
	end

	-----------------------------------------------------------------
	-- Fêtes de l'année (se calculent toutes seules chaque année)
	-----------------------------------------------------------------
	local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end
	local function theme(msg, w, h, r, colors, turn) return { msg = msg, w = w, h = h, r = r, colors = colors, turn = turn } end
	local NOEL = theme("Joyeux Noël !", 7, 10, 1, { rgb(230, 57, 70), rgb(46, 204, 113), rgb(255, 209, 102) })
	local AN = theme("Bonne année !", 7, 7, 0, { rgb(255, 215, 90), rgb(255, 255, 255), rgb(120, 170, 255) }, 45)
	local VALENTIN = theme("Joyeuse Saint-Valentin !", 9, 9, 0.5, { rgb(255, 60, 110), rgb(255, 160, 190) }, 45)
	local CARNAVAL = theme("Bon Carnaval !", 8, 8, 0, { rgb(255, 64, 129), rgb(255, 214, 0), rgb(0, 200, 255), rgb(105, 240, 120) }, 45)
	local PAQUES = theme("Joyeuses Pâques !", 8, 11, 1, { rgb(255, 180, 210), rgb(180, 230, 160), rgb(255, 235, 150) })
	local MUSIQUE = theme("Bonne fête de la musique !", 6, 12, 0.5, { rgb(170, 110, 255), rgb(0, 210, 210) })
	local JUILLET = theme("Bon 14 Juillet !", 8, 8, 1, { rgb(0, 85, 200), rgb(255, 255, 255), rgb(235, 40, 50) })
	local HALLOWEEN = theme("Joyeux Halloween !", 10, 9, 1, { rgb(255, 122, 0), rgb(150, 80, 220) })

	-- Pâques change de date chaque année : ce calcul la retrouve
	local function easter(y)
		local a, b, c = y % 19, math.floor(y / 100), y % 100
		local h = (19 * a + b - math.floor(b / 4) - math.floor((b - math.floor((b + 8) / 25) + 1) / 3) + 15) % 30
		local l = (32 + 2 * (b % 4) + 2 * math.floor(c / 4) - h - c % 4) % 7
		local m = math.floor((a + 11 * h + 22 * l) / 451)
		local n = h + l - 7 * m + 114
		return os.time({ year = y, month = math.floor(n / 31), day = n % 31 + 1, hour = 12 })
	end

	local function season()
		local d = os.date("*t")
		local md = d.month * 100 + d.day -- ex. 1225 = 25 décembre
		local diff = math.floor((os.time({ year = d.year, month = d.month, day = d.day, hour = 12 }) - easter(d.year)) / 86400 + 0.5)
		if md >= 1201 and md <= 1226 then return NOEL end
		if md >= 1227 or md <= 103 then return AN end
		if md >= 210 and md <= 214 then return VALENTIN end
		if diff >= -54 and diff <= -46 then return CARNAVAL end -- jusqu'au mercredi des Cendres
		if diff >= -7 and diff <= 1 then return PAQUES end
		if md >= 619 and md <= 621 then return MUSIQUE end
		if md >= 710 and md <= 714 then return JUILLET end
		if md >= 1024 and md <= 1031 then return HALLOWEEN end
	end

	-----------------------------------------------------------------
	-- Carte du site web, avec aperçus et animation au clic
	-----------------------------------------------------------------
	local function siteCard(win, tab, url)
		local c = card(tab, 196)
		local sc = animate(c)
		local border = c:FindFirstChildOfClass("UIStroke")
		border.Color, border.Transparency, border.Thickness = K.white, 0.2, 1.5
		local g = new("UIGradient", { Rotation = 30 }, border)
		local a = SWI[win.Theme.accent]
		g.Color = ColorSequence.new(hex(a[2]), hex(a[3]))

		local images = {}
		for _, v in ipairs(CFG.SiteImages or {}) do
			local n = tostring(v)
			images[#images + 1] = n:match("^%d+$") and ("rbxthumb://type=Asset&id=" .. n .. "&w=768&h=432") or resolveImage(n)
		end
		local shot = new("ImageLabel", { Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, 0, 0, 130),
			BackgroundColor3 = K.track, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, Image = images[1] or "" }, c)
		new("UICorner", { CornerRadius = UDim.new(0, 12) }, shot)

		lbl(c, CFG.SiteNom or "Mon site", 14, K.text, FONTB, { Position = UDim2.fromOffset(12, 144), Size = UDim2.new(1, -140, 0, 20) })
		lbl(c, CFG.SiteDescription or url, 11, K.sub, FONT, { Position = UDim2.fromOffset(12, 166), Size = UDim2.new(1, -140, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd })
		local pill = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0, 166), Size = UDim2.fromOffset(116, 38),
			BackgroundColor3 = K.white, BorderSizePixel = 0 }, c)
		new("UICorner", { CornerRadius = UDim.new(0, 12) }, pill)
		new("UIGradient", { Color = g.Color }, pill)
		local action = lbl(pill, "Visiter", 13, K.dark, FONTB, { Size = UDim2.new(1, -18, 1, 0), TextXAlignment = CENTER })
		drawIcon(pill, "chevron", 9, K.dark, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Rotation = -90 })

		lively(c, sc)
		local busy = false
		c.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true
			action.Text = "Lien copié !"
			copy(win, url)
			task.delay(1.5, function()
				action.Text = "Visiter"
				busy = false
			end)
		end)

		-- diaporama (en pause quand la page n'est pas affichée)
		if #images > 1 then
			local i = 1
			win:Loop(4, function()
				if not (tab.Page.Visible and win.Gui.Window.Visible) then return end
				i = i % #images + 1
				tween(shot, 0.25, { ImageTransparency = 1 })
				task.wait(0.25)
				shot.Image = images[i]
				tween(shot, 0.25, { ImageTransparency = 0 })
			end)
		end
	end

	-----------------------------------------------------------------
	-- Nouvelle CreateWindow (appelle l'ancienne puis ajoute le reste)
	-----------------------------------------------------------------
	local baseCreate = Library.CreateWindow
	function Library:CreateWindow(userOptions)
		local o = {}
		for k, v in pairs(userOptions or {}) do o[k] = v end
		local id = o.Id or "NoirUI"
		if ENV.NoirUI_Live[id] then pcall(function() ENV.NoirUI_Live[id]:Destroy() end) end

		if o.Icon == nil then o.Icon = CFG.Icon end
		if o.Icon == false then o.Icon = nil end
		local key = "NoirUI_" .. ((o.Title or "Noir UI"):gsub("[^%w]", ""))
		if o.SaveTheme ~= false then syncScript(o, key .. ".json") end
		local X = readJSON(key .. "_extra.json") or {}
		local function save() writeJSON(key .. "_extra.json", X) end
		local sizeBase = tostring(o.Width) .. "x" .. tostring(o.Height)
		if X.sizeBase == sizeBase and X.w then o.Width, o.Height = X.w, X.h end
		X.sizeBase = sizeBase

		local win = baseCreate(self, o)
		ENV.NoirUI_Live[id] = win
		win.Alive = true
		local main, gui = win.Gui.Window, win.Gui
		local conns, closers, actives = {}, {}, {}
		function win:Connect(sig, fn) local c = sig:Connect(fn) conns[#conns + 1] = c return c end
		function win:OnClose(fn) closers[#closers + 1] = fn end
		function win:Loop(delayTime, fn)
			safe(function()
				while win.Alive do
					fn()
					task.wait(delayTime)
				end
			end)
		end

		-- arrêt complet : "Unload UI" ou relance du script (la croix réduit seulement)
		local baseDestroy, baseNotify = win.Destroy, win.Notify
		function win:Notify(n) if win.Alive then baseNotify(self, n) end end
		function win:Destroy()
			if not win.Alive then return end
			win.Alive = false
			save()
			for th in pairs(threads) do
				if th ~= coroutine.running() then pcall(task.cancel, th) end
			end
			for _, a in ipairs(actives) do
				if a.obj:Get() and a.cb then task.spawn(a.cb, false) end
			end
			for _, fn in ipairs(closers) do task.spawn(fn) end
			for _, c in ipairs(conns) do c:Disconnect() end
			if ENV.NoirUI_Live[id] == win then ENV.NoirUI_Live[id] = nil end
			baseDestroy(self)
		end

		-- on retient les interrupteurs de ton script pour les éteindre à la fermeture
		local function watch(container)
			for _, m in ipairs({ "AddToggle", "AddCheckbox", "AddBox" }) do
				local base = container[m]
				container[m] = function(s, o2)
					local obj = base(s, o2)
					if m ~= "AddBox" or o2.Switch ~= false then
						actives[#actives + 1] = { obj = obj, cb = o2.Callback }
					end
					if m == "AddBox" then watch(obj) end
					return obj
				end
			end
		end
		local baseTab = win.AddTab
		function win:AddTab(...)
			local tab = baseTab(self, ...)
			watch(tab)
			return tab
		end

		local bar = main.TitleBar
		-- croix plus grande : elle réduit seulement en rond (déjà géré par btnClose)
		for _, b in ipairs(bar:GetChildren()) do
			local x = b:IsA("TextButton") and b:FindFirstChild("Icon_x")
			if x then
				b.Size = UDim2.fromOffset(32, 32)
				new("UIScale", { Scale = 1.3 }, x)
			end
		end

		-- l'icône garde sa propre forme, sans fond ni masque
		local function adapt(img, size, pos)
			if not img then return end
			img.Size, img.ScaleType, img.BackgroundTransparency = size, Enum.ScaleType.Fit, 1
			if pos then img.Position = pos end
		end
		adapt(bar:FindFirstChildOfClass("ImageLabel"), UDim2.fromOffset(32, 32), UDim2.fromOffset(8, 4))
		local bubbleImg = gui.Bubble:FindFirstChildOfClass("ImageLabel")
		if bubbleImg then
			adapt(bubbleImg, UDim2.fromScale(1, 1))
			gui.Bubble.BackgroundTransparency = 1
			gui.Bubble:FindFirstChildOfClass("UIStroke").Enabled = false
		end

		-- fond (les couleurs se règlent maintenant avec le sélecteur, plus bas dans le script)
		main.BackgroundColor3 = Color3.fromRGB(11, 11, 15)

		-- contour
		local line = main:FindFirstChildOfClass("UIStroke")
		local grad = new("UIGradient", { Enabled = false }, line)
		local function paintLine()
			local style = X.outline or "Discret"
			local s = SWI[win.Theme.accent]
			grad.Color = ColorSequence.new(hex(s[2]), hex(s[3]))
			grad.Enabled = style == "Accent"
			line.Color = K.white
			line.Thickness = X.thickness or 1
			line.Transparency = (style == "Aucun" and 1) or (style == "Accent" and 0) or 0.9
		end
		paintLine()
		local baseStyle = win.SetStyle
		function win:SetStyle(t) baseStyle(self, t) paintLine() end

		-- police
		local FONTS = { "Gotham", "FredokaOne", "Cartoon", "Arcade", "SciFi", "Antique", "Code", "Bangers", "PermanentMarker", "Creepster" }
		local function setFont(d)
			if X.font and (d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox")) then
				pcall(function()
					d.FontFace = Font.new(Font.fromEnum(Enum.Font[X.font]).Family, d.FontFace.Weight)
				end)
			end
		end
		local function allFonts() for _, d in ipairs(gui:GetDescendants()) do setFont(d) end end
		win:Connect(gui.DescendantAdded, setFont)

		-- décorations : seulement pendant les fêtes, ne bloquent aucun clic
		local garland, current
		local decoOn = X.deco ~= false
		local function decorate()
			local theme = decoOn and season() or nil
			if theme == current then return end
			current = theme
			if garland then garland:Destroy() garland = nil end
			if not theme then return end
			local folder = new("Frame", { Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(0, -6), BackgroundTransparency = 1, ZIndex = 50 }, main)
			garland = folder
			local bulbs = {}
			for i = 1, 16 do
				local b = new("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new((i - 0.5) / 16, 0, 0, (i % 2) * 3),
					Size = UDim2.fromOffset(theme.w, theme.h), Rotation = theme.turn or 0,
					BackgroundColor3 = theme.colors[(i - 1) % #theme.colors + 1], BorderSizePixel = 0, ZIndex = 50 }, folder)
				new("UICorner", { CornerRadius = UDim.new(theme.r, 0) }, b)
				bulbs[i] = b
			end
			win:Notify({ Title = theme.msg })
			safe(function()
				local step = 0
				while win.Alive and folder.Parent do
					step = step + 1
					for i, b in ipairs(bulbs) do b.BackgroundTransparency = ((i + step) % 2 == 0) and 0 or 0.45 end
					task.wait(0.9)
				end
			end)
		end
		win:Loop(60, decorate)

		-- anti-AFK
		local afk
		local function setAfk(on)
			if afk then afk:Disconnect() afk = nil end
			if not on then return end
			afk = win:Connect(lp.Idled, function()
				pcall(function()
					local vu = game:GetService("VirtualUser")
					vu:CaptureController()
					vu:ClickButton2(Vector2.new())
				end)
			end)
		end
		local afkOn = X.afk
		if afkOn == nil then afkOn = CFG.AntiAFK == true end
		setAfk(afkOn)

		-- taille retenue après redimensionnement
		local lastSize, dirty = main.Size, false
		win:Connect(UIS.InputEnded, function(i)
			if not isPointer(i) then return end
			if dirty then dirty = false save() end
			if main.Size == lastSize then return end
			local v, s = workspace.CurrentCamera.ViewportSize, main.Size
			if s.X.Offset < v.X - 30 and s.Y.Offset > 100 then
				lastSize, X.w, X.h = s, s.X.Offset, s.Y.Offset
				save()
			end
		end)

		-- PARAMÈTRES en plus (l'icône et le titre n'y sont pas)
		local s = win.SettingsTab
		if s then
			s:AddSection("Contour et texte")
			local function keep(obj, value)
				win._defaults = win._defaults or {}
				win._defaults[#win._defaults + 1] = { obj, value }
			end
			local contour = s:AddDropdown({ Text = "Contour", Options = { "Discret", "Accent", "Aucun" }, Default = X.outline or "Discret",
				Callback = function(v) X.outline = v paintLine() save() end })
			local thick = s:AddSlider({ Text = "Épaisseur du contour", Min = 1, Max = 6, Default = X.thickness or 1,
				Callback = function(v) X.thickness, dirty = v, true paintLine() end })
			local police = s:AddDropdown({ Text = "Police d'écriture", Options = FONTS, Default = X.font or "Gotham",
				Callback = function(v) X.font = v allFonts() save() end })
			keep(contour, "Discret")
			keep(thick, 1)
			keep(police, "Gotham")
			s:AddSection("Extras")
			s:AddToggle({ Text = "Décorations de fête", Default = decoOn,
				Callback = function(v) X.deco, decoOn = v, v decorate() save() end })
			s:AddToggle({ Text = "Anti-AFK", Default = afkOn, Callback = function(v) X.afk = v setAfk(v) save() end })
			s:AddButton({ Text = "Réduire en bulle", Callback = function() win:SetVisible(false) end })
		end

		-- PAGE D'ACCUEIL automatique
		if o.Home ~= false then
			local home = win:AddTab("Accueil")
			home.Button.LayoutOrder = -1
			home:AddSection("Mes liens")
			if CFG.Site and CFG.Site ~= "" then siteCard(win, home, CFG.Site) end
			if CFG.Discord and CFG.Discord ~= "" then discordCard(win, home, CFG.Discord) end
			if CFG.YouTube and CFG.YouTube ~= "" then youtubeCard(win, home, CFG.YouTube) end
			home:Select()
		end
		allFonts()
		return win
	end
end

---------------------------------------------------------------------
-- AJOUTS NOIRUI 2  (couleurs, accueil, idées de son, clic droit)
---------------------------------------------------------------------
do
	-- TES SONS PRÉDÉFINIS : Son = ID audio Roblox, Image = ID image (ou "")
	local CATALOGUE = {
		{ Nom = "Pixel Terror - Amnesia", Son = "5410084346", Image = "5410084346" }, -- 1
		{ Nom = "MTG No One (Funk BH)", Son = "96712711192517", Image = "96712711192517" }, -- 2
		{ Nom = "SA KA BAY", Son = "114118758087369", Image = "140510495652169" }, -- 3
		{ Nom = "Koméla", Son = "85991051381445", Image = "85991051381445" }, -- 4
		{ Nom = "Jet2Holidays Bouyon Riddim", Son = "76534809794793", Image = "76534809794793" }, -- 5
		{ Nom = "All-10-Ah-Dem", Son = "140076889666187", Image = "140076889666187" }, -- 6
		{ Nom = "RMF", Son = "71423668449549", Image = "71423668449549" }, -- 7
		{ Nom = "MTG ÉCOUTEZ-MOI MAINTENANT", Son = "97283295521264", Image = "97283295521264" }, -- 8
		{ Nom = "Tony Romera - Je ne peux pas", Son = "5410082805", Image = "5410082805" }, -- 9
		{ Nom = "Ma nana", Son = "128013054907714", Image = "128013054907714" }, -- 10
		{ Nom = "MA JOLIE", Son = "95665743653583", Image = "95665743653583" }, -- 11
		{ Nom = "laise", Son = "97006515180971", Image = "97006515180971" }, -- 12
		{ Nom = "I Cant Move On-Hoodtrap", Son = "127012181396114", Image = "127012181396114" }, -- 13
		{ Nom = "bazooka", Son = "121252909004354", Image = "" }, -- 14
		{ Nom = "Dairy-milk", Son = "125748599342130", Image = "" }, -- 15
		{ Nom = "Gooseberry Funk", Son = "116475172465629", Image = "116475172465629" }, -- 16
		{ Nom = "JOGET TANTAE JJ HAPPY (RADYA SOPAN) 2026", Son = "131991073941929", Image = "131991073941929" }, -- 17
		{ Nom = "Midnight-Christmas-Lounge", Son = "102872702240890", Image = "102872702240890" }, -- 18
		{ Nom = "City-Lights-Fade-Slowed", Son = "103573705950363", Image = "103573705950363" }, -- 19
		{ Nom = "Your-Old-Life", Son = "91785810573969", Image = "91785810573969" }, -- 20
	}
	local LARGEUR_CARTE = 282 -- taille fixe des cartes de l'accueil

	local YELLOW = Color3.fromRGB(255, 205, 50)

	local function mk(cls, props, par) return new(cls, props, par) end
	local function round(o, r) mk("UICorner", { CornerRadius = UDim.new(0, r or 8) }, o) return o end
	local function frame(par, props)
		props.BorderSizePixel = 0
		return mk("Frame", props, par)
	end
	-- "raw" = couleur à ne jamais repeindre (aperçus, dégradés du sélecteur)
	local function raw(par, cls, props)
		local o = Instance.new(cls)
		o:SetAttribute("nX", true)
		for k, v in pairs(props) do o[k] = v end
		o.BorderSizePixel = 0
		o.Parent = par
		return o
	end
	local function button(par, text, props)
		local b = mk("TextButton", {
			Text = text, AutoButtonColor = true, BackgroundColor3 = K.item2, BorderSizePixel = 0,
			TextColor3 = K.text, Font = FONTM, TextSize = 12,
		})
		for k, v in pairs(props or {}) do b[k] = v end
		b.Parent = par
		round(b, 8)
		return b
	end
	local function input(par, placeholder, props)
		local t = mk("TextBox", {
			Text = "", PlaceholderText = placeholder, PlaceholderColor3 = Color3.fromRGB(110, 110, 124),
			BackgroundColor3 = K.track, BorderSizePixel = 0, TextColor3 = K.text, Font = FONT, TextSize = 12,
			ClearTextOnFocus = false, ClipsDescendants = true,
		})
		for k, v in pairs(props or {}) do t[k] = v end
		t.Parent = par
		round(t, 8)
		return t
	end
	local function list(par, pad, horizontal)
		return mk("UIListLayout", {
			Padding = UDim.new(0, pad or 6), SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
		}, par)
	end
	-- carte à hauteur automatique, ajoutée à la suite dans un onglet
	local function panel(tab)
		tab._n = tab._n + 1
		local p = frame(tab._c, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = K.item, LayoutOrder = tab._n })
		round(p, 12)
		stroke(p, K.line, 1, 0.92)
		mk("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, p)
		list(p, 8)
		return p
	end
	local function row(par, h, order)
		return frame(par, { Size = UDim2.new(1, 0, 0, h), BackgroundTransparency = 1, LayoutOrder = order })
	end
	local function toHex(c) return c:ToHex() end
	local function fromHex(h)
		local ok, c = pcall(Color3.fromHex, h)
		if ok then return c end
	end
	local function readJSON(name)
		if not (isfile and readfile) then return nil end
		local ok, d = pcall(function()
			if isfile(name) then return HttpService:JSONDecode(readfile(name)) end
		end)
		if ok and type(d) == "table" then return d end
	end

	-- Icônes dessinées pixel par pixel avec lissage (aucune police, aucun emoji)
	local function inTri(x, y, x0, x1, h)
		return x >= x0 and x <= x1 and math.abs(y - 0.5) <= h * (x1 - x) / (x1 - x0)
	end
	local function inStar(x, y, scale)
		local pts = {}
		for i = 0, 9 do
			local a = -math.pi / 2 + i * math.pi / 5
			local r = ((i % 2 == 0) and 0.52 or 0.23) * scale
			pts[#pts + 1] = { 0.5 + math.cos(a) * r, 0.54 + math.sin(a) * r }
		end
		local inside, j = false, #pts
		for i = 1, #pts do
			local p, q = pts[i], pts[j]
			if (p[2] > y) ~= (q[2] > y) and x < (q[1] - p[1]) * (y - p[2]) / (q[2] - p[2]) + p[1] then inside = not inside end
			j = i
		end
		return inside
	end
	local SHAPES = {
		play = function(x, y) return inTri(x, y, 0.14, 0.94, 0.45) end,
		pause = function(x, y) return y >= 0.1 and y <= 0.9 and ((x >= 0.18 and x <= 0.4) or (x >= 0.6 and x <= 0.82)) end,
		forward = function(x, y) return inTri(x, y, 0.04, 0.5, 0.34) or inTri(x, y, 0.5, 0.96, 0.34) end,
		back = function(x, y) return inTri(1 - x, y, 0.04, 0.5, 0.34) or inTri(1 - x, y, 0.5, 0.96, 0.34) end,
		gear = function(x, y)
			local dx, dy = x - 0.5, y - 0.5
			local r = math.sqrt(dx * dx + dy * dy)
			local outer = (math.cos(math.atan2(dy, dx) * 8) > 0.1) and 0.49 or 0.37
			return r <= outer and r >= 0.16
		end,
		star = function(x, y) return inStar(x, y, 1) end,
		starline = function(x, y) return inStar(x, y, 1) and not inStar(x, y, 0.66) end,
		cross = function(x, y)
			return x > 0.08 and x < 0.92 and y > 0.08 and y < 0.92 and (math.abs(x - y) < 0.1 or math.abs(x + y - 1) < 0.1)
		end,
		note = function(x, y)
			local dx, dy = (x - 0.32) / 0.2, (y - 0.76) / 0.16
			return dx * dx + dy * dy <= 1 or (x >= 0.42 and x <= 0.53 and y >= 0.1 and y <= 0.76) or (x >= 0.53 and x <= 0.82 and y >= 0.1 and y <= 0.3)
		end,
		plus = function(x, y)
			return x > 0.08 and x < 0.92 and y > 0.08 and y < 0.92 and (math.abs(x - 0.5) < 0.09 or math.abs(y - 0.5) < 0.09)
		end,
		list = function(x, y)
			local line = math.abs(y - 0.2) < 0.08 or math.abs(y - 0.5) < 0.08 or math.abs(y - 0.8) < 0.08
			return line and ((x >= 0.06 and x <= 0.22) or (x >= 0.34 and x <= 0.96))
		end,
		speaker = function(x, y)
			local d = math.abs(y - 0.5)
			if x >= 0.04 and x <= 0.28 and d <= 0.16 then return true end
			if x > 0.28 and x <= 0.54 and d <= 0.16 + (x - 0.28) * 0.95 then return true end
			local r = math.sqrt((x - 0.54) ^ 2 + (y - 0.5) ^ 2)
			return x > 0.66 and d < 0.3 and ((r > 0.2 and r < 0.29) or (r > 0.37 and r < 0.46))
		end,
	}
	local function iconColor(key)
		if key == "fav" then return Color3.fromRGB(255, 205, 50) end
		return K[key]
	end
	local function icon(par, kind, size, key, pos)
		local h = raw(par, "Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = pos, Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1, ZIndex = 2 })
		h:SetAttribute("nI", key)
		local shape, color = SHAPES[kind], iconColor(key)
		for py = 0, size - 1 do
			local start, level = 0, 0
			for px = 0, size do
				local cov = 0
				if px < size then
					for sx = 0, 3 do
						for sy = 0, 3 do
							if shape((px + (sx + 0.5) / 4) / size, (py + (sy + 0.5) / 4) / size) then cov = cov + 1 end
						end
					end
				end
				if cov ~= level then
					if level > 0 then
						raw(h, "Frame", { Position = UDim2.fromOffset(start, py), Size = UDim2.fromOffset(px - start, 1),
							BackgroundColor3 = color, BackgroundTransparency = 1 - level / 16, ZIndex = 2 })
					end
					start, level = px, cov
				end
			end
		end
		return h
	end

	local previousCreate = Library.CreateWindow
	function Library:CreateWindow(userOptions)
		local win = previousCreate(self, userOptions)
		local gui = win.Gui
		local main = gui.Window
		local file = "NoirUI_" .. (((userOptions or {}).Title or "Noir UI"):gsub("[^%w]", "")) .. "_plus.json"
		local P = readJSON(file) or {}
		P.colors = P.colors or {}
		P.presets = P.presets or {}
		P.sounds = P.sounds or {}
		P.favs = P.favs or {}
		local function save()
			if writefile then pcall(function() writefile(file, HttpService:JSONEncode(P)) end) end
		end

		-- éléments qui ont un menu au clic droit
		local targets = setmetatable({}, { __mode = "k" })

		-- petite fenêtre pour modifier un thème ou un son : fields = { { "Titre", "valeur" }, ... }
		local dialog
		local function ask(title, fields, onSave)
			if dialog then dialog:Destroy() end
			dialog = raw(main, "TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, ZIndex = 80 })
			round(dialog, 16)
			local card = frame(dialog, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(0, 260, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = K.panel, Active = true })
			round(card, 12)
			stroke(card, K.white, 1, 0.85)
			mk("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, card)
			list(card, 6)
			lbl(card, title, 13, K.text, FONTB, { Size = UDim2.new(1, 0, 0, 18), LayoutOrder = 1, TextTruncate = Enum.TextTruncate.AtEnd })
			local boxes = {}
			for i, f in ipairs(fields) do
				lbl(card, f[1], 11, K.sub, FONTM, { Size = UDim2.new(1, 0, 0, 14), LayoutOrder = i * 2 })
				boxes[i] = input(card, f[1], { Text = f[2] or "", Size = UDim2.new(1, 0, 0, 28), LayoutOrder = i * 2 + 1 })
			end
			local r = row(card, 30, 100)
			local cancel = button(r, "Annuler", { Size = UDim2.new(0.5, -3, 1, 0) })
			local ok = button(r, "Enregistrer", { Position = UDim2.new(0.5, 3, 0, 0), Size = UDim2.new(0.5, -3, 1, 0) })
			local function close()
				if dialog then dialog:Destroy() dialog = nil end
			end
			cancel.MouseButton1Click:Connect(close)
			ok.MouseButton1Click:Connect(function()
				local values = {}
				for i, b in ipairs(boxes) do values[i] = (b.Text:gsub("^%s+", ""):gsub("%s+$", "")) end
				close()
				onSave(values)
			end)
		end

		local tabByName = {}
		for _, t in ipairs(win.Tabs) do tabByName[t.Name] = t end

		-----------------------------------------------------------------
		-- Glisser (sélecteur de couleur et barres du lecteur)
		-----------------------------------------------------------------
		local drag, dragPage
		local function draggable(obj, page, fn)
			obj.InputBegan:Connect(function(i)
				if isPointer(i) then
					drag, dragPage = fn, page
					page.ScrollingEnabled = false
					fn(i.Position)
				end
			end)
		end
		win:Connect(UIS.InputChanged, function(i)
			if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				drag(i.Position)
			end
		end)
		win:Connect(UIS.InputEnded, function(i)
			if drag and isPointer(i) then
				drag = nil
				dragPage.ScrollingEnabled = true
				save()
			end
		end)

		-----------------------------------------------------------------
		-- Couleurs en direct
		-----------------------------------------------------------------
		local BG_KEYS = { "bg", "item", "item2", "track" }
		local DEFAULTS = { bg = main.BackgroundColor3, item = K.item, item2 = K.item2, text = K.text, sub = K.sub, line = K.line }
		local function filled(o)
			local g = o and o:FindFirstChildOfClass("UIGradient")
			return g ~= nil and g.Enabled
		end
		local function tag(d)
			if not d:IsA("GuiObject") or d:GetAttribute("nX") or d:GetAttribute("nB") then return end
			for _, k in ipairs(BG_KEYS) do
				if d.BackgroundColor3 == K[k] then d:SetAttribute("nB", k) return end
			end
		end
		main:SetAttribute("nB", "bg")
		K.bg = main.BackgroundColor3
		for _, d in ipairs(gui:GetDescendants()) do tag(d) end
		win:Connect(gui.DescendantAdded, tag)

		local function repaint()
			for _, d in ipairs(gui:GetDescendants()) do
				local k = d:GetAttribute("nB")
				if k and not filled(d) then d.BackgroundColor3 = K[k] end
			end
			if win.CurrentTab then win.CurrentTab.Button.TextColor3 = K.text end
		end

		local line = main:FindFirstChildOfClass("UIStroke")
		local function paintLine()
			local g = line:FindFirstChildOfClass("UIGradient")
			local c = P.line and fromHex(P.line)
			if c and not (g and g.Enabled) and line.Color ~= c then line.Color = c end
		end
		win:Connect(line:GetPropertyChangedSignal("Color"), paintLine)

		local function setColor(key, c)
			if key == "line" then
				P.line = toHex(c)
				paintLine()
				return
			end
			local old = K[key]
			K[key] = c
			P[key] = toHex(c)
			if key == "text" or key == "sub" then
				for _, d in ipairs(gui:GetDescendants()) do
					if (d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox")) and d.TextColor3 == old then
						d.TextColor3 = c
					end
				end
			end
			if key == "text" or key == "sub" then
				for _, d in ipairs(gui:GetDescendants()) do
					if d:GetAttribute("nI") == key then
						for _, px in ipairs(d:GetChildren()) do px.BackgroundColor3 = c end
					end
				end
			end
			repaint()
		end
		local function getColor(key)
			if key == "line" then return (P.line and fromHex(P.line)) or line.Color end
			return K[key]
		end

		-----------------------------------------------------------------
		-- Accent : la carte du site suit enfin la couleur choisie
		-----------------------------------------------------------------
		local home = tabByName["Accueil"]
		local function refreshAccent()
			if not home then return end
			local s = SWI[win.Theme.accent]
			local seq = ColorSequence.new(hex(s[2]), hex(s[3]))
			for _, d in ipairs(home.Page:GetDescendants()) do
				if d:GetAttribute("nA") then d.Color = seq end
				if d:IsA("TextLabel") and (d.Text == "Visiter" or d.Text == "Lien copié !") then
					local pill = d.Parent
					local card = pill.Parent
					local g = pill:FindFirstChildOfClass("UIGradient")
					if g then
						g.Color = seq
						local st = card:FindFirstChildOfClass("UIStroke")
						local sg = st and st:FindFirstChildOfClass("UIGradient")
						if sg then sg.Color = seq end
					end
				end
			end
		end
		local previousStyle = win.SetStyle
		function win:SetStyle(t)
			previousStyle(self, t)
			refreshAccent()
			repaint()
			paintLine()
		end

		-----------------------------------------------------------------
		-- SETTINGS : sélecteur de couleurs, sauvegardes, bouton en bas
		-----------------------------------------------------------------
		local st = win.SettingsTab
		if st then
			local page = st.Page
			st:AddSection("Couleurs")
			local box = panel(st)
			local KEYS = { { "bg", "Fond" }, { "item", "Cartes" }, { "item2", "Cadres" }, { "text", "Texte" }, { "sub", "Texte 2" }, { "line", "Contour" } }
			local current = "bg"
			local h, s, v = getColor(current):ToHSV()
			local chips = {}

			local reset = button(box, "Revenir aux couleurs de base", { Size = UDim2.new(1, 0, 0, 30), LayoutOrder = 0 })
			local chipRow = row(box, 56, 1)
			mk("UIGridLayout", { CellSize = UDim2.new(0.333, -4, 0, 26), CellPadding = UDim2.fromOffset(5, 4), SortOrder = Enum.SortOrder.LayoutOrder }, chipRow)

			local sv = raw(box, "Frame", { Size = UDim2.new(1, 0, 0, 110), LayoutOrder = 2 })
			round(sv, 8)
			local white = raw(sv, "Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = K.white })
			round(white, 8)
			mk("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
			local black = raw(sv, "Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 2 })
			round(black, 8)
			mk("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, black)
			local cursor = raw(sv, "Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1, ZIndex = 3 })
			round(cursor, 5)
			stroke(cursor, K.white, 2, 0)

			local hue = raw(box, "Frame", { Size = UDim2.new(1, 0, 0, 14), BackgroundColor3 = K.white, LayoutOrder = 3 })
			round(hue, 7)
			local points = {}
			for i = 0, 6 do points[#points + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 1, 1)) end
			mk("UIGradient", { Color = ColorSequence.new(points) }, hue)
			local hueMark = raw(hue, "Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(6, 18), BackgroundColor3 = K.white })
			stroke(hueMark, Color3.new(0, 0, 0), 1, 0.3)

			local rgb = {}
			local refresh
			for i, n in ipairs({ "R", "V", "B" }) do
				local r = row(box, 16, 3 + i)
				lbl(r, n, 11, K.sub, FONTB, { Size = UDim2.fromOffset(14, 16) })
				local track = raw(r, "Frame", { Position = UDim2.fromOffset(18, 4), Size = UDim2.new(1, -52, 0, 8), BackgroundColor3 = K.white })
				round(track, 4)
				local grad = mk("UIGradient", {}, track)
				local mark = raw(track, "Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(6, 14), BackgroundColor3 = K.white })
				stroke(mark, Color3.new(0, 0, 0), 1, 0.3)
				local val = lbl(r, "", 11, K.sub, FONTM, { Position = UDim2.new(1, -30, 0, 0), Size = UDim2.fromOffset(30, 16), TextXAlignment = RIGHT })
				rgb[i] = { grad = grad, mark = mark, val = val }
				draggable(track, page, function(pos)
					local c = getColor(current)
					local t = { c.R, c.G, c.B }
					t[i] = clamp((pos.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
					local n2 = Color3.new(t[1], t[2], t[3])
					h, s, v = n2:ToHSV()
					setColor(current, n2)
					refresh()
				end)
			end

			local hexRow = row(box, 28, 7)
			local preview = raw(hexRow, "Frame", { Size = UDim2.fromOffset(28, 28), BackgroundColor3 = K.white })
			round(preview, 8)
			stroke(preview, K.white, 1, 0.7)
			local hexBox = input(hexRow, "#RRGGBB", { Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -36, 1, 0) })

			function refresh()
				local c = getColor(current)
				sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
				cursor.Position = UDim2.fromScale(s, 1 - v)
				hueMark.Position = UDim2.fromScale(h, 0.5)
				preview.BackgroundColor3 = c
				hexBox.Text = "#" .. toHex(c):upper()
				local t = { c.R, c.G, c.B }
				for i = 1, 3 do
					local a, b = { t[1], t[2], t[3] }, { t[1], t[2], t[3] }
					a[i], b[i] = 0, 1
					rgb[i].grad.Color = ColorSequence.new(Color3.new(a[1], a[2], a[3]), Color3.new(b[1], b[2], b[3]))
					rgb[i].mark.Position = UDim2.fromScale(t[i], 0.5)
					rgb[i].val.Text = tostring(math.floor(t[i] * 255 + 0.5))
				end
				for k, chip in pairs(chips) do chip.st.Transparency = (k == current) and 0.1 or 1 end
			end
			local function select(k)
				current = k
				h, s, v = getColor(k):ToHSV()
				refresh()
			end
			for i, k in ipairs(KEYS) do
				local b = button(chipRow, k[2], { LayoutOrder = i })
				chips[k[1]] = { st = stroke(b, K.white, 1.5, 1) }
				chips[k[1]].st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				b.MouseButton1Click:Connect(function() select(k[1]) end)
			end
			local function fromPicker()
				setColor(current, Color3.fromHSV(h, s, v))
				refresh()
			end
			draggable(black, page, function(pos)
				s = clamp((pos.X - sv.AbsolutePosition.X) / math.max(1, sv.AbsoluteSize.X), 0, 1)
				v = 1 - clamp((pos.Y - sv.AbsolutePosition.Y) / math.max(1, sv.AbsoluteSize.Y), 0, 1)
				fromPicker()
			end)
			draggable(hue, page, function(pos)
				h = clamp((pos.X - hue.AbsolutePosition.X) / math.max(1, hue.AbsoluteSize.X), 0, 0.999)
				fromPicker()
			end)
			hexBox.FocusLost:Connect(function()
				local c = fromHex((hexBox.Text:gsub("#", "")))
				if c then
					h, s, v = c:ToHSV()
					setColor(current, c)
					save()
				end
				refresh()
			end)

			reset.MouseButton1Click:Connect(function()
				for _, k in ipairs(KEYS) do
					if k[1] ~= "line" then setColor(k[1], k[1] == "bg" and Color3.fromRGB(11, 11, 15) or DEFAULTS[k[1]]) end
				end
				for _, d in ipairs(win._defaults or {}) do d[1]:Set(d[2]) end
				win:SetStyle({ accent = (userOptions or {}).Accent or "Orchid" })
				P.line = nil
				local g = line:FindFirstChildOfClass("UIGradient")
				if not (g and g.Enabled) then line.Color = K.white end
				select("bg")
				save()
				win:Notify({ Title = "Couleurs", Text = "Apparence de base remise." })
			end)

			-- Mes thèmes (toutes les couleurs, avec un nom)
			st:AddSection("Mes couleurs enregistrées")
			local presets = panel(st)
			local top = row(presets, 28, 1)
			local nameBox = input(top, "Nom du thème", { Size = UDim2.new(1, -106, 1, 0) })
			local add = button(top, "Enregistrer", { Position = UDim2.new(1, -100, 0, 0), Size = UDim2.new(0, 100, 1, 0) })
			local holder = frame(presets, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2 })
			list(holder, 4)
			local function drawPresets()
				for _, ch in ipairs(holder:GetChildren()) do
					if ch:IsA("Frame") then ch:Destroy() end
				end
				for i, pr in ipairs(P.presets) do
					local r = row(holder, 28, i)
					local dot = raw(r, "Frame", { Position = UDim2.fromOffset(0, 4), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = fromHex(pr.bg) or K.bg })
					round(dot, 10)
					stroke(dot, K.white, 1, 0.6)
					local use = button(r, pr.name, { Position = UDim2.fromOffset(26, 0), Size = UDim2.new(1, -60, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
					local del = button(r, "X", { Position = UDim2.new(1, -28, 0, 0), Size = UDim2.fromOffset(28, 28) })
					use.MouseButton1Click:Connect(function()
						for _, k in ipairs(KEYS) do
							local c = pr[k[1]] and fromHex(pr[k[1]])
							if c then setColor(k[1], c) end
						end
						select(current)
						save()
					end)
					local function remove()
						table.remove(P.presets, i)
						save()
						drawPresets()
					end
					del.MouseButton1Click:Connect(remove)
					targets[r] = { text = pr.name, only = true, actions = {
						{ Text = "Renommer", Callback = function()
							ask("Renommer le thème", { { "Nom", pr.name } }, function(v)
								if v[1] ~= "" then pr.name = v[1] end
								save()
								drawPresets()
							end)
						end },
						{ Text = "Supprimer", Callback = remove },
					} }
				end
			end
			add.MouseButton1Click:Connect(function()
				local pr = { name = nameBox.Text ~= "" and nameBox.Text or ("Thème " .. (#P.presets + 1)) }
				for _, k in ipairs(KEYS) do pr[k[1]] = toHex(getColor(k[1])) end
				P.presets[#P.presets + 1] = pr
				nameBox.Text = ""
				save()
				drawPresets()
			end)
			drawPresets()

			for _, k in ipairs(KEYS) do
				local c = P[k[1]] and fromHex(P[k[1]])
				if c then setColor(k[1], c) end
			end
			select("bg")

			-- "Unload UI" tout en bas
			for _, ch in ipairs(page:GetChildren()) do
				for _, d in ipairs(ch:GetChildren()) do
					if d:IsA("TextLabel") and d.Text == "Unload UI" then ch.LayoutOrder = 100001 end
				end
			end
		end

		-----------------------------------------------------------------
		-- ACCUEIL : cartes à taille fixe + YouTube sans rouge
		-----------------------------------------------------------------
		if home then
			local holders = {}
			for _, ch in ipairs(home.Page:GetChildren()) do
				if ch:IsA("Frame") and ch:FindFirstChildOfClass("TextButton") then holders[#holders + 1] = ch end
			end
			table.sort(holders, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
			if #holders > 0 then
				local grid = frame(home.Page, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = holders[1].LayoutOrder })
				local layout = list(grid, 8, true)
				layout.Wraps = true
				for _, c in ipairs(holders) do c.Parent = grid end
				local function fit()
					local avail = home.Page.AbsoluteSize.X - 26
					local w = avail > 0 and math.min(LARGEUR_CARTE, avail) or LARGEUR_CARTE
					for _, c in ipairs(holders) do c.Size = UDim2.fromOffset(w, c.Size.Y.Offset) end
				end
				win:Connect(home.Page:GetPropertyChangedSignal("AbsoluteSize"), fit)
				fit()
			end
			local red, darkRed = Color3.fromRGB(255, 0, 0), Color3.fromRGB(200, 0, 0)
			for _, d in ipairs(home.Page:GetDescendants()) do
				if d:IsA("ImageLabel") and (d.BackgroundColor3 == red or d.BackgroundColor3 == darkRed) then
					d.BackgroundTransparency = 1
					for _, l in ipairs(d:GetChildren()) do
						if l:IsA("TextLabel") then l.TextTransparency = 1 end
					end
				end
			end
			refreshAccent()
		end

		-----------------------------------------------------------------
		-- MES SONS : lecteur, liste, favoris, ajout par ID
		-----------------------------------------------------------------
		if home then
			local page = home.Page
			local SoundService = game:GetService("SoundService")
			local Market = game:GetService("MarketplaceService")
			local sound = mk("Sound", { Name = "NoirUI_Son", Volume = P.volume or 0.5 }, SoundService)
			local eq = mk("EqualizerSoundEffect", { Enabled = false, LowGain = 10, MidGain = -2, HighGain = -4 }, sound)
			local reverb = mk("ReverbSoundEffect", { Enabled = false, DecayTime = 2.5 }, sound)
			local echo = mk("EchoSoundEffect", { Enabled = false, Delay = 0.25, Feedback = 0.3 }, sound)
			win:OnClose(function() sound:Destroy() end)

			local function soundId(x)
				x = tostring(x or "")
				if x:match("^%d+$") then return "rbxassetid://" .. x end
				return resolveImage(x) -- fichier local de l'exécuteur
			end
			local function findImage(name, id)
				for _, src in ipairs({ CATALOGUE, P.sounds }) do
					for _, e in ipairs(src) do
						if e.Image and e.Image ~= "" and (e.Son == id or e.Nom:lower() == name:lower()) then return e.Image end
					end
				end
				return ""
			end
			local function accentOn(obj)
				local a = SWI[win.Theme.accent]
				local g = mk("UIGradient", { Rotation = 30, Color = ColorSequence.new(hex(a[2]), hex(a[3])) })
				g:SetAttribute("nA", true)
				g.Parent = obj
				return g
			end
			-- vignette : image du son, sinon une note de musique
			local function cover(par, size, pos)
				local h = raw(par, "Frame", { Position = pos, Size = UDim2.fromOffset(size, size), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.6 })
				round(h, 8)
				local noteSize = math.floor(size * 0.55)
				local note = icon(h, "note", noteSize, "sub", UDim2.fromScale(0.5, 0.5))
				local img = raw(h, "ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, ZIndex = 3, Image = "" })
				round(img, 8)
				return function(v)
					img.Image = (v and v ~= "") and resolveImage(v) or ""
					note.Visible = img.Image == ""
				end
			end
			local function slider(par, props)
				local hit = frame(par, props)
				hit.BackgroundTransparency, hit.Active = 1, true
				local track = frame(hit, { Position = UDim2.new(0, 0, 0.5, -2), Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = K.track })
				round(track, 2)
				local fill = raw(track, "Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = K.white })
				round(fill, 2)
				accentOn(fill)
				local knob = raw(track, "Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = K.white })
				round(knob, 6)
				return hit, function(x)
					fill.Size = UDim2.fromScale(x, 1)
					knob.Position = UDim2.fromScale(x, 0.5)
				end
			end

			home:AddSection("Mes sons")
			local box = panel(home)

			-- morceau en cours
			local head = row(box, 44, 1)
			local setCover = cover(head, 44, UDim2.fromOffset(0, 0))
			local now = lbl(head, "Aucun son choisi", 13, K.text, FONTB, { Position = UDim2.fromOffset(54, 5), Size = UDim2.new(1, -54, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd })
			local sub = lbl(head, "Choisis un son dans la liste", 11, K.sub, FONT, { Position = UDim2.fromOffset(54, 24), Size = UDim2.new(1, -54, 0, 16), TextTruncate = Enum.TextTruncate.AtEnd })

			local seekRow = row(box, 30, 2)
			local seek, setSeek = slider(seekRow, { Size = UDim2.new(1, -12, 0, 16), Position = UDim2.fromOffset(6, 0) })
			local t1 = lbl(seekRow, "0:00", 10, K.sub, FONTM, { Position = UDim2.fromOffset(0, 17), Size = UDim2.fromOffset(50, 12) })
			local t2 = lbl(seekRow, "0:00", 10, K.sub, FONTM, { Position = UDim2.new(1, -50, 0, 17), Size = UDim2.fromOffset(50, 12), TextXAlignment = RIGHT })

			local controls = row(box, 44, 3)
			controls.ZIndex = 10
			local function ctrl(scale, x, size, kind, iconSize)
				local b = raw(controls, "TextButton", { Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(scale, x, 0.5, 0), Size = UDim2.fromOffset(size, size), BackgroundColor3 = K.white, BackgroundTransparency = 1 })
				round(b, size / 2)
				icon(b, kind, iconSize, "text", UDim2.fromScale(0.5, 0.5))
				b.MouseEnter:Connect(function() tween(b, 0.12, { BackgroundTransparency = 0.9 }) end)
				b.MouseLeave:Connect(function() tween(b, 0.12, { BackgroundTransparency = 1 }) end)
				return b
			end
			local listBtn = ctrl(0, 15, 30, "list", 16)
			local plusBtn = ctrl(0, 47, 30, "plus", 14)
			local back = ctrl(0.5, -42, 32, "back", 20)
			local fwd = ctrl(0.5, 42, 32, "forward", 20)
			local gear = ctrl(1, -47, 30, "gear", 18)
			local speaker = ctrl(1, -15, 30, "speaker", 18)
			local playBtn = raw(controls, "TextButton", { Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(44, 44), BackgroundColor3 = K.white })
			round(playBtn, 22)
			accentOn(playBtn)
			local playIcon = icon(playBtn, "play", 18, "dark", UDim2.new(0.5, 1, 0.5, 0))
			local pauseIcon = icon(playBtn, "pause", 18, "dark", UDim2.fromScale(0.5, 0.5))
			pauseIcon.Visible = false

			-- volume : barre verticale cachée, au-dessus du haut-parleur
			local volPop = frame(controls, { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(1, -15, 0, 4), Size = UDim2.fromOffset(30, 96),
				BackgroundColor3 = K.item2, Visible = false, Active = true, ZIndex = 20 })
			round(volPop, 15)
			stroke(volPop, K.white, 1, 0.85)
			local vol = frame(volPop, { Position = UDim2.fromOffset(0, 10), Size = UDim2.new(1, 0, 1, -20), BackgroundTransparency = 1, Active = true })
			local volTrack = frame(vol, { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.new(0, 4, 1, 0), BackgroundColor3 = K.track })
			round(volTrack, 2)
			local volFill = raw(volTrack, "Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), BackgroundColor3 = K.white })
			round(volFill, 2)
			accentOn(volFill).Rotation = 90
			local volKnob = raw(volTrack, "Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = K.white })
			round(volKnob, 6)
			local function setVol(x)
				volFill.Size = UDim2.fromScale(1, x)
				volKnob.Position = UDim2.fromScale(0.5, 1 - x)
			end
			setVol(clamp(P.volume or 0.5, 0, 1))
			speaker.MouseButton1Click:Connect(function() volPop.Visible = not volPop.Visible end)

			local opts = row(box, 92, 5)
			opts.Visible = false
			mk("UIGridLayout", { CellSize = UDim2.new(0.5, -3, 0, 26), CellPadding = UDim2.fromOffset(5, 6), SortOrder = Enum.SortOrder.LayoutOrder }, opts)
			P.fx = P.fx or {}
			local function toggleFx(order, text, key, apply)
				local b = button(opts, text, { LayoutOrder = order })
				local st2 = stroke(b, K.white, 1.5, 1)
				accentOn(st2)
				local function show()
					st2.Transparency = P.fx[key] and 0 or 1
					apply(P.fx[key] == true)
				end
				b.MouseButton1Click:Connect(function()
					P.fx[key] = not P.fx[key]
					show()
					save()
				end)
				show()
			end
			toggleFx(1, "Caisson (basses)", "bass", function(on) eq.Enabled = on end)
			toggleFx(2, "Effet salle", "reverb", function(on) reverb.Enabled = on end)
			toggleFx(3, "Écho", "echo", function(on) echo.Enabled = on end)
			toggleFx(4, "En boucle", "loop", function(on) sound.Looped = on end)
			local speeds, si = { 1, 1.25, 1.5, 2, 0.5, 0.75 }, 1
			local speed = button(opts, "Vitesse x1", { LayoutOrder = 5 })
			speed.MouseButton1Click:Connect(function()
				si = si % #speeds + 1
				sound.PlaybackSpeed = speeds[si]
				speed.Text = "Vitesse x" .. speeds[si]
			end)
			local chosen
			local draw
			local function load(e)
				chosen = e
				sound:Stop()
				sound.SoundId = soundId(e.Son)
				sound.TimePosition = 0
				now.Text = e.Nom
				sub.Text = "ID " .. e.Son
				setCover((e.Image and e.Image ~= "") and e.Image or findImage(e.Nom, e.Son))
				task.delay(6, function()
					if win.Alive and chosen == e and sound.TimeLength == 0 then
						sub.Text = "Roblox refuse de lire ce son ici"
					end
				end)
			end
			playBtn.MouseButton1Click:Connect(function()
				if not chosen then return end
				if sound.IsPlaying then sound:Pause()
				elseif sound.IsPaused then sound:Resume()
				else sound:Play() end
			end)
			local function jump(t)
				if sound.TimeLength > 0 then sound.TimePosition = clamp(t, 0, math.max(0, sound.TimeLength - 0.1)) end
			end
			back.MouseButton1Click:Connect(function() jump(sound.TimePosition - 10) end)
			fwd.MouseButton1Click:Connect(function() jump(sound.TimePosition + 10) end)
			draggable(seek, page, function(pos)
				jump((pos.X - seek.AbsolutePosition.X) / math.max(1, seek.AbsoluteSize.X) * sound.TimeLength)
			end)
			draggable(vol, page, function(pos)
				P.volume = clamp(1 - (pos.Y - vol.AbsolutePosition.Y) / math.max(1, vol.AbsoluteSize.Y), 0, 1)
				sound.Volume = P.volume
				setVol(P.volume)
			end)
			local function clock(t) return string.format("%d:%02d", math.floor(t / 60), math.floor(t % 60)) end
			win:Loop(0.2, function()
				local len = sound.TimeLength
				setSeek(len > 0 and clamp(sound.TimePosition / len, 0, 1) or 0)
				t1.Text, t2.Text = clock(sound.TimePosition), clock(len)
				playIcon.Visible = not sound.IsPlaying
				pauseIcon.Visible = sound.IsPlaying
			end)

			-- liste
			local rows = mk("ScrollingFrame", {
				Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
				CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, LayoutOrder = 6,
			}, box)
			list(rows, 4)
			local empty = lbl(box, "Aucun son enregistré : appuie sur +", 11, K.sub, FONT, { Size = UDim2.new(1, 0, 0, 24), LayoutOrder = 6, TextXAlignment = CENTER, Visible = false })
			local listOpen = false
			rows.Visible = false
			function draw()
				for _, ch in ipairs(rows:GetChildren()) do
					if ch:IsA("Frame") then ch:Destroy() end
				end
				local all = {}
				for _, e in ipairs(CATALOGUE) do all[#all + 1] = { e = e } end
				for i, e in ipairs(P.sounds) do all[#all + 1] = { e = e, mine = i } end
				for i, item in ipairs(all) do
					item.key = item.e.Nom .. "|" .. item.e.Son
					item.order = (P.favs[item.key] and 0 or 1000) + i
				end
				rows.Size = UDim2.new(1, 0, 0, math.min(#all, 4) * 48)
				rows.Visible = listOpen and #all > 0
				empty.Visible = listOpen and #all == 0
				for _, item in ipairs(all) do
					local e = item.e
					local r = frame(rows, { Size = UDim2.new(1, -6, 0, 44), BackgroundColor3 = K.item2, LayoutOrder = item.order })
					round(r, 10)
					if chosen == e then accentOn(stroke(r, K.white, 1.5, 0)) end
					if item.mine then
						targets[r] = { text = e.Nom, only = true, actions = {
							{ Text = "Modifier (nom, image, ID)", Callback = function()
								ask("Modifier le son", { { "Nom du son", e.Nom }, { "ID du son", e.Son }, { "ID de l'image", e.Image } }, function(v)
									local oldId, wasFav = e.Son, P.favs[item.key]
									P.favs[item.key] = nil
									if v[1] ~= "" then e.Nom = v[1] end
									local id = v[2]:gsub("^rbxassetid://", "")
									if id ~= "" then e.Son = id end
									e.Image = v[3]:gsub("^rbxassetid://", "")
									if wasFav then P.favs[e.Nom .. "|" .. e.Son] = true end
									if chosen == e then
										if e.Son ~= oldId then
											load(e)
										else
											now.Text = e.Nom
											setCover(e.Image ~= "" and e.Image or findImage(e.Nom, e.Son))
										end
									end
									save()
									draw()
								end)
							end },
							{ Text = "Supprimer", Callback = function()
								table.remove(P.sounds, item.mine)
								P.favs[item.key] = nil
								save()
								draw()
							end },
						} }
					end
					cover(r, 34, UDim2.fromOffset(5, 5))((e.Image and e.Image ~= "") and e.Image or findImage(e.Nom, e.Son))
					local pick = mk("TextButton", { Text = e.Nom, BackgroundTransparency = 1, Position = UDim2.fromOffset(48, 0), Size = UDim2.new(1, -112, 1, 0),
						TextColor3 = K.text, Font = FONTM, TextSize = 12, TextXAlignment = LEFT, TextTruncate = Enum.TextTruncate.AtEnd }, r)
					pick.MouseButton1Click:Connect(function()
						load(e)
						draw()
					end)
					local star = mk("TextButton", { Text = "", BackgroundTransparency = 1, Position = UDim2.new(1, -60, 0, 0), Size = UDim2.fromOffset(30, 44) }, r)
					local fav = P.favs[item.key]
					icon(star, fav and "star" or "starline", 18, fav and "fav" or "sub", UDim2.fromScale(0.5, 0.5))
					star.MouseButton1Click:Connect(function()
						P.favs[item.key] = (not P.favs[item.key]) or nil
						save()
						draw()
					end)
					if item.mine then
						local del = mk("TextButton", { Text = "", BackgroundTransparency = 1, Position = UDim2.new(1, -30, 0, 0), Size = UDim2.fromOffset(28, 44) }, r)
						icon(del, "cross", 12, "sub", UDim2.fromScale(0.5, 0.5))
						del.MouseButton1Click:Connect(function()
							table.remove(P.sounds, item.mine)
							save()
							draw()
						end)
					end
				end
			end

			-- ajout d'un son
			local form = frame(box, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 7, Visible = false })
			list(form, 8)
			local function field(order, title, placeholder)
				local r = row(form, 44, order)
				lbl(r, title, 11, K.sub, FONTM, { Size = UDim2.new(1, 0, 0, 14) })
				return input(r, placeholder, { Position = UDim2.fromOffset(0, 16), Size = UDim2.new(1, 0, 0, 28) })
			end
			local idIn = field(8, "ID du son", "Exemple : 1234567890")
			local nameIn = field(9, "Nom du son", "Rempli automatiquement")
			local imgIn = field(10, "ID de l'image pour ce son (facultatif)", "Laisse vide si tu n'en as pas")
			local addBtn = button(form, "Enregistrer le son", { Size = UDim2.new(1, 0, 0, 32), LayoutOrder = 11 })

			local function openPanel(which)
				local wasOpen = (which == "list" and listOpen) or (which == "add" and form.Visible) or (which == "opts" and opts.Visible)
				if wasOpen then which = nil end
				listOpen = which == "list"
				form.Visible = which == "add"
				opts.Visible = which == "opts"
				volPop.Visible = false
				draw()
			end
			listBtn.MouseButton1Click:Connect(function() openPanel("list") end)
			plusBtn.MouseButton1Click:Connect(function() openPanel("add") end)
			gear.MouseButton1Click:Connect(function() openPanel("opts") end)

			local function cleanId(t) return (t:gsub("^%s+", ""):gsub("%s+$", ""):gsub("^rbxassetid://", "")) end
			local autoFor
			local function autofill()
				local id = cleanId(idIn.Text)
				if not id:match("^%d+$") then return end
				local ok, info = pcall(function() return Market:GetProductInfo(tonumber(id)) end)
				if ok and info and info.Name and (nameIn.Text == "" or nameIn.Text == autoFor) then
					nameIn.Text, autoFor = info.Name, info.Name
				end
				if imgIn.Text == "" then imgIn.Text = findImage(nameIn.Text, id) end
			end
			idIn.FocusLost:Connect(function() safe(autofill) end)
			local adding = false
			addBtn.MouseButton1Click:Connect(function()
				if adding then return end
				local id = cleanId(idIn.Text)
				if id == "" then
					win:Notify({ Title = "Mes sons", Text = "Mets l'ID du son." })
					return
				end
				adding = true
				safe(function()
					if nameIn.Text == "" then autofill() end
					local n = nameIn.Text ~= "" and nameIn.Text or ("Son " .. id)
					local img = cleanId(imgIn.Text)
					if img == "" then img = findImage(n, id) end
					local e = { Nom = n, Son = id, Image = img }
					P.sounds[#P.sounds + 1] = e
					idIn.Text, nameIn.Text, imgIn.Text = "", "", ""
					save()
					load(e)
					openPanel(nil)
					adding = false
				end)
			end)
			draw()
		end

		-----------------------------------------------------------------
		-- CLIC DROIT (appui long sur mobile)
		-----------------------------------------------------------------
		local extra = {} -- actions ajoutées avec win:AddContextAction
		function win:AddContextAction(a) extra[#extra + 1] = a end

		local METHODS = { "AddButton", "AddToggle", "AddCheckbox", "AddSlider", "AddDropdown", "AddTextbox", "AddKeybind", "AddImageButton", "AddBox" }
		local function wrap(container)
			for _, m in ipairs(METHODS) do
				local base = container[m]
				if base then
					container[m] = function(s2, o2)
						local obj = base(s2, o2)
						for _, ch in ipairs(s2._c:GetChildren()) do
							if ch:IsA("GuiObject") and ch.LayoutOrder == s2._n then
								targets[ch] = { text = o2.Text or o2.Title or m, actions = o2.RightClick }
							end
						end
						if m == "AddBox" then wrap(obj) end
						return obj
					end
				end
			end
		end
		for _, t in ipairs(win.Tabs) do
			if t ~= st then wrap(t) end
		end
		local previousTab = win.AddTab
		function win:AddTab(...)
			local t = previousTab(self, ...)
			wrap(t)
			return t
		end

		local menu
		local function close()
			if menu then menu:Destroy() menu = nil end
		end
		local function inside(o, p)
			local a, z = o.AbsolutePosition, o.AbsoluteSize
			return p.X >= a.X and p.Y >= a.Y and p.X <= a.X + z.X and p.Y <= a.Y + z.Y
		end
		local function shown(o)
			while o and o ~= gui do
				if o:IsA("GuiObject") and not o.Visible then return false end
				o = o.Parent
			end
			return o == gui
		end

		local fps, frames, elapsed = 0, 0, 0
		win:Connect(RunService.Heartbeat, function(dt)
			frames, elapsed = frames + 1, elapsed + dt
			if elapsed >= 0.5 then fps, frames, elapsed = math.floor(frames / elapsed + 0.5), 0, 0 end
		end)

		local function open(p)
			close()
			if not (main.Visible and inside(main, p)) then return end
			local target, best = nil, math.huge
			for o, info in pairs(targets) do
				local visible = o.Parent and shown(o) and inside(o, p)
				local up = visible and o.Parent
				while up and up ~= gui do
					if up:IsA("ScrollingFrame") and not inside(up, p) then visible = false end
					up = up.Parent
				end
				if visible then
					local area = o.AbsoluteSize.X * o.AbsoluteSize.Y
					if area < best then target, best = info, area end
				end
			end
			menu = frame(gui, { Size = UDim2.fromOffset(190, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = K.panel, ZIndex = 200, Active = true })
			round(menu, 10)
			stroke(menu, K.white, 1, 0.8)
			mk("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, menu)
			list(menu, 3)
			local n = 0
			local function title(text)
				n = n + 1
				lbl(menu, text, 11, K.sub, FONTB, { Size = UDim2.new(1, 0, 0, 16), LayoutOrder = n, TextTruncate = Enum.TextTruncate.AtEnd })
			end
			local function action(a)
				n = n + 1
				local b = button(menu, a.Text or "Action", { Size = UDim2.new(1, 0, 0, 26), LayoutOrder = n })
				b.MouseButton1Click:Connect(function()
					close()
					safe(a.Callback)
				end)
			end
			if target then
				title(target.text)
				for _, a in ipairs(target.actions or {}) do action(a) end
			end
			if not (target and target.only) then
				for _, a in ipairs(extra) do
					if not a.Target or (target and a.Target == target.text) then action(a) end
				end
				title("Statistiques")
				title(fps .. " FPS  |  " .. getPing() .. " ms")
				title(#Players:GetPlayers() .. " joueur(s) sur le serveur")
				action({ Text = "Réduire en bulle", Callback = function() win:SetVisible(false) end })
			end
			local off, screen = gui.AbsolutePosition, gui.AbsoluteSize
			local x, y = p.X - off.X, p.Y - off.Y
			menu.Position = UDim2.fromOffset(math.min(x, screen.X - 196), math.min(y, screen.Y - menu.AbsoluteSize.Y - 6))
		end

		local rightStart
		win:Connect(UIS.InputBegan, function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton2 then
				rightStart = Vector2.new(i.Position.X, i.Position.Y)
			elseif isPointer(i) and menu and not inside(menu, i.Position) then
				close()
			end
		end)
		win:Connect(UIS.InputEnded, function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton2 and rightStart then
				local p = Vector2.new(i.Position.X, i.Position.Y)
				if (p - rightStart).Magnitude < 8 then open(p) end
				rightStart = nil
			end
		end)
		win:Connect(UIS.TouchLongPress, function(positions, state)
			if state == Enum.UserInputState.Begin and positions[1] and not drag then open(positions[1]) end
		end)

		-----------------------------------------------------------------
		-- CURSEURS : case repliable, uniquement des icônes à cocher
		-----------------------------------------------------------------
		if st then
			local function poly(pts)
				return function(x, y)
					local inside, j = false, #pts
					for i = 1, #pts do
						local p, q = pts[i], pts[j]
						if (p[2] > y) ~= (q[2] > y) and x < (q[1] - p[1]) * (y - p[2]) / (q[2] - p[2]) + p[1] then inside = not inside end
						j = i
					end
					return inside
				end
			end
			-- forme faite de traits épais : { x1, y1, x2, y2, rayon }
			local function strokes(segs)
				return function(x, y)
					for _, g in ipairs(segs) do
						local dx, dy = g[3] - g[1], g[4] - g[2]
						local t = clamp(((x - g[1]) * dx + (y - g[2]) * dy) / math.max(0.0001, dx * dx + dy * dy), 0, 1)
						local ex, ey = x - g[1] - dx * t, y - g[2] - dy * t
						if ex * ex + ey * ey <= g[5] * g[5] then return true end
					end
					return false
				end
			end
			local function radius(x, y) return math.sqrt((x - 0.5) ^ 2 + (y - 0.5) ^ 2) end

			local arrow = poly({ { 0.14, 0.06 }, { 0.14, 0.82 }, { 0.33, 0.64 }, { 0.47, 0.93 }, { 0.63, 0.86 }, { 0.49, 0.58 }, { 0.76, 0.57 } })
			local openHand = strokes({
				{ 0.43, 0.63, 0.6, 0.66, 0.18 }, { 0.36, 0.6, 0.31, 0.22, 0.065 }, { 0.47, 0.55, 0.47, 0.13, 0.065 },
				{ 0.59, 0.56, 0.63, 0.18, 0.065 }, { 0.69, 0.63, 0.8, 0.34, 0.06 }, { 0.36, 0.73, 0.15, 0.55, 0.07 }, { 0.51, 0.76, 0.51, 0.88, 0.13 },
			})
			local closedHand = strokes({
				{ 0.43, 0.62, 0.6, 0.64, 0.19 }, { 0.34, 0.52, 0.34, 0.4, 0.07 }, { 0.47, 0.48, 0.47, 0.36, 0.07 },
				{ 0.6, 0.49, 0.6, 0.38, 0.07 }, { 0.71, 0.57, 0.72, 0.46, 0.065 }, { 0.27, 0.64, 0.34, 0.75, 0.08 }, { 0.51, 0.74, 0.51, 0.87, 0.13 },
			})
			local white = Color3.new(1, 1, 1)
			local function accentColor() return hex(SWI[win.Theme.accent][3]) end

			-- hx, hy = point qui clique dans l'icône (0 à 1)
			local CURSORS = {
				{ id = "arrow", shape = arrow, hx = 0.14, hy = 0.06 },
				{ id = "neon", shape = arrow, hx = 0.14, hy = 0.06, color = accentColor },
				{ id = "retro", image = "rbxasset://textures/ArrowFarCursor.png", shape = arrow, hx = 0.14, hy = 0.06 },
				{ id = "gun", image = "rbxasset://textures/GunCursor.png", hx = 0.5, hy = 0.5, shape = function(x, y)
					return (math.abs(x - 0.5) < 0.05 or math.abs(y - 0.5) < 0.05) and radius(x, y) > 0.12 and radius(x, y) < 0.42
				end },
				{ id = "pixel", hx = 0.2, hy = 0.1, shape = function(x, y) return arrow((math.floor(x * 9) + 0.5) / 9, (math.floor(y * 9) + 0.5) / 9) end },
				{ id = "hand", shape = openHand, pressed = closedHand, hx = 0.47, hy = 0.2 },
				{ id = "cross", hx = 0.5, hy = 0.5, shape = function(x, y)
					local dx, dy = math.abs(x - 0.5), math.abs(y - 0.5)
					return (dx < 0.05 and dy > 0.14 and dy < 0.44) or (dy < 0.05 and dx > 0.14 and dx < 0.44) or radius(x, y) < 0.06
				end },
				{ id = "dot", hx = 0.5, hy = 0.5, shape = function(x, y) return radius(x, y) < 0.19 end },
				{ id = "ring", hx = 0.5, hy = 0.5, shape = function(x, y) local r = radius(x, y) return (r > 0.29 and r < 0.39) or r < 0.07 end },
				{ id = "scope", hx = 0.5, hy = 0.5, color = function() return Color3.fromRGB(90, 255, 140) end, shape = function(x, y)
					local r = radius(x, y)
					return (r > 0.3 and r < 0.37) or ((math.abs(x - 0.5) < 0.035 or math.abs(y - 0.5) < 0.035) and r < 0.46 and r > 0.09)
				end },
				{ id = "star", hx = 0.5, hy = 0.5, color = function() return Color3.fromRGB(255, 205, 50) end, shape = function(x, y) return inStar(x, y, 0.9) end },
				{ id = "heart", hx = 0.5, hy = 0.3, color = function() return Color3.fromRGB(255, 110, 170) end, shape = function(x, y)
					local a, b = (x - 0.5) * 2.7, (0.53 - y) * 2.7
					return (a * a + b * b - 1) ^ 3 - a * a * b * b * b <= 0
				end },
				{ id = "sword", hx = 0.1, hy = 0.1, color = function() return Color3.fromRGB(170, 215, 255) end,
					shape = strokes({ { 0.14, 0.14, 0.64, 0.64, 0.07 }, { 0.52, 0.76, 0.76, 0.52, 0.055 }, { 0.68, 0.68, 0.85, 0.85, 0.055 } }) },
				{ id = "triangle", hx = 0.14, hy = 0.1, color = accentColor, shape = poly({ { 0.14, 0.1 }, { 0.86, 0.45 }, { 0.45, 0.86 } }) },
				{ id = "diamond", hx = 0.5, hy = 0.5, color = function() return Color3.fromRGB(120, 230, 240) end,
					shape = function(x, y) return math.abs(x - 0.5) + math.abs(y - 0.5) < 0.38 end },
			}

			local function paint(holder, size, shape, color)
				for py = 0, size - 1 do
					local start, level = 0, 0
					for px = 0, size do
						local cov = 0
						if px < size then
							for sx = 0, 2 do
								for sy = 0, 2 do
									if shape((px + (sx + 0.5) / 3) / size, (py + (sy + 0.5) / 3) / size) then cov = cov + 1 end
								end
							end
						end
						if cov ~= level then
							if level > 0 then
								raw(holder, "Frame", { Position = UDim2.fromOffset(start, py), Size = UDim2.fromOffset(px - start, 1),
									BackgroundColor3 = color, BackgroundTransparency = 1 - level / 9, ZIndex = holder.ZIndex })
							end
							start, level = px, cov
						end
					end
				end
			end
			-- contour noir puis remplissage
			local function art(par, size, shape, color, z)
				local d = 1.3 / size
				local function fat(x, y)
					return shape(x, y) or shape(x - d, y) or shape(x + d, y) or shape(x, y - d) or shape(x, y + d)
				end
				local h = raw(par, "Frame", { Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1, ZIndex = z })
				local back = raw(h, "Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = z })
				paint(back, size, fat, Color3.fromRGB(12, 12, 16))
				local front = raw(h, "Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = z + 1 })
				paint(front, size, shape, color)
				return h
			end

			-- affichage du curseur choisi
			local layer = mk("ScreenGui", { Name = "NoirUI_Cursor", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 100000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, getParent())
			local follow = raw(layer, "Frame", { Size = UDim2.fromOffset(1, 1), BackgroundTransparency = 1, Visible = false })
			local iconBefore = UIS.MouseIconEnabled
			local normal, down, active
			local function apply(id)
				follow:ClearAllChildren()
				normal, down, active = nil, nil, nil
				for _, c in ipairs(CURSORS) do
					if c.id == id then active = c end
				end
				if not active or not UIS.MouseEnabled then
					follow.Visible = false
					UIS.MouseIconEnabled = iconBefore
					return
				end
				local c = active
				local color = c.color and c.color() or white
				local function drawn(shape)
					local h = art(follow, 30, shape, color, 2)
					h.Position = UDim2.fromOffset(-c.hx * 30, -c.hy * 30)
					return h
				end
				if c.image then
					local img = raw(follow, "ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(64, 64), BackgroundTransparency = 1, Image = c.image })
					normal = img
					task.delay(2, function()
						if active == c and not img.IsLoaded then
							img.Visible = false
							normal = drawn(c.shape)
						end
					end)
				else
					normal = drawn(c.shape)
					if c.pressed then
						down = drawn(c.pressed)
						down.Visible = false
					end
				end
				follow.Visible = true
			end
			win:Connect(RunService.RenderStepped, function()
				if not active then return end
				UIS.MouseIconEnabled = false
				local m = UIS:GetMouseLocation()
				follow.Position = UDim2.fromOffset(m.X, m.Y)
				if down then
					local pressed = UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
					down.Visible, normal.Visible = pressed, not pressed
				end
			end)
			win:OnClose(function()
				active = nil
				UIS.MouseIconEnabled = iconBefore
				layer:Destroy()
			end)

			-- la case repliable dans Settings
			local box = st:AddBox({ Title = "Curseurs", Desc = "Coche le curseur que tu veux", Switch = false, Folded = true })
			for _, ch in ipairs(st.Page:GetChildren()) do
				if ch:IsA("GuiObject") and ch.LayoutOrder == st._n then ch.LayoutOrder = 100000 end
			end
			local grid = frame(box._c, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1 })
			mk("UIGridLayout", { CellSize = UDim2.fromOffset(46, 46), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder }, grid)
			local marks = {}
			local function show()
				for id, m in pairs(marks) do
					local on = P.cursor == id
					m.check.Visible = on
					m.edge.Transparency = on and 0 or 1
				end
			end
			local function choose(id)
				P.cursor = id
				apply(id)
				show()
				save()
			end
			local reset = button(box._c, "Remettre le curseur normal", { Size = UDim2.new(1, 0, 0, 30), LayoutOrder = 2 })
			reset.MouseButton1Click:Connect(function() choose(nil) end)

			local tiles = {}
			for i, c in ipairs(CURSORS) do
				local b = button(grid, "", { LayoutOrder = i })
				local edge = stroke(b, K.white, 2, 1)
				local badge = raw(b, "Frame", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -2, 1, -2), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = white, ZIndex = 8, Visible = false })
				round(badge, 4)
				drawIcon(badge, "check", 9, K.dark, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 9 })
				marks[c.id] = { check = badge, edge = edge }
				tiles[i] = b
				b.MouseButton1Click:Connect(function() choose(P.cursor ~= c.id and c.id or nil) end)
			end
			show()
			-- les aperçus se dessinent un par un pour ne pas bloquer le jeu
			safe(function()
				for i, c in ipairs(CURSORS) do
					local h
					if c.image then
						h = raw(tiles[i], "ImageLabel", { Size = UDim2.fromOffset(44, 44), BackgroundTransparency = 1, Image = c.image, ZIndex = 2 })
					else
						h = art(tiles[i], 28, c.shape, c.color and c.color() or white, 2)
					end
					h.AnchorPoint, h.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
					task.wait()
				end
			end)
			apply(P.cursor)
		end

		repaint()
		return win
	end
end

return Library
