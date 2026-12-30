Scale = 1
SelectionWidth = 40.0
SelectionHeight = 60
SelectionOffset = { 0.0, -60.5 }
RecessionBox =
{
	Size = { 200, 25 },
	Offset = { -150, -50 },
}
WeaponMass = 40.0
HitPoints = 80.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

FireEffect = path .. "/effects/bdsm_fire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/bdsmpoon_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
--ShellEffect = nil
--ReloadEffect = nil
ReloadEffectOffset = 0
Projectile = "bdsm"
BarrelLength = 30.0
MinFireClearance = 300
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 20
ReloadTimeIncludesBurst = false
MinFireSpeed = 1000.0
MaxFireSpeed = 5000.0
MinFireRadius = 100.0
MaxFireRadius = 500.0
MinVisibility = 0.3
MaxVisibilityHeight = 1000
Angle = 90
MinFireAngle = -30
MaxFireAngle = 180
KickbackMean = 0
KickbackStdDev = 0
MouseSensitivityFactor = 0
PanDuration = 0
FireStdDev = 0.001
FireStdDevAuto = 0.004
Recoil = 1000
MetalFireCost = 40
EnergyFireCost = 1450.0
ShowFireAngle = true
ShowFireSpeed = true

LaserScale = 1.2
LaserSightSolid = "laser_sight"
LaserSightDashed = "laser_sight_dashed"

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "bdsmpoon-base",
		States =
		{
		Normal = { Frames = { { texture = path .. "/weapons/bdsmpoon/base" }, mipmap = true, }, },
		Idle = Normal,
		},
	},
	{
		Name = "bdsmpoon-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/bdsmpoon/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "bdsmpoon-groosha",
		States =
		{
			Normal = {Frames = { { texture = path .. "/weapons/bdsmpoon/groosha" }, mipmap = true, }, },
			Idle = Normal,
			Reload = {Frames = { { texture = path .. "/weapons/media/empty", duration = 120 }, mipmap = true, duration = 120,}, },
			ReloadEnd = {Frames = { { texture = path .. "/weapons/bdsmpoon/groosha" }, mipmap = true, duration = 0.1, }, NextState = "Normal", },
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.62 },
	PivotOffset = { 0, 0 },
	Sprite = "bdsmpoon-base",
	UserData = 0,
	Scale = 1.2,
	
	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0., -0.28 },
			PivotOffset = { 0.4, 0 },
			Sprite = "bdsmpoon-head",
			UserData = 50,
			Scale = 1.2,
			
			ChildrenInFront =
			{
				{
					Name = "LaserSight",
					Angle = 90,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
				},
				{
					Name = "Chamber",
					Angle = 0,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
				},
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
				},
			},
			
			ChildrenBehind = 
			{
				{
					Name = "groosha",
					Angle = 0,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
					Sprite = "bdsmpoon-groosha",
					UserData = 100,
					Scale = 0.4,
				},
			}
		},
	},
}
