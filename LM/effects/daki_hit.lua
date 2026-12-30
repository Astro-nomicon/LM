LifeSpan = 3
Effects = 
{
	{
        Type = "sound",
        TimeToTrigger = 0.0,
        LocalPosition = { x = 0, y = 0, z = 0 },
        Sound = path .. "/effects/media/podushka.mp3",
        Volume = 20,
		--Priority = 192,
    },
	{
		Type = "sparks",
		TimeToTrigger = 0.1,
		SparkCount = 30,
		LocalPosition = { x = 0, y = 50, z = -3 },
		Texture = path .. "/effects/media/pero",

		Gravity = 200,
		
		EvenDistribution =
		{
			Min = -180,
			Max = 180,
			StdDev = 4,
		},

		Keyframes =							
		{
			{
				Angle = 0,
				RadialOffsetMin = -30,
				RadialOffsetMax = 30,
				ScaleMean = 1,
				ScaleStdDev = 0.5,
				SpeedStretch = 0,
				SpeedMean = 500,
				SpeedStdDev = 100,
				Drag = 2,
				RotationMean = 0,
				RotationStdDev = 45,
				RotationalSpeedMean = 0.5,
				RotationalSpeedStdDev = 0,
				AgeMean = 1.5,
				AgeStdDev = 0.5,
				AlphaKeys = { 0.1, 0.5 },
				ScaleKeys = { 0.1, 0.5 },
			},
		},
	},
}