Scale = 1
SelectionWidth = 140.0
SelectionHeight = 68.0
SelectionOffset = { 0.0, -68 }
RecessionBox =
{
	Size = { 300, 25 },
	Offset = { -320, -80 },
}
WeaponMass = 400.0
HitPoints = 550.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
IgnitePlatformOnDestruct = true
IncendiaryRadius = 200
IncendiaryRadiusHeated = 50
StructureSplashDamage = 50
StructureSplashDamageMaxRadius = 80

FireEffect = "mods/weapon_pack/effects/rocket_launch.lua"
RetriggerFireEffect = true
ShellEffect = nil
ConstructEffect = "effects/device_upgrade.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/fleshbenk_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged.lua"
ReloadEffect = "mods/weapon_pack/effects/reload_rocket.lua"
ReloadEffectOffset = -2.5
DestroyProjectile = "fleshbenk"
Projectile = "fleshbenk"
BarrelLength = 250.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 50
ReloadTimeIncludesBurst = false
MinFireSpeed = 1000.0
MaxFireSpeed = 1000.1
MinFireRadius = 500.0
MaxFireRadius = 1000.0
MinFireAngle = -10
MaxFireAngle = 10
KickbackMean = 15
KickbackStdDev = 3
MouseSensitivityFactor = 0.5
PanDuration = 0
FireDelay = 0
FireStdDev = 0
FireStdDevAuto = 0
Recoil = 200000
EnergyFireCost = 12000.0
MetalFireCost = 30
ShowFireAngle = true
RoundsEachBurst = 3
RoundPeriod = 2.8
BeamDuration = 0.05
ReloadFramePeriod = (ReloadTime + RoundsEachBurst*RoundPeriod)/12

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "fleshbenk-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/fleshbenk/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "fleshbenk-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/fleshbenk/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "fleshbenk-barr",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/fleshbenk/fleshperez1" }, mipmap = true, }, },
			Idle = Normal,
			Reload =
			{
				Frames =
				{
					{ texture = path .. "/weapons/fleshbenk/fleshperez1", duration = 20 },
					mipmap = true,
					duration = 0.05,

				},
				NextState = "ReloadEnd",
			},
			ReloadEnd =
			{
				Frames =
				{
					{ texture = path .. "/weapons/fleshbenk/fleshperez1" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez2" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez3" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez4" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez1", duration = 0.5 },
					{ texture = path .. "/weapons/fleshbenk/fleshperez2" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez3" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez4" },
					mipmap = true,
					duration = 0.2,

				},
				NextState = "Normal",
			},
		},
	},
	{
		Name = "fleshbenk-perez",
		InitialState = "Null",
		States =
		{
			Null = {},
			Flash =
			{
				Frames =
				{
					{ texture = path .. "/weapons/fleshbenk/fleshperez1" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez2" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez3" },
					{ texture = path .. "/weapons/fleshbenk/fleshperez4" },

					duration = RoundPeriod / 4,
					blendColour = false,
					blendCoordinates = false,
				},
				NextState = "Flash",
				LoopLength = RoundPeriod * 2,
				LoopExitState = "Null",
			},
		},
	},
}

for i = 1, 400, 1 do
	local li = { texture = path .. "/weapons/fleshbenk/fleshperez"..tostring(i%4+1)}
	table.insert(Sprites[3].States.Reload.Frames,i+1,li)
end

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.58 },
	PivotOffset = { 0, 0 },
	Sprite = "fleshbenk-base",
	UserData = 0,
	
	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0.0, -0.45 },
			PivotOffset = { 0.0, 0.0 },
			Sprite = "fleshbenk-head",
			UserData = 50,

			ChildrenInFront =
			{
				{
					Name = "Barr",
					Scale = 1,
					Angle = 0,
					Pivot = { 0.0, 0.0 },
					PivotOffset = { 0, 0 },
					Sprite = "fleshbenk-barr",
					UserData = 80,
				},
				{
					Name = "MuzzleFlash",
					Scale = 1,
					Angle = 0,
					Pivot = { 0.0, 0.0 },
					PivotOffset = { 0, 0 },
					Sprite = "fleshbenk-perez",
					Visible = false,
				},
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
					Pivot = { 0.0, 0.0 },
					PivotOffset = { 0, 0 },
				},
			},
		},
	},
}
