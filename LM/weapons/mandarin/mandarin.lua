---Делал Чай
Scale = 1
SelectionWidth = 175.0
SelectionHeight = 80.0
SelectionOffset = { -28, -80.5 }
RecessionBox =
{
	Size = { 200, 40 },
	Offset = { -300, -100 },
}
CanFlip = false

WeaponMass = 1200.0
HitPoints = 1000.0

EnergyProductionRate = -200.0
MetalProductionRate = -10.0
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
DestroyEffect = path .. "/effects/mandarin_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
ShellEffect = "effects/shell_eject_cannon.lua"
ReloadEffect = "effects/reload_cannon.lua"
ReloadEffectOffset = -1.5
Projectile = "MandarinP"
BarrelLength = 210.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 5
ReloadTime = 100.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 5000.0
MaxFireSpeed = 5000.1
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
EnergyFireCost = 30000.0
MetalFireCost = 500.0

ShowFireAngle = true

BarrelRecoilLimit = -0.33
BarrelRecoilSpeed = -1
BarrelReturnForce = 0.001

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "Mandarin-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/mandarin/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Mandarin-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/mandarin/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Mandarin-barrel",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/mandarin/barrel" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0.075, -0.55 },
	PivotOffset = { 0, 0 },
	Sprite = "Mandarin-base",
	UserData = 0,

	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.2, -0.15 },
			PivotOffset = { 0.98, 0 },
			Sprite = "Mandarin-head",
			UserData = 50,

			ChildrenBehind =
			{
				{
					Name = "Barrel",
					Angle = 0,
					Pivot = { 0.3, -0.03},
					PivotOffset = { 0, 0 },
					Sprite = "Mandarin-barrel",
					UserData = 80,

					ChildrenInFront =
					{
						{
							Name = "Hardpoint0",
							Angle = 90,
							Pivot = { -0.55, 0.1 },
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
