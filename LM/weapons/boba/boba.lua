Scale = 1
SelectionWidth = 190.0
SelectionHeight = 60.0
SelectionOffset = { -40, -63 }
RecessionBox =
{
	Size = { 200, 40 },
	Offset = { -300, -100 },
}
CanFlip = false

WeaponMass = 1200.0
HitPoints = 1500.0

EnergyProductionRate = -100.0
MetalProductionRate = -20.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

DeviceSplashDamage = 1000
DeviceSplashDamageMaxRadius = 700
DeviceSplashDamageDelay = 0.2
IncendiaryRadius = 500
IncendiaryRadiusHeated = 1000
StructureSplashDamage = 350
StructureSplashDamageMaxRadius = 500

FireEffect = "effects/fire_cannon.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/boba_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
ShellEffect = "effects/shell_eject_cannon.lua"
ReloadEffect = "effects/reload_cannon.lua"
ReloadEffectOffset = -1.5
Projectile = "henkal"
BarrelLength = 270.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 5
ReloadTime = 180.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 10000.0
MaxFireSpeed = 10000.1
MinFireRadius = 600.0
MaxFireRadius = 1200.0
MinVisibility = 0.7
MaxVisibilityHeight = 1000
MinFireAngle = -10
MaxFireAngle = 15
KickbackMean = 80
KickbackStdDev = 0.1
MouseSensitivityFactor = 1
PanDuration = 0
FireStdDev = 0.01
FireStdDevAuto = 0.012
Recoil = 3000000
EnergyFireCost = 20000.0
MetalFireCost = 1000.0

ShowFireAngle = true

BarrelRecoilLimit = -0.33
BarrelRecoilSpeed = -3
BarrelReturnForce = 0.0001

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "boba-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/boba/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "boba-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/boba/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "boba-barrel",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/boba/barrel" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0.075, -0.57 },
	PivotOffset = { 0, 0 },
	Sprite = "boba-base",
	UserData = 0,

	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0, -0.15 },
			PivotOffset = { 0.25, 0 },
			Sprite = "boba-head",
			UserData = 50,

			ChildrenBehind =
			{
				{
					Name = "Barrel",
					Angle = 0,
					Pivot = { 0.7, 0},
					PivotOffset = { 0, 0 },
					Sprite = "boba-barrel",
					UserData = 80,

					ChildrenInFront =
					{
						{
							Name = "Hardpoint0",
							Angle = 90,
							Pivot = { -0.7, 0 },
							PivotOffset = { 0, 0 },
						},
						{
							Name = "Chamber",
							Angle = 0,
							Pivot = { 0, 0 },
							PivotOffset = { 0, 0 },
						},
					},
				},
			},
		},
	},
}
