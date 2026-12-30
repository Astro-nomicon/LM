LifeSpan = 4

Effects =
{
	{
		Type = "sprite",
		TimeToTrigger = 0,
		LocalPosition = { x = 0, y = 0, z = -1000 },
		LocalVelocity = { x = 0, y = 0, z = 0 },
		Acceleration = { x = 0, y = 0, z = 0 },
		Drag = 0.0,
		Sprite = "effects/media/glow03.dds",
		Additive = true,
		TimeToLive = 3.8,
		InitialSize = 100,
		ExpansionRate = 0,
		Angle = 90,
		AngularVelocity = 3,
		RandomAngularVelocityMagnitude = 0,
		Colour1Time = 0.01,
		Colour2Time = 0.8,
		Colour3Time = 1,
		Colour1 = { 255, 200, 200, 255 },
		Colour2 = { 255, 200, 200, 255 },
		Colour3 = { 0, 0, 0, 0 },
	},
	{
		Type = "sound",
		TimeToTrigger = 0.0,
		LocalPosition = { x = 0, y = 0, z = 0 },
		Sound = path .. "/effects/media/fleshbenk.mp3",
		Volume = 15,
	},
}