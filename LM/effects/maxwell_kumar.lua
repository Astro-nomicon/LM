--  age (in seconds) at which the explosion deletes itself
--  make sure this exceedes the age of all effects
LifeSpan = 1.25

Effects =
{
	{
		Type = "sparks",
		TimeToTrigger = 0.0,
		SparkCount = 25,
		BurstPeriod = 0.1,
		SparksPerBurst = 1,
		LocalPosition = { x = 0, y = 0, z = -50 },
		Sprite = "effects/media/smoke",

		Gravity = 0,

		NormalDistribution =					-- distribute sparks evenly between two angles with optional variation
		{
			Mean = 0,
			StdDev = 10,						-- standard deviation at each iteration in degrees (zero will make them space perfectly even)
		},
		
		Keyframes =							
		{
			{
				Angle = 0,
				RadialOffsetMin = 0,
				RadialOffsetMax = 20,
				ScaleMean = 1,
				ScaleStdDev = 0.015,
				SpeedStretch = 0,
				SpeedMean = 50,
				SpeedStdDev = 5,
				Drag = 0.1,
				RotationMean = 0,
				RotationStdDev = 45,
				RotationalSpeedMean = 0,
				RotationalSpeedStdDev = 15,	
				AgeMean = 1.5,
				AgeStdDev = .025,
				AlphaKeys = { 0.1, 0.2 },
				ScaleKeys = { 0.1, 0.02 },
				colour = { 168, 0, 168, 255 },
			},
		},
	},
	
	
}
