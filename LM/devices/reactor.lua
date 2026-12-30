SelectionWidth = 40.0

UnderwaterDamageRate = nil
UnderwaterDamageMinAngle = nil
UnderwaterDamageMaxStructureRadius = nil
UnderwaterDamageMinDepth = nil

Sprites =
{
	{
		Name = "reactor-base",
		States =
		{
			Normal = { Frames = { { texture = path .. "/devices/reactor/base" }, mipmap = true, }, },
		},
	},
}

NodeEffects =
{
	{
		NodeName = "Reactor",
		EffectPath = "effects/commander_reactor_glow.lua",
		Automatic = false,
	},
	{
		NodeName = "Core",
		EffectPath = "effects/reactor_highlight.lua",
		Automatic = false,
	},
}

Root =
{
	Name = "Reactor",
	Angle = 0,
	Pivot = { 0, -0.01 },
	PivotOffset = { 0, 0 },
	Sprite = "reactor-base",
}