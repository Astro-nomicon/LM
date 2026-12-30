dofile("effects/device_explode_util.lua")

LifeSpan = 2.0
Effects = 
{
	{
		Type = "sparks",
		TimeToTrigger = 0,
		SparkCount = 1,
		LocalPosition = { x = 0, y = 0, z = -2 },	-- how to place the origin relative to effect position and direction (0, 0) 
		Texture = path .. "/effects/media/dogF",
		TrailEffect = "effects/debris_trails.lua",

		Gravity = 981,						-- gravity applied to particle (981 is earth equivalent)
		
		NormalDistribution =					-- distribute sparks evenly between two angles with optional variation
		{
			Mean = 0,
			StdDev = 30,					-- standard deviation at each iteration in degrees (zero will make them space perfectly even)
		},

		Keyframes =							
		{
			{
				Angle = 0,
				RadialOffsetMin = 0,
				RadialOffsetMax = 20,
				ScaleMean = 1.4,
				ScaleStdDev = 0,
				SpeedStretch = 0,
				SpeedMean = 1000,
				SpeedStdDev = 0,
				Drag = 1,
				RotationMean = 0,
				RotationStdDev = 0,
				RotationalSpeedMean = 720,
				RotationalSpeedStdDev = 0,
				AgeMean = 3,
				AgeStdDev = 0,
				AlphaKeys = { 0.01, 0.5 },
				ScaleKeys = { 0.01, 0.5 },
			},
		},
	},
    {
        Type = "sound",
        TimeToTrigger = 0.0,
        LocalPosition = { x = 0, y = 0, z = 0 },
        Sound = path .. "/effects/media/kegadie.mp3",
        Volume = 8,
    },
}