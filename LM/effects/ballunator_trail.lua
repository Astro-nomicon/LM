--  age (in seconds) at which the explosion actor deletes itself
--  make sure this exceedes the age of all effects
LifeSpan = 25.0
SoundEvent = "mods/weapon_pack/effects/20mmcannon_trail.lua"
Effects =
{
	{
		Type = "trail",
		Texture = path .. "/weapons/media/alkobeam",
		LocalPosition = { x = 0, y = 0, z = 9.0 },
		Colour = { 200, 200, 200, 200 },
		Additive = false,
		Width = 30,  
		Length = 0.3,
		Keyframes = 100,
		KeyframePeriod = 0.05,
		RepeatRate = 0.01,
		ScrollRate = 0,
		FattenRate = 0,
	}
}
