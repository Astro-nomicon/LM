Scale = 1
SelectionWidth = 95.0
SelectionHeight = 60.0
SelectionOffset = { 0, -60.5 }
RecessionBox =
{
	Size = { 200, 25 },
	Offset = { -300, -70 },
}
CanFlip = false

WeaponMass = 500.0
HitPoints = 350.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
DeviceSplashDamage = 150
DeviceSplashDamageMaxRadius = 400
DeviceSplashDamageDelay = 0.2
IncendiaryRadius = 120
IncendiaryRadiusHeated = 150
StructureSplashDamage = 200
StructureSplashDamageMaxRadius = 150

FireEffect = "effects/fire_cannon.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/lopatka_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
ShellEffect = nil
ReloadEffect = nil
ReloadEffectOffset = -1.5
Projectile = "LopatkaP"
BarrelLength = 100.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 5
ReloadTime = 26.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 6000.0 -- Move to Ammo
MaxFireSpeed = 6000.1 -- Move to Ammo
MinFireRadius = 600.0
MaxFireRadius = 1200.0
MinVisibility = 0.7
MaxVisibilityHeight = 1000
MinFireAngle = -20
MaxFireAngle = 30
KickbackMean = 40 -- Move to Ammo
KickbackStdDev = 5 -- Move to Ammo
MouseSensitivityFactor = 0.5
PanDuration = 0
FireStdDev = 0.01 -- Move to Ammo
FireStdDevAuto = 0.012 -- Move to Ammo
Recoil = 600000
EnergyFireCost = 6000.0 -- Move to Ammo
MetalFireCost = 100.0 -- Move to Ammo

ShowFireAngle = true

BarrelRecoilLimit = -0.25
BarrelRecoilSpeed = -2
BarrelReturnForce = 0.5

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "Lopatka-base",
		States =
		{
			Normal = { Frames = { { texture = path.."/weapons/lopatka/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Lopatka-head",
		States =
		{
			Normal = { Frames = { { texture = path.."/weapons/lopatka/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Lopatka-barrel",
		States =
		{
			Normal = { Frames = { { texture = path.."/weapons/lopatka/barrel" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}

Root =
{
	Name = "Cannon",
	Angle = 0,
	Pivot = { 0, -0.6 },
	PivotOffset = { 0, 0 },
	Sprite = "Lopatka-base",
	UserData = 0,
	
	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.2, -0.32 },
			PivotOffset = { 0.1, 0 },
			Sprite = "Lopatka-head",
			UserData = 50,

			ChildrenBehind =
			{
				{
					Name = "Barrel",
					Angle = 0,
					Pivot = { 0, -0.28},
					PivotOffset = { 0.5, 0 },
					Sprite = "Lopatka-barrel",
					UserData = 100,

					ChildrenInFront =
					{
						{
							Name = "Hardpoint0",
							Angle = 90,
							Pivot = { 0, 0.05 },
							PivotOffset = { 0, 0 },
						},
						{
							Name = "LaserSight",
							Angle = 90,
							Pivot = { 0.18, -0.35 },
							PivotOffset = { 0, 0 },
						},
						{
							Name = "Chamber",
							Angle = 0,
							Pivot = { -0.32, -0.15 },
							PivotOffset = { 0, 0 },
						},
					},
				},
			},
		},
	},
}
