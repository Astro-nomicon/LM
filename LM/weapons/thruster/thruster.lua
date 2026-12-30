Scale = 1
SelectionWidth = 40.0
SelectionHeight = 40.0
SelectionOffset = { 0.0, -50.0 }
--[[
RecessionBox =
{
	Size = { 0, 0 },
	Offset = { 0, 0 },
}
]]
WeaponMass = 50.0
HitPoints = 30.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

FireEffect = path .. "/effects/thruster_fire.lua"
--ShellEffect = nil
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/thruster_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_small.lua"
ReloadEffect = "effects/machine_gun_reload.lua"
Projectile = "thrust"
BarrelLength = 0.01
MinFireClearance = 0
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
ReloadTime = 1.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 100.0
MaxFireSpeed = 100.1
MinFireRadius = 200.0
MaxFireRadius = 600.0
MinVisibility = 0.0001
MaxVisibilityHeight = 0.001
MinFireAngle = -179.9999
MaxFireAngle = 179.9999
KickbackMean = 15
KickbackStdDev = 3
--MouseSensitivityFactor = 0.6
PanDuration = 0
FireStdDev = 0.05
FireStdDevAuto = 0.005
Recoil = 500000
EnergyFireCost = 60.0
MetalFireCost = 2
ShowFireAngle = true
RoundsEachBurst = 7
RoundPeriod = 0.05
BeamDuration = 0.05
DisruptionBlocksFire = true

DoorCloseDelay = 0
AutofireCloseDoorTicks = DoorCloseDelay*25
CanFireUnderwater = true
--[[
CanOverheat = true
HeatPeriod = 2
CoolPeriod = 5
CoolPeriodOverheated = 7
]]
dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "thr-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/thruster/base2" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "thr-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/thruster/head2", }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "thr-flash",

		InitialState = "Null",
		States =
		{
			Null = {},

			Flash =
			{
				Frames =
				{
					{ texture = path .. "/effects/media/thr1.png" },
					{ texture = path .. "/effects/media/thr2.png" },
					{ texture = path .. "/effects/media/thr3.png" },
					{ texture = path .. "/effects/media/thr4.png" },
					{ texture = path .. "/effects/media/thr5.png" },
					{ texture = path .. "/effects/media/thr6.png" },
					{ texture = path .. "/effects/media/thr5.png" },
					{ texture = path .. "/effects/media/thr6.png" },
					{ texture = path .. "/effects/media/thr5.png" },
					{ texture = path .. "/effects/media/thr4.png" },
					{ texture = path .. "/effects/media/thr5.png" },
					{ texture = path .. "/effects/media/thr6.png" },
					{ texture = path .. "/effects/media/thr3.png" },
					{ texture = path .. "/effects/media/thr2.png" },
					{ texture = path .. "/effects/media/thr1.png" },

					duration = 0.0355,
					blendColour = false,
					blendCoordinates = false,
					mipmap = true,
				},
				--NextState = "Flash",
				
				LoopLength = 0,
				LoopExitState = "Null",
			},
		},
	},
}
--[[
NodeEffects =
{
	{
		NodeName = "Hardpoint0",
		EffectPath = "effects/weapon_overheated.lua",
		Automatic = false,
	},
}
]]
Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.4 },
	PivotOffset = { 0, 0 },
	Sprite = "thr-base",
	UserData = 0,
	
	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0, 0 },
			PivotOffset = {0, 0 },
			Sprite = "thr-head",
			UserData = 50,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0.0, 0.0 },
					PivotOffset = { 0.0, 0 },
				},
				--[[{
					Name = "Chamber",
					Angle = 0,
					Pivot = { 0.165, -0.05 },
					PivotOffset = { 0, 0 },
				},]]
				{
					Name = "MuzzleFlash",
					Angle = 0,
					Pivot = { 1.17, 0 },
					PivotOffset = { 0, 0 },
					Sprite = "thr-flash",
					Visible = false,
					Scale = 0.5,
				},
			},
		},
	},
}
