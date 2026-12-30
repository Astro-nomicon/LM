ConstructEffect = path .. "/effects/kolenval.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged.lua"
Scale = 1
SelectionWidth = 67.5
SelectionHeight = 67.5
SelectionOffset = { 0.0, -70.0 }
Mass = 420.0
HitPoints = 300.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 5000.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
DrawBracket = false
DrawBehindTerrain = true
NoReclaim = false
TeamOwned = true
IgnitePlatformOnDestruct = true

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "kolenval-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/kolenval/base" }, mipmap = true, }, },
		},
	},
	{
		Name = "pist",
		States = 
		{
			Normal = { Frames = { { texture = path .. "/devices/kolenval/pist" }, mipmap = true, }, },
		}
	},
	{
		Name = "pist2",
		States = 
		{
			Normal = { Frames = { { texture = path .. "/devices/kolenval/pist2" }, mipmap = true, }, },
		}
	},
}

NodeEffects =
{
	{
		NodeName = "Steam0",
		EffectPath = path .. "/effects/kolenval_kumar.lua",
		Automatic = true,
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.85 },
	PivotOffset = { 0, 0 },
	Sprite = "kolenval-base",
	Scale = 1.5,

	ChildrenBehind =
	{
		{
			Name = "Steam0",
			Angle = 0,
			Pivot = { 0.0, -0.45 },
			PivotOffset = { 0, 0 },
		},
	},
}

dofile(path .. "/utils/createrootporsh.lua")
pivottab = {{ 0.05, 0.155 },{ 0, 0.105 },{ 0, 0.105 },{ -0.05, 0.155 }}
angtab = {155,135,45,25}
for i = 1, 4, 1 do
	table.insert(Root.ChildrenBehind,i,createrootporsh(i, angtab[i], pivottab[i], "pist", 0.4, "pist2", 1))
end
