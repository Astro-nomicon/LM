ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
Scale = 1.0
SelectionWidth = 40.0
SelectionHeight = 40.0
SelectionOffset = { 0.0, -45 }
Mass = 200.0
HitPoints = 55.0
EnergyProductionRate = 22.5
MetalProductionRate = 2.0
EnergyStorageCapacity = 1000.0
MetalStorageCapacity = 200.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
DeviceSplashDamage = 0
DeviceSplashDamageMaxRadius = 0
DeviceSplashDamageDelay = 0
IgnitePlatformOnDestruct = false
StructureSplashDamage = 0
StructureSplashDamageMaxRadius = 0
--DestroyEffect = 
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged.lua"

TeamOwned = true
ClaimsStructures = true

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "core-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/core/base" }, mipmap = true, }, },
		},
	},
	{
		Name = "core-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/core/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}
Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.775 },
	PivotOffset = { 0, 0 },
	Sprite = "core-base",

	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0, -1.25 },
			PivotOffset = {0, 0 },
			Sprite = "core-head",
			UserData = 50,
		},
	},
}
