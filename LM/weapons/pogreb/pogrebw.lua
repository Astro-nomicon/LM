dofile(path .. "/weapons/pogreb.lua")

SelectionOffset = { 0.0, 14.0 }
Projectile = "pogrebw"
Sprites =
{
	{
		Name = "pogreb-basew",
		States =
		{
			Normal = { Frames = { { texture = path .. "/weapons/pogreb/basew" }, mipmap = true, }, },
			Idle = Normal,
		},
	},
}
Root.Pivot = { 0, 0.04 }
Root.Sprite = "pogreb-basew"