Scale = 1
SelectionWidth = 185.0
SelectionHeight = 95.0
SelectionOffset = { 0, 55 }
RecessionBox =
{
	Size = { 200, 60 },
	Offset = { -400, 80 },
}
CanFlip = false

WeaponMass = 900.0
HitPoints = 1250.0

EnergyProductionRate = -300.0
MetalProductionRate = 0.0
EnergyStorageCapacity = 0.0
MetalStorageCapacity = 0.0
MinWindEfficiency = 1
MaxWindHeight = 0
MaxRotationalSpeed = 0

DeviceSplashDamage = 1000
DeviceSplashDamageMaxRadius = 850
DeviceSplashDamageDelay = 0.2
IncendiaryRadius = 500
IncendiaryRadiusHeated = 1000
StructureSplashDamage = 150
StructureSplashDamageMaxRadius = 700

FireEffect = path .. "/effects/antikeram_fire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/antikeram_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
--ShellEffect = "effects/shell_eject_cannon.lua"
ReloadEffect = path .. "/effects/antikeram_reload.lua"
ReloadEffectOffset = -1
Projectile = "antikeram"
BarrelLength = 300.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 5
ReloadTime = 100.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 10000.0
MaxFireSpeed = 10000.1
MinFireRadius = 600.0
MaxFireRadius = 1200.0
MinVisibility = 0.7
MaxVisibilityHeight = 1000
MinFireAngle = -5
MaxFireAngle = 5
KickbackMean = 0
KickbackStdDev = 0
MouseSensitivityFactor = 1
PanDuration = 0
FireDelay = 0.2
FireStdDev = 0.01
FireStdDevAuto = 0.012
Recoil = 0
EnergyFireCost = 40000.0
MetalFireCost = 0

ShowFireAngle = true

BarrelRecoilLimit = -0.05
BarrelRecoilSpeed = -5
BarrelReturnForce = 0.1

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "antikeram-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/antikeram/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "antikeram-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/antikeram/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "antikeram-barrel",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/antikeram/barrel" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "antikeram-reloadod",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/antikeram/reloadod7" }, mipmap = true, }, },
			Idle = Normal,
			Reload = 
			{
				Frames = 
				{ 
					{ texture = path .. "/weapons/antikeram/reloadod1" },
					{ texture = path .. "/weapons/antikeram/reloadod2" },
					{ texture = path .. "/weapons/antikeram/reloadod3" },
					{ texture = path .. "/weapons/antikeram/reloadod4" },
					{ texture = path .. "/weapons/antikeram/reloadod5" },
					{ texture = path .. "/weapons/antikeram/reloadod6" },
					--{ texture = path .. "/weapons/antikeram/reloadod7" },
					mipmap = true, 
					duration = ReloadTime/6,
				},
				NextState = "Normal",			
			},
		},
	},
	{
		Name = "antikeram-krug",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/antikeram/krug" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}
for i = 1, 24, 1 do
	local li = 
	{
		Name = "antikeram-lampa"..tostring(i),
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/antikeram/lampa" }, mipmap = true, }, },
			Idle = Normal,
			Reload = 
			{
				Frames = 
				{
					{ texture = path .. "/weapons/media/empty", duration = ReloadTime/24*i },
					{ texture = path .. "/weapons/antikeram/lampa" },
					mipmap = true, 
					duration = ReloadTime,
				},
				NextState = "Normal",			
			},
		},
	}
	table.insert(Sprites,#Sprites,li)
end
Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0.0, 0.28 },
	PivotOffset = { 0, 0 },
	Sprite = "antikeram-base",
	UserData = 0,
	
	ChildrenInFront =
	{
		{
			Name = "Reloadod",
			Angle = 0,
			Pivot = { 0, 0 },
			PivotOffset = { 0.0, 0 },
			Sprite = "antikeram-reloadod",
			UserData = 80,
		},
		{
			Name = "Head",
			Angle = 0,
			Pivot = { -0.292, 0.35 },
			PivotOffset = {0.37940630797773656, -0.1956521739130435},
			Sprite = "antikeram-head",
			UserData = 40,

			ChildrenInFront =
			{
				{
					Name = "Hardpoint0",
					Angle = 90,
					Pivot = { -0.292, 0 },
					PivotOffset = { 0, 0 },
				},
			},

			ChildrenBehind =
			{
				{
					Name = "Barrel",
					Angle = 0,
					Pivot = { 0.2, 0},
					PivotOffset = { 0, 0 },
					Sprite = "antikeram-barrel",
					UserData = 60,
				},
				{
					Name = "Krug",
					Angle = 0,
					Pivot = { 0, 0},
					PivotOffset = { 0, 0 },
					Sprite = "antikeram-krug",
					UserData = 40,
					
					ChildrenInFront =
					{
					
					},
				},
			},
		},
	},
}

for i = 1, 24, 1 do
	local li = 
	{
		Name = "lampa"..tostring(i),
		Angle = 15*i,
		Pivot = { -0.378, 0.2},
		PivotOffset = { 0, 0 },
		Sprite = "antikeram-lampa"..tostring(i),
		UserData = 80,
	}
	table.insert(Root.ChildrenInFront[2].ChildrenBehind[2].ChildrenInFront,i,li)
end
