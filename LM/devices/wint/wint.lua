ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged.lua"
Scale = 1
SelectionWidth = 65.0
SelectionHeight = 65.0
SelectionOffset = { 0.0, -65.5 }
Mass = 100.0
HitPoints = 140.0
EnergyProductionRate = 90
MetalProductionRate = 0.0
EnergyStorageCapacity = 750.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 0.3
MinWindNoCrossFlow = 0
MinWindCrossFlow = 0.4
MaxWindHeight = 0.1
MinTestDistance = 70
MaxTestDistance = 500
MinWindAngle = -10
MaxWindAngle = 10
MaxRotationalSpeed = 10

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "wint-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/wint/base" }, mipmap = true, }, },
		},
	},
	{
		Name = "wint-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/wint/head" }, mipmap = true, }, },
		},
	},
}


NodeEffects =
{
	{
		NodeName = "Head",
		EffectPath = "effects/windturbine_ambient.lua",
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0.195, -0.75 },
	PivotOffset = { -0.195, 0.165 },
	Sprite = "wint-base",

	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0.195, -0.355 },
			PivotOffset = { 0.0, 0.0 },
			Sprite = "wint-head",
			UserData = 50,
		},
	},
}
