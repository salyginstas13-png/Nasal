local _0xA={};local _0xB=loadstring;local _0xC=string.char;local _0xD=table.concat;local _0xE=bit32 and bit32.bxor or function(_1,_2)local _3,_4=0,1;while _1>0 or _2>0 do local _5,_6=_1%2,_2%2;if _5~=_6 then _3=_3+_4 end;_1=math.floor(_1/2);_2=math.floor(_2/2);_4=_4*2 end;return _3 end;local function _0xF(_t,_k)local _o={};for _i=1,#_t do _o[_i]=_0xC(_0xE(_t[_i],_k))end;return _0xD(_o)end

local _0xSRC=[[
repeat task.wait() until game:IsLoaded()

local _G1=game:GetService("Players")
local _G2=game:GetService("RunService")
local _G3=game:GetService("Lighting")
local _G4=game:GetService("MarketplaceService")
local _G5=game:GetService("HttpService")
local _G6=game:GetService("UserInputService")
local _G7=game:GetService("ReplicatedStorage")
local _G8=game:GetService("SoundService")
local _G9=game:GetService("Stats")
local _G10=game:GetService("CoreGui")

repeat task.wait() until _G1.LocalPlayer
local _LP=_G1.LocalPlayer

local function _rng()
	local ok,id=pcall(function() return _G5:GenerateGUID(false) end)
	return ok and id or tostring(math.random(100000,999999))
end

local function _http(url,lim)
	local tLim=lim or 3.5
	local done,res=false,nil
	task.spawn(function()
		local ok,r=pcall(function() return game:HttpGet(url) end)
		if ok and type(r)=="string" and #r>50 then res=r done=true return end
		local req=(type(request)=="function" and request) or (type(http_request)=="function" and http_request) or (syn and syn.request)
		if req then
			local ok2,r2=pcall(req,{Url=url,Method="GET"})
			if ok2 and type(r2)=="table" and type(r2.Body)=="string" and #r2.Body>50 then res=r2.Body end
		end
		done=true
	end)
	local t0=os.clock()
	while not done and (os.clock()-t0)<tLim do task.wait(0.05) end
	return res
end

local _WUI=nil
for _,u in ipairs({
	"https://github.com/Footagesus/WindUI/releases/latest/download/main.lua",
	"https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
	"https://cdn.jsdelivr.net/gh/Footagesus/WindUI@main/dist/main.lua"
}) do
	local b=_http(u,3.5)
	if b and #b>5000 and not b:find("404: Not Found") then
		local fn=loadstring(b)
		if fn then
			local okR,lib=pcall(fn)
			if okR and type(lib)=="table" then _WUI=lib break end
		end
	end
end
if not _WUI then return end

local _WHT=Color3.fromRGB(255,255,255)
local _ICT=_G3.ClockTime

local _ST={
	SilentAim=false,SilentMode="Head",HitChance=100,SilentAimPrediction=false,PredictionAmount=14,
	ShowCircle=false,CircleColor=_WHT,CircleFill=14,CircleRadius=100,NoRecoil=false,
	EspBox=false,EspBoxColor=Color3.fromRGB(255,55,55),ShowNicknameEsp=true,ShowHpEsp=true,ShowGunEsp=true,TextEspColor=_WHT,
	SpectatorList=false,
	Lines=false,LinesColor=_WHT,LinesDistance=100,
	ShowRealCrosshair=false,CrosshairColor=Color3.fromRGB(255,45,45),CrosshairSize=13,CrosshairSpeed=8,CrosshairThickness=3,
	TimeOfDay=math.clamp(math.floor(_ICT+0.5),0,24),
	FpsBoost=false,PingOpt=false,Spinbot=false,SpinSpeed=50,
	CustomCrosshair=false,SpinCustomCrosshair=false,CustomChColor=_WHT,CustomChSize=13,CustomChSpeed=8,CustomChThick=3,
	FlySpeed=50,FlyEnabled=false,InfiniteJump=false,NoclipEnabled=false,
	SoundsType="Hitsound",Hitsounds=false,HitsoundType="Neverlose",SoundVolume=3,
	ThemeColor=_WHT,Language="Русский"
}

local _UI={}
local _UNL,_LCG,_TCU,_IYI=false,false,false,false
local _SST=tick()
local _CNS,_THR={},{}
local function _tc(c) if c then table.insert(_CNS,c) end return c end
local function _tt(fn) local t=task.spawn(fn) table.insert(_THR,t) return t end

local _LNG={
	["Русский"]={
		Main="Main",Combat="Combat",Visuals="Visuals",Misc="Misc",Player="Player",Settings="Settings",
		PlayerInfo="Player Info",PlaceInfo="Place Info",MatchInfo="Match Info",FpsPingInfo="Fps & Ping Info",ScriptInfo="Script Info",
		Nick="Ник",Age="Возраст аккаунта",Days="дн.",Injector="Инжектор",
		PlaceName="Плейс",PlaceOnline="Онлайн плейса",ServerOnline="Онлайн сервера",
		MatchStatus="Статус",InMatch="В матче",InLobby="В лобби",Score="Счёт",Leader="Лидирует",Draw="Ничья",Kills="Убийств",Deaths="Смертей",
		FpsLabel="FPS",PingLabel="Пинг",Ms="мс",
		Release="Релиз: 1 декабря",Stealer="Нет стиллера",Status="Статус: RAC Safe",
		SilentAim="Silent Aim",SilentMode="Silent Aim Mode",HitChance="Hit Chance",
		SilentAimPrediction="Silent Aim Prediction",PredictionAmount="Сила упреждения",
		ShowCircle="Show Silent Aim Circle",CircleColor="Silent Aim Circle Color",CircleFill="Сила заливки круга",CircleSize="Размер круга",NoRecoil="No Recoil",
		EspBox="Esp Box",EspBoxColor="Esp Box Color",ShowNicknameEsp="Show Nickname Esp",ShowHpEsp="Show Hp Esp",ShowGunEsp="Show Gun Esp",TextEspColor="Text Esp Color",
		SpectatorList="Spectator List",
		Lines="Lines",LinesColor="Lines Color",LinesDistance="Дистанция линий",
		ShowRealCrosshair="Show My Real Crosshair",CrosshairColor="Color Real Crosshair",
		CrosshairSize="Размер прицела",CrosshairSpeed="Скорость вращения",CrosshairThickness="Жирность прицела",
		TimeOfDay="Время суток",FpsBoost="Fps Boost",PingOpt="Ping Optimization",
		Spinbot="Spinbot",SpinSpeed="Spinbot Speed",InfiniteYield="Infinite Yield",
		CustomCrosshair="Custom Crosshair",SpinCustomCrosshair="Spin Custom Crosshair",CustomChColor="Цвет кастомного прицела",CustomChSize="Размер кастомного прицела",CustomChSpeed="Скорость вращения прицела",CustomChThick="Жирность кастомного прицела",
		FlySpeed="Fly Speed",Fly="Fly",InfiniteJump="Infinite Jump",Noclip="Noclip",
		SoundsType="Sounds Type",HitsoundType="Выбор звука",SoundVolume="Громкость звуков",
		LangTitle="Язык / Language",ConfigName="Название конфига",
		SelectConfig="Выбор конфига",SaveCfg="Сохранить конфиг",LoadCfg="Загрузить конфиг",
		DeleteCfg="Удалить конфиг",ThemeColor="Theme Color",Unload="Unload Script",
		IYOnce="Infinite Yield уже заинжекчен",IYDone="Infinite Yield успешно заинжекчен"
	},
	["English"]={
		Main="Main",Combat="Combat",Visuals="Visuals",Misc="Misc",Player="Player",Settings="Settings",
		PlayerInfo="Player Info",PlaceInfo="Place Info",MatchInfo="Match Info",FpsPingInfo="Fps & Ping Info",ScriptInfo="Script Info",
		Nick="Nickname",Age="Account Age",Days="days",Injector="Executor",
		PlaceName="Place",PlaceOnline="Place Online",ServerOnline="Server Online",
		MatchStatus="Status",InMatch="In Match",InLobby="In Lobby",Score="Score",Leader="Winning",Draw="Draw",Kills="Kills",Deaths="Deaths",
		FpsLabel="FPS",PingLabel="Ping",Ms="ms",
		Release="Release: December 1",Stealer="No Stealer",Status="Status: RAC Safe",
		SilentAim="Silent Aim",SilentMode="Silent Aim Mode",HitChance="Hit Chance",
		SilentAimPrediction="Silent Aim Prediction",PredictionAmount="Prediction Amount",
		ShowCircle="Show Silent Aim Circle",CircleColor="Silent Aim Circle Color",CircleFill="Circle Fill Opacity",CircleSize="Circle Size",NoRecoil="No Recoil",
		EspBox="Esp Box",EspBoxColor="Esp Box Color",ShowNicknameEsp="Show Nickname Esp",ShowHpEsp="Show Hp Esp",ShowGunEsp="Show Gun Esp",TextEspColor="Text Esp Color",
		SpectatorList="Spectator List",
		Lines="Lines",LinesColor="Lines Color",LinesDistance="Lines Distance",
		ShowRealCrosshair="Show My Real Crosshair",CrosshairColor="Color Real Crosshair",
		CrosshairSize="Crosshair Size",CrosshairSpeed="Rotation Speed",CrosshairThickness="Crosshair Thickness",
		TimeOfDay="Time of Day",FpsBoost="Fps Boost",PingOpt="Ping Optimization",
		Spinbot="Spinbot",SpinSpeed="Spinbot Speed",InfiniteYield="Infinite Yield",
		CustomCrosshair="Custom Crosshair",SpinCustomCrosshair="Spin Custom Crosshair",CustomChColor="Custom Crosshair Color",CustomChSize="Custom Crosshair Size",CustomChSpeed="Custom Crosshair Speed",CustomChThick="Custom Crosshair Thickness",
		FlySpeed="Fly Speed",Fly="Fly",InfiniteJump="Infinite Jump",Noclip="Noclip",
		SoundsType="Sounds Type",HitsoundType="Sound Type",SoundVolume="Sound Volume",
		LangTitle="Language",ConfigName="Config Name",
		SelectConfig="Select Config",SaveCfg="Save Config",LoadCfg="Load Config",
		DeleteCfg="Delete Config",ThemeColor="Theme Color",Unload="Unload Script",
		IYOnce="Infinite Yield is already injected",IYDone="Infinite Yield injected"
	},
	["العربية"]={
		Main="Main",Combat="Combat",Visuals="Visuals",Misc="Misc",Player="Player",Settings="Settings",
		PlayerInfo="Player Info",PlaceInfo="Place Info",MatchInfo="Match Info",FpsPingInfo="Fps & Ping Info",ScriptInfo="Script Info",
		Nick="الاسم",Age="عمر الحساب",Days="يوم",Injector="الحاقن",
		PlaceName="الماب",PlaceOnline="المتصلون بالماب",ServerOnline="متصلو السيرفر",
		MatchStatus="الحالة",InMatch="في المباراة",InLobby="في اللوبي",Score="النتيجة",Leader="الفائز",Draw="تعادل",Kills="القتلى",Deaths="الوفيات",
		FpsLabel="FPS",PingLabel="البنق",Ms="ms",
		Release="الإصدار: 1 ديسمبر",Stealer="بدون ستيلر",Status="الحالة: RAC Safe",
		SilentAim="Silent Aim",SilentMode="Silent Aim Mode",HitChance="Hit Chance",
		SilentAimPrediction="Silent Aim Prediction",PredictionAmount="قوة التوقع",
		ShowCircle="Show Silent Aim Circle",CircleColor="Silent Aim Circle Color",CircleFill="قوة لون الدائرة",CircleSize="حجم الدائرة",NoRecoil="No Recoil",
		EspBox="Esp Box",EspBoxColor="Esp Box Color",ShowNicknameEsp="Show Nickname Esp",ShowHpEsp="Show Hp Esp",ShowGunEsp="Show Gun Esp",TextEspColor="Text Esp Color",
		SpectatorList="Spectator List",
		Lines="Lines",LinesColor="Lines Color",LinesDistance="مسافة الخطوط",
		ShowRealCrosshair="Show My Real Crosshair",CrosshairColor="Color Real Crosshair",
		CrosshairSize="حجم المؤشر",CrosshairSpeed="سرعة الدوران",CrosshairThickness="سمك المؤشر",
		TimeOfDay="وقت اليوم",FpsBoost="Fps Boost",PingOpt="Ping Optimization",
		Spinbot="Spinbot",SpinSpeed="Spinbot Speed",InfiniteYield="Infinite Yield",
		CustomCrosshair="Custom Crosshair",SpinCustomCrosshair="Spin Custom Crosshair",CustomChColor="لون المؤشر المخصص",CustomChSize="حجم المؤشر المخصص",CustomChSpeed="سرعة دوران المؤشر",CustomChThick="سمك المؤشر المخصص",
		FlySpeed="Fly Speed",Fly="Fly",InfiniteJump="Infinite Jump",Noclip="Noclip",
		SoundsType="Sounds Type",HitsoundType="نوع الصوت",SoundVolume="مستوى الصوت",
		LangTitle="اللغة / Language",ConfigName="اسم الكونفق",
		SelectConfig="اختر الكونفق",SaveCfg="حفظ الكونفق",LoadCfg="تحميل الكونفق",
		DeleteCfg="حذف الكونفق",ThemeColor="Theme Color",Unload="Unload Script",
		IYOnce="تم حقن Infinite Yield مسبقاً",IYDone="تم حقن Infinite Yield"
	},
	["中文"]={
		Main="Main",Combat="Combat",Visuals="Visuals",Misc="Misc",Player="Player",Settings="Settings",
		PlayerInfo="Player Info",PlaceInfo="Place Info",MatchInfo="Match Info",FpsPingInfo="Fps & Ping Info",ScriptInfo="Script Info",
		Nick="昵称",Age="账号天数",Days="天",Injector="注入器",
		PlaceName="游戏名称",PlaceOnline="游戏在线",ServerOnline="服务器在线",
		MatchStatus="状态",InMatch="比赛中",InLobby="大厅中",Score="比分",Leader="领先",Draw="平局",Kills="击杀",Deaths="死亡",
		FpsLabel="FPS",PingLabel="延迟",Ms="ms",
		Release="发布日期: 12月1日",Stealer="无盗号木马",Status="状态: RAC Safe",
		SilentAim="Silent Aim",SilentMode="Silent Aim Mode",HitChance="Hit Chance",
		SilentAimPrediction="Silent Aim Prediction",PredictionAmount="预判强度",
		ShowCircle="Show Silent Aim Circle",CircleColor="Silent Aim Circle Color",CircleFill="圆圈填充强度",CircleSize="圆圈大小",NoRecoil="No Recoil",
		EspBox="Esp Box",EspBoxColor="Esp Box Color",ShowNicknameEsp="Show Nickname Esp",ShowHpEsp="Show Hp Esp",ShowGunEsp="Show Gun Esp",TextEspColor="Text Esp Color",
		SpectatorList="Spectator List",
		Lines="Lines",LinesColor="Lines Color",LinesDistance="射线显示距离",
		ShowRealCrosshair="Show My Real Crosshair",CrosshairColor="Color Real Crosshair",
		CrosshairSize="准星大小",CrosshairSpeed="旋转速度",CrosshairThickness="准星粗细",
		TimeOfDay="时间调节",FpsBoost="Fps Boost",PingOpt="Ping Optimization",
		Spinbot="Spinbot",SpinSpeed="Spinbot Speed",InfiniteYield="Infinite Yield",
		CustomCrosshair="Custom Crosshair",SpinCustomCrosshair="Spin Custom Crosshair",CustomChColor="自定义准星颜色",CustomChSize="自定义准星大小",CustomChSpeed="自定义准星转速",CustomChThick="自定义准星粗细",
		FlySpeed="Fly Speed",Fly="Fly",InfiniteJump="Infinite Jump",Noclip="Noclip",
		SoundsType="Sounds Type",HitsoundType="音效选择",SoundVolume="音效音量",
		LangTitle="语言 / Language",ConfigName="配置名称",
		SelectConfig="选择配置",SaveCfg="保存配置",LoadCfg="加载配置",
		DeleteCfg="删除配置",ThemeColor="Theme Color",Unload="Unload Script",
		IYOnce="Infinite Yield 已经注入过了",IYDone="Infinite Yield 注入成功"
	},
	["한국어"]={
		Main="Main",Combat="Combat",Visuals="Visuals",Misc="Misc",Player="Player",Settings="Settings",
		PlayerInfo="Player Info",PlaceInfo="Place Info",MatchInfo="Match Info",FpsPingInfo="Fps & Ping Info",ScriptInfo="Script Info",
		Nick="닉네임",Age="계정 일수",Days="일",Injector="인젝터",
		PlaceName="플레이스",PlaceOnline="전체 동접",ServerOnline="서버 인원",
		MatchStatus="상태",InMatch="매치 중",InLobby="로비",Score="점수",Leader="우세",Draw="무승부",Kills="킬",Deaths="데스",
		FpsLabel="FPS",PingLabel="핑",Ms="ms",
		Release="출시: 12월 1일",Stealer="스틸러 없음",Status="상태: RAC Safe",
		SilentAim="Silent Aim",SilentMode="Silent Aim Mode",HitChance="Hit Chance",
		SilentAimPrediction="Silent Aim Prediction",PredictionAmount="예측 강도",
		ShowCircle="Show Silent Aim Circle",CircleColor="Silent Aim Circle Color",CircleFill="원 내부 색상 강도",CircleSize="원 크기",NoRecoil="No Recoil",
		EspBox="Esp Box",EspBoxColor="Esp Box Color",ShowNicknameEsp="Show Nickname Esp",ShowHpEsp="Show Hp Esp",ShowGunEsp="Show Gun Esp",TextEspColor="Text Esp Color",
		SpectatorList="Spectator List",
		Lines="Lines",LinesColor="Lines Color",LinesDistance="라인 표시 거리",
		ShowRealCrosshair="Show My Real Crosshair",CrosshairColor="Color Real Crosshair",
		CrosshairSize="조준선 크기",CrosshairSpeed="회전 속도",CrosshairThickness="조준선 굵기",
		TimeOfDay="시간 조절",FpsBoost="Fps Boost",PingOpt="Ping Optimization",
		Spinbot="Spinbot",SpinSpeed="Spinbot Speed",InfiniteYield="Infinite Yield",
		CustomCrosshair="Custom Crosshair",SpinCustomCrosshair="Spin Custom Crosshair",CustomChColor="커스텀 조준선 색상",CustomChSize="커스텀 조준선 크기",CustomChSpeed="커스텀 조준선 회전 속도",CustomChThick="커스텀 조준선 굵기",
		FlySpeed="Fly Speed",Fly="Fly",InfiniteJump="Infinite Jump",Noclip="Noclip",
		SoundsType="Sounds Type",HitsoundType="사운드 선택",SoundVolume="사운드 볼륨",
		LangTitle="언어 / Language",ConfigName="컨피그 이름",
		SelectConfig="컨피그 선택",SaveCfg="컨피그 저장",LoadCfg="컨피그 불러오기",
		DeleteCfg="컨피그 삭제",ThemeColor="Theme Color",Unload="Unload Script",
		IYOnce="Infinite Yield가 이미 인젝션되었습니다",IYDone="Infinite Yield 인젝션 완료"
	}
}

local function _L(k)
	local p=_LNG[_ST.Language] or _LNG["Русский"]
	return p[k] or _LNG["English"][k] or k
end

local function _isW(c) return c.R>0.94 and c.G>0.94 and c.B>0.94 end
local function _cEq(a,b) return a and b and math.abs(a.R-b.R)<0.01 and math.abs(a.G-b.G)<0.01 and math.abs(a.B-b.B)<0.01 end
local _GP=(type(gethui)=="function" and select(2,pcall(gethui))) or _G10

local function _stPill()
	pcall(function()
		for _,g in ipairs(_GP:GetChildren()) do
			if g:IsA("ScreenGui") and g.Name:lower():find("windui") then
				for _,o in ipairs(g:GetDescendants()) do
					if o:IsA("TextLabel") and o.Text=="Litvin" then
						local pl=o.Parent
						while pl and pl~=g do
							if (pl:IsA("Frame") or pl:IsA("TextButton") or pl:IsA("ImageButton") or pl:IsA("CanvasGroup"))
								and pl.AbsoluteSize.Y>18 and pl.AbsoluteSize.Y<=56
								and pl.AbsoluteSize.X>60 and pl.AbsoluteSize.X<=260 then
								if pl.BackgroundTransparency<0.95 then
									pl.BackgroundColor3=Color3.fromRGB(14,14,17)
									pl.BackgroundTransparency=0.06
								end
								local cr=pl:FindFirstChildOfClass("UICorner") or Instance.new("UICorner",pl)
								cr.CornerRadius=UDim.new(1,0)
								local st=pl:FindFirstChildOfClass("UIStroke")
								if st then
									st.Color=_isW(_ST.ThemeColor) and Color3.fromRGB(58,58,68) or _ST.ThemeColor
									st.Thickness=1.3
								end
								for _,sb in ipairs(pl:GetDescendants()) do
									if sb:IsA("UICorner") then sb.CornerRadius=UDim.new(1,0)
									elseif (sb:IsA("Frame") or sb:IsA("TextButton") or sb:IsA("ImageButton") or sb:IsA("CanvasGroup"))
										and sb.BackgroundTransparency<0.95 and sb.Name~="Divider" and sb.AbsoluteSize.X>10 then
										sb.BackgroundColor3=Color3.fromRGB(14,14,17)
									elseif sb:IsA("ImageLabel") then sb.ImageColor3=_ST.ThemeColor end
								end
							end
							pl=pl.Parent
						end
					end
				end
			end
		end
	end)
end

local _apTh=false
local function _apTheme(ac)
	if _apTh or typeof(ac)~="Color3" then return end
	_apTh=true
	_ST.ThemeColor=ac
	local oc=_isW(ac) and Color3.fromRGB(58,58,68) or ac
	pcall(function()
		_WUI:AddTheme({
			Name="LitvinDark",Accent=ac,Dialog=Color3.fromRGB(20,20,24),Outline=oc,
			Text=Color3.fromRGB(245,245,248),Placeholder=Color3.fromRGB(145,145,155),
			Background=Color3.fromRGB(14,14,17),Button=Color3.fromRGB(32,32,38),Icon=ac
		})
		_WUI:SetTheme("LitvinDark")
	end)
	_stPill()
	_apTh=false
end

_apTheme(_ST.ThemeColor)

local _WIN=_WUI:CreateWindow({
	Title="Litvin",SubTitle="Universal",Author="Universal",Icon="zap",Folder="Litvin",
	Size=UDim2.fromOffset(600,420),Transparent=true,Theme="LitvinDark",
	SideBarWidth=165,HideSearchBar=true,ScrollBarEnabled=true
})

pcall(function()
	_WIN:EditOpenButton({
		Title="Litvin",Icon="zap",CornerRadius=UDim.new(1,0),StrokeThickness=1.3,
		Color=ColorSequence.new(Color3.fromRGB(14,14,17),Color3.fromRGB(14,14,17)),
		OnlyMobile=false,Enabled=true,Draggable=true
	})
end)

_tt(function() for _=1,6 do _stPill() task.wait(0.25) end end)

local _EXN="Unknown"
pcall(function()
	if type(identifyexecutor)=="function" then _EXN=tostring(identifyexecutor())
	elseif type(getexecutorname)=="function" then _EXN=tostring(getexecutorname()) end
end)

local _PNT,_POT=game.Name,"..."
_tt(function()
	task.wait(0.3)
	pcall(function()
		local inf=_G4:GetProductInfo(game.PlaceId)
		if type(inf)=="table" and inf.Name then _PNT=tostring(inf.Name) end
	end)
	local b=_http("https://games.roblox.com/v1/games?universeIds="..tostring(game.GameId),2.5)
	if b then
		local okJ,dec=pcall(function() return _G5:JSONDecode(b) end)
		if okJ and type(dec)=="table" and type(dec.data)=="table" and dec.data[1] and dec.data[1].playing then
			_POT=tostring(dec.data[1].playing)
			return
		end
	end
	_POT=tostring(#_G1:GetPlayers())
end)

_UI.TabMain=_WIN:Tab({Title=_L("Main"),Icon="house"})
_UI.TabCombat=_WIN:Tab({Title=_L("Combat"),Icon="crosshair"})
_UI.TabVisuals=_WIN:Tab({Title=_L("Visuals"),Icon="eye"})
_UI.TabMisc=_WIN:Tab({Title=_L("Misc"),Icon="wrench"})
_UI.TabPlayer=_WIN:Tab({Title=_L("Player"),Icon="user"})
_UI.TabSettings=_WIN:Tab({Title=_L("Settings"),Icon="settings"})

_UI.PlayerInfoPara=_UI.TabMain:Paragraph({Title=_L("PlayerInfo"),Desc=""})
_UI.PlaceInfoPara=_UI.TabMain:Paragraph({Title=_L("PlaceInfo"),Desc=""})
_UI.MatchInfoPara=_UI.TabMain:Paragraph({Title=_L("MatchInfo"),Desc=""})
_UI.FpsPingPara=_UI.TabMain:Paragraph({Title=_L("FpsPingInfo"),Desc=""})
_UI.ScriptInfoPara=_UI.TabMain:Paragraph({Title=_L("ScriptInfo"),Desc=""})

local _FPS,_FC,_LFC=60,0,tick()
local function _ping()
	local ok,v=pcall(function() return math.floor(_G9.Network.ServerStatsItem["Data Ping"]:GetValue()+0.5) end)
	if ok and type(v)=="number" and v>0 then return v end
	local ok2,v2=pcall(function() return math.floor(_LP:GetNetworkPing()*1000+0.5) end)
	if ok2 and type(v2)=="number" and v2>=0 then return v2 end
	return 0
end

-- Counter Blox Weapons Metadata & Player Cache
local _WNS={}
pcall(function()
	local wf=_G7:FindFirstChild("Weapons")
	if wf then for _,w in ipairs(wf:GetChildren()) do _WNS[w.Name:lower()]=w.Name end end
end)

local _PDC={}
local function _resWep(plr,ch)
	if not plr then return nil end
	local st=plr:FindFirstChild("Status")
	for _,ctn in ipairs({ch,plr,st}) do
		if ctn then
			for _,vn in ipairs({"EquippedTool","Weapon","CurrentWeapon","Equipped","ActiveWeapon"}) do
				local o=ctn:FindFirstChild(vn)
				if o then
					if o:IsA("StringValue") and #o.Value>0 then return o.Value
					elseif o:IsA("ObjectValue") and o.Value then return o.Value.Name end
				end
			end
		end
	end
	local at=(ch and (ch:GetAttribute("Weapon") or ch:GetAttribute("EquippedWeapon") or ch:GetAttribute("CurrentWeapon") or ch:GetAttribute("EquippedTool")))
		or plr:GetAttribute("Weapon") or plr:GetAttribute("EquippedWeapon") or plr:GetAttribute("CurrentWeapon") or plr:GetAttribute("EquippedTool")
	if type(at)=="string" and #at>0 and #at<=28 then return at end
	if ch then
		local tl=ch:FindFirstChildOfClass("Tool")
		if tl and #tl.Name>0 then return tl.Name end
		for _,c in ipairs(ch:GetChildren()) do
			if c:IsA("Model") and not c:FindFirstChildOfClass("Humanoid") then
				local nl=c.Name:lower()
				if nl~="fakehead" and nl~="headhitbox" and nl~="hitbox" then
					if _WNS[nl] then return _WNS[nl] end
					if c:FindFirstChild("Handle") or c:FindFirstChild("Muzzle") or c:FindFirstChild("Barrel") or c:FindFirstChild("Gun") then
						return c.Name
					end
				end
			end
		end
	end
	return nil
end

local function _refCache(plr)
	local e=_PDC[plr]
	if not e then e={} _PDC[plr]=e end
	local ch=plr.Character
	e.Char=ch
	if ch then
		e.Hrp=ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("Torso") or ch:FindFirstChild("UpperTorso")
		e.Head=ch:FindFirstChild("Head")
		e.Hum=ch:FindFirstChildOfClass("Humanoid")
		e.Torso=ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or e.Hrp
	else
		e.Hrp,e.Head,e.Hum,e.Torso=nil,nil,nil,nil
	end
	e.Weapon=_resWep(plr,ch)
end

local function _isTeam(p1,p2)
	if not p1 or not p2 then return false end
	if p1==p2 then return true end
	local s1=p1:FindFirstChild("Status")
	local s2=p2:FindFirstChild("Status")
	local t1=s1 and s1:FindFirstChild("Team")
	local t2=s2 and s2:FindFirstChild("Team")
	if t1 and t2 and t1:IsA("StringValue") and t2:IsA("StringValue") and #t1.Value>0 and #t2.Value>0 then
		return t1.Value==t2.Value
	end
	if p1.Team~=nil and p2.Team~=nil then return p1.Team==p2.Team end
	return false
end

local function _isLobby(plr)
	if not plr then return true end
	local s=plr:FindFirstChild("Status")
	local tv=s and s:FindFirstChild("Team")
	if tv and tv:IsA("StringValue") then
		local v=tv.Value:lower()
		return v=="spectator" or v=="lobby" or v==""
	end
	if plr.Team==nil then return true end
	local tn=plr.Team.Name:lower()
	return tn:find("lobby")~=nil or tn:find("menu")~=nil or tn:find("spectat")~=nil
end

local function _getSpec()
	local cam=workspace.CurrentCamera
	if not cam then return nil end
	local sb=cam.CameraSubject
	if not sb then return nil end
	local ch=sb:IsA("Humanoid") and sb.Parent or (sb:IsA("BasePart") and sb:FindFirstAncestorOfClass("Model") or nil)
	if ch and ch:IsA("Model") then
		local p=_G1:GetPlayerFromCharacter(ch)
		if p and p~=_LP then return p end
	end
	return nil
end

-- Match Info Reader (Status, Score CT:T, Winning Team, Kills, Deaths)
local function _getMatchStats()
	local inMatch=not _isLobby(_LP)
	local ctScore,tScore=0,0
	local statusFolder=workspace:FindFirstChild("Status") or _G7:FindFirstChild("Status")
	if statusFolder then
		for _,v in ipairs(statusFolder:GetChildren()) do
			if v:IsA("IntValue") or v:IsA("NumberValue") then
				local nl=v.Name:lower()
				if nl=="ctscore" or nl=="counterterrorists" or nl=="ct" or nl=="team1score" then ctScore=v.Value
				elseif nl=="tscore" or nl=="terrorists" or nl=="t" or nl=="team2score" then tScore=v.Value end
			end
		end
	end
	local TeamsSvc=game:GetService("Teams")
	for _,tm in ipairs(TeamsSvc:GetTeams()) do
		local nl=tm.Name:lower()
		local sc=tm:GetAttribute("Score") or tm:GetAttribute("Wins")
		if type(sc)=="number" then
			if nl:find("counter") or nl=="ct" then ctScore=sc
			elseif nl:find("terror") or nl=="t" then tScore=sc end
		end
	end
	local kills,deaths=0,0
	local ls=_LP:FindFirstChild("leaderstats")
	if ls then
		for _,st in ipairs(ls:GetChildren()) do
			if st:IsA("IntValue") or st:IsA("NumberValue") then
				local nl=st.Name:lower()
				if nl:find("kill") then kills=st.Value
				elseif nl:find("death") then deaths=st.Value end
			end
		end
	end
	local pStat=_LP:FindFirstChild("Status")
	if pStat then
		local kv=pStat:FindFirstChild("Kills")
		local dv=pStat:FindFirstChild("Deaths")
		if kv and (kv:IsA("IntValue") or kv:IsA("NumberValue")) then kills=kv.Value end
		if dv and (dv:IsA("IntValue") or dv:IsA("NumberValue")) then deaths=dv.Value end
	end
	return inMatch,ctScore,tScore,kills,deaths
end

local function _updMain()
	local srv=tostring(#_G1:GetPlayers()).." / "..tostring(_G1.MaxPlayers)
	local pv=_ping()
	local inM,ctS,tS,kl,dt=_getMatchStats()
	local mDesc=_L("MatchStatus")..": "..(inM and _L("InMatch") or _L("InLobby"))
	if inM then
		local leadTxt=_L("Draw")
		if ctS>tS then leadTxt="CT"
		elseif tS>ctS then leadTxt="T" end
		mDesc=mDesc.."\n".._L("Score")..": CT "..tostring(ctS).." : "..tostring(tS).." T"
			.."\n".._L("Leader")..": "..leadTxt
			.."\n".._L("Kills")..": "..tostring(kl)
			.."\n".._L("Deaths")..": "..tostring(dt)
	end
	pcall(function()
		_UI.PlayerInfoPara:SetTitle(_L("PlayerInfo"))
		_UI.PlayerInfoPara:SetDesc(_L("Nick")..": ".._LP.Name.."\n".._L("Age")..": "..tostring(_LP.AccountAge).." ".._L("Days").."\n".._L("Injector")..": ".._EXN)
		_UI.PlaceInfoPara:SetTitle(_L("PlaceInfo"))
		_UI.PlaceInfoPara:SetDesc(_L("PlaceName")..": ".._PNT.."\n".._L("PlaceOnline")..": ".._POT.."\n".._L("ServerOnline")..": "..srv)
		_UI.MatchInfoPara:SetTitle(_L("MatchInfo"))
		_UI.MatchInfoPara:SetDesc(mDesc)
		_UI.FpsPingPara:SetTitle(_L("FpsPingInfo"))
		_UI.FpsPingPara:SetDesc(_L("FpsLabel")..": "..tostring(_FPS).."\n".._L("PingLabel")..": "..tostring(pv).." ".._L("Ms"))
		_UI.ScriptInfoPara:SetTitle(_L("ScriptInfo"))
		_UI.ScriptInfoPara:SetDesc(_L("Release").."\n".._L("Stealer").."\n".._L("Status"))
	end)
end

_updMain()
_tt(function() while not _UNL do _updMain() task.wait(0.6) end end)

-- Esp Box GUI (Show Nickname Esp, Show Hp Esp, Show Gun Esp, Text Esp Color)
local _EBG=Instance.new("ScreenGui")
_EBG.Name=_rng()
_EBG.IgnoreGuiInset=true
_EBG.ResetOnSpawn=false
_EBG.DisplayOrder=999996
_EBG.Enabled=false
_EBG.Parent=_GP

local _EBP={}
local function _rmEsp(plr)
	local it=_EBP[plr]
	if it then pcall(function() if it.Root then it.Root:Destroy() end end) _EBP[plr]=nil end
end

local function _enEsp(plr)
	local it=_EBP[plr]
	if it and it.Root and it.Root.Parent then return it end
	local rt=Instance.new("Frame")
	rt.Name=_rng()
	rt.BackgroundTransparency=1
	rt.Size=UDim2.fromScale(1,1)
	rt.Visible=false
	rt.Parent=_EBG

	local bx=Instance.new("Frame")
	bx.BackgroundColor3=_ST.EspBoxColor
	bx.BackgroundTransparency=0.84
	bx.BorderSizePixel=0
	bx.Parent=rt
	local bs=Instance.new("UIStroke",bx)
	bs.Color=_ST.EspBoxColor
	bs.Thickness=1.5
	bs.Transparency=0.05

	local hb=Instance.new("Frame")
	hb.BackgroundColor3=Color3.fromRGB(14,14,17)
	hb.BackgroundTransparency=0.15
	hb.BorderSizePixel=0
	hb.Parent=rt
	local hs=Instance.new("UIStroke",hb)
	hs.Color=Color3.new(0,0,0)
	hs.Thickness=1

	local hf=Instance.new("Frame")
	hf.AnchorPoint=Vector2.new(0,1)
	hf.Position=UDim2.fromScale(0,1)
	hf.Size=UDim2.fromScale(1,1)
	hf.BackgroundColor3=Color3.fromRGB(55,235,95)
	hf.BorderSizePixel=0
	hf.Parent=hb

	local nl=Instance.new("TextLabel")
	nl.BackgroundTransparency=1
	nl.AnchorPoint=Vector2.new(0.5,1)
	nl.Size=UDim2.fromOffset(220,15)
	nl.Font=Enum.Font.GothamBold
	nl.Text=plr.Name
	nl.TextColor3=_ST.TextEspColor
	nl.TextStrokeColor3=Color3.new(0,0,0)
	nl.TextStrokeTransparency=0.12
	nl.TextSize=12
	nl.Parent=rt

	local il=Instance.new("TextLabel")
	il.BackgroundTransparency=1
	il.AnchorPoint=Vector2.new(0.5,0)
	il.Size=UDim2.fromOffset(250,14)
	il.Font=Enum.Font.GothamMedium
	il.Text="100 HP"
	il.TextColor3=_ST.TextEspColor
	il.TextStrokeColor3=Color3.new(0,0,0)
	il.TextStrokeTransparency=0.12
	il.TextSize=11
	il.Parent=rt

	it={Root=rt,Box=bx,Stroke=bs,HpBg=hb,HpFill=hf,NameLbl=nl,InfoLbl=il}
	_EBP[plr]=it
	return it
end

local function _updEsp()
	if not _ST.EspBox or _UNL then
		if _EBG.Enabled then _EBG.Enabled=false end
		for _,it in pairs(_EBP) do if it.Root.Visible then it.Root.Visible=false end end
		return
	end
	_EBG.Enabled=true
	local cam=workspace.CurrentCamera
	if not cam then return end
	local spPlr=_getSpec()
	local refPlr=spPlr or _LP

	for _,plr in ipairs(_G1:GetPlayers()) do
		if plr~=_LP then
			local e=_PDC[plr]
			local ch=e and e.Char
			local hrp=e and e.Hrp
			local head=e and e.Head
			local hum=e and e.Hum
			local it=_EBP[plr]

			if not ch or not hrp or not hrp.Parent or not hum or hum.Health<=0 or _isTeam(plr,refPlr) then
				if it and it.Root.Visible then it.Root.Visible=false end
			else
				local tw=head and (head.Position+Vector3.new(0,0.75,0)) or (hrp.Position+Vector3.new(0,2.65,0))
				local bw=hrp.Position-Vector3.new(0,3.05,0)
				local tp,onT=cam:WorldToViewportPoint(tw)
				local bp,onB=cam:WorldToViewportPoint(bw)

				if (onT or onB) and tp.Z>0.1 and bp.Z>0.1 then
					it=_enEsp(plr)
					local bH=math.max(14,math.abs(bp.Y-tp.Y))
					local bW=math.max(9,bH*0.56)
					local cX=(tp.X+bp.X)*0.5
					local bX=cX-(bW*0.5)
					local bY=math.min(tp.Y,bp.Y)

					it.Box.Position=UDim2.fromOffset(bX,bY)
					it.Box.Size=UDim2.fromOffset(bW,bH)
					it.Box.BackgroundColor3=_ST.EspBoxColor
					it.Stroke.Color=_ST.EspBoxColor

					local hp=math.max(0,math.floor(hum.Health+0.5))
					local mHp=math.max(1,hum.MaxHealth)
					local pct=math.clamp(hum.Health/mHp,0,1)
					if _ST.ShowHpEsp then
						it.HpBg.Visible=true
						it.HpBg.Position=UDim2.fromOffset(bX-6,bY)
						it.HpBg.Size=UDim2.fromOffset(3,bH)
						it.HpFill.Size=UDim2.fromScale(1,pct)
						it.HpFill.BackgroundColor3=Color3.fromHSV(pct*0.33,0.88,0.95)
					else
						it.HpBg.Visible=false
					end

					if _ST.ShowNicknameEsp then
						it.NameLbl.Visible=true
						it.NameLbl.Position=UDim2.fromOffset(cX,bY-3)
						it.NameLbl.Text=plr.Name
						it.NameLbl.TextColor3=_ST.TextEspColor
					else
						it.NameLbl.Visible=false
					end

					local info=""
					if _ST.ShowHpEsp then info=tostring(hp).." HP" end
					if _ST.ShowGunEsp then
						local wp=e.Weapon or _resWep(plr,ch)
						if wp then
							e.Weapon=wp
							info=(#info>0) and (info.." | "..wp) or wp
						end
					end

					if #info>0 then
						it.InfoLbl.Position=UDim2.fromOffset(cX,bY+bH+3)
						it.InfoLbl.Text=info
						it.InfoLbl.TextColor3=_ST.TextEspColor
						it.InfoLbl.Visible=true
					else
						it.InfoLbl.Visible=false
					end
					it.Root.Visible=true
				else
					if it and it.Root.Visible then it.Root.Visible=false end
				end
			end
		end
	end
end

-- Spectator List HUD (Shitaro style)
local _SPG=Instance.new("ScreenGui")
_SPG.Name=_rng()
_SPG.IgnoreGuiInset=true
_SPG.ResetOnSpawn=false
_SPG.DisplayOrder=999995
_SPG.Enabled=false
_SPG.Parent=_GP

local _SMF=Instance.new("Frame")
_SMF.AnchorPoint=Vector2.new(1,0)
_SMF.Position=UDim2.new(1,-62,0,44)
_SMF.Size=UDim2.fromOffset(185,52)
_SMF.BackgroundColor3=Color3.fromRGB(16,16,20)
_SMF.BackgroundTransparency=0.08
_SMF.BorderSizePixel=0
_SMF.Active=true
_SMF.Draggable=true
_SMF.Parent=_SPG
Instance.new("UICorner",_SMF).CornerRadius=UDim.new(0,8)

local _SSTK=Instance.new("UIStroke",_SMF)
_SSTK.Color=Color3.fromRGB(48,48,56)
_SSTK.Thickness=1.1

local _SHD=Instance.new("TextLabel")
_SHD.BackgroundTransparency=1
_SHD.Position=UDim2.fromOffset(11,5)
_SHD.Size=UDim2.new(1,-22,0,17)
_SHD.Font=Enum.Font.GothamBold
_SHD.Text="Spectators (0)"
_SHD.TextColor3=Color3.fromRGB(245,245,248)
_SHD.TextXAlignment=Enum.TextXAlignment.Left
_SHD.TextSize=12
_SHD.Parent=_SMF

local _SDV=Instance.new("Frame")
_SDV.Position=UDim2.fromOffset(10,24)
_SDV.Size=UDim2.new(1,-20,0,1)
_SDV.BackgroundColor3=Color3.fromRGB(52,52,62)
_SDV.BorderSizePixel=0
_SDV.Parent=_SMF

local _SLC=Instance.new("Frame")
_SLC.BackgroundTransparency=1
_SLC.Position=UDim2.fromOffset(10,28)
_SLC.Size=UDim2.new(1,-20,0,20)
_SLC.Parent=_SMF

local _AVC={}
local function _getAv(uid)
	if _AVC[uid] then return _AVC[uid] end
	_AVC[uid]="rbxthumb://type=AvatarHeadShot&id="..tostring(uid).."&w=48&h=48"
	return _AVC[uid]
end

local _SRP={}
local function _getSpecs()
	local lst={}
	local me=_PDC[_LP]
	local alive=(me and me.Char and me.Hum and me.Hum.Health>0) or false
	local lob=_isLobby(_LP)
	for _,plr in ipairs(_G1:GetPlayers()) do
		if plr~=_LP then
			local watch=false
			local exp=nil
			local at=plr:GetAttribute("Spectating") or plr:GetAttribute("SpectateTarget") or plr:GetAttribute("Target")
			if at~=nil then exp=tostring(at)
			else
				for _,vn in ipairs({"Spectating","SpectateTarget","Target","CurrentTarget"}) do
					local o=plr:FindFirstChild(vn)
					if o then
						if o:IsA("ObjectValue") and o.Value then exp=(o.Value==_LP or o.Value==_LP.Character) and _LP.Name or tostring(o.Value) break
						elseif o:IsA("StringValue") and #o.Value>0 then exp=o.Value break end
					end
				end
			end
			if exp~=nil then
				if exp==_LP.Name or exp==_LP.DisplayName or exp==tostring(_LP.UserId) then watch=true end
			elseif alive and not lob and _isTeam(plr,_LP) then
				local pe=_PDC[plr]
				local pAl=(pe and pe.Char and pe.Hum and pe.Hum.Health>0) or false
				if not pAl then
					local cnt=0
					for _,tm in ipairs(_G1:GetPlayers()) do
						if _isTeam(tm,_LP) then
							local te=_PDC[tm]
							if te and te.Char and te.Hum and te.Hum.Health>0 then cnt=cnt+1 end
						end
					end
					if cnt==1 then watch=true end
				end
			end
			if watch then table.insert(lst,plr) end
		end
	end
	return lst
end

local function _updSpec()
	if not _ST.SpectatorList or _UNL then _SPG.Enabled=false return end
	_SPG.Enabled=true
	local sp=_getSpecs()
	_SHD.Text=string.format("Spectators (%d)",#sp)
	if #sp==0 then
		for _,r in ipairs(_SRP) do r.Row.Visible=false end
		local er=_SRP[1]
		if not er then
			local r=Instance.new("Frame") r.BackgroundTransparency=1 r.Size=UDim2.new(1,0,0,18) r.Parent=_SLC
			local im=Instance.new("ImageLabel") im.BackgroundTransparency=1 im.Size=UDim2.fromOffset(14,14) im.Position=UDim2.fromOffset(0,2) im.Parent=r
			Instance.new("UICorner",im).CornerRadius=UDim.new(1,0)
			local lb=Instance.new("TextLabel") lb.BackgroundTransparency=1 lb.Position=UDim2.fromOffset(1,0) lb.Size=UDim2.new(1,-2,1,0)
			lb.Font=Enum.Font.Gotham lb.TextColor3=Color3.fromRGB(145,145,155) lb.TextXAlignment=Enum.TextXAlignment.Left lb.TextSize=11 lb.Parent=r
			er={Row=r,Img=im,Lbl=lb} _SRP[1]=er
		end
		er.Img.Visible=false er.Lbl.Position=UDim2.fromOffset(1,0) er.Lbl.Text="None" er.Lbl.TextColor3=Color3.fromRGB(145,145,155)
		er.Row.Position=UDim2.fromOffset(0,0) er.Row.Visible=true _SMF.Size=UDim2.fromOffset(185,52)
		return
	end
	for i,plr in ipairs(sp) do
		local en=_SRP[i]
		if not en then
			local r=Instance.new("Frame") r.BackgroundTransparency=1 r.Size=UDim2.new(1,0,0,20) r.Parent=_SLC
			local im=Instance.new("ImageLabel") im.BackgroundColor3=Color3.fromRGB(28,28,34) im.BorderSizePixel=0 im.Size=UDim2.fromOffset(15,15) im.Position=UDim2.fromOffset(0,2) im.Parent=r
			Instance.new("UICorner",im).CornerRadius=UDim.new(1,0)
			local lb=Instance.new("TextLabel") lb.BackgroundTransparency=1 lb.Position=UDim2.fromOffset(21,0) lb.Size=UDim2.new(1,-21,1,0)
			lb.Font=Enum.Font.GothamMedium lb.TextColor3=Color3.fromRGB(240,240,245) lb.TextXAlignment=Enum.TextXAlignment.Left lb.TextTruncate=Enum.TextTruncate.AtEnd lb.TextSize=11 lb.Parent=r
			en={Row=r,Img=im,Lbl=lb} _SRP[i]=en
		end
		en.Img.Visible=true en.Img.Image=_getAv(plr.UserId) en.Lbl.Position=UDim2.fromOffset(21,0) en.Lbl.Text=plr.Name
		en.Lbl.TextColor3=Color3.fromRGB(240,240,245) en.Row.Position=UDim2.fromOffset(0,(i-1)*21) en.Row.Visible=true
	end
	for i=#sp+1,#_SRP do _SRP[i].Row.Visible=false end
	_SMF.Size=UDim2.fromOffset(185,32+(#sp*21))
end

-- Custom Crosshair
local _CCG=Instance.new("ScreenGui")
_CCG.Name=_rng()
_CCG.IgnoreGuiInset=true
_CCG.ResetOnSpawn=false
_CCG.DisplayOrder=999999
_CCG.Enabled=false
_CCG.Parent=_GP

local _CCH=Instance.new("Frame")
_CCH.AnchorPoint=Vector2.new(0.5,0.5)
_CCH.Position=UDim2.fromScale(0.5,0.5)
_CCH.Size=UDim2.fromOffset(44,44)
_CCH.BackgroundTransparency=1
_CCH.Parent=_CCG

local _CCL={}
local function _mkCh(an,ps)
	local l=Instance.new("Frame") l.AnchorPoint=an l.Position=ps l.BackgroundColor3=_ST.CustomChColor l.BorderSizePixel=0 l.Parent=_CCH
	Instance.new("UICorner",l).CornerRadius=UDim.new(1,0)
	local st=Instance.new("UIStroke",l) st.Color=Color3.fromRGB(12,12,14) st.Thickness=1.1
	table.insert(_CCL,l) return l
end
local _CT=_mkCh(Vector2.new(0.5,1),UDim2.new(0.5,0,0.5,-5))
local _CB=_mkCh(Vector2.new(0.5,0),UDim2.new(0.5,0,0.5,5))
local _CL=_mkCh(Vector2.new(1,0.5),UDim2.new(0.5,-5,0.5,0))
local _CR=_mkCh(Vector2.new(0,0.5),UDim2.new(0.5,5,0.5,0))

local function _updCCh()
	local th,ln=_ST.CustomChThick,_ST.CustomChSize
	local gp=math.max(3,math.floor(ln*0.38))
	local hs=(ln+gp)*2+10
	_CCH.Size=UDim2.fromOffset(hs,hs)
	_CT.Position=UDim2.new(0.5,0,0.5,-gp) _CB.Position=UDim2.new(0.5,0,0.5,gp)
	_CL.Position=UDim2.new(0.5,-gp,0.5,0) _CR.Position=UDim2.new(0.5,gp,0.5,0)
	_CT.Size=UDim2.fromOffset(th,ln) _CB.Size=UDim2.fromOffset(th,ln)
	_CL.Size=UDim2.fromOffset(ln,th) _CR.Size=UDim2.fromOffset(ln,th)
	for _,l in ipairs(_CCL) do l.BackgroundColor3=_ST.CustomChColor end
end
_updCCh()

local _HGC=setmetatable({},{__mode="k"})
local function _isChG(o)
	if not o:IsA("GuiObject") or o:IsDescendantOf(_GP) then return false end
	local c=o
	while c and c~=game do
		local n=c.Name:lower()
		if n:find("crosshair") or n:find("reticle") or n:find("hitmarker") or n=="centerdot" then return true end
		c=c.Parent
	end
	return false
end
local function _hdCh(h)
	pcall(function()
		local pg=_LP:FindFirstChildOfClass("PlayerGui")
		if not pg then return end
		if h then
			for _,d in ipairs(pg:GetDescendants()) do
				if d:IsA("GuiObject") and _isChG(d) then
					if _HGC[d]==nil then _HGC[d]=d.Visible end
					d.Visible=false
				end
			end
		else
			for o,v in pairs(_HGC) do if o and o.Parent then o.Visible=v end end
			table.clear(_HGC)
		end
	end)
end
local function _apCCh(en)
	_ST.CustomCrosshair=en _CCG.Enabled=en _hdCh(en)
	if not en then _CCH.Rotation=0 end
end
task.spawn(function()
	local pg=_LP:WaitForChild("PlayerGui",10)
	if pg and not _UNL then
		_tc(pg.DescendantAdded:Connect(function(d)
			if _ST.CustomCrosshair and not _UNL and d:IsA("GuiObject") and _isChG(d) then
				if _HGC[d]==nil then _HGC[d]=d.Visible end
				d.Visible=false
			end
		end))
	end
end)

-- Silent Aim Circle GUI
local _SCG=Instance.new("ScreenGui")
_SCG.Name=_rng()
_SCG.IgnoreGuiInset=true
_SCG.ResetOnSpawn=false
_SCG.DisplayOrder=999999
_SCG.Enabled=false
_SCG.Parent=_GP

local _OC=Instance.new("Frame")
_OC.AnchorPoint=Vector2.new(0.5,0.5)
_OC.Position=UDim2.fromScale(0.5,0.5)
_OC.Size=UDim2.fromOffset(_ST.CircleRadius*2,_ST.CircleRadius*2)
_OC.BackgroundColor3=_ST.CircleColor
_OC.BackgroundTransparency=1-(_ST.CircleFill/100)
_OC.BorderSizePixel=0
_OC.Parent=_SCG
Instance.new("UICorner",_OC).CornerRadius=UDim.new(1,0)

local _OST=Instance.new("UIStroke",_OC)
_OST.Color=_ST.CircleColor
_OST.Thickness=1.7
_OST.Transparency=0.18

local function _updCirc()
	local r=_ST.CircleRadius
	_OC.Size=UDim2.fromOffset(r*2,r*2)
	_OC.BackgroundColor3=_ST.CircleColor
	_OC.BackgroundTransparency=1-(math.clamp(_ST.CircleFill,0,100)/100)
	_OST.Color=_ST.CircleColor
end
_updCirc()

-- Lines
local _LNGUI=Instance.new("ScreenGui")
_LNGUI.Name=_rng()
_LNGUI.IgnoreGuiInset=true
_LNGUI.ResetOnSpawn=false
_LNGUI.DisplayOrder=999997
_LNGUI.Enabled=false
_LNGUI.Parent=_GP

local _PLN={}
local function _rmLn(plr)
	local fr=_PLN[plr]
	if fr then pcall(function() fr:Destroy() end) _PLN[plr]=nil end
end
local function _enLn(plr)
	local fr=_PLN[plr]
	if fr and fr.Parent then return fr end
	fr=Instance.new("Frame") fr.Name=_rng() fr.AnchorPoint=Vector2.new(0.5,0.5) fr.BorderSizePixel=0
	fr.BackgroundColor3=_ST.LinesColor fr.BackgroundTransparency=0.15 fr.Visible=false fr.Parent=_LNGUI
	_PLN[plr]=fr return fr
end
local function _updLn()
	if not _ST.Lines or _UNL then
		if _LNGUI.Enabled then _LNGUI.Enabled=false end
		for p,_ in pairs(_PLN) do _rmLn(p) end
		return
	end
	_LNGUI.Enabled=true
	local cam=workspace.CurrentCamera
	if not cam then return end
	local vp=cam.ViewportSize
	if vp.X<=0 or vp.Y<=0 then return end
	local org=Vector2.new(vp.X*0.5,vp.Y)
	local spPlr=_getSpec()
	local refPlr=spPlr or _LP
	local me=_PDC[_LP]
	local refPos=(me and me.Hrp and me.Hrp.Position) or cam.CFrame.Position
	local md=_ST.LinesDistance

	for _,plr in ipairs(_G1:GetPlayers()) do
		if plr~=_LP then
			local e=_PDC[plr]
			local ch=e and e.Char
			local hrp=e and e.Hrp
			local hum=e and e.Hum
			local dist=(hrp and hrp.Parent) and (hrp.Position-refPos).Magnitude or math.huge
			if not ch or not hrp or not hrp.Parent or not hum or hum.Health<=0 or _isTeam(plr,refPlr) or dist>md then
				_rmLn(plr)
			else
				local sp=cam:WorldToViewportPoint(hrp.Position)
				local t2
				if sp.Z>0 then t2=Vector2.new(sp.X,sp.Y)
				else
					local dir=Vector2.new(vp.X-sp.X,vp.Y-sp.Y)-org
					if dir.Magnitude<0.01 then dir=Vector2.new(0,-1) end
					t2=org+dir.Unit*math.max(vp.X,vp.Y)
				end
				local fr=_enLn(plr)
				local df=t2-org
				local ln=df.Magnitude
				local mid=(org+t2)*0.5
				fr.Position=UDim2.fromOffset(mid.X,mid.Y)
				fr.Size=UDim2.fromOffset(ln,1.8)
				fr.Rotation=math.deg(math.atan2(df.Y,df.X))
				fr.BackgroundColor3=_ST.LinesColor
				fr.Visible=(ln>1)
			end
		end
	end
end

-- Real Crosshair GUI
local _RCG=Instance.new("ScreenGui")
_RCG.Name=_rng()
_RCG.IgnoreGuiInset=true
_RCG.ResetOnSpawn=false
_RCG.DisplayOrder=999998
_RCG.Enabled=false
_RCG.Parent=_GP

local _RCH=Instance.new("Frame")
_RCH.AnchorPoint=Vector2.new(0.5,0.5)
_RCH.Position=UDim2.fromScale(0.5,0.5)
_RCH.Size=UDim2.fromOffset(44,44)
_RCH.BackgroundTransparency=1
_RCH.Parent=_RCG

local _RCL={}
local function _mkRCh(an,ps)
	local l=Instance.new("Frame") l.AnchorPoint=an l.Position=ps l.BackgroundColor3=_ST.CrosshairColor l.BorderSizePixel=0 l.Parent=_RCH
	Instance.new("UICorner",l).CornerRadius=UDim.new(1,0)
	local st=Instance.new("UIStroke",l) st.Color=Color3.fromRGB(12,12,14) st.Thickness=1.1
	table.insert(_RCL,l) return l
end
local _RT=_mkRCh(Vector2.new(0.5,1),UDim2.new(0.5,0,0.5,-5))
local _RB=_mkRCh(Vector2.new(0.5,0),UDim2.new(0.5,0,0.5,5))
local _RL=_mkRCh(Vector2.new(1,0.5),UDim2.new(0.5,-5,0.5,0))
local _RR=_mkRCh(Vector2.new(0,0.5),UDim2.new(0.5,5,0.5,0))

local function _updRCh()
	local th,ln=_ST.CrosshairThickness,_ST.CrosshairSize
	local gp=math.max(3,math.floor(ln*0.38))
	local hs=(ln+gp)*2+10
	_RCH.Size=UDim2.fromOffset(hs,hs)
	_RT.Position=UDim2.new(0.5,0,0.5,-gp) _RB.Position=UDim2.new(0.5,0,0.5,gp)
	_RL.Position=UDim2.new(0.5,-gp,0.5,0) _RR.Position=UDim2.new(0.5,gp,0.5,0)
	_RT.Size=UDim2.fromOffset(th,ln) _RB.Size=UDim2.fromOffset(th,ln)
	_RL.Size=UDim2.fromOffset(ln,th) _RR.Size=UDim2.fromOffset(ln,th)
	for _,l in ipairs(_RCL) do l.BackgroundColor3=_ST.CrosshairColor end
end
_updRCh()

-- Player Movement
local _NOC=setmetatable({},{__mode="k"})
local _wNA,_wFA=false,false
local function _rstNoc()
	for pt,og in pairs(_NOC) do
		if pt and pt.Parent and pt:IsA("BasePart") then pcall(function() pt.CanCollide=og end) end
	end
	table.clear(_NOC)
end
local function _apFly(en)
	_ST.FlyEnabled=en
	local ch=_LP.Character
	local hum=ch and ch:FindFirstChildOfClass("Humanoid")
	local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
	if en then
		_wFA=true
		if hrp then pcall(function() hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero end) end
		if hum and hum.Health>0 then pcall(function() hum.PlatformStand=true end) end
	elseif _wFA then
		_wFA=false
		if hrp then pcall(function() hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero end) end
		if hum then pcall(function() hum.PlatformStand=false hum:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
	end
end
local function _apNoc(en)
	_ST.NoclipEnabled=en
	if en then _wNA=true elseif _wNA then _wNA=false _rstNoc() end
end

_tc(_G6.JumpRequest:Connect(function()
	if _UNL or not _ST.InfiniteJump then return end
	local ch=_LP.Character
	local hum=ch and ch:FindFirstChildOfClass("Humanoid")
	local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
	if hum and hum.Health>0 then
		pcall(function()
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
			if hrp then
				local jv=(hum.UseJumpPower and hum.JumpPower>0) and hum.JumpPower or 50
				hrp.AssemblyLinearVelocity=Vector3.new(hrp.AssemblyLinearVelocity.X,math.max(hrp.AssemblyLinearVelocity.Y,jv),hrp.AssemblyLinearVelocity.Z)
			end
		end)
	end
end))

_tc(_G2.Stepped:Connect(function()
	if _UNL then return end
	local ch=_LP.Character
	if _ST.NoclipEnabled and ch then
		_wNA=true
		for _,d in ipairs(ch:GetDescendants()) do
			if d:IsA("BasePart") then
				if _NOC[d]==nil then _NOC[d]=d.CanCollide end
				if d.CanCollide then d.CanCollide=false end
			end
		end
	elseif _wNA then
		_wNA=false _rstNoc()
	end
end))

-- RAC-Safe Combat, Wall Check, Aim Prediction & Hitsounds
local _CTRG,_CTP,_CTPOS,_CTD=nil,nil,nil,0
local _HRS,_LHRC,_LRT,_LWFC,_LHSC=true,0,nil,0,0
local _IFI=false
local _LDBM={}

local _WCRP=RaycastParams.new()
_WCRP.FilterType=Enum.RaycastFilterType.Exclude
_WCRP.IgnoreWater=true

local function _isVis(org,tp,lc,tc,cam)
	local flt={}
	if lc then table.insert(flt,lc) end
	if cam then table.insert(flt,cam) end
	local ri=workspace:FindFirstChild("Ray_Ignore")
	if ri then table.insert(flt,ri) end
	local db=workspace:FindFirstChild("Debris")
	if db then table.insert(flt,db) end
	_WCRP.FilterDescendantsInstances=flt
	local co=org
	for _=1,3 do
		local dir=tp.Position-co
		if dir.Magnitude<0.05 then return true end
		local res=workspace:Raycast(co,dir,_WCRP)
		if not res then return true end
		local hit=res.Instance
		if not hit then return true end
		if tc and hit:IsDescendantOf(tc) then return true end
		if (hit.Transparency>=0.95 and not hit.CanCollide) or hit.Name=="Clip" then
			table.insert(flt,hit)
			_WCRP.FilterDescendantsInstances=flt
			co=res.Position+(dir.Unit*0.05)
		else
			return false
		end
	end
	return false
end

local function _evalHC(frc)
	if _ST.HitChance>=100 then _HRS=true return true end
	if _ST.HitChance<=0 then _HRS=false return false end
	local now=tick()
	if frc or (now-_LHRC)>=0.28 then
		_LHRC=now
		_HRS=(math.random(1,100)<=_ST.HitChance)
	end
	return _HRS
end

_tc(_G6.InputBegan:Connect(function(inp,gp)
	if inp.UserInputType==Enum.UserInputType.MouseButton1 then
		_evalHC(true)
		if not gp then _IFI=true _LWFC=tick() end
	end
end))
_tc(_G6.InputEnded:Connect(function(inp)
	if inp.UserInputType==Enum.UserInputType.MouseButton1 then _IFI=false end
end))

local _LTC={}
local function _bindLT(ch)
	for _,cn in ipairs(_LTC) do pcall(function() cn:Disconnect() end) end
	table.clear(_LTC)
	_refCache(_LP)
	if not ch then return end
	local function hk(t)
		_refCache(_LP)
		if t:IsA("Tool") then
			table.insert(_LTC,t.Activated:Connect(function() _LWFC=tick() _evalHC(true) end))
		end
	end
	for _,c in ipairs(ch:GetChildren()) do hk(c) end
	table.insert(_LTC,ch.ChildAdded:Connect(hk))
	table.insert(_LTC,ch.ChildRemoved:Connect(function() _refCache(_LP) end))
	if _ST.FlyEnabled then task.defer(_apFly,true) end
end
if _LP.Character then _bindLT(_LP.Character) end
_tc(_LP.CharacterAdded:Connect(_bindLT))

local _HSIDS={Neverlose="rbxassetid://8726881116",Skeet="rbxassetid://4817809188",Rust="rbxassetid://4764109000"}
local function _playHS()
	if not _ST.Hitsounds or _UNL then return end
	local now=tick()
	if (now-_LHSC)<0.055 then return end
	_LHSC=now
	local id=_HSIDS[_ST.HitsoundType] or _HSIDS.Neverlose
	pcall(function()
		local snd=Instance.new("Sound")
		snd.SoundId=id
		snd.Volume=math.clamp(tonumber(_ST.SoundVolume) or 3,1,10)
		snd.Parent=_G8
		_G8:PlayLocalSound(snd)
		task.delay(2.5,function() if snd and snd.Parent then pcall(snd.Destroy,snd) end end)
	end)
end

local function _didDmg(plr,ch,hum)
	if not plr or plr==_LP or not ch or not hum then return false end
	if _isTeam(plr,_LP) then return false end
	if ch:FindFirstChildOfClass("ForceField") then return false end
	local me=_PDC[_LP]
	if not me or not me.Hum or me.Hum.Health<=0 then return false end
	local cr=hum:FindFirstChild("creator") or ch:FindFirstChild("creator")
	if cr and cr:IsA("ObjectValue") and cr.Value==_LP then return true end
	local at=hum:GetAttribute("LastDamager") or ch:GetAttribute("LastDamager") or hum:GetAttribute("Attacker") or ch:GetAttribute("Attacker")
	if at~=nil and (at==_LP.Name or at==_LP.UserId) then return true end
	local now=tick()
	if _IFI or (now-_LWFC)<=0.45 then
		if _CTRG==plr then return true end
		local cam=workspace.CurrentCamera
		local th=ch:FindFirstChild("HumanoidRootPart")
		if cam and th then
			local te=th.Position-cam.CFrame.Position
			if te.Magnitude>0.1 and te.Magnitude<320 and cam.CFrame.LookVector:Dot(te.Unit)>=0.94 then return true end
		end
	end
	return false
end

local _PCN={}
local function _clrPC(plr)
	if _PCN[plr] then for _,cn in ipairs(_PCN[plr]) do pcall(function() cn:Disconnect() end) end _PCN[plr]=nil end
end
local function _monHS(plr,ch)
	if not plr or plr==_LP or not ch or _UNL then return end
	_refCache(plr)
	local hum=ch:FindFirstChildOfClass("Humanoid") or ch:WaitForChild("Humanoid",5)
	if not hum or _UNL then return end
	_refCache(plr)
	local lHp,dsp=hum.Health,false
	local function hKill(du)
		if dsp or not _ST.Hitsounds or _ST.SoundsType~="Deadsound" then return end
		if du or ((tick()-(_LDBM[plr] or 0))<=1.6) then dsp=true _playHS() end
	end
	local c1=hum.HealthChanged:Connect(function(nHp)
		if _UNL then return end
		if nHp<lHp and lHp>0 then
			local du=_didDmg(plr,ch,hum)
			if du then _LDBM[plr]=tick() end
			if _ST.Hitsounds then
				if _ST.SoundsType=="Hitsound" and du then _playHS()
				elseif _ST.SoundsType=="Deadsound" and nHp<=0 then hKill(du) end
			end
		end
		if nHp>0 then dsp=false end
		lHp=nHp
	end)
	local c2=hum.Died:Connect(function() if not _UNL then hKill(_didDmg(plr,ch,hum)) end end)
	local c3=ch.ChildAdded:Connect(function() _refCache(plr) end)
	local c4=ch.ChildRemoved:Connect(function() _refCache(plr) end)
	_PCN[plr]=_PCN[plr] or {}
	table.insert(_PCN[plr],c1) table.insert(_PCN[plr],c2) table.insert(_PCN[plr],c3) table.insert(_PCN[plr],c4)
end
local function _setMon(plr)
	_refCache(plr)
	if plr==_LP then return end
	_clrPC(plr)
	_PCN[plr]={}
	if plr.Character then task.spawn(_monHS,plr,plr.Character) end
	table.insert(_PCN[plr],plr.CharacterAdded:Connect(function(c) _monHS(plr,c) end))
end
for _,plr in ipairs(_G1:GetPlayers()) do _setMon(plr) end
_tc(_G1.PlayerAdded:Connect(_setMon))

local function _getCl()
	local cam=workspace.CurrentCamera
	local me=_PDC[_LP]
	if not cam or not me or not me.Hrp or not me.Hum or me.Hum.Health<=0 or _isLobby(_LP) then return nil,nil,nil,0 end
	local c,h=me.Char,me.Hrp
	local co=cam.CFrame.Position
	local vpc=Vector2.new(cam.ViewportSize.X*0.5,cam.ViewportSize.Y*0.5)
	local cl,cd,cp,cpart=nil,math.huge,nil,nil
	for _,p in ipairs(_G1:GetPlayers()) do
		if p==_LP or _isTeam(p,_LP) then continue end
		local e=_PDC[p]
		local oc=e and e.Char
		local hu=e and e.Hum
		local oh=e and e.Hrp
		if not oc or not oh or not oh.Parent or not hu or hu.Health<=0 then continue end
		local tp=(_ST.SilentMode=="Torso") and (e.Torso or oh) or (e.Head or oh)
		if not tp or not tp.Parent then continue end
		local ap=tp.Position
		if _ST.SilentAimPrediction then
			local vel=tp.AssemblyLinearVelocity
			local ld=(_ST.PredictionAmount/100)+(_ping()/2000)
			ap=ap+(vel*ld)
		end
		local hp,on=cam:WorldToViewportPoint(ap)
		if not on or hp.Z<0.1 then continue end
		if (Vector2.new(hp.X,hp.Y)-vpc).Magnitude>_ST.CircleRadius then continue end
		local d=(oh.Position-h.Position).Magnitude
		if d<cd and d<300 then
			if not _isVis(co,tp,c,oc,cam) then continue end
			cd,cl,cp,cpart=d,p,ap,tp
		end
	end
	return cl,cp,cpart,cd
end

_UI.ToggleSilentAim=_UI.TabCombat:Toggle({Title=_L("SilentAim"),Value=false,Callback=function(v)
	if _LCG then return end
	_ST.SilentAim=v
	if not v then _CTRG,_CTP,_CTPOS,_CTD,_LRT=nil,nil,nil,0,nil _RCG.Enabled=false else _evalHC(true) end
end})
_UI.DropSilentMode=_UI.TabCombat:Dropdown({Title=_L("SilentMode"),Values={"Head","Torso"},Value="Head",Callback=function(v) if not _LCG then _ST.SilentMode=v end end})
_UI.SliderHitChance=_UI.TabCombat:Slider({Title=_L("HitChance"),Step=1,Value={Min=1,Max=100,Default=100},Callback=function(v) if not _LCG then _ST.HitChance=math.clamp(tonumber(v) or 100,1,100) _evalHC(true) end end})
_UI.ToggleSilentAimPrediction=_UI.TabCombat:Toggle({Title=_L("SilentAimPrediction"),Value=false,Callback=function(v) if not _LCG then _ST.SilentAimPrediction=v end end})
_UI.SliderPredictionAmount=_UI.TabCombat:Slider({Title=_L("PredictionAmount"),Step=1,Value={Min=1,Max=40,Default=14},Callback=function(v) if not _LCG then _ST.PredictionAmount=math.clamp(tonumber(v) or 14,1,40) end end})
_UI.ToggleShowCircle=_UI.TabCombat:Toggle({Title=_L("ShowCircle"),Value=false,Callback=function(v) if not _LCG then _ST.ShowCircle=v _SCG.Enabled=v end end})
_UI.PickerCircleColor=_UI.TabCombat:Colorpicker({Title=_L("CircleColor"),Default=_WHT,Callback=function(c) if not _LCG then _ST.CircleColor=c _updCirc() end end})
_UI.SliderCircleFill=_UI.TabCombat:Slider({Title=_L("CircleFill"),Step=1,Value={Min=0,Max=100,Default=14},Callback=function(v) if not _LCG then _ST.CircleFill=math.clamp(tonumber(v) or 14,0,100) _updCirc() end end})
_UI.SliderCircleSize=_UI.TabCombat:Slider({Title=_L("CircleSize"),Step=1,Value={Min=20,Max=400,Default=100},Callback=function(v) if not _LCG then _ST.CircleRadius=math.clamp(tonumber(v) or 100,20,400) _updCirc() end end})
_UI.ToggleNoRecoil=_UI.TabCombat:Toggle({Title=_L("NoRecoil"),Value=false,Callback=function(v) if not _LCG then _ST.NoRecoil=v end end})

-- Optimization & Visuals Controls
local _OLG={GlobalShadows=_G3.GlobalShadows,FogEnd=_G3.FogEnd,EnvironmentDiffuseScale=_G3.EnvironmentDiffuseScale,EnvironmentSpecularScale=_G3.EnvironmentSpecularScale,Technology=_G3.Technology}
local _DPE,_FDC={},nil
local function _optP(o)
	if o:IsA("BasePart") then o.CastShadow=false
	elseif o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") or o:IsA("Fire") or o:IsA("Smoke") or o:IsA("Sparkles") then o.Enabled=false end
end
local function _apFps(en)
	_ST.FpsBoost=en
	task.spawn(function()
		pcall(function()
			if en then
				_OLG.GlobalShadows,_OLG.FogEnd,_OLG.EnvironmentDiffuseScale,_OLG.EnvironmentSpecularScale,_OLG.Technology=_G3.GlobalShadows,_G3.FogEnd,_G3.EnvironmentDiffuseScale,_G3.EnvironmentSpecularScale,_G3.Technology
				_G3.GlobalShadows,_G3.FogEnd,_G3.EnvironmentDiffuseScale,_G3.EnvironmentSpecularScale,_G3.Technology=false,9e9,0,0,Enum.Technology.Compatibility
				for _,v in ipairs(_G3:GetChildren()) do if v:IsA("PostEffect") and v.Enabled then _DPE[v]=true v.Enabled=false end end
				local tr=workspace:FindFirstChildOfClass("Terrain")
				if tr then tr.WaterWaveSize,tr.WaterWaveSpeed,tr.WaterReflectance,tr.WaterTransparency=0,0,0,0 end
				if not _FDC then _FDC=_tc(workspace.DescendantAdded:Connect(function(d) if _ST.FpsBoost then _optP(d) end end)) end
				settings().Rendering.QualityLevel=1
				local desc=workspace:GetDescendants()
				for i=1,#desc do if not _ST.FpsBoost or _UNL then break end _optP(desc[i]) if i%250==0 then task.wait() end end
			else
				_G3.GlobalShadows,_G3.FogEnd,_G3.EnvironmentDiffuseScale,_G3.EnvironmentSpecularScale,_G3.Technology=_OLG.GlobalShadows,_OLG.FogEnd,_OLG.EnvironmentDiffuseScale,_OLG.EnvironmentSpecularScale,_OLG.Technology
				for v in pairs(_DPE) do if v and v.Parent then v.Enabled=true end end
				table.clear(_DPE)
			end
		end)
	end)
end

local _PLT=nil
local function _apPing(en)
	_ST.PingOpt=en
	if _PLT then pcall(task.cancel,_PLT) _PLT=nil end
	pcall(function() local s=settings() if s and s:FindFirstChild("Network") then s.Network.IncomingReplicationLag=0 end end)
	if en then
		_PLT=_tt(function()
			while _ST.PingOpt and not _UNL do
				pcall(function()
					local me=_PDC[_LP]
					if me and me.Hrp then _LP.ReplicationFocus=me.Hrp end
					local s=settings()
					if s and s:FindFirstChild("Network") then s.Network.IncomingReplicationLag=0 end
				end)
				task.wait(1.5)
			end
		end)
	else
		pcall(function() _LP.ReplicationFocus=nil end)
	end
end

_UI.ToggleEspBox=_UI.TabVisuals:Toggle({Title=_L("EspBox"),Value=false,Callback=function(v) if not _LCG then _ST.EspBox=v _updEsp() end end})
_UI.PickerEspBoxColor=_UI.TabVisuals:Colorpicker({Title=_L("EspBoxColor"),Default=_ST.EspBoxColor,Callback=function(c) if not _LCG then _ST.EspBoxColor=c _updEsp() end end})
_UI.ToggleShowNicknameEsp=_UI.TabVisuals:Toggle({Title=_L("ShowNicknameEsp"),Value=true,Callback=function(v) if not _LCG then _ST.ShowNicknameEsp=v _updEsp() end end})
_UI.ToggleShowHpEsp=_UI.TabVisuals:Toggle({Title=_L("ShowHpEsp"),Value=true,Callback=function(v) if not _LCG then _ST.ShowHpEsp=v _updEsp() end end})
_UI.ToggleShowGunEsp=_UI.TabVisuals:Toggle({Title=_L("ShowGunEsp"),Value=true,Callback=function(v) if not _LCG then _ST.ShowGunEsp=v _updEsp() end end})
_UI.PickerTextEspColor=_UI.TabVisuals:Colorpicker({Title=_L("TextEspColor"),Default=_WHT,Callback=function(c) if not _LCG then _ST.TextEspColor=c _updEsp() end end})
_UI.ToggleSpectatorList=_UI.TabVisuals:Toggle({Title=_L("SpectatorList"),Value=false,Callback=function(v) if not _LCG then _ST.SpectatorList=v _updSpec() end end})
_UI.ToggleLines=_UI.TabVisuals:Toggle({Title=_L("Lines"),Value=false,Callback=function(v) if not _LCG then _ST.Lines=v _updLn() end end})
_UI.PickerLinesColor=_UI.TabVisuals:Colorpicker({Title=_L("LinesColor"),Default=_ST.LinesColor,Callback=function(c) if not _LCG then _ST.LinesColor=c _updLn() end end})
_UI.SliderLinesDistance=_UI.TabVisuals:Slider({Title=_L("LinesDistance"),Step=1,Value={Min=50,Max=200,Default=100},Callback=function(v) if not _LCG then _ST.LinesDistance=math.clamp(math.floor((tonumber(v) or 100)+0.5),50,200) _updLn() end end})
_UI.ToggleRealCrosshair=_UI.TabVisuals:Toggle({Title=_L("ShowRealCrosshair"),Value=false,Callback=function(v) if not _LCG then _ST.ShowRealCrosshair=v if not v then _RCG.Enabled=false end end end})
_UI.PickerRealCrosshairColor=_UI.TabVisuals:Colorpicker({Title=_L("CrosshairColor"),Default=_ST.CrosshairColor,Callback=function(c) if not _LCG then _ST.CrosshairColor=c _updRCh() end end})
_UI.SliderCrosshairSize=_UI.TabVisuals:Slider({Title=_L("CrosshairSize"),Step=1,Value={Min=4,Max=40,Default=13},Callback=function(v) if not _LCG then _ST.CrosshairSize=math.clamp(tonumber(v) or 13,4,40) _updRCh() end end})
_UI.SliderCrosshairSpeed=_UI.TabVisuals:Slider({Title=_L("CrosshairSpeed"),Step=1,Value={Min=1,Max=30,Default=8},Callback=function(v) if not _LCG then _ST.CrosshairSpeed=math.clamp(tonumber(v) or 8,1,30) end end})
_UI.SliderCrosshairThickness=_UI.TabVisuals:Slider({Title=_L("CrosshairThickness"),Step=1,Value={Min=1,Max=10,Default=3},Callback=function(v) if not _LCG then _ST.CrosshairThickness=math.clamp(tonumber(v) or 3,1,10) _updRCh() end end})
_UI.SliderTimeOfDay=_UI.TabVisuals:Slider({Title=_L("TimeOfDay"),Step=1,Value={Min=0,Max=24,Default=_ST.TimeOfDay},Callback=function(v) if not _LCG then local val=math.clamp(math.floor((tonumber(v) or 14)+0.5),0,24) _ST.TimeOfDay=val _TCU=true _G3.ClockTime=val end end})
_UI.ToggleFpsBoost=_UI.TabVisuals:Toggle({Title=_L("FpsBoost"),Value=false,Callback=function(v) if not _LCG then _apFps(v) end end})
_UI.TogglePingOpt=_UI.TabVisuals:Toggle({Title=_L("PingOpt"),Value=false,Callback=function(v) if not _LCG then _apPing(v) end end})

-- Misc Tab
_UI.ToggleSpinbot=_UI.TabMisc:Toggle({Title=_L("Spinbot"),Value=false,Callback=function(v) if not _LCG then _ST.Spinbot=v end end})
_UI.SliderSpinSpeed=_UI.TabMisc:Slider({Title=_L("SpinSpeed"),Step=1,Value={Min=1,Max=200,Default=50},Callback=function(v) if not _LCG then _ST.SpinSpeed=tonumber(v) or 50 end end})
_UI.BtnInfiniteYield=_UI.TabMisc:Button({Title=_L("InfiniteYield"),Callback=function()
	if _IYI then pcall(function() _WUI:Notify({Title="Litvin",Content=_L("IYOnce"),Duration=2.5}) end) return end
	_IYI=true
	pcall(function() _WUI:Notify({Title="Litvin",Content=_L("IYDone"),Duration=2.5}) end)
	task.spawn(function() local s=_http("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source",4) if s then pcall(function() loadstring(s)() end) end end)
end})
_UI.ToggleCustomCrosshair=_UI.TabMisc:Toggle({Title=_L("CustomCrosshair"),Value=false,Callback=function(v) if not _LCG then _apCCh(v) end end})
_UI.ToggleSpinCustomCh=_UI.TabMisc:Toggle({Title=_L("SpinCustomCrosshair"),Value=false,Callback=function(v) if not _LCG then _ST.SpinCustomCrosshair=v if not v then _CCH.Rotation=0 end end end})
_UI.PickerCustomChColor=_UI.TabMisc:Colorpicker({Title=_L("CustomChColor"),Default=_ST.CustomChColor,Callback=function(c) if not _LCG then _ST.CustomChColor=c _updCCh() end end})
_UI.SliderCustomChSize=_UI.TabMisc:Slider({Title=_L("CustomChSize"),Step=1,Value={Min=4,Max=40,Default=13},Callback=function(v) if not _LCG then _ST.CustomChSize=math.clamp(tonumber(v) or 13,4,40) _updCCh() end end})
_UI.SliderCustomChSpeed=_UI.TabMisc:Slider({Title=_L("CustomChSpeed"),Step=1,Value={Min=0,Max=30,Default=8},Callback=function(v) if not _LCG then _ST.CustomChSpeed=math.clamp(tonumber(v) or 8,0,30) end end})
_UI.SliderCustomChThick=_UI.TabMisc:Slider({Title=_L("CustomChThick"),Step=1,Value={Min=1,Max=10,Default=3},Callback=function(v) if not _LCG then _ST.CustomChThick=math.clamp(tonumber(v) or 3,1,10) _updCCh() end end})

_UI.ToggleHitsounds=nil
_UI.DropSoundsType=_UI.TabMisc:Dropdown({Title=_L("SoundsType"),Values={"Hitsound","Deadsound"},Value="Hitsound",Callback=function(v)
	if not _LCG then _ST.SoundsType=v if _UI.ToggleHitsounds then pcall(function() _UI.ToggleHitsounds:SetTitle(v=="Deadsound" and "Deadsounds" or "Hitsounds") end) end end
end})
_UI.ToggleHitsounds=_UI.TabMisc:Toggle({Title="Hitsounds",Value=false,Callback=function(v) if not _LCG then _ST.Hitsounds=v end end})
_UI.DropHitsoundType=_UI.TabMisc:Dropdown({Title=_L("HitsoundType"),Values={"Neverlose","Skeet","Rust"},Value="Neverlose",Callback=function(v) if not _LCG then _ST.HitsoundType=v end end})
_UI.SliderSoundVolume=_UI.TabMisc:Slider({Title=_L("SoundVolume"),Step=1,Value={Min=1,Max=10,Default=3},Callback=function(v) if not _LCG then _ST.SoundVolume=math.clamp(math.floor((tonumber(v) or 3)+0.5),1,10) end end})

-- Player Tab
_UI.SliderFlySpeed=_UI.TabPlayer:Slider({Title=_L("FlySpeed"),Step=1,Value={Min=10,Max=150,Default=50},Callback=function(v) if not _LCG then _ST.FlySpeed=math.clamp(math.floor((tonumber(v) or 50)+0.5),10,150) end end})
_UI.ToggleFly=_UI.TabPlayer:Toggle({Title=_L("Fly"),Value=false,Callback=function(v) if not _LCG then _apFly(v) end end})
_UI.ToggleInfiniteJump=_UI.TabPlayer:Toggle({Title=_L("InfiniteJump"),Value=false,Callback=function(v) if not _LCG then _ST.InfiniteJump=v end end})
_UI.ToggleNoclip=_UI.TabPlayer:Toggle({Title=_L("Noclip"),Value=false,Callback=function(v) if not _LCG then _apNoc(v) end end})

-- Configs & Settings
local _CF,_SCN,_ICN,_MC="Litvin_Configs","default","default",{}
local function _ensCF() pcall(function() if type(isfolder)=="function" and type(makefolder)=="function" and not isfolder(_CF) then makefolder(_CF) end end) end
local function _sCol(c) return {math.floor(c.R*255+0.5),math.floor(c.G*255+0.5),math.floor(c.B*255+0.5)} end
local function _dCol(t,fb)
	if type(t)=="table" and #t>=3 then
		local r,g,b=tonumber(t[1]) or 255,tonumber(t[2]) or 255,tonumber(t[3]) or 255
		if r<=1 and g<=1 and b<=1 and (r>0 or g>0 or b>0) then return Color3.new(math.clamp(r,0,1),math.clamp(g,0,1),math.clamp(b,0,1)) end
		return Color3.fromRGB(math.clamp(math.floor(r+0.5),0,255),math.clamp(math.floor(g+0.5),0,255),math.clamp(math.floor(b+0.5),0,255))
	end
	return fb
end
local function _getCL()
	local nm,sn={},{}
	pcall(function()
		if type(listfiles)=="function" and type(isfolder)=="function" and isfolder(_CF) then
			local fl=listfiles(_CF)
			if type(fl)=="table" then for _,f in ipairs(fl) do local b=tostring(f):match("([^/\\]+)%.json$") if b and not sn[b] then sn[b]=true table.insert(nm,b) end end end
		end
	end)
	for k in pairs(_MC) do if not sn[k] then sn[k]=true table.insert(nm,k) end end
	if #nm==0 then table.insert(nm,"default") end
	return nm
end
local function _setUI(el,vl)
	if not el then return end
	pcall(function()
		if type(el.Set)=="function" then el:Set(vl)
		elseif type(el.Select)=="function" then el:Select(vl)
		elseif type(el.Update)=="function" then el:Update(vl) end
	end)
end
local function _refCD()
	if _UI.DropConfigs and type(_UI.DropConfigs.Refresh)=="function" then
		local pv=_LCG _LCG=true
		pcall(function()
			local l=_getCL() _UI.DropConfigs:Refresh(l)
			local f=false for _,n in ipairs(l) do if n==_SCN then f=true break end end
			if not f and l[1] then _SCN=l[1] end
		end)
		_LCG=pv
	end
end
local function _svCfg(nm)
	if not nm or nm=="" then nm="default" end
	local pl={} for k,v in pairs(_ST) do pl[k]=(typeof(v)=="Color3") and _sCol(v) or v end
	local okE,enc=pcall(function() return _G5:JSONEncode(pl) end)
	if not okE then return end
	_MC[nm]=enc _SCN=nm
	task.spawn(function() _ensCF() pcall(function() if type(writefile)=="function" then writefile(_CF.."/"..nm..".json",enc) end end) _refCD() end)
end

local _apLang
local function _ldCfg(nm)
	if _LCG or _UNL then return end
	nm=(nm and nm~="") and nm or _SCN
	if not nm or nm=="" then return end
	_SCN=nm _LCG=true
	task.spawn(function()
		if (tick()-_SST)<0.2 then task.wait(0.2) end
		pcall(function()
			local raw=_MC[nm]
			if not raw then pcall(function() if type(readfile)=="function" and type(isfile)=="function" then local p=_CF.."/"..nm..".json" if isfile(p) then raw=readfile(p) end end end) end
			if type(raw)~="string" or raw=="" then return end
			local ok,dt=pcall(function() return _G5:JSONDecode(raw) end)
			if not ok or type(dt)~="table" then return end

			_ST.SilentMode=(dt.SilentMode=="Torso") and "Torso" or "Head"
			_ST.HitChance=math.clamp(tonumber(dt.HitChance) or 100,1,100)
			_ST.SilentAimPrediction=(dt.SilentAimPrediction==true)
			_ST.PredictionAmount=math.clamp(tonumber(dt.PredictionAmount) or 14,1,40)
			_ST.ShowCircle=(dt.ShowCircle==true) _SCG.Enabled=_ST.ShowCircle
			_ST.CircleColor=_dCol(dt.CircleColor,_WHT)
			_ST.CircleFill=math.clamp(tonumber(dt.CircleFill) or 14,0,100)
			_ST.CircleRadius=math.clamp(tonumber(dt.CircleRadius) or 100,20,400)
			_updCirc()
			_ST.NoRecoil=(dt.NoRecoil==true)
			_ST.SilentAim=(dt.SilentAim==true)
			if not _ST.SilentAim then _CTRG,_CTP,_CTPOS,_CTD,_LRT=nil,nil,nil,0,nil _RCG.Enabled=false end

			_ST.EspBoxColor=_dCol(dt.EspBoxColor,_ST.EspBoxColor)
			_ST.TextEspColor=_dCol(dt.TextEspColor,_WHT)
			_ST.ShowNicknameEsp=(dt.ShowNicknameEsp==nil) and true or (dt.ShowNicknameEsp==true)
			_ST.ShowHpEsp=(dt.ShowHpEsp==nil) and true or (dt.ShowHpEsp==true)
			_ST.ShowGunEsp=(dt.ShowGunEsp==nil) and true or (dt.ShowGunEsp==true)
			_ST.EspBox=(dt.EspBox==true) _updEsp()
			_ST.SpectatorList=(dt.SpectatorList==true) _updSpec()

			_ST.LinesColor=_dCol(dt.LinesColor,_ST.LinesColor)
			_ST.LinesDistance=math.clamp(math.floor((tonumber(dt.LinesDistance) or 100)+0.5),50,200)
			_ST.Lines=(dt.Lines==true) _updLn()

			_ST.CrosshairColor=_dCol(dt.CrosshairColor,_ST.CrosshairColor)
			_ST.CrosshairSize=math.clamp(tonumber(dt.CrosshairSize) or 13,4,40)
			_ST.CrosshairSpeed=math.clamp(tonumber(dt.CrosshairSpeed) or 8,1,30)
			_ST.CrosshairThickness=math.clamp(tonumber(dt.CrosshairThickness) or 3,1,10)
			_ST.ShowRealCrosshair=(dt.ShowRealCrosshair==true)
			if not _ST.ShowRealCrosshair then _RCG.Enabled=false end
			_updRCh()

			if dt.TimeOfDay~=nil then _ST.TimeOfDay=math.clamp(math.floor((tonumber(dt.TimeOfDay) or _ST.TimeOfDay)+0.5),0,24) _TCU=true _G3.ClockTime=_ST.TimeOfDay end
			_ST.SpinSpeed=math.clamp(tonumber(dt.SpinSpeed) or 50,1,200)
			_ST.Spinbot=(dt.Spinbot==true)

			_ST.CustomChColor=_dCol(dt.CustomChColor,_ST.CustomChColor)
			_ST.CustomChSize=math.clamp(tonumber(dt.CustomChSize) or 13,4,40)
			_ST.CustomChSpeed=math.clamp(tonumber(dt.CustomChSpeed) or 8,0,30)
			_ST.CustomChThick=math.clamp(tonumber(dt.CustomChThick) or 3,1,10)
			_ST.SpinCustomCrosshair=(dt.SpinCustomCrosshair==true)
			_updCCh() _apCCh(dt.CustomCrosshair==true)

			_ST.FlySpeed=math.clamp(math.floor((tonumber(dt.FlySpeed) or 50)+0.5),10,150)
			_ST.InfiniteJump=(dt.InfiniteJump==true)
			_apNoc(dt.NoclipEnabled==true) _apFly(dt.FlyEnabled==true)

			_ST.SoundsType=(dt.SoundsType=="Deadsound") and "Deadsound" or "Hitsound"
			_ST.Hitsounds=(dt.Hitsounds==true)
			_ST.HitsoundType=(_HSIDS[dt.HitsoundType] and dt.HitsoundType) or "Neverlose"
			_ST.SoundVolume=math.clamp(math.floor((tonumber(dt.SoundVolume) or 3)+0.5),1,10)

			local nFB=(dt.FpsBoost==true) if _ST.FpsBoost~=nFB then _apFps(nFB) end
			local nPO=(dt.PingOpt==true) if _ST.PingOpt~=nPO then _apPing(nPO) end
			if type(dt.Language)=="string" and _LNG[dt.Language] and _ST.Language~=dt.Language then _ST.Language=dt.Language if _apLang then _apLang() end end

			_setUI(_UI.ToggleSilentAim,_ST.SilentAim) _setUI(_UI.DropSilentMode,_ST.SilentMode) _setUI(_UI.SliderHitChance,_ST.HitChance)
			_setUI(_UI.ToggleSilentAimPrediction,_ST.SilentAimPrediction) _setUI(_UI.SliderPredictionAmount,_ST.PredictionAmount)
			_setUI(_UI.ToggleShowCircle,_ST.ShowCircle) _setUI(_UI.SliderCircleFill,_ST.CircleFill) _setUI(_UI.SliderCircleSize,_ST.CircleRadius) _setUI(_UI.ToggleNoRecoil,_ST.NoRecoil)
			task.wait()
			_setUI(_UI.ToggleEspBox,_ST.EspBox) _setUI(_UI.ToggleShowNicknameEsp,_ST.ShowNicknameEsp) _setUI(_UI.ToggleShowHpEsp,_ST.ShowHpEsp) _setUI(_UI.ToggleShowGunEsp,_ST.ShowGunEsp)
			_setUI(_UI.ToggleSpectatorList,_ST.SpectatorList) _setUI(_UI.ToggleLines,_ST.Lines) _setUI(_UI.SliderLinesDistance,_ST.LinesDistance)
			_setUI(_UI.SliderCrosshairSize,_ST.CrosshairSize) _setUI(_UI.SliderCrosshairSpeed,_ST.CrosshairSpeed) _setUI(_UI.SliderCrosshairThickness,_ST.CrosshairThickness)
			_setUI(_UI.ToggleRealCrosshair,_ST.ShowRealCrosshair) _setUI(_UI.SliderTimeOfDay,_ST.TimeOfDay) _setUI(_UI.ToggleFpsBoost,_ST.FpsBoost) _setUI(_UI.TogglePingOpt,_ST.PingOpt)
			task.wait()
			_setUI(_UI.SliderSpinSpeed,_ST.SpinSpeed) _setUI(_UI.ToggleSpinbot,_ST.Spinbot) _setUI(_UI.ToggleCustomCrosshair,_ST.CustomCrosshair)
			_setUI(_UI.ToggleSpinCustomCh,_ST.SpinCustomCrosshair) _setUI(_UI.SliderCustomChSize,_ST.CustomChSize) _setUI(_UI.SliderCustomChSpeed,_ST.CustomChSpeed) _setUI(_UI.SliderCustomChThick,_ST.CustomChThick)
			_setUI(_UI.DropSoundsType,_ST.SoundsType)
			pcall(function() _UI.ToggleHitsounds:SetTitle(_ST.SoundsType=="Deadsound" and "Deadsounds" or "Hitsounds") end)
			_setUI(_UI.DropHitsoundType,_ST.HitsoundType) _setUI(_UI.SliderSoundVolume,_ST.SoundVolume) _setUI(_UI.ToggleHitsounds,_ST.Hitsounds)
			task.wait()
			_setUI(_UI.SliderFlySpeed,_ST.FlySpeed) _setUI(_UI.ToggleFly,_ST.FlyEnabled) _setUI(_UI.ToggleInfiniteJump,_ST.InfiniteJump) _setUI(_UI.ToggleNoclip,_ST.NoclipEnabled)
			task.wait()
			local tc=_dCol(dt.ThemeColor,_ST.ThemeColor)
			if not _cEq(_ST.ThemeColor,tc) then _apTheme(tc) end
		end)
		_LCG=false
	end)
end

local function _dlCfg(nm)
	if not nm or nm=="" then return end
	_MC[nm]=nil
	pcall(function() if type(delfile)=="function" and type(isfile)=="function" then local p=_CF.."/"..nm..".json" if isfile(p) then delfile(p) end end end)
	_refCD()
end

_UI.DropLanguage=_UI.TabSettings:Dropdown({Title=_L("LangTitle"),Values={"Русский","English","العربية","中文","한국어"},Value="Русский",Callback=function(v) if not _LCG and _LNG[v] then _ST.Language=v if _apLang then _apLang() end end end})
_UI.PickerThemeColor=_UI.TabSettings:Colorpicker({Title=_L("ThemeColor"),Default=_ST.ThemeColor,Callback=function(c) if not _LCG then _apTheme(c) end end})
_UI.InputCfg=_UI.TabSettings:Input({Title=_L("ConfigName"),Placeholder="default",Callback=function(t) if t and t~="" then _ICN=t end end})
_UI.DropConfigs=_UI.TabSettings:Dropdown({Title=_L("SelectConfig"),Values=_getCL(),Value=_getCL()[1] or "default",Callback=function(v) _SCN=v end})
_UI.BtnSaveCfg=_UI.TabSettings:Button({Title=_L("SaveCfg"),Callback=function() _svCfg(_ICN) end})
_UI.BtnLoadCfg=_UI.TabSettings:Button({Title=_L("LoadCfg"),Callback=function() _ldCfg(_SCN) end})
_UI.BtnDeleteCfg=_UI.TabSettings:Button({Title=_L("DeleteCfg"),Callback=function() _dlCfg(_SCN) end})

local function _unld()
	if _UNL then return end
	_UNL=true
	_ST.SilentAim,_ST.SilentAimPrediction,_ST.ShowCircle,_ST.EspBox,_ST.SpectatorList,_ST.Lines,_ST.ShowRealCrosshair,_ST.Spinbot,_ST.NoRecoil,_ST.Hitsounds,_ST.CustomCrosshair,_ST.SpinCustomCrosshair,_ST.FlyEnabled,_ST.InfiniteJump,_ST.NoclipEnabled=false,false,false,false,false,false,false,false,false,false,false,false,false,false,false
	for _,c in ipairs(_CNS) do pcall(function() c:Disconnect() end) end table.clear(_CNS)
	for _,cn in ipairs(_LTC) do pcall(function() cn:Disconnect() end) end table.clear(_LTC)
	for p in pairs(_PCN) do _clrPC(p) end
	for _,t in ipairs(_THR) do pcall(task.cancel,t) end table.clear(_THR)
	for _,p in ipairs(_G1:GetPlayers()) do _rmEsp(p) _rmLn(p) end
	table.clear(_PDC)
	_rstNoc() _hdCh(false)
	pcall(function() local h=_LP.Character and _LP.Character:FindFirstChildOfClass("Humanoid") if h then h.PlatformStand=false end end)
	if _ST.FpsBoost then _apFps(false) end
	if _ST.PingOpt then _apPing(false) end
	if _TCU then pcall(function() _G3.ClockTime=_ICT end) end
	for _,g in ipairs({_SCG,_EBG,_SPG,_LNGUI,_RCG,_CCG}) do pcall(function() if g and g.Parent then g:Destroy() end end) end
	pcall(function() _WIN:Destroy() end)
end
_UI.BtnUnload=_UI.TabSettings:Button({Title=_L("Unload"),Callback=_unld})

_apLang=function()
	_updMain()
	pcall(function() _UI.TabMain:SetTitle(_L("Main")) end)
	pcall(function() _UI.TabCombat:SetTitle(_L("Combat")) end)
	pcall(function() _UI.TabVisuals:SetTitle(_L("Visuals")) end)
	pcall(function() _UI.TabMisc:SetTitle(_L("Misc")) end)
	pcall(function() _UI.TabPlayer:SetTitle(_L("Player")) end)
	pcall(function() _UI.TabSettings:SetTitle(_L("Settings")) end)
	pcall(function() _UI.ToggleSilentAim:SetTitle(_L("SilentAim")) end)
	pcall(function() _UI.DropSilentMode:SetTitle(_L("SilentMode")) end)
	pcall(function() _UI.SliderHitChance:SetTitle(_L("HitChance")) end)
	pcall(function() _UI.ToggleSilentAimPrediction:SetTitle(_L("SilentAimPrediction")) end)
	pcall(function() _UI.SliderPredictionAmount:SetTitle(_L("PredictionAmount")) end)
	pcall(function() _UI.ToggleShowCircle:SetTitle(_L("ShowCircle")) end)
	pcall(function() _UI.PickerCircleColor:SetTitle(_L("CircleColor")) end)
	pcall(function() _UI.SliderCircleFill:SetTitle(_L("CircleFill")) end)
	pcall(function() _UI.SliderCircleSize:SetTitle(_L("CircleSize")) end)
	pcall(function() _UI.ToggleNoRecoil:SetTitle(_L("NoRecoil")) end)
	pcall(function() _UI.ToggleEspBox:SetTitle(_L("EspBox")) end)
	pcall(function() _UI.PickerEspBoxColor:SetTitle(_L("EspBoxColor")) end)
	pcall(function() _UI.ToggleShowNicknameEsp:SetTitle(_L("ShowNicknameEsp")) end)
	pcall(function() _UI.ToggleShowHpEsp:SetTitle(_L("ShowHpEsp")) end)
	pcall(function() _UI.ToggleShowGunEsp:SetTitle(_L("ShowGunEsp")) end)
	pcall(function() _UI.PickerTextEspColor:SetTitle(_L("TextEspColor")) end)
	pcall(function() _UI.ToggleSpectatorList:SetTitle(_L("SpectatorList")) end)
	pcall(function() _UI.ToggleLines:SetTitle(_L("Lines")) end)
	pcall(function() _UI.PickerLinesColor:SetTitle(_L("LinesColor")) end)
	pcall(function() _UI.SliderLinesDistance:SetTitle(_L("LinesDistance")) end)
	pcall(function() _UI.ToggleRealCrosshair:SetTitle(_L("ShowRealCrosshair")) end)
	pcall(function() _UI.PickerRealCrosshairColor:SetTitle(_L("CrosshairColor")) end)
	pcall(function() _UI.SliderCrosshairSize:SetTitle(_L("CrosshairSize")) end)
	pcall(function() _UI.SliderCrosshairSpeed:SetTitle(_L("CrosshairSpeed")) end)
	pcall(function() _UI.SliderCrosshairThickness:SetTitle(_L("CrosshairThickness")) end)
	pcall(function() _UI.SliderTimeOfDay:SetTitle(_L("TimeOfDay")) end)
	pcall(function() _UI.ToggleFpsBoost:SetTitle(_L("FpsBoost")) end)
	pcall(function() _UI.TogglePingOpt:SetTitle(_L("PingOpt")) end)
	pcall(function() _UI.ToggleSpinbot:SetTitle(_L("Spinbot")) end)
	pcall(function() _UI.SliderSpinSpeed:SetTitle(_L("SpinSpeed")) end)
	pcall(function() _UI.BtnInfiniteYield:SetTitle(_L("InfiniteYield")) end)
	pcall(function() _UI.ToggleCustomCrosshair:SetTitle(_L("CustomCrosshair")) end)
	pcall(function() _UI.ToggleSpinCustomCh:SetTitle(_L("SpinCustomCrosshair")) end)
	pcall(function() _UI.PickerCustomChColor:SetTitle(_L("CustomChColor")) end)
	pcall(function() _UI.SliderCustomChSize:SetTitle(_L("CustomChSize")) end)
	pcall(function() _UI.SliderCustomChSpeed:SetTitle(_L("CustomChSpeed")) end)
	pcall(function() _UI.SliderCustomChThick:SetTitle(_L("CustomChThick")) end)
	pcall(function() _UI.SliderFlySpeed:SetTitle(_L("FlySpeed")) end)
	pcall(function() _UI.ToggleFly:SetTitle(_L("Fly")) end)
	pcall(function() _UI.ToggleInfiniteJump:SetTitle(_L("InfiniteJump")) end)
	pcall(function() _UI.ToggleNoclip:SetTitle(_L("Noclip")) end)
	pcall(function() _UI.DropSoundsType:SetTitle(_L("SoundsType")) end)
	pcall(function() _UI.ToggleHitsounds:SetTitle(_ST.SoundsType=="Deadsound" and "Deadsounds" or "Hitsounds") end)
	pcall(function() _UI.DropHitsoundType:SetTitle(_L("HitsoundType")) end)
	pcall(function() _UI.SliderSoundVolume:SetTitle(_L("SoundVolume")) end)
	pcall(function() _UI.DropLanguage:SetTitle(_L("LangTitle")) end)
	pcall(function() _UI.PickerThemeColor:SetTitle(_L("ThemeColor")) end)
	pcall(function() _UI.InputCfg:SetTitle(_L("ConfigName")) end)
	pcall(function() _UI.DropConfigs:SetTitle(_L("SelectConfig")) end)
	pcall(function() _UI.BtnSaveCfg:SetTitle(_L("SaveCfg")) end)
	pcall(function() _UI.BtnLoadCfg:SetTitle(_L("LoadCfg")) end)
	pcall(function() _UI.BtnDeleteCfg:SetTitle(_L("DeleteCfg")) end)
	pcall(function() _UI.BtnUnload:SetTitle(_L("Unload")) end)
end

_tc(_G1.PlayerRemoving:Connect(function(plr)
	_clrPC(plr) _rmEsp(plr) _rmLn(plr) _PDC[plr]=nil _LDBM[plr]=nil
	if _CTRG==plr then _CTRG,_CTP,_CTPOS,_CTD=nil,nil,nil,0 end
end))

local _LCL,_CHA,_CCA,_LST=nil,0,0,0
_tc(_G2.RenderStepped:Connect(function(rDt)
	if _UNL then return end
	local dt=math.min(rDt,0.05)
	_FC=_FC+1
	local now=tick()
	if (now-_LFC)>=0.5 then _FPS=math.floor(_FC/(now-_LFC)+0.5) _FC=0 _LFC=now end

	local cam=workspace.CurrentCamera
	if _ST.SilentAim and cam then
		local plr,tp,tpart,dist=_getCl()
		_CTRG,_CTP,_CTPOS,_CTD=plr,tpart,tp,dist or 0
		if plr then
			if plr~=_LRT then _LRT=plr _evalHC(true) end
			if tp and _evalHC(false) then
				cam.CFrame=cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position,tp),0.45)
			end
		else
			_LRT=nil
		end
	else
		_CTRG,_CTP,_CTPOS,_CTD,_LRT=nil,nil,nil,0,nil
	end

	if _ST.NoRecoil and cam and _IFI then
		local cl=cam.CFrame.LookVector
		if _LCL and not _ST.SilentAim then
			local md=_G6:GetMouseDelta()
			local dy=cl.Y-_LCL.Y
			if dy>0.003 and dy<0.22 and md.Y>-1.5 then
				local fy=Vector3.new(cl.X,0,cl.Z)
				if fy.Magnitude>0.001 then
					local cy=math.clamp(_LCL.Y,-0.98,0.98)
					local hs=math.sqrt(math.max(0,1-(cy*cy)))
					local rl=(fy.Unit*hs+Vector3.new(0,cy,0)).Unit
					cam.CFrame=cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position,cam.CFrame.Position+rl),0.6)
				end
			end
		end
		_LCL=cam.CFrame.LookVector
	else
		_LCL=cam and cam.CFrame.LookVector or nil
	end

	if _ST.CustomCrosshair then
		if not _CCG.Enabled then _CCG.Enabled=true end
		if _ST.SpinCustomCrosshair and _ST.CustomChSpeed>0 then
			_CCA=(_CCA+(dt*_ST.CustomChSpeed*45))%360
			_CCH.Rotation=_CCA
		elseif _CCA~=0 then
			_CCA=0 _CCH.Rotation=0
		end
	elseif _CCG.Enabled then
		_CCG.Enabled=false _CCA=0 _CCH.Rotation=0
	end

	if _ST.ShowRealCrosshair and _ST.SilentAim and _CTP and _CTP.Parent and cam then
		local twp=_CTPOS or _CTP.Position
		local sp,on=cam:WorldToViewportPoint(twp)
		if on and sp.Z>0.1 then
			_CHA=(_CHA+(dt*_ST.CrosshairSpeed*45))%360
			_RCH.Position=UDim2.fromOffset(sp.X,sp.Y)
			_RCH.Rotation=_CHA
			_RCG.Enabled=true
		else
			_RCG.Enabled=false
		end
	elseif _RCG.Enabled then
		_RCG.Enabled=false
	end

	_updEsp()
	_updLn()
	if (now-_LST)>=0.45 then
		_LST=now
		if _ST.SpectatorList then _updSpec() end
	end
end))

_tc(_G2.Heartbeat:Connect(function(rDt)
	if _UNL then return end
	local dt=math.min(rDt,0.05)
	if _TCU and _G3.ClockTime~=_ST.TimeOfDay then _G3.ClockTime=_ST.TimeOfDay end

	local me=_PDC[_LP]
	local ch=me and me.Char or _LP.Character
	if not ch then return end
	local hrp=me and me.Hrp or ch:FindFirstChild("HumanoidRootPart")
	local hum=me and me.Hum or ch:FindFirstChildOfClass("Humanoid")

	if _ST.FlyEnabled and hrp and hum and hum.Health>0 then
		_wFA=true
		local cam=workspace.CurrentCamera
		local md=hum.MoveDirection
		local vel=Vector3.zero
		if cam and md.Magnitude>0.01 then
			local cl=cam.CFrame.LookVector
			local cr=cam.CFrame.RightVector
			local fl=Vector3.new(cl.X,0,cl.Z) fl=(fl.Magnitude>0.001) and fl.Unit or Vector3.zero
			local fr=Vector3.new(cr.X,0,cr.Z) fr=(fr.Magnitude>0.001) and fr.Unit or Vector3.zero
			local des=(cl*md:Dot(fl)+fr*md:Dot(fr))
			if des.Magnitude>0.001 then vel=vel+des.Unit*math.min(des.Magnitude,1)*_ST.FlySpeed end
		end
		if _G6:IsKeyDown(Enum.KeyCode.Space) or hum.Jump then vel=vel+Vector3.new(0,_ST.FlySpeed,0) end
		if _G6:IsKeyDown(Enum.KeyCode.LeftControl) or _G6:IsKeyDown(Enum.KeyCode.C) then vel=vel-Vector3.new(0,_ST.FlySpeed,0) end
		pcall(function() hum.PlatformStand=true hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero hrp.CFrame=hrp.CFrame+(vel*dt) end)
	elseif _wFA then
		_wFA=false
		pcall(function() if hrp then hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero end if hum then hum.PlatformStand=false hum:ChangeState(Enum.HumanoidStateType.GettingUp) end end)
	end

	if _ST.Spinbot and hrp and hum and hum.Health>0 then
		hrp.CFrame=hrp.CFrame*CFrame.Angles(0,math.rad(_ST.SpinSpeed),0)
	end
end))
]]

local _0xENC={};for _i=1,#_0xSRC do _0xENC[_i]=_0xE(_0xSRC:byte(_i),73) end
local _0xRUN=_0xB(_0xF(_0xENC,73))
if _0xRUN then _0xRUN() end
