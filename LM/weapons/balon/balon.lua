Scale = 1
SelectionWidth = 210.0
SelectionHeight = 60.0
SelectionOffset = { -15, -50 }
RecessionBox =
{
	Size = { 100, 60 },
	Offset = { -200, -180 },
}
--CanFlip = false

WeaponMass = 900.0
HitPoints = 1250.0

EnergyProductionRate = 0.0
MetalProductionRate = -30.0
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

FireEffect = path .. "/effects/balon_fire.lua"
ConstructEffect = "effects/device_construct.lua"
CompleteEffect = "effects/device_complete.lua"
DestroyEffect = path .. "/effects/balon_explode.lua"
DestroyUnderwaterEffect = "mods/dlc2/effects/device_explode_submerged_large.lua"
--ShellEffect = "effects/shell_eject_cannon.lua"
ReloadEffect = path .. "/effects/balon_reload.lua"
ReloadEffectOffset = -2
Projectile = "balonP"
BarrelLength = 180.0
MinFireClearance = 500
FireClearanceOffsetInner = 20
FireClearanceOffsetOuter = 40
AttractZoomOutDuration = 1
ReloadTime = 180.0
ReloadTimeIncludesBurst = false
MinFireSpeed = 0
MaxFireSpeed = 0.1
MinFireRadius = 200.0
MaxFireRadius = 600.0
MinVisibility = 0.1
MaxVisibilityHeight = 1000
MinFireAngle = 15
MaxFireAngle = 60
KickbackMean = 50
KickbackStdDev = 0.1
MouseSensitivityFactor = 1
PanDuration = 0
FireStdDev = 0
FireStdDevAuto = 0
Recoil = 0

-- MissileDisruptionMin = 0.5
-- MissileDisruptionStdDevMin = 400
-- MissileDisruptionStdDevMax = 600

EnergyFireCost = 0
MetalFireCost = 2000.0
RoundsEachBurst = 1

ShowFireAngle = true

dofile("effects/device_smoke.lua")
SmokeEmitter = StandardDeviceSmokeEmitter

Sprites =
{
	{
		Name = "Balon-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/balon/base" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Balon-head",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/balon/head" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
	{
		Name = "Balon-stick",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/balon/stick" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
    {
		Name = "Balon-kyk",
		States =
		{
			Normal = {Frames = { { texture = path .. "/weapons/media/balon" }, mipmap = true, }, },
			Idle = Normal,
			Reload = {Frames = { { texture = path .. "/weapons/media/empty" }, mipmap = true, duration = ReloadTime + ReloadEffectOffset,}, },
			ReloadEnd = {Frames = { { texture = path .. "/weapons/media/balon" }, mipmap = true, duration = 2, }, NextState = "Normal", },
		},
	},
    {
		Name = "Balon-empty",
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
	Pivot = { 0.1, -0.40301003344481606 },
	PivotOffset = { 0, 0 },
	Sprite = "Balon-base",
	UserData = 0,

	ChildrenBehind =
	{
        {
			Name = "Stick",
			Angle = 15,
			Pivot = {-0.17307692307692307, -0.11333333333333333},
			PivotOffset = {-0.4199134199134199, -0.03260869565217391},
			Sprite = "Balon-stick",
			UserData = 30,

            ChildrenInFront =
            {
                {
                    Name = "Empty",
                    Angle = -15,
                    Pivot = {-0.3722943722943723, 0.03804347826086957},
                    PivotOffset = { 0, 0 },
                    Sprite = "Balon-empty",
			        UserData = 60,

                    ChildrenInFront =
                    {
                        {
                            Name = "Head",
                            Angle = 0,
                            Pivot = {0, 0},
                            PivotOffset = {0, 0},
                            Sprite = "Balon-head",
                            UserData = 60,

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
                                    Pivot = { 0, 0 },
                                    PivotOffset = { 0, 0 },
                                },
                            },

                            ChildrenBehind =
                            {
                                {
                                    Name = "Kyk",
                                    Angle = 90,
                                    Pivot = {0.22727272727272727, 0},
                                    PivotOffset = { 0.0, 0 },
                                    Sprite = "Balon-kyk",
                                    UserData = 90,
                                },
                            },
                        },
                    },
                },
            },
		},
	},
}
