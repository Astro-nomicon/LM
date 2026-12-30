dofile("scripts/interpolate.lua")

Scale = 1.0
SelectionWidth = 100.0
SelectionHeight = 60.0
SelectionOffset = { 0.0, -65 }
RecessionBox =
{
	Size = { 200, 50 },
	Offset = { -230, -80 },
}
CanFlip = false

WeaponMass = 400.0
HitPoints = 340.0
EnergyProductionRate = 0.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0
IgnitePlatformOnDestruct = true

FireEffect = path .. "/effects/alko_fire.lua"
FireEndEffect = "effects/laser_post_fire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/alkobeam_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
ReloadEffect = "effects/laser_reload.lua"
ReloadEffectOffset = -2
Projectile = "alkobeam"
BarrelLength = 100.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 5
RoundsEachBurst = 1
RoundPeriod = 0.5
ReloadTime = 30.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 10000.0
MaxFireSpeed = 10000.0
MinFireRadius = 600.0
MaxFireRadius = 1200.0
MinVisibility = 0.7
MaxVisibilityHeight = 1000
MinFireAngle = -20
MaxFireAngle = 30
KickbackMean = 0
KickbackStdDev = 0
MouseSensitivityFactor = 0.5
PanDuration = 0
FireDelay = 0.0
FireStdDev = 0.0
FireStdDevAuto = 0.015
Recoil = 0
BeamDuration = 3
EnergyFireCost = 5000/BeamDuration
MetalFireCost = 0.0
BeamEndEffectTime = 0.5
BeamThicknessMultiplier = 1.0
BeamDamageMultiplier = 1.0
--BeamPenetrationRotationThreshold = 0.0005
--BeamPenetrationDistanceThreshold = 10
--IncendiaryRadius = 150
--IncendiaryRadiusHeated = 180
BeamsCutOffEffects = true
BeamsRecycleEffects = true

ShowFireAngle = true

-- first column is time keypoint
-- second coloumn is thickness at that keypoint
-- third column is damage at that keypoint
--[[
BeamTable =
{
	{ 0,	1,	0, },
	{ 0.25, 3,  0, },
	{ 0.5,	30, 1000, },
	{ 3.5,	30, 1000, }, -- 1000
	{ 4,	0,	0, },
}
]]
function GenerateBeamTable(duration, interval, scale)
	BeamTable = {}
	local count = math.floor(duration/interval)
	for i = 1,count do
		local odd = (i - 1)%2
		local w = scale*(10 + odd*20)
		local t = (i - 1)*interval
		BeamTable[i] = { t, w, scale*50}
	end
end

GenerateBeamTable(BeamDuration, 0.05, 0.8)

function BeamThickness(t)
	return InterpolateTable(BeamTable, t, 2)
end
--[[
function BeamDamage(t)
--	return 0
	return InterpolateTable(BeamTable, t, 3)
end
]]

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "alko-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/alkobeam/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "alko-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/alkobeam/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "alko-bank",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/alkobeam/bank" }, mipmap = true, }, },
			Idle = Normal,
			Reload = 
			{
				Frames = 
				{ 
					{ texture = path .. "/weapons/alkobeam/bank1" },
					{ texture = path .. "/weapons/alkobeam/bank2" },
					{ texture = path .. "/weapons/alkobeam/bank3" },
					{ texture = path .. "/weapons/alkobeam/bank4" },
					{ texture = path .. "/weapons/alkobeam/bank5", duration = ReloadTime-1 },
					{ texture = path .. "/weapons/alkobeam/bank4" },
					{ texture = path .. "/weapons/alkobeam/bank3" },
					{ texture = path .. "/weapons/alkobeam/bank2" },
					{ texture = path .. "/weapons/alkobeam/bank1" },
					{ texture = path .. "/weapons/alkobeam/bank", duration = 1 },
					mipmap = true, 
					duration = 0.05,
				}, 
			},
			--ReloadEnd = {Frames = { { texture = path .. "/weapons/alkobeam/bank1" }, mipmap = true, duration = 0.1, }, NextState = "Normal", },
		},
	},
}

Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0.0, -0.54 },
	PivotOffset = { 0, 0 },
--	PivotOffset = { -0.15, 0 },
	Sprite = "alko-base",
	UserData = 0,
	
	ChildrenInFront =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0, -0.4 },
			PivotOffset = { 0, 0.05 },
			Sprite = "alko-head",
			UserData = 50,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { 0, 0 },
					PivotOffset = { -0.05, 0 },
				},
				{
					Name = "Chamber",
					Angle = 90,
					Pivot = { 0, 0.0},
					PivotOffset = { 0, 0 },
				},
			},
			ChildrenBehind =
			{
				{
					Name = "Bank",
					Scale = 1,
					Angle = 0,
					Pivot = { 0.33, -0.026 },
					PivotOffset = { 0, 0 },
					Sprite = "alko-bank",
					UserData = 80,
				},
			},
		},
		--[[{
			Name = "Icon",
			Pivot = { 0, 0.5 },
		},]]
	},
}
