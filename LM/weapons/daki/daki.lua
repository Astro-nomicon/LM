Scale = 1
SelectionWidth = 100.0
SelectionHeight = 82.0
SelectionOffset = { 0, -82 }
RecessionBox =
{
	Size = { 100, 40 },
	Offset = { -200, -140 },
}
--CanFlip = false

WeaponMass = 400.0
HitPoints = 350.0

EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

DeviceSplashDamage = 200
DeviceSplashDamageMaxRadius = 100
DeviceSplashDamageDelay = 0.2
IncendiaryRadius = 0
IncendiaryRadiusHeated = 0
StructureSplashDamage = 100
StructureSplashDamageMaxRadius = 150

FireEffect = "effects/fire_cannon.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/daki_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
--ShellEffect = "effects/shell_eject_cannon.lua"
ReloadEffect = "effects/reload_cannon.lua"
ReloadEffectOffset = -1.5
Projectile = "daki"
BarrelLength = 200.0
MinFireClearance = 250
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 1
ReloadTime = 30.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 5000.0
MaxFireSpeed = 5000.1
MinFireRadius = 500.0
MaxFireRadius = 1200.0
MinVisibility = 0.1
MaxVisibilityHeight = 1000
MinFireAngle = -30
MaxFireAngle = 60
KickbackMean = 50
KickbackStdDev = 0.1
MouseSensitivityFactor = 1
PanDuration = 0
FireStdDev = 0.01
FireStdDevAuto = 0.012
Recoil = 500000
EnergyFireCost = 1500.0
MetalFireCost = 60.0

RoundsEachBurst = 2
RoundPeriod = 0.1
UniformSpray = true

ShowFireAngle = true

BarrelRecoilLimit = -0.48
BarrelRecoilSpeed = -3
BarrelReturnForce = 0.01

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "daki-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/daki/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "daki-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/daki/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "daki-head1",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/daki/head1" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "daki-head2",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/daki/head2" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "daki-barrel",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/daki/barrel" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "daki-bank",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/daki/bank" }, mipmap = true, }, },
			Idle = Normal,
			Reload = 
			{
				Frames = 
				{ 
					{ texture = path .. "/weapons/daki/bank"},
					{ texture = path .. "/weapons/daki/bank1"},
					{ texture = path .. "/weapons/daki/bank2"},
					mipmap = true, 
					duration = 10,
				}, 
			},
			ReloadEnd = {Frames = { { texture = path .. "/weapons/daki/bank" }, mipmap = true, duration = 0.1, }, NextState = "Normal", },
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0.00, -0.6 },
	PivotOffset = { 0, 0 },
	Sprite = "daki-base",
	UserData = 0,

	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.172, -0.33 },
			PivotOffset = { 0.136, -0.351 },
			Sprite = "daki-head",
			UserData = 20,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					--Pivot = { 0.55, -0.3 },
					Pivot = { 0, -0.3 },
					PivotOffset = { 0, 0 },
				},
				{
					Name = "Bank",
					Angle = 180,
					Pivot = { -0.01, -0.28 },
					PivotOffset = { 0, 0 },
					Sprite = "daki-bank",
					UserData = 50,
				},
				{
					Name = "Head2",
					Angle = 0,
					Pivot = { -0.16, 0.06 },
					PivotOffset = { 0.175, -0.425 },
					Sprite = "daki-head2",
					UserData = 60,
				},
				{
					Name = "Head1",
					Angle = 0,
					Pivot = { 0.15, -0.16 },
					PivotOffset = { 0, 0 },
					Sprite = "daki-head1",
					UserData = 40,
				},
				{
					Name = "Chamber",
					Angle = 0,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
				},
			},
			ChildrenBehind =
			{
				{
					Name = "Barrel",
					Angle = 0,
					Pivot = { 0.4, -0.28 },
					PivotOffset = { 0, 0 },
					Sprite = "daki-barrel",
					UserData = 80,
				},
				--[[{
					Name = "Bank",
					Angle = 180,
					Pivot = { -0.01, -0.28 },
					PivotOffset = { 0, 0 },
					Sprite = "daki-bank",
					UserData = 50,
				},]]
			},
		},
	},
}
