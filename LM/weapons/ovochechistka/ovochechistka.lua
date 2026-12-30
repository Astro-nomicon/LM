--Делал чай(Да, я молодец))
Scale = 1
SelectionWidth = 90.0
SelectionHeight = 44.0
SelectionOffset = { -20, -44.5 }
RecessionBox =
{
	Size = { 100, 40 },
	Offset = { -200, -50 },
}
--CanFlip = false

WeaponMass = 100.0
HitPoints = 200.0

EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

DeviceSplashDamage = 100
DeviceSplashDamageMaxRadius = 100
DeviceSplashDamageDelay = 0.2
IncendiaryRadius = 40
IncendiaryRadiusHeated = 80
StructureSplashDamage = 70
StructureSplashDamageMaxRadius = 120

FireEffect = path.. "/effects/ovochechistka_fire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/ovochechistka_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_medium.lua"
--ShellEffect = "effects/shell_eject_cannon.lua"
ReloadEffect = "mods/weapon_pack/effects/reload_shotgun.lua"
ReloadEffectOffset = -1.5
Projectile = "OvochechistkaP"
BarrelLength = 200.0
MinFireClearance = 250
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 1
ReloadTime = 12.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 5000.0
MaxFireSpeed = 5000.1
MinFireRadius = 500.0
MaxFireRadius = 1200.0
MinFireSpread = 3
--MinVisibility = 0.1
--MaxVisibilityHeight = 1000
MinFireAngle = -20
MaxFireAngle = 30
KickbackMean = 50
KickbackStdDev = 0.1
MouseSensitivityFactor = 1
PanDuration = 0
FireStdDev = 0.04
FireStdDevAuto = 0.05
Recoil = 2000000
EnergyFireCost = 1000.0
MetalFireCost = 80.0
ProjectilesEachRound = 12
ShowFireAngle = true
UniformSpray = true

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "Ovochechistka-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/ovochechistka/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Ovochechistka-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/ovochechistka/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Ovochechistka-head1",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/ovochechistka/head3" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0.00, -0.64 },
	PivotOffset = { 0, 0 },
	Sprite = "Ovochechistka-base",
	UserData = 0,

	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.172, -0.23 },
			PivotOffset = { 0.036, -0.351 },
			Sprite = "Ovochechistka-head",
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
					Name = "Head1",
					Angle = 0,
					Pivot = { 0.43, 0.35 },
					PivotOffset = { 0.4, -0.37 },
					Sprite = "Ovochechistka-head1",
					UserData = 40,
				},
				{
					Name = "Chamber",
					Angle = 0,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
				},
			},
			--[[ChildrenBehind =
			{
				{
					Name = "Barrel",
					Angle = 0,
					Pivot = { 0, -0 },
					PivotOffset = { 0, 0 },
					Sprite = "Ovochechistka-kucha_lezvii",
					UserData = 80,
				},
			},]]
		},
	},
}
