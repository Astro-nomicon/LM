Scale = 1
SelectionWidth = 140.0
SelectionHeight = 75.0
SelectionOffset = { 0.0, -77 }

RecessionBox =
{
	Size = { 300, 20 },
	Offset = { -250, -110 },
}

WeaponMass = 550.0
HitPoints = 700.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

DeviceSplashDamage = 500
DeviceSplashDamageMaxRadius = 400
DeviceSplashDamageDelay = 0.2

IgnitePlatformOnDestruct = false
StructureSplashDamage = 250
StructureSplashDamageMaxRadius = 350

FireEffect = path .. "/effects/grotovuhamet_fire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/grotovuhamet_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
ReloadEffect = path .. "/effects/grotovuhamet_reload.lua"
ReloadEffectOffset = -0.1
Projectile = "grotovuhamet"
BarrelLength = 60.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 80
ReloadTimeIncludesBurst = false
MinFireSpeed = 500.0
MaxFireSpeed = 2500.1
MaxFireClamp = 0.8
MinFireRadius = 200.0
MaxFireRadius = 500.0
MinVisibility = 1
MaxVisibilityHeight = 0
MinFireAngle = 5
MaxFireAngle = 30
DefaultFireAngle = (MinFireAngle + MaxFireAngle)/2
KickbackMean = 30
KickbackStdDev = 3
MouseSensitivityFactor = 0.8
PanDuration = 0
FireStdDev = 0 -- 0.03
FireStdDevAuto = 0.012
Recoil = 1000
EnergyFireCost = 8500.0
MetalFireCost = 140

ShowFireAngle = true
ShowFireSpeed = true

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "grotovuhamet-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/grotovuhamet/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "grotovuhamet-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/grotovuhamet/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "grotovuhamet-grot",
		States =
		{
			Normal = {Frames = { { texture = path .. "/weapons/grotovuhamet/grot" }, mipmap = true, }, },
			Idle = Normal,
			Reload = {Frames = { { texture = path .. "/weapons/grotovuhamet/empty", duration = 120 }, mipmap = true}, NextState = "Normal",},
			--ReloadEnd = {Frames = { { texture = path .. "/weapons/grotovuhamet/grot" }, mipmap = true, duration = 0.1, }, NextState = "Normal", },
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.7 },
	PivotOffset = { 0, 0 },
	Sprite = "grotovuhamet-base",
	UserData = 0,
	Scale = 1.5,
--	AllowMirror = false, 

	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.36, -0.18 },
			PivotOffset = { 0.395, 0 },
			Sprite = "grotovuhamet-head",
			UserData = 50,
			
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
			
			ChildrenBehind = 
			{
				{
					Name = "grot",
					Angle = 0,
					Pivot = { -0.155, 0 },
					PivotOffset = { 0, 0 },
					Sprite = "grotovuhamet-grot",
					UserData = 80,
				},
			}
		},
	},
}
