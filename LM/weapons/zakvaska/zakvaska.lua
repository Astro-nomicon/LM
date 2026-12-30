Scale = 1
SelectionWidth = 90.0
SelectionHeight = 90.0
SelectionOffset = { 0, 5 }
RecessionBox =
{
	Size = { 100, 40 },
	Offset = { -180, -45 },
}
--CanFlip = false

WeaponMass = 300.0
HitPoints = 250.0

EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

DeviceSplashDamage = 100
DeviceSplashDamageMaxRadius = 120
DeviceSplashDamageDelay = 0.2
IncendiaryRadius = 0
IncendiaryRadiusHeated = 0
StructureSplashDamage = 75
StructureSplashDamageMaxRadius = 100

FireEffect = "mods/weapon_pack/effects/rocket_launch.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/zakvaska_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
--ShellEffect = "effects/shell_eject_cannon.lua"
ReloadEffect = "mods/weapon_pack/effects/reload_rocket.lua"
ReloadEffectOffset = -1.5
DestroyProjectile = "ZakvaskaPKumar"
Projectile = "ZakvaskaP"
BarrelLength = 200.0
MinFireClearance = 250
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 1
ReloadTime = 15.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 500.0
MaxFireSpeed = 500.1
MinFireRadius = 500.0
MaxFireRadius = 1200.0
MinVisibility = 0.1
MaxVisibilityHeight = 1000
MinFireAngle = -15
MaxFireAngle = 30
KickbackMean = 50
KickbackStdDev = 0.1
MouseSensitivityFactor = 1
PanDuration = 0
FireStdDev = 0.01
FireStdDevAuto = 0.012
Recoil = 500000
EnergyFireCost = 1300.0
MetalFireCost = 60.0
RoundsEachBurst = 1

ShowFireAngle = true

BarrelRecoilLimit = -0.48
BarrelRecoilSpeed = -3
BarrelReturnForce = 0.01

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "Zakvaska-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/zakvaska/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Zakvaska-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/zakvaska/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Zakvaska-LightBulb",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/zakvaska/ZakvaskaLightBulb" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Zakvaska-Lever",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/zakvaska/ZakvaskaLever" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Zakvaska-barrel",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/zakvaska/barrel" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0.0, 0.05 },
	PivotOffset = { 0, 0 },
	Sprite = "Zakvaska-base",
	UserData = 0,

	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.2, -0.25 },
			PivotOffset = { 0.55, 0 },
			Sprite = "Zakvaska-head",
			UserData = 20,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0, -0.2 },
					PivotOffset = { 0, 0 },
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
					Pivot = { 0.3, -0.2 },
					PivotOffset = { 0, 0 },
					Sprite = "Zakvaska-barrel",
					UserData = 80,
				},
			},
		},
		{
			Name = "LightBulb",
			Angle = 0,
			Pivot = { -0.362, 0.2529 },
			PivotOffset = { 0, 0 },
			Sprite = "Zakvaska-LightBulb",
			UserData = 20,
		},
	},
	ChildrenInFront =
	{
		{
			Name = "Lever",
			Angle = 0,
			Pivot = { -0.1, 0.289 },
			PivotOffset = { 0, 0 },
			Sprite = "Zakvaska-Lever",
			UserData = 20,
		},
	},
}
