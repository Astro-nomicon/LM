--[[ FCKNG 7 years 07.07.2024
Scale = 1
SelectionWidth = 0.00001
SelectionHeight = 0.00001
SelectionOffset = { 0, 0 }

WeaponMass = 1
HitPoints = 10000.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
IgnitePlatformOnDestruct = false
StructureSplashDamage = 0
StructureSplashDamageMaxRadius = 0

FireEffect = nil
ShellEffect = nil
ConstructEffect = nil
CompleteEffect = nil
DestroyEffect = nil
DestroyUnderwaterEffect = nil
ReloadEffect = nil
ReloadEffectOffset = 0
Projectile = "pelmeni"
BarrelLength = 0.0
MinFireClearance = 0
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 1
ReloadTimeIncludesBurst = false
MinFireSpeed = 500.0
MaxFireSpeed = 500.1
MinFireRadius = 1.0
MaxFireRadius = 100000000.0
--MinFireSpread = 0
MinVisibility = 0.6
MaxVisibilityHeight = 600
MinFireAngle = -179.999999
MaxFireAngle = 179.999999
KickbackMean = 0
KickbackStdDev = 0
MouseSensitivityFactor = 0.5
PanDuration = 0
FireStdDev = 2.8
FireStdDevAuto = 2.8
Recoil = 0
EnergyFireCost = 0.0
MetalFireCost = 0
ShowFireAngle = true
RoundsEachBurst = 8
RoundPeriod = 0
UniformSpray = true
BeamDuration = 0.05
ReloadFramePeriod = (ReloadTime + RoundsEachBurst*RoundPeriod)/12

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "empty",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/media/empty" }, mipmap = true, }, },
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
	Sprite = "empty",
	UserData = 0,
	
	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0.0, 0.0 },
			PivotOffset = { 0.0, 0.0 },
			Sprite = "empty",
			UserData = 0,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
				},
				{
					Name = "LaserSight",
					Angle = 90,
					Pivot = { 0.0, 0.0 },
					PivotOffset = { 0, 0 },
				},
				{
					Name = "Chamber",
					Angle = 0,
					Pivot = { 0.0, 0.0},
					PivotOffset = { 0, 0 },
				},
			},
		},
	},
}
]]