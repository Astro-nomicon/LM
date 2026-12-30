-- Время жизни актора эффекта. Должно покрывать самую долгую частицу.
LifeSpan = 6
IgnoreHidden = true

Sprites = {}
-- Функция для осколков (теперь они более хаотичные, имитируют куски металла и ракет)
function Shrapnel(delay, count)
    return {
        Type = "sparks",
        TimeToTrigger = delay,
        SparkCount = count,
        SparksPerBurst = count,
        LocalPosition = { x = 0, y = 0, z = -1 },
        Texture = "effects/media/flame.dds",
        Gravity = 700,        -- Чуть увеличили гравитацию, чтобы тяжелый мусор падал быстрее
        EvenDistribution = { Min = -180, Max = 180, StdDev = 20 }, -- Больше хаоса в разлете
        Keyframes =
        {
            {
                Angle = 0,
                RadialOffsetMin = 0,
                RadialOffsetMax = 30,
                ScaleMean = 0.5,
                ScaleStdDev = 0.4,    -- Сильный разброс размеров (от мелких болтов до крупных кусков)
                SpeedStretch = 0.1,   -- Сильнее вытягиваются в полете
                SpeedMean = 900,
                SpeedStdDev = 350,    -- Очень нестабильная скорость разлета
                Drag = 1.5,
                RotationMean = 0,
                RotationStdDev = 360, -- Бешеное вращение
                RotationalSpeedMean = 0,
                RotationalSpeedStdDev = 200,
                AgeMean = 1.0,
                AgeStdDev = 0.5,
                AlphaKeys = { 0.1, 0.8 }, 
                ScaleKeys = { 0.1, 1 },
                colour = { 200, 180, 150, 255 }, -- Грязновато-серый оттенок для осколков
            },
        },
    }
end

Effects =
{
    -- 1. Тряска экрана
    {
        Type = "shake",
		PlayForEnemy = true,
		FalloffStart = 1000,
		FalloffEnd = 5000,
		TimeToTrigger = 0,
		TimeToLive = 3,
		Magnitude = 30,
    },

    -- 2. Вспышка и Ударная волна
    -- Начинается с ядовито-желтого (как слизь на бомбе), резко уходит в глубокий красный
    {
        Type = "sprite",
        TimeToTrigger = 0,
        LocalPosition = { x = 0, y = 0, z = -10 },
        Sprite = "effects/media/AdditiveLarge",
        Additive = true,
        TimeToLive = 0.5,    
        InitialSize = 12,     
        ExpansionRate = 400,  
        Angle = 0,
        Colour1Time = 0.05,
        Colour2Time = 0.45,
        Colour1 = { 255, 230, 50, 150 }, -- Яркий желтый старт (полупрозрачный)
        Colour2 = { 150, 10, 10, 0 },    -- Затухает в темно-красный
    },

    -- 3. Основное огненное ядро (Багрово-Красное)
    -- Отражает цвет основного корпуса снаряда
    {
        Type = "sparks",
        TimeToTrigger = 0,
        SparkCount = 10,      
        SparksPerBurst = 10,
        LocalPosition = { x = 0, y = 0, z = -2 },
        Sprite = "effects/media/ExplosionMedium",
        Gravity = -10,
        EvenDistribution = { Min = -180, Max = 180, StdDev = 5 },
        Keyframes = {
            {
                Angle = 0,
                RadialOffsetMin = 0, RadialOffsetMax = 15,
                ScaleMean = 4.0, ScaleStdDev = 1.0, 
                SpeedMean = 300, SpeedStdDev = 100,
                Drag = 4, 
                RotationMean = 0, RotationStdDev = 180,
                RotationalSpeedMean = 0, RotationalSpeedStdDev = 50, 
                AgeMean = 1.0, AgeStdDev = 0.2,
                AlphaKeys = { 0.1, 0.7 },
                ScaleKeys = { 0.1, 1.0 },
                colour = { 180, 25, 20, 255 }, -- Глубокий, агрессивный красный
            }
        }
    },

    -- 4. Вторичное ядро / Всплески "слизи" (Ядовито-желтые)
    -- Добавляет тот самый контрастный акцент, который есть на рисунке
    {
        Type = "sparks",
        TimeToTrigger = 0.05, -- Появляется на долю секунды позже
        SparkCount = 8,      
        SparksPerBurst = 8,
        LocalPosition = { x = 0, y = 0, z = -1 },
        Sprite = "effects/media/ExplosionMedium",
        Gravity = 20,         -- Слегка опадает вниз, как жидкость/густая краска
        EvenDistribution = { Min = -180, Max = 180, StdDev = 20 },
        Keyframes = {
            {
                Angle = 0,
                RadialOffsetMin = 10, RadialOffsetMax = 30,
                ScaleMean = 2.5, ScaleStdDev = 0.8, -- Меньше основного ядра, работает как акцент
                SpeedMean = 450, SpeedStdDev = 150, -- Разлетается резче
                Drag = 5, 
                RotationMean = 0, RotationStdDev = 180,
                RotationalSpeedMean = 20, RotationalSpeedStdDev = 30, 
                AgeMean = 0.8, AgeStdDev = 0.2,
                AlphaKeys = { 0.1, 0.8 },
                ScaleKeys = { 0.1, 0.8 },
                colour = { 245, 210, 30, 255 }, -- Ядовито-желтый цвет
            }
        }
    },

    -- 5. Тяжелый грязный дым
    -- Закопченный, с легким ржавым/коричневым оттенком
    {
        Type = "sparks",
        TimeToTrigger = 0.1,
        SparkCount = 20,     
        SparksPerBurst = 20,
        LocalPosition = { x = 0, y = 0, z = -3 },
        Sprite = "effects/media/ExplosionMedium",
        Gravity = -25,       
        EvenDistribution = { Min = -180, Max = 180, StdDev = 15 },
        Keyframes = {
            {
                Angle = 0,
                RadialOffsetMin = 10, RadialOffsetMax = 40,
                ScaleMean = 6.0, ScaleStdDev = 2.0, -- Сильный разброс размеров клубов дыма
                SpeedMean = 180, SpeedStdDev = 80,
                Drag = 2.5,
                RotationMean = 0, RotationStdDev = 180,
                RotationalSpeedMean = 15, RotationalSpeedStdDev = 30, 
                AgeMean = 4.5, AgeStdDev = 1.0,
                AlphaKeys = { 0.1, 0.6 }, 
                ScaleKeys = { 0.2, 1.4 }, 
                colour = { 25, 20, 18, 220 }, -- Очень темный, почти черный дым с каплей теплого коричневого
            }
        }
    },

    -- 6. Добавляем разлет осколков, вызывая нашу функцию
    Shrapnel(0.02, 35),
	{
		Type = "sound",
		TimeToTrigger = 0.0,
		LocalPosition = { x = 0, y = 0, z = 0 },
		Sound = path .. "/effects/media/Eplosion-balon.ogg",
		Volume = 1,
		Priority = 192,
	},
}