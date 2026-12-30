LifeSpan = 3

SoundEvent = "mods/weapon_pack/effects/flaming_swarm_trail"
--SoundEvent = "effects/beam_impact"

Effects =
{
	{
		Type = "sparks",
		TimeToTrigger = 0.0,
		SparkCount = 500,
		BurstPeriod = 0.001,
		SparksPerBurst = 1,
		LocalPosition = { x = 0, y = 0, z = 0 },
		Sprite = path .. "/effects/media/plaztrail",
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
				RadialOffsetMax = 0,
				ScaleMean = 3,
				ScaleStdDev = 0,
				SpeedStretch = 0,
				SpeedMean = 1,
				SpeedStdDev = 0,
				Drag = 0,
				RotationMean = 0,
				RotationStdDev = 0,
				RotationalSpeedMean = 0,
				RotationalSpeedStdDev = 0,	
				AgeMean = 0.2,
				AgeStdDev = 0.0,
				AlphaKeys = { 0, 0 },
				ScaleKeys = { 0, 0 },
			},
		},
	},
}
