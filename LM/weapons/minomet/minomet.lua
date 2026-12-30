Scale = 1
SelectionWidth = 53.0
SelectionHeight = 47.0
SelectionOffset = { 0.0, 0.0 }
--[[RecessionBox =
{
	Size = { 500, 40 },
	Offset = { -650, 0 },
	AutoCreateDoor = false,
}]]
--CanFlip = true
WeaponMass = 80.0
HitPoints = 90.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

FireEffect = nil
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/minomet_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
--ShellEffect = "effects/shell_eject_sniper.lua"
ReloadEffect = nil
--ReloadEffectOffset = -.5
Projectile = "minomet1"
BarrelLength = 500.0
MinFireClearance = 300
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 35
ReloadTimeIncludesBurst = false
MinFireSpeed = 1000.0
MaxFireSpeed = 1000.1
--MaxFireClamp = 0.95
MinFireRadius = 300.0
MaxFireRadius = 800.0
MinVisibility = 0.3
MaxVisibilityHeight = 800
MinFireAngle = -179.9999
MaxFireAngle = 179.9999
MouseSensitivityFactor = 0.0
--IgnorePlatformSlope = true
DefaultFireAngle = 90
KickbackMean = 0
KickbackStdDev = 0
--MouseSensitivityFactor = 0.6
PanDuration = 0
FireStdDev = 0.001
FireStdDevAuto = 0.004
Recoil = 1000
MetalFireCost = 20
EnergyFireCost = 800.0

ShowFireAngle = true
ShowFireSpeed = false
--HasLaserSight = true

TriggerProjectileAgeAction = true
MinAgeTrigger = 0.525
MaxAgeTrigger = 1.4

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "minomet-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/minomet/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "minomet-ammo",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/minomet/ammo1" }, mipmap = true, }, },
			Idle = Normal,
			Reload = {Frames = { { texture = path .. "/weapons/minomet/ammo0", duration = 120 }, mipmap = true, duration = 120,}, },
			ReloadEnd = {Frames = { { texture = path .. "/weapons/minomet/ammo1" }, mipmap = true, duration = 0.1, }, NextState = "Normal", },
		},
	},
	{
		Name = "minomet-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/minomet/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}

Root =
{	
	Name = "Base",
	Angle = 0,
	Pivot = { 0.0, 0.0 },
	PivotOffset = { 0, 0 },
	Sprite = "minomet-base",
	UserData = 0,

	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 90,
			Scale = 1.3,
			Pivot = { 0.0, 0.0},
			PivotOffset = { 0.45, 0.0 },
			Sprite = "minomet-head",
			UserData = 50,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0.2, 0.0 },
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
		{
			Name = "Ammo",
			Angle = 0,
			Pivot = { 0.0, 0.0 },
			PivotOffset = { 0, 0 },
			Sprite = "minomet-ammo",
			UserData = 0,
		},
	},
}
