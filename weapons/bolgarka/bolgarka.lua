Scale = 1
SelectionWidth = 110.0
SelectionHeight = 63.0
SelectionOffset = { 0.0, -65 }

RecessionBox =
{
	Size = { 300, 20 },
	Offset = { -250, -110 },
}

WeaponMass = 280.0
HitPoints = 340.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

DeviceSplashDamage = 100
DeviceSplashDamageMaxRadius = 150
DeviceSplashDamageDelay = 0.2

IgnitePlatformOnDestruct = false
StructureSplashDamage = 80
StructureSplashDamageMaxRadius = 100

--FireEffect = path .. "/effects/grotovuhametfire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/bolgarka_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
--ReloadEffect = path .. "/effects/grotovuhametreload.lua"
ReloadEffectOffset = -0.1
Projectile = "disc"
BarrelLength = 200.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 30
ReloadTimeIncludesBurst = false
MinFireSpeed = 8000.0
MaxFireSpeed = 8000.1
MinFireRadius = 400.0
MaxFireRadius = 1000.0
MinVisibility = 1
MaxVisibilityHeight = 0
MinFireAngle = -20
MaxFireAngle = 20
KickbackMean = 20
KickbackStdDev = 2
--MouseSensitivityFactor = 0.8
PanDuration = 0
FireStdDev = 0 -- 0.03
FireStdDevAuto = 0.01
Recoil = -500000
EnergyFireCost = 1600.0
MetalFireCost = 20
RoundPeriod = 0.5

ShowFireAngle = true
ShowFireSpeed = false

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "bolgarka-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/bolgarka/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "bolgarka-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/bolgarka/head1" }, mipmap = true, }, },
			Idle = Normal,
			Reload = {Frames = { { texture = path .. "/weapons/bolgarka/head11", duration = 30 }, mipmap = true, duration = 30,}, },
			ReloadEnd = {Frames = { { texture = path .. "/weapons/bolgarka/head1" }, mipmap = true, duration = 0.1, }, NextState = "Normal", },
		},
	},
	{
		Name = "bolgarka-headfire",
		InitialState = "Null",
		States =
		{
			Null = {},
			Flash =
			{
				Frames =
				{
					{ texture = path .. "/weapons/bolgarka/head2" },
					{ texture = path .. "/weapons/bolgarka/head3" },
					{ texture = path .. "/weapons/bolgarka/head4" },
					{ texture = path .. "/weapons/bolgarka/head5" },
					{ texture = path .. "/weapons/bolgarka/head6" },
					{ texture = path .. "/weapons/bolgarka/head7" },
					{ texture = path .. "/weapons/bolgarka/head8" },
					{ texture = path .. "/weapons/bolgarka/head9" },
					{ texture = path .. "/weapons/bolgarka/head10" },
					
					duration = 0.035,
					blendColour = false,
					blendCoordinates = false,
				},
				NextState = "Null",
			},
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.57 },
	PivotOffset = { 0, 0 },
	Sprite = "bolgarka-base",
	UserData = 0,
	Scale = 1.0,

	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.2, -0.345 },
			PivotOffset = { 0.2135, -0.275 },
			Sprite = "bolgarka-head",
			UserData = 50,
			
			ChildrenInFront =
			{
				{
					Name = "MuzzleFlash",
					Scale = 1,
					Angle = 0,
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
					Sprite = "bolgarka-headfire",
					Visible = false,
				},
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { -0.2, -0.2 },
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