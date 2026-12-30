dofile(path .. "/devices/core/core.lua")

Mass = 350.0
HitPoints = 110.0
EnergyProductionRate = 45
MetalProductionRate = 4.0
EnergyStorageCapacity = 2000.0
MetalStorageCapacity = 300.0

Sprites =
{
	{
		Name = "core-head2",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/core/head2" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}
Root =
{
	Name = "Base",
	Angle = 0,
	Pivot = { 0, -0.775 },
	PivotOffset = { 0, 0 },
	Sprite = "core-base",

	ChildrenBehind =
	{
		{
			Name = "Head",
			Angle = 0,
			Pivot = { 0, -1.25 },
			PivotOffset = {0, 0 },
			Sprite = "core-head2",
			UserData = 99,
		},
	},
}
