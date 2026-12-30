LMAA =
{
	"bdsm",
	"grotovuhamet",
	"pogreb",			"ogur4ik",
	"ZakvaskaP",
	"fleshbenk",
}
if dlc2Var_Active 
then
	table.insert(LMAA, #LMAA, "pogrebw")
end
for k,v in pairs(LMAA) do
	ShootableProjectile[v] = true
	ShootableProjectile["flaming"..v] = true
	ShootableProjectile["alking"..v] = true
end

VanilaAA =
{
	"mortar",
	"mortar2",
	"missile",
	"missile2",
	"damagedmissile2",

	"rocket",
	"rocketemp",
}
if dlc1Var_Active 
then
	table.insert(VanilaAA, #VanilaAA, "howitzer")
end
if dlc2Var_Active 
then
	table.insert(VanilaAA, #VanilaAA, "bomb")
	table.insert(VanilaAA, #VanilaAA, "paveway")
	table.insert(VanilaAA, #VanilaAA, "turret")
end

for k,v in pairs(VanilaAA) do
	ShootableProjectile["alking"..v] = true
end

data.AntiAirErrorStdDev["potatogun"] = Balance(0, 0)
data.AntiAirOpenDoor["potatogun"] = { ["mortar"] = true, ["missile"] = true,}
data.AntiAirFireProbability["potatogun"] = Balance(1, 1)
AntiAirFireProbabilityHumanAssist["potatogun"] = data.AntiAirFireProbability["potatogun"]