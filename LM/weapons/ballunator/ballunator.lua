---����� ���
Scale = 1
SelectionWidth = 75.0
SelectionHeight = 47.0
SelectionOffset = { 0.0, -50.0 }
--[[RecessionBox =
{
	Size = { 500, 40 },
	Offset = { -650, 0 },
	AutoCreateDoor = false,
}]]
CanFlip = true
WeaponMass = 200.0
HitPoints = 250.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

--FireEffect = path.. "/effects/BallunatorFire.lua"
FireEffect = "effects/fire_mortar_heavy.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/ballunator_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
--ShellEffect = "effects/shell_eject_sniper.lua"
ReloadEffect = nil
--ReloadEffectOffset = -.5
Projectile = "BallunatorP"
BarrelLength = 100.0
MinFireClearance = 300
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 55
ReloadTimeIncludesBurst = false
MinFireSpeed = 2000.0
MaxFireSpeed = 2000.1
MinFireRadius = 300.0
MaxFireRadius = 800.0
MinVisibility = 0.3
MaxVisibilityHeight = 800
MinFireAngle = -10
MaxFireAngle = 60
MouseSensitivityFactor = 0.0
--IgnorePlatformSlope = true
DefaultFireAngle = 0
KickbackMean = 0
KickbackStdDev = 0
MouseSensitivityFactor = 0.6
PanDuration = 0
FireStdDev = 0.009
FireStdDevAuto = 0.01
Recoil = 1000
MetalFireCost = 0
EnergyFireCost = 6500.0
RoundsEachBurst = 3
RoundPeriod = 0.1
dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter
ShowFireAngle = true
RetriggerFireEffect = true
Sprites =
{
	{
		Name = "Ballunator-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/ballunator/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Ballunator-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/ballunator/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Ballunator-vent",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/ballunator/plazmafen" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}
Root =
{	
	Name = "Base",
	Pivot = { 0.0, -0.6 },
	PivotOffset = { 0, 0 },
	Sprite = "Ballunator-base",
	UserData = 0,
	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			--Scale = 1.3,
			Pivot = { 0.0, -0.6 },
			PivotOffset = { 0.05, 0 },
			Sprite = "Ballunator-head",
			UserData = 50,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0, -0.05 },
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
	
	ChildrenBehind =
	{
		{
			Name = "vent",
			Angle = 0,
			Pivot = { -0.35, 0.245 },
			PivotOffset = { 0.0, 0 },
			Sprite = "Ballunator-vent",
			UserData = 80,
		},
	},
}
