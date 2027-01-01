dofile("ui/uihelper.lua")
dofile("scripts/type.lua")
dofile(path .. "/weapons/weapon_util.lua")

WeaponsHudNameTab = {"bdsmpoon","thruster","ads",
	"potatogun","pogreb","teftelka","zakvaska","ovochechistka",
	"minomet","alkobeam","bolgarka","daki","lopatka","grotovuhamet","fleshbenk","ballunator",
	"boba","antikeram","mandarin","balon"}
for k,v in pairs(WeaponsHudNameTab) do
	table.insert(Sprites, ButtonSprite(v.."-icon", "HUD/"..v, nil, ButtonSpriteBottom, nil, nil, path))
	table.insert(Sprites, DetailSprite(v.."detail", v.."detail", path))
end
WeaponsHudGroupTab = {
	["T0"] = {"bdsmpoon","thruster","ads"},
	["T1"] = {"potatogun","pogreb","teftelka","zakvaska","ovochechistka"},
	["T2"] = {"minomet","alkobeam","bolgarka","daki","lopatka","grotovuhamet","fleshbenk","ballunator"},
	["T3"] = {"boba","antikeram","mandarin","balon"}}
for T,T_tab in pairs(WeaponsHudGroupTab) do
	for k,v in pairs(T_tab) do
		table.insert(Sprites, ButtonSprite(v.."-group", "groups/"..T.."/g-"..v, GroupButtonSpriteBottom, GroupButtonSpriteBottom, nil, nil, path))
	end
end

--CreateWeapon(Enabled,SaveName,FileName,GroupButton,AnimationScript,Prerequisite,PopulationCap,MaxWeaponGroupSize,BuildOnGroundOnly,IgnitePlatformOnDestruct,MaxSpotterAssistance,BuildTimeComplete,MetalCost,EnergyCost,CompatibleGroupTypes,itsUP,where)
----------T0----------
CreateWeapon(		false,"bdsmpoon",	nil,	nil,	false,	nil,nil,nil,false,false,0,45,200,3800,nil,false,{"sniper",1})
CreateWeapon(		true,"thruster",	nil,	nil,	false,	nil,nil,nil,false,false,0,2,20,400,nil,false,{"bdsmpoon",1})
CreateWeapon(		true,"ads",			nil,	nil,	false,	nil,2,	1,	false,false,0,16,100,500,nil,false,{"thruster",1})
ADS = FindWeapon("ads")
ADS.MaxUpAngle = 35
----------T1----------
CreateWeapon(		true,"potatogun",	nil,	nil,	false,	1,	nil,nil,false,false,0,20,200,1400,nil,false,{"ads",1})
CreateWeapon(		true,"pogreb",		nil,	nil,	true,	1,	3,	nil,true,false,0,30,350,2500,nil,false,{"potatogun",1})
if dlc2Var_Active 
then
	POG = FindWeapon("pogreb")
	POG.RequiresLand = true
	POG.RequiresWater = false
	CreateWeapon(	true,	"pogrebw",	"pogreb","pogreb-group",true,	1,	3,	nil,false,false,0,30,350,2500,"pogreb",false,{"potatogun",1})
	POGW = FindWeapon("pogrebw")
	POGW.Icon = "pogreb-icon"
	POGW.Detail = "pogrebdetail"
	POGW.RequiresLand = false
	POGW.RequiresWater = true
	POGW.MinBuildDepth = 10
end
CreateWeapon(		true,"teftelka",	nil,	nil,	false,	1,	nil,nil,false,true,0,18,200,3000,nil,false,{"pogreb",1})
CreateWeapon(		true,"zakvaska",	nil,	nil,	true,	1,	nil,nil,false,false,0,30,350,3000,nil,false,{"teftelka",1})
CreateWeapon(		true,"ovochechistka",nil,	nil,	true,	1,	nil,nil,false,true,0,20,400,1500,nil,false,{"zakvaska",1})
----------T2----------
CreateWeapon(		true,"minomet",		nil,	nil,	false,	2,	3,	nil,false,false,0,20,400,5000,nil,false,{"cannon20mm",0})
MIN = FindWeapon("minomet")
MIN.CanMove = true
CreateWeapon(		true,"alkobeam",	nil,	nil,	false,	2,	nil,nil,false,false,0,40,800,12000,nil,false,{"minomet",1})
if dlc1Var_Active and FindWeapon("buzzsaw") 
then 
	CreateWeapon(	true,"bolgarka",	nil,	nil,	false,	2,	nil,nil,false,false,0,30,600,8000,nil,false,{"alkobeam",1})
end
CreateWeapon(		true,"daki",		nil,	nil,	true,	2,	nil,nil,false,false,0,50,600,10000,nil,false,{"bolgarka",1})
CreateWeapon(		true,"lopatka",		nil,	nil,	false,	21,	nil,nil,false,false,0,40,1000,15000,nil,false,{"daki",1})
CreateWeapon(		true,"grotovuhamet",nil,	nil,	false,	21,	nil,nil,false,false,0,120,1400,11000,nil,false,{"lopatka",1})
CreateWeapon(		true,"fleshbenk",	nil,	nil,	false,	22,	nil,nil,false,true,0,100,1500,5000,nil,false,{"grotovuhamet",1})
CreateWeapon(		true,"ballunator",	nil,	nil,	true,	22,	3,	nil,false,true,0,90,700,12000,nil,false,{"fleshbenk",1})
----------T3----------
CreateWeapon(		true,"boba",		nil,	nil,	false,	3,	nil,nil,false,false,0,240,3500,30000,nil,false,{"laser",1})
CreateWeapon(		true,"mandarin",	nil,	nil,	false,	3,	nil,nil,false,false,0,200,3000,35000,nil,false,{"boba",1})
CreateWeapon(		true,"balon",		nil,	nil,	true,	31,	nil,1,false,false,0,270,4000,25000,nil,false,{"mandarin",1})
CreateWeapon(		true,"antikeram",	nil,	nil,	true,	32,	nil,nil,false,false,0,150,2500,40000,nil,false,{"balon",1})

--[[ FCKNG 7 years 07.07.2024
if dlc2Var_Active 
then
	table.insert(Weapons, IndexOfWeapon("boba")+1,
	{
		Enabled = false,
		SaveName = "chaos_source",
		FileName = path .. "/weapons/chaos_source.lua",
		Icon = nil,
		GroupButton = nil,
		Detail = nil,
		Prerequisite = nil,
		BuildTimeComplete = 0.0,
		ScrapPeriod = 0,
		MetalCost = 0,
		EnergyCost = 0,
		MetalRepairCost = 0,
		EnergyRepairCost = 0,
		SpotterFactor = 0,
		MaxSpotterAssistance = 0,
		MaxUpAngle = StandardMaxUpAngle,
		BuildOnGroundOnly = true,
		RequiresSpotterToFire = false,
		SelectEffect = nil,
		dlc2_BuildAnywhere = true,
		AnimationScript = nil,
	})
end
]]