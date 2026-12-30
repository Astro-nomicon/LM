---����� ���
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
CanFlip = true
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
DestroyEffect = path .. "/effects/teftelka_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
--ShellEffect = "effects/shell_eject_sniper.lua"
ReloadEffect = nil
--ReloadEffectOffset = -.5
Projectile = "TeftelkaP"
BarrelLength = 200.0
MinFireClearance = 300
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 1
ReloadTimeIncludesBurst = false
MinFireSpeed = 25000.0
MaxFireSpeed = 25000.1
MinFireRadius = 300.0
MaxFireRadius = 800.0
MinVisibility = 0.3
MaxVisibilityHeight = 800
MinFireAngle = -179.9999
MaxFireAngle = 179.9999
MouseSensitivityFactor = 0.0
--IgnorePlatformSlope = true
DefaultFireAngle = 0
KickbackMean = 0
KickbackStdDev = 0
MouseSensitivityFactor = 0.6
PanDuration = 0
FireStdDev = 0.003
FireStdDevAuto = 0.004
Recoil = 1000
MetalFireCost = 0
EnergyFireCost = 300.0
RoundsEachBurst = 4
RoundPeriod = 0.03
dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter
CanOverheat = true
HeatPeriod = 0.3
CoolPeriod = 25
CoolPeriodOverheated = 25
ShowFireAngle = true
Sprites =
{
	{
		Name = "Teftelka-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/teftelka/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Teftelka-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/teftelka/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}
NodeEffects =
{
	{
		NodeName = "Hardpoint0",
		EffectPath = "effects/weapon_overheated.lua",
		Automatic = false,
	},
}
Root =
{	
	Name = "Base",
	Pivot = { 0.0, 0.0 },
	PivotOffset = { 0, 0 },
	Sprite = "Teftelka-base",
	UserData = 0,
	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			--Scale = 1.3,
			Pivot = { 0.0, 0},
			PivotOffset = { 0.05, 0 },
			Sprite = "Teftelka-head",
			UserData = 50,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0, 0.0 },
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
}
