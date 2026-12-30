Scale = 1
SelectionWidth = 60.0
SelectionHeight = 90
SelectionOffset = { 0.0, -95.0 }
RecessionBox =
{
	Size = { 500, 40 },
	Offset = { -650, 0 },
	AutoCreateDoor = false,
}
--CanFlip = true
WeaponMass = 120.0
HitPoints = 65.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

FireEffect = path .. "/effects/ads_fire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/ads_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
ShellEffect = "effects/shell_eject_sniper.lua"
ReloadEffect = "effects/sniper_reload.lua"
--ReloadEffectOffset = -.5
Projectile = "ads"
BarrelLength = 100.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 40
ReloadTimeIncludesBurst = false
MinFireSpeed = 10000.0
MaxFireSpeed = 10000.1
MinFireRadius = 300.0
MaxFireRadius = 1000.0
MinVisibility = 0.3
MaxVisibilityHeight = 1000
MinFireAngle = -30
MaxFireAngle = 180
MouseSensitivityFactor = 0.0
--IgnorePlatformSlope = true
DefaultFireAngle = 90
KickbackMean = 0
KickbackStdDev = 0
--MouseSensitivityFactor = 0.6
PanDuration = 0
FireStdDev = 0.001
FireStdDevAuto = 0.004
Recoil = 0
MetalFireCost = 100
EnergyFireCost = 1500.0

ShowFireAngle = true
--ShowFireSpeed = true
HasLaserSight = true

LaserScale = 1.2
LaserSightSolid = "laser_sight"
LaserSightDashed = "laser_sight_dashed"

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "ads-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/ads/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "ads-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/ads/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}

Root =
{	
	Name = "Base",
	Angle = 0,
	Pivot = { 0.0, -0.55 },
	PivotOffset = { 0, 0 },
	Sprite = "ads-base",
	UserData = 10,

	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = -45,
			Pivot = { 0.0, -0.1},
			PivotOffset = { 0.3, 0.0 },
			Sprite = "ads-head",
			UserData = 50,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0.0, 0.0 },
					PivotOffset = { 0, 0 },
				},
				{
					Name = "LaserSight",
					Angle = 90,
					Pivot = { 0.00, 0.0 },
					PivotOffset = { 0, 0 },
				},
				{
					Name = "Chamber",
					Angle = 0,
					Pivot = { 0.0, 0.0 },
					PivotOffset = { 0, 0 },
				},
			},
		},
	},
}
