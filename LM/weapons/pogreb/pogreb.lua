Scale = 1
SelectionWidth = 80.0
SelectionHeight = 94.0
SelectionOffset = { 0.0, 22.0 }
RecessionBox =
{
	Size = { 350, 30 },
	Offset = { -410, -150 },
	AutoCreateDoor = false,
}
--CanFlip = false

WeaponMass = 100.0
HitPoints = 250.0
EnergyProductionRate = -10.0
MetalProductionRate = 6.0
EnergyStorageCapacity = 3000.0
MetalStorageCapacity = -200.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

FireEffect = path .. "/effects/pogreb_fire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/pogreb_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
ReloadEffect = ""
ReloadEffectOffset = 0
Projectile = "pogreb"
BarrelLength = 100.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 12
ReloadTimeIncludesBurst = false
MinFireSpeed = 1000.0
MaxFireSpeed = 3000.0
MaxFireClamp = 0.9
MinFireRadius = 200.0
MaxFireRadius = 800.0
MinFireAngle = 60
MaxFireAngle = 90
MinVisibility = 1
MaxVisibilityHeight = 0
--DefaultFireAngle = 75
KickbackMean = 15
KickbackStdDev = 5
--MouseSensitivityFactor = 0.8
PanDuration = 0
FireDelay = 0.1 --Задержка перед выстрелом
FireStdDev = 0
FireStdDevAuto = 0.01
EnergyFireCost = 1800.0
MetalFireCost = 60.0

ShowFireAngle = true
ShowFireSpeed = true

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "pogreb-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/pogreb/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "pogreb-stick",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/pogreb/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "pogreb-kyk",
		States =
		{
			Normal = {Frames = { { texture = path .. "/weapons/pogreb/kyk" }, mipmap = true, }, },
			Idle = Normal,
			Reload = {Frames = { { texture = path .. "/weapons/media/empty", duration = 12 }, mipmap = true, duration = 12,}, },
			ReloadEnd = {Frames = { { texture = path .. "/weapons/pogreb/kyk" }, mipmap = true, duration = 0.1, }, NextState = "Normal", },
		},
	},
	{
		Name = "pogreb-head",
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
	Pivot = { 0, 0.078 },
	PivotOffset = { 0, 0 },
	Sprite = "pogreb-base",
	UserData = 0,
	
	ChildrenBehind =
	{
		{
			Name = "kyk",
			Angle = -10,
			Pivot = { 0.22, -0.3 },
			PivotOffset = { -6.4, 0 },
			Sprite = "pogreb-kyk",
			UserData = 80,
		},
		{
			Name = "Stick",
			Angle = -10,
			Pivot = { 0.22, -0.3 },
			PivotOffset = { -0.15, 0 },
			Sprite = "pogreb-stick",
			UserData = 50,
		},
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.4, -0.65 },
			PivotOffset = { 0, 0 },
			Sprite = "pogreb-head",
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
					Name = "Chamber",
					Angle = 0,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
				},
			},
		},
	},
}
