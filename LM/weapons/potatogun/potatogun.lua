Scale = 1
SelectionWidth = 70.0
SelectionHeight = 60.0
SelectionOffset = { 0.0, -60 }
RecessionBox =
{
	Size = { 150, 5 },
	Offset = { -210, -60 },
}

WeaponMass = 80.0
HitPoints = 170.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

FireEffect = path .. "/effects/potatogun_fire.lua" --"effects/fire_minigun.lua"
--ShellEffect = "effects/shell_eject_small.lua"
ConstructEffect = "effects/device_upgrade.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/potatogun_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
ReloadEffect = "effects/minigun_reload.lua"
ReloadEffectOffset = -0.5
Projectile = "pot"
BarrelLength = 120.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 6
ReloadTimeIncludesBurst = false
MinFireSpeed = 7000.0
MaxFireSpeed = 7000.1
MinFireRadius = 400.0
MaxFireRadius = 1000.0
MinVisibility = 0.6
MaxVisibilityHeight = 600
MinFireAngle = -20
MaxFireAngle = 60
KickbackMean = 10
KickbackStdDev = 5
MouseSensitivityFactor = 0.5
PanDuration = 0
FireDelay = 0.5
FireStdDev = 0.02
FireStdDevAuto = 0.01
Recoil = 50000
EnergyFireCost = 100.0
MetalFireCost = 20
RoundsEachBurst = 20
RoundPeriod = 0.05
ShowFireAngle = true

BarrelRecoilLimit = -1
BarrelRecoilSpeed = -0.7
BarrelReturnForce = 0.065

--[[
-- sinusoid sweep
function ProjectileAngle(index)
	local angle = index*(2*3.1415/RoundsEachBurst)
	return 3*math.sin(angle)
end
]]

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "potatogun-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/potatogun/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "potatogun-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/potatogun/head0" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "potatogun-barr",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/potatogun/barrel0" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "potatogun-potatos",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/potatogun/potatos" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "potatogun-brrr",
		InitialState = "Null",
		States =
		{
			Null = {},
			Flash =
			{
				Frames =
				{
					{ texture = path .. "/weapons/potatogun/barrel0" },
					{ texture = path .. "/weapons/potatogun/barrel1" },
					{ texture = path .. "/weapons/potatogun/barrel2" },
					{ texture = path .. "/weapons/potatogun/barrel3" },

					duration = 0.05,
					blendColour = false,
					blendCoordinates = false,
				},
				NextState = "brrr",
			},
			brrr =
			{
				Frames =
				{
					{ texture = path .. "/weapons/potatogun/barrel4" },
					{ texture = path .. "/weapons/potatogun/barrel5" },
					{ texture = path .. "/weapons/potatogun/barrel6" },
					{ texture = path .. "/weapons/potatogun/barrel7" },
					{ texture = path .. "/weapons/potatogun/barrel8" },

					duration = 0.05,
					blendColour = false,
					blendCoordinates = false,
				},
				--RandomPlayLength = 2,
				NextState = "brrr",
				
				LoopLength = 1.5,
				LoopExitState = "Null",
			},
		},
	},
}

Root =
{
	Name = "Base",
	Scale = 0.7,
	Angle = 0,
	Pivot = { 0, -0.41 },
	PivotOffset = { 0, 0 },
	Sprite = "potatogun-base",
	UserData = 0,
	
	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.2, -0.35 },
			PivotOffset = { 0.1, -0.15 },
			Sprite = "potatogun-head",
			UserData = 50,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0., -0.053 },
					PivotOffset = { 0, 0 },
				},
				{
					Name = "LaserSight",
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
					Name = "Barrel",
					Scale = 1,
					Angle = -102,
					Pivot = { -0.167, -0.405 },
					PivotOffset = { 0, 0 },
					Sprite = "potatogun-potatos",
					UserData = 90,
				},
				{
					Name = "Barr",
					Scale = 1,
					Angle = 0,
					Pivot = { 0.65, -0.053 },
					PivotOffset = { 0, 0 },
					Sprite = "potatogun-barr",
					UserData = 70,
				},
				{
					Name = "MuzzleFlash",
					Scale = 1,
					Angle = 0,
					Pivot = { 0.65, -0.053 },
					PivotOffset = { 0, 0 },
					Sprite = "potatogun-brrr",
					Visible = false,
				},
			},
		},
	},
}
