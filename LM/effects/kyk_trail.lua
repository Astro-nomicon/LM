LifeSpan = 3

SoundEvent = "effects/mortar_trail.lua"

Effects =
{
	{
		Type = "sparks",
		TimeToTrigger = 0.0,
		SparkCount = 50,
		BurstPeriod = 0.02,
		SparksPerBurst = 1,
		LocalPosition = { x = 0, y = 0, z = 0 },
		Sprite = path .. "/weapons/media/toxic",
		Gravity = 0,

		NormalDistribution =
		{
			Mean = 0,
			StdDev = 0,
		},
		
		Keyframes =							
		{
			{
				Angle = 0,
				RadialOffsetMin = 0,
				RadialOffsetMax = 20,
				ScaleMean = 1.5,
				ScaleStdDev = 0,
				SpeedStretch = 0,
				SpeedMean = 50,
				SpeedStdDev = 0,
				Drag = 0,
				RotationMean = 180,
				RotationStdDev = 0,
				RotationalSpeedMean = 0,
				RotationalSpeedStdDev = 0,	
				AgeMean = 0.2,
				AgeStdDev = 0,
				AlphaKeys = { 0, 0 },
				ScaleKeys = { 0, 0 },
			},
		},
	},

}
