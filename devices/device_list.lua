dofile(path .. "/devices/device_util.lua")

DevicesHudNameTab = {"guide","kega","core",
"bobertek","potatobags",
"wint","maxwell","kolenval"
}
DevicesHudNameTab_UP = {["core2"]="core2",["core3"]="core2",["potatobags1"]="potatobags"}
for k,v in pairs(DevicesHudNameTab) do
	table.insert(Sprites, ButtonSprite(v.."-icon", "HUD/"..v, nil, ButtonSpriteBottom, nil, nil, path))
	table.insert(Sprites, DetailSprite(v.."detail", v.."detail", path))
end
for k,v in pairs(DevicesHudNameTab_UP) do
	table.insert(Sprites, DetailSprite(k.."detail", v.."detail", path))
end

--CreateDevice(Enabled,SaveName,FileName,AnimationScript,Prerequisite,PopulationCap,BuildOnGroundOnly,IgnitePlatformOnDestruct,Tech,BuildTimeComplete,MetalCost,EnergyCost,itsUP,where)
CreateDevice(true,	"kega",			nil,	false,	nil,							nil,	false,	false,	false,	60,	100,	200,	false,	"potatobags")
CreateDevice(true,	"guide",		nil,	false,	nil,							1,		false,	false,	false,	3,	0,		0,		false,	"kega")
CreateDevice(true,	"core",			nil,	false,	nil,							5,		false,	false,	false,	30,	200,	1000,	false,	"battery")
CreateDevice(false,	"core2",		"core",	false,	nil,							5,		false,	false,	false,	110,900,	5000,	true,	"core")
CreateDevice(false,	"core3",		"core",	false,	{{"maxwell"},{"kolenval"}},		5,		false,	false,	false,	270,2700,	25000,	true,	"core2")
-- Share the five-slot cap across all three beer tiers.
for _, name in ipairs({ "core", "core2", "core3" }) do
	FindDevice(name).SharePopulationCapWithUpgrades = true
end
COR = FindDevice("core2")
COR.Icon = "core-icon"
COR = FindDevice("core3")
COR.Icon = "core-icon"
CreateDevice(true,	"bobertek",		nil,	false,	{{"core"},{"core2"},{"core3"}},	1,		false,	false,	true,	40,	320,	3800,	false,	"armoury")
CreateDevice(true,	"potatobags",	nil,	false,	"bobertek",						nil,	false,	false,	false,	20,	0,		300,	false,	"sandbags")
DEV = FindDevice("potatobags")
DEV.HasDummy = false
CreateDevice(false,	"potatobags1",	"potatobags",false,nil,							nil,	false,	false,	false,	50,	0,		0,		false,	"sandbags")
CreateDevice(true,	"wint",			nil,	false,	{{"core2"},{"core3"}},			nil,	false,	false,	false,	30,	400,	600,	false,	"turbine")
CreateDevice(true,	"maxwell",		nil,	true,	{{"core2"},{"core3"}},			1,		false,	false,	true,	60,	800,	7500,	false,	"upgrade")
CreateDevice(true,	"kolenval",		nil,	true,	{{"core2"},{"core3"}},			1,		false,	false,	true,	60,	800,	7500,	false,	"maxwell")
--CreateUpgrades(SaveName,Enabled,SaveNameUP,Prerequisite,BuildDuration,MetalCost,EnergyCost)
CreateUpgrades("core",		true,	"core2",			nil,		nil,	nil,	nil)
-- Legacy HUD workaround. core3.UpgradeFrom now makes tier III visible on tier II.
--CreateUpgrades("core",		true,	"core3",			"core3",	nil,	nil,	nil)
CreateUpgrades("sandbags",	true,	"potatobags",		nil,		0.1,	0,		0)
CreateUpgrades("potatobags",false,	"potatobags1",		nil,		0.1,	0,		0)
MarineBruhSystem = FindDevice("potatobags1")
MarineBruhSystem.Icon = "potatobags-icon"
--CreateUpgrades("core2",		true,	"core3",			nil,		nil,	nil,	nil)
local core2 = FindDevice("core2")
local core3 = FindDevice("core3")
core3.UpgradeFrom =
{
	{
		Enabled = true,
		SaveName = core2.SaveName,
		Prerequisite = core3.Prerequisite,
		BuildDuration = core3.BuildTimeComplete - core2.BuildTimeComplete,
		MetalCost = core3.MetalCost - core2.MetalCost,
		EnergyCost = core3.EnergyCost - core2.EnergyCost,
	},
}


