dofile(path .. "/weapons/projectile_utils.lua")

local missile = FindProjectile("missile")
if missile 
then
	missile.AntiAirDamage = 10
	missile.AntiAirHitpoints = 10
end

local c20mm = FindProjectile("cannon20mm")
if c20mm
then
	table.insert(c20mm.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.25})
	table.insert(c20mm.DamageMultiplier, { SaveName = "potatobags", Direct = 0.6, Splash = 0.6 })
else
	c20mm.DamageMultiplier = {
		{SaveName = "balonP", AntiAir = 0.25},
		{ SaveName = "potatobags", Direct = 0.6, Splash = 0.6 }
	}
end

local can = FindProjectile("cannon")
if can
then
	table.insert(can.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.25})
else
	can.DamageMultiplier = {
		{SaveName = "balonP", AntiAir = 0.25},
	}
end

local sniper2 = FindProjectile("sniper2")
if sniper2 
then
	sniper2.ProjectileDamage = 50 
	sniper2.WeaponDamageBonus = 120
end

-- local sniper = FindProjectile("sniper")
-- if sniper
-- then
-- 	sniper.Effects.Impact = {["default"] = path .. "/effects/balon_hit.lua"}
-- end

local rocketemp = FindProjectile("rocketemp")
if rocketemp 
then
	rocketemp.EMPDuration = 8 
end

if dlc1Var_Active 
then
	local buzz = FindProjectile("buzzsaw")
	if buzz 
	then
		if buzz.DamageMultiplier 
		then table.insert(buzz.DamageMultiplier, {SaveName = "spudi", Direct = 8, Splash = 0})
		else buzz.DamageMultiplier = {{SaveName = "spudi", Direct = 8, Splash = 0}}
		end
	end
	local howitzer = FindProjectile("howitzer")
	if howitzer 
	then
		if howitzer.DamageMultiplier 
		then 
			table.insert(howitzer.DamageMultiplier, {SaveName = "alkobeam", Block = 200})
			table.insert(howitzer.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.25})
		else 
			howitzer.DamageMultiplier = {
				{SaveName = "alkobeam", Block = 200},
				{SaveName = "balonP", AntiAir = 0.25}
			}
		end
	end
end

if dlc2Var_Active 
then
	local dome_barrier = FindProjectile("dome_barrier")
	if dome_barrier 
	then
		dome_barrier.AntiAirHitpoints = 100
		dome_barrier.AntiAirDamage = 100

		if dome_barrier.DamageMultiplier 
		then
			table.insert(dome_barrier.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.1})
		else
			dome_barrier.DamageMultiplier = {{SaveName = "balonP", AntiAir = 0.1}}
		end
	end

	local turret = FindProjectile("turret")
	if turret 
	then
		if turret.DamageMultiplier 
		then 
			table.insert(turret.DamageMultiplier, {SaveName = "alkobeam", Block = 200})
			table.insert(turret.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.25})
		else 
			turret.DamageMultiplier = {
				{SaveName = "alkobeam", Block = 200},
				{SaveName = "balonP", AntiAir = 0.25}
			}
		end
	end
end

local shrapnel = FindProjectile("shrapnel")
if shrapnel 
then
	if shrapnel.DamageMultiplier 
	then
		table.insert(shrapnel.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.4})
		table.insert(shrapnel.DamageMultiplier, {SaveName = "grotovuhamet", AntiAir = 0.4})
		table.insert(shrapnel.DamageMultiplier, {SaveName = "flaminggrotovuhamet", AntiAir = 0.4})
		table.insert(shrapnel.DamageMultiplier, {SaveName = "alkinggrotovuhamet", AntiAir = 0.4})
	else
		shrapnel.DamageMultiplier = {
			{SaveName = "balonP", AntiAir = 0.4},
			{SaveName = "grotovuhamet", AntiAir = 0.4},
			{SaveName = "flaminggrotovuhamet", AntiAir = 0.4},
			{SaveName = "alkinggrotovuhamet", AntiAir = 0.4}
		}
	end
end

local shotgun = FindProjectile("shotgun")
if shotgun 
then
	if shotgun.DamageMultiplier 
	then
		table.insert(shotgun.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.3})
		table.insert(shotgun.DamageMultiplier, {SaveName = "grotovuhamet", AntiAir = 0.5})
		table.insert(shotgun.DamageMultiplier, {SaveName = "flaminggrotovuhamet", AntiAir = 0.5})
		table.insert(shotgun.DamageMultiplier, {SaveName = "alkinggrotovuhamet", AntiAir = 0.5})
	else
		shotgun.DamageMultiplier = {
			{SaveName = "balonP", AntiAir = 0.3},
			{SaveName = "grotovuhamet", AntiAir = 0.5},
			{SaveName = "flaminggrotovuhamet", AntiAir = 0.5},
			{SaveName = "alkinggrotovuhamet", AntiAir = 0.5}
		}
	end
end

local laser = FindProjectile("laser")
if laser 
then
	if laser.DamageMultiplier 
	then
		table.insert(laser.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.0001})
		table.insert(laser.DamageMultiplier, {SaveName = "grotovuhamet", AntiAir = 0.001})
		table.insert(laser.DamageMultiplier, {SaveName = "flaminggrotovuhamet", AntiAir = 0.001})
		table.insert(laser.DamageMultiplier, {SaveName = "alkinggrotovuhamet", AntiAir = 0.001})
	else
		laser.DamageMultiplier = {
			{SaveName = "balonP", AntiAir = 0.0001},
			{SaveName = "grotovuhamet", AntiAir = 0.001},
			{SaveName = "flaminggrotovuhamet", AntiAir = 0.001},
			{SaveName = "alkinggrotovuhamet", AntiAir = 0.001}
		}
	end
end

if dlc3Var_Active 
then
	local empbeam = FindProjectile("emp_beam")
	if empbeam
	then
		if empbeam.DamageMultiplier
		then
			table.insert(empbeam.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.0001})
			table.insert(empbeam.DamageMultiplier, {SaveName = "grotovuhamet", AntiAir = 0.001})
			table.insert(empbeam.DamageMultiplier, {SaveName = "flaminggrotovuhamet", AntiAir = 0.001})
			table.insert(empbeam.DamageMultiplier, {SaveName = "alkinggrotovuhamet", AntiAir = 0.001})
		else
			empbeam.DamageMultiplier = {
				{SaveName = "balonP", AntiAir = 0.0001},
				{SaveName = "grotovuhamet", AntiAir = 0.001},
				{SaveName = "flaminggrotovuhamet", AntiAir = 0.001},
				{SaveName = "alkinggrotovuhamet", AntiAir = 0.001}
			}
		end
	end

	local fb = FindProjectile("fireball")
	if fb
	then
		if fb.DamageMultiplier
		then
			table.insert(fb.DamageMultiplier, {SaveName = "balonP", AntiAir = 0.25})
		else
			fb.DamageMultiplier = {
				{SaveName = "balonP", AntiAir = 0.25}
			}
		end
	end
end

-- if dlc3Var_Active 
-- then
-- 	local water = FindProjectile("water")
-- 	if water 
-- 	then
-- 		water.HeatingParams.Debug = true
-- 	end
-- end

table.insert(Projectiles,
{
	SaveName = "thrust",
	ProjectileType = "bullet",
	ProjectileSprite = nil,
	ProjectileSpriteMipMap = true,
	--ExpiresOnFreeFall = true,
	DrawBlurredProjectile = true,
	ProjectileMass = 1,
	ProjectileDrag = 0,
	DeflectedByShields = true,
	DeflectedByTerrain = false,
	ExplodeOnTouch = false,
	ProjectileThickness = 0.0,
	ProjectileShootDownRadius = 0,
	Impact = 0,
	ImpactMomentumLimit = 0,
	ProjectileDamage = 0,
	SpeedIndicatorFactor = 5,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	MaxAge = 0.0001,
	Gravity = 0,
	
	Effects =
	{
		Impact =
		{
			["default"] = nil,
		},
		Deflect =
		{
			["default"] = nil,
		},
	},
})

table.insert(Projectiles,
{
	SaveName = "ads",

	ProjectileType = "mortar",
	ProjectileSprite = nil,
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 5,
	ProjectileDrag = 0,
	DisableShields = true,
	DeflectedByShields = false,
	DeflectedByTerrain = false,
	ExplodeOnTouch = false,
	CollidesWithBackgroundMaterials = true,
	ProjectileThickness = 5.0,
	ProjectileShootDownRadius = 5,
	Impact = 25000,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 10.0,
	ProjectileSplashDamage = 10.0,
	ProjectileSplashDamageMaxRadius = 250.0,
	ProjectileSplashMaxForce = 1000,
	--PenetrationDamage = 151,
	--PenetrationSpeedMultiplier = 1.0,
	SpeedIndicatorFactor = 1,
	Gravity = 0,
	DamageMultiplier = 
	{ 
		{ SaveName = "default", Direct = 0, Splash = 0 }, 
		--{ SaveName = "bracing", Direct = 1, Splash = 0 }, 
		--{ SaveName = "backbracing", Direct = 1, Splash = 0 },
		{ SaveName = "kega", Direct = 10, Splash = 100 },
		{ SaveName = "core", Direct = 10, Splash = 0 },
		{ SaveName = "thruster", Direct = 3, Splash = 0 },
		{ SaveName = "reactor", Direct = 5, Splash = 0 },
	},

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Sprite = path .. "/weapons/media/ads",
			Pivot = { 0, 0 },
			Scale = 3,
		}
	},

	TrailEffect = "effects/sniper_trail.lua",

	Effects =
	{
		ImpactDevice =
		{
			["sandbags"] = "effects/bullet_sandbag_hit.lua",
		},
		Impact =
		{
			["default"] = path .. "/effects/ads_hit.lua",
		},
		Deflect =
		{
			["bracing"] = "effects/bullet_bracing_hit.lua",
			["backbracing"] = "effects/bullet_bracing_hit.lua",
			["armour"] = "effects/bullet_armor_ricochet.lua",
			["door"] = "effects/bullet_armor_ricochet.lua",
			["shield"] = "effects/energy_shield_ricochet.lua",
		},
		--[[Penetrate =
		{
			["bracing"] = path .. "/effects/adskill.lua",
			--["bracing"] = path .. "/effects/adskill.lua",
			["backbracing"] = "effects/bullet_bracing_hit.lua",
			--["armour"] = "effects/bullet_armor_hit.lua",
			--["door"] = "effects/bullet_armor_hit.lua",
		},]]
	},
})

table.insert(Projectiles,
{
	SaveName = "bdsm",
	ProjectileType = "mortar",
	DrawBlurredProjectile = false,
	ProjectileMass = 10.0,
	ProjectileDrag = 1,
	--DisableShields = true,
	DeflectedByShields = true,
	ExplodeOnTouch = false,
	Impact = 200000,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 0,
	ProjectileSplashDamage = 0,
	ProjectileSplashDamageMaxRadius = 0,
	ProjectileSplashMaxForce = 0,
	SpeedIndicatorFactor = 0.04,
	AntiAirDamage = 20.0,
	AntiAirHitpoints = 20,
	CanBeShotDown = true,
	CollidesWithBeams = true,
	CollidesWithProjectiles = false,
	CollidesWithLike = true,
	Gravity = 1000,
	ProjectileThickness = 3.0,
	ProjectileShootDownRadius = 5,
	ProjectileShootDownRadiusBeamWidth = 5,
	WeaponDamageBonus = 75.0,

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Sprite = path .. "/weapons/media/groosha1",
			Pivot = { 0, 0 },
			Scale = 0.55,
		}
	},
	TrailEffect = path .. "/effects/bdsm_trail.lua",
	Effects =
	{
		Impact =
		{
			["default"] = path .. "/effects/bdsm_hit.lua",
		},
		Deflect =
		{
			["shield"] = { Effect = "effects/energy_shield_ricochet.lua" },
		},
	},
})

--spawntoxic = { Effect = "effects/impact_medium.lua", Splash = true, Projectile = { Count = 8, Type = "toxic", Speed = -600, StdDev = 4, }, Offset = -10, Terminate = true, }
--spawntoxicpen = { Effect = "effects/impact_medium.lua", Splash = false, Projectile = { Count = 4, Type = "toxic", Speed = -300, StdDev = 4, }, Offset = -10, Terminate = true, }
table.insert(Projectiles,
{
	SaveName = "grotovuhamet",
	ProjectileType = "mortar",
	DrawBlurredProjectile = false,
	ProjectileMass = 300.0,
	ProjectileDrag = 0,
	ProjectileIncendiary = false,
	DeflectedByShields = false,
	ExplodeOnTouch = false,
	CanBeShotDown = true,
	ProjectileThickness = 50.0,
	ProjectileShootDownRadius = 80,
	AntiAirDamage = 300.0,
	AntiAirHitpoints = 180,
	Impact = 500000,
	DisableShields = true,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 400.0,
	ProjectileSplashDamage = 100.0,
	ProjectileSplashDamageMaxRadius = 350.0,
	ProjectileSplashMaxForce = 100000,
	PenetrationDamage = 400,
	PenetrationSpeedMultiplier = 0.7,
	SpeedIndicatorFactor = 1,
	Gravity = 200,
	CollidesWithBeams = true,
	CollidesWithProjectiles = true,
	MagneticModifierFriendly = 0.2,
	WeaponDamageBonus = 50.0,

	MagneticModifierEnemy = 0.1,
	FieldRadius = 60,
	FieldType = 4,
	FieldCreatesImpactProjectile = true,
	FieldIntersectionNearest = false,

	TrailEffect = path .. "/effects/grotovuhamet_trail.lua",

	DamageMultiplier = {
		{ SaveName = "laser", Block = 200 },
		{ SaveName = "firebeam", Block = 200 },
		{ SaveName = "magnabeam", Block = 200 },
		{ SaveName = "alkobeam", Block = 200 }
	},

	-- HeatingParams = {
	-- 	Amount = -150,
	-- 	Radius = 50,
	-- 	Debug = true,
	-- 	Penetration = 110,
	-- },

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = 0,
			Scale = 3,
			Sprite = path .. "/weapons/grotovuhamet/grot",
		}
	},
		
	Effects =
	{
		Impact =
		{
			["default"] = { Effect = "effects/impact_medium.lua", Splash = true, Projectile = { Count = 8, Type = "toxic", Speed = -600, StdDev = 4}, Offset = -10, Terminate = true },
			--["antiair"] = spawntoxic,
		},

		Penetrate =
		{
			["default"] = { Effect = "effects/impact_medium.lua", Splash = false, Projectile = { Count = 4, Type = "toxic", Speed = -300, StdDev = 4}, Offset = -10, Terminate = false },
		},
	},
})

table.insert(Projectiles,
{
	SaveName = "toxic",
	ProjectileType = "mortar",
	ProjectileSpriteMipMap = false,
	DrawBlurredProjectile = false,
	ProjectileMass = 70,
	ProjectileDrag = 50,
	Impact = 200000,
	DestroyShields = false,
	DeflectedByShields = true,
	ProjectileThickness = 5.0,
	ProjectileShootDownRadius = 5,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 20.0,
	ProjectileSplashDamage = 75.0,
	ProjectileSplashDamageMaxRadius = 80.0,
	ProjectileSplashMaxForce = 1000,
	CollidesWithBeams = false,
	SpeedIndicatorFactor = 10,
	WeaponDamageBonus = 30.0,
	--EnemyCanTeleport = false,
	--EMPRadius = 300,
	--EMPOffset = 50,
	--EMPDuration = 15,
	TrailEffect = path .. "/effects/toxic_trail.lua",	
	Projectile = 
    {
		Root =
		{
			Name = "Root",
			Sprite = path .. "/weapons/media/toxic",
			Angle = 180,
			Scale = 2.0,
		}
	},

	Effects =
	{
		Impact =
		{
			["default"] = "effects/impact_mortar_incendiary_no_fire.lua",
		},
		
		Deflect =
		{
			["shield"] = "effects/energy_shield_ricochet.lua",
		},
	},
})
--[[
-- Only adjusts a specific component of a damage multiplier ("Direct", "Splash", "Fire", "Ray", "AntiAir", or "Block")
-- e.g. SetDamageMultiplierSpecific("shrapnel", "howitzer", "AntiAir", 0.28)
function SetDamageMultiplierSpecific(saveName, saveNameTarget, type, multiplier, multiplyExisting)
	local projSource = FindProjectile(saveName)
	if projSource then
		local existing = FindDamageMultiplier(projSource, saveNameTarget)
		if existing then
			if multiplyExisting and existing[type] then
				existing[type] = multiplier*existing[type]
			else
				existing[type] = multiplier
			end
		else
			if projSource.DamageMultiplier == nil then
				projSource.DamageMultiplier = {}
			end
			table.insert(projSource.DamageMultiplier, { SaveName = saveNameTarget, [type] = multiplier})
		end
	end
end]]

minomet20 = { Effect = nil, Projectile = { Count = 5, Type = "minomet2", Speed = 700, StdDev = 4}, Offset = 0, Terminate = true, Splash = false,}
minomet30 = { Effect = nil, Projectile = { Count = 1, Type = "minomet3", Speed = 0, StdDev = 0 }, Offset = 0, Terminate = true, Splash = false,}
table.insert(Projectiles,
{
	SaveName = "minomet1",
	ProjectileType = "mortar",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 30,
	--ProjectileDrag = 50,
	Impact = 100000,
	DestroyShields = true,
	DeflectedByShields = false,
	DeflectedByTerrain = false,
	ExplodeOnTouch = true,
	PassesThroughMaterials = true,
	CanBeShotDown = true,
	ProjectileThickness = 20.0,
	ProjectileShootDownRadius = 50,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 0.0,
	ProjectileSplashDamage = 175.0,
	ProjectileSplashDamageMaxRadius = 200.0,
	ProjectileSplashMaxForce = 80000,
	AntiAirDamage = 200.0,
	AntiAirHitpoints = 100,
	Gravity = 0,
	CollidesWithBeams = true,
	CollidesWithProjectiles = true,
	SpeedIndicatorFactor = 1,
	WeaponDamageBonus = 50.0,
	Projectile = 
    {
		Root =
		{
			Name = "Root",
			Angle = 90,
			Sprite = path .. "/weapons/media/kegamingroup",
			Pivot = { 0, 0 },
			Scale = 0.8,
		}
	},
	TrailEffect = "effects/sniper_trail.lua",
	DamageMultiplier = 
	{ 
		{ SaveName = "BallunatorP", AntiAir = 25/2},
		{ SaveName = "BallunatorPP", AntiAir = 75/8},
		{ SaveName = "BallunatorPPP", AntiAir = 25/3},
	},
	Effects =
	{
		Impact =
		{
			["default"] = path.. "/effects/kega_explode.lua",
		},
		
		Age =
		{
			t2000 = minomet20,
		},
	},
})

table.insert(Projectiles,
{
	SaveName = "minomet2",
	ProjectileType = "mortar",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 30,
	ProjectileDrag = 100,
	Impact = 100000,
	DestroyShields = true,
	DeflectedByShields = false,
	DeflectedByTerrain = false,
	ExplodeOnTouch = true,
	PassesThroughMaterials = true,
	CanBeShotDown = true,
	ProjectileThickness = 20.0,
	ProjectileShootDownRadius = 50,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 0.0,
	ProjectileSplashDamage = 80.0,
	ProjectileSplashDamageMaxRadius = 100.0,
	ProjectileSplashMaxForce = 40000,
	AntiAirDamage = 40.0,
	AntiAirHitpoints = 20,
	Gravity = 0,
	CollidesWithBeams = true,
	CollidesWithProjectiles = true,
	SpeedIndicatorFactor = 10,
	WeaponDamageBonus = 25.0,
	Projectile = 
    {
		Root =
		{
			Name = "Root",
			Angle = 90,
			Sprite = path .. "/weapons/media/kegamin0",
			Pivot = { 0, 0 },
			Scale = 0.8,
		}
	},
	TrailEffect = nil,
	DamageMultiplier = 
	{ 
		{ SaveName = "BallunatorP", AntiAir = 25/2},
		{ SaveName = "BallunatorPP", AntiAir = 75/8},
		{ SaveName = "BallunatorPPP", AntiAir = 25/3},
	},
	Effects =
	{
		Impact =
		{
			["default"] = path.. "/effects/kega_explode.lua",
		},
		
		Age =
		{
			t3000 = minomet30,
		},
	},
})

table.insert(Sprites, 
{ 
	Name = "keganim", 
	States =
	{
		kegaminloop =
		{
			RandomStartFrame = false,
			Frames =
			{
				{ texture = path .. "/weapons/media/kegamin0", duration = 1 },
				{ texture = path .. "/weapons/media/kegamin1" },
				{ texture = path .. "/weapons/media/kegamin2" },
				{ texture = path .. "/weapons/media/kegamin3" },
				{ texture = path .. "/weapons/media/kegamin4" },
				{ texture = path .. "/weapons/media/kegamin5" },
				{ texture = path .. "/weapons/media/kegamin6" },
				{ texture = path .. "/weapons/media/kegamin5" },
				{ texture = path .. "/weapons/media/kegamin4" },
				{ texture = path .. "/weapons/media/kegamin3" },
				{ texture = path .. "/weapons/media/kegamin2" },
				{ texture = path .. "/weapons/media/kegamin1" },
				duration = 0.05,
				blendColour = false,
				blendCoordinates = false,
				mipmap = true,
			},
			NextState = "kegaminloop",
		},
	},
})

table.insert(Projectiles,
{
	SaveName = "minomet3",
	ProjectileType = "mortar",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 1,
	ProjectileDrag = 0,
	Impact = 100000,
	DestroyShields = true,
	DeflectedByShields = false,
	DeflectedByTerrain = false,
	ExplodeOnTouch = true,
	PassesThroughMaterials = true,
	CanBeShotDown = true,
	ProjectileThickness = 10.0,
	ProjectileShootDownRadius = 30,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 0.0,
	ProjectileSplashDamage = 80.0,
	ProjectileSplashDamageMaxRadius = 100.0,
	ProjectileSplashMaxForce = 40000,
	AntiAirDamage = 40.0,
	AntiAirHitpoints = 20,
	MaxAge = 120,
	Gravity = 0,
	CollidesWithBeams = true,
	CollidesWithProjectiles = true,
	--FlipSpriteFacingLeft = true,
	SpeedIndicatorFactor = 10,
	WeaponDamageBonus = 25.0,	
	Projectile = 
    {
		Root =
		{
			Name = "Root",
			Angle = 90,
			Scale = 0.8,
			Sprite = "keganim",
			Pivot = {0, 0},
			PivotOffset = {0, 0},
		}
	},
	DamageMultiplier = 
	{ 
		{ SaveName = "BallunatorP", AntiAir = 25/2},
		{ SaveName = "BallunatorPP", AntiAir = 75/8},
		{ SaveName = "BallunatorPPP", AntiAir = 25/3},
	},
	Effects =
	{
		Impact =
		{
			["default"] = path.. "/effects/kega_explode.lua",
			["antiair"] = path.. "/effects/kega_explode.lua",
		},
	}
})

table.insert(Sprites, 
{ 
	Name = "kykanim", 
	States =
	{
		kykanimloop =
		{
			RandomStartFrame = false,
			Frames =
			{
				{ texture = path .. "/weapons/media/kykanim1" },
				{ texture = path .. "/weapons/media/kykanim3" },
				{ texture = path .. "/weapons/media/kykanim4" },
				{ texture = path .. "/weapons/media/kykanim2" },
				duration = 0.05,
				blendColour = false,
				blendCoordinates = false,
				mipmap = true,
			},
			NextState = "kykanimloop",
		},
	},
})
--ogur4ik = { Effect = nil, Projectile = { Count = 5, Type = "ogur4ik", Speed = 500, StdDev = 4}, Offset = 0, Terminate = true, Splash = true,}
POG_p = 
{
	SaveName = "pogreb",
	ProjectileType = "mortar",
	DrawBlurredProjectile = false,
	ProjectileMass = 100.0,
	ProjectileDrag = 0,
	ProjectileIncendiary = false,
	DeflectedByShields = false,
	ExplodeOnTouch = true,
	CanBeShotDown = true,
	ProjectileThickness = 20.0,
	ProjectileShootDownRadius = 40,
	AntiAirDamage = 60.0,
	AntiAirHitpoints = 30,
	Impact = 300000,
	DisableShields = true,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 200.0,
	--ProjectileSplashDamage = 110.0,
	--ProjectileSplashDamageMaxRadius = 180.0,
	--ProjectileSplashMaxForce = 200000,
	SpeedIndicatorFactor = 1,
	Gravity = 400,
	CollidesWithBeams = true,
	MagneticModifierFriendly = 0.5,
	WeaponDamageBonus = 50.0,

	TrailEffect = path .. "/effects/kyk_trail.lua",

	Projectile = 
    {
		Root =
		{
			Name = "Root",
			Angle = 0,
			Scale = 1.5,
			Sprite = "kykanim",
			Pivot = {0, 0},
			PivotOffset = {0, 0},
		}
	},	
	Effects =
	{
		Impact =
		{
			["default"] = "effects/impact_medium.lua",
			["antiair"] = { Effect = nil, Projectile = { Count = 5, Type = "ogur4ik", Speed = 500, StdDev = 4}, Offset = 0, Terminate = true, Splash = true},
		},
	},
}
table.insert(Projectiles, POG_p)



if dlc2Var_Active 
then
		table.insert(Sprites, 
		{ 
			Name = "kykanimw", 
			States =
			{
				kykanimloop =
				{
					RandomStartFrame = false,
					Frames =
					{
						{ texture = path .. "/weapons/media/plyjnim1" },
						{ texture = path .. "/weapons/media/plyjnim3" },
						{ texture = path .. "/weapons/media/plyjnim2" },
						{ texture = path .. "/weapons/media/plyjnim4" },
						duration = 0.05,
						blendColour = false,
						blendCoordinates = false,
						mipmap = true,
					},
					NextState = "kykanimloop",
				},
			},
		})
		
		POG_pW = DeepCopy(POG_p)
		POG_pW.SaveName = "pogrebw"
		POG_pW.Projectile.Root.Sprite = "kykanimw"
		table.insert(Projectiles, POG_pW)
		
end


table.insert(Sprites, 
{ 
	Name = "oguranim", 
	States =
	{
		oguranimloop =
		{
			RandomStartFrame = false,
			Frames =
			{
				{ texture = path .. "/weapons/media/ogur1" },
				{ texture = path .. "/weapons/media/ogur2" },
				{ texture = path .. "/weapons/media/ogur3" },
				{ texture = path .. "/weapons/media/ogur4" },
				duration = 0.05,
				blendColour = false,
				blendCoordinates = false,
				mipmap = true,
			},
			NextState = "oguranimloop",
		},
	},
})
table.insert(Projectiles,
{
	SaveName = "ogur4ik",
	ProjectileType = "mortar",
	DrawBlurredProjectile = false,
	ProjectileMass = 20.0,
	ProjectileDrag = 0,
	ProjectileIncendiary = false,
	DeflectedByShields = true,
	ExplodeOnTouch = true,
	CanBeShotDown = true,
	ProjectileThickness = 4.0,
	ProjectileShootDownRadius = 8,
	AntiAirDamage = 5,
	AntiAirHitpoints = 6,
	Impact = 100000,
	DisableShields = false,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 50.0,
	ProjectileSplashDamage = 75.0,
	ProjectileSplashDamageMaxRadius = 100.0,
	ProjectileSplashMaxForce = 50000,
	SpeedIndicatorFactor = 1,
	Gravity = 400,
	CollidesWithBeams = true,
	MagneticModifierFriendly = 2,
	WeaponDamageBonus = 25.0,

	TrailEffect = "",

	Projectile = 
    {
		Root =
		{
			Name = "Root",
			Angle = 0,
			Scale = 1,
			Sprite = "oguranim",
			Pivot = {0, 0},
			PivotOffset = {0, 0},
		}
	},	
	Effects =
	{
		Impact =
		{
			["default"] = path .. "/effects/ogur_hit.lua",
		},
		Deflect =
		{
			["shield"] = "effects/energy_shield_ricochet.lua",
		},
	},
})

table.insert(Projectiles,
{
	SaveName = "pot",
	ProjectileType = "mortar",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 25,
	ProjectileDrag = 0,
	DeflectedByShields = false,
	ExplodeOnTouch = false,
	ProjectileThickness = 2,
	ProjectileShootDownRadius = 10,
	AntiAirDamage = 10,
	AntiAirHitpoints = 5,
	Impact = 50000,
	ImpactMomentumLimit = 50000,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 12,
		
	ProjectileSplashDamage = 12.0,
	ProjectileSplashDamageMaxRadius = 10.0,
	ProjectileSplashMaxForce = 0,
	
	WeaponDamageBonus = 5.0,
	SpeedIndicatorFactor = 5.0,
	CollidesWithBeams = true,
	--CollidesWithProjectiles = true,
	TrailEffect = "effects/bullet_trail.lua",
	--TrailEffect = "effects/sniper_trail.lua",

	DamageMultiplier = 
	{ 
		{ SaveName = "default", Direct = 1, Splash = 0 },
		{ SaveName = "shield", Direct = 0, Splash = 0.2 },
		{ SaveName = "armour", Direct = 0.5, Splash = 0 },
		{ SaveName = "door", Direct = 0.5, Splash = 0 },
		{ SaveName = "potatobags", Direct = -1, Splash = 0 },
		{ SaveName = "potatogun", Direct = -1, Splash = 0 },
		{ SaveName = "folg", Direct = 0, Splash = -1 },
		{ SaveName = "folgdoor", Direct = 0, Splash = -1 },
		{ SaveName = "balonP", AntiAir = 0.3 }
	},
	
	Projectile = 
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Scale = 0.7,
			Sprite = path .. "/weapons/media/pot",
			Pivot = {0, 0},
			PivotOffset = {0, 0},
		}
	},

	Effects =
	{
		ImpactDevice =
		{
			["sandbags"] = "effects/bullet_sandbag_hit.lua",
			["potatobags"] = path .. "/effects/heal.lua",
			["potatogun"] = path .. "/effects/heal.lua",
		},
		Impact =
		{
			["foundations"] = "effects/ground_hit.lua",
			["rocks01"] = "effects/ground_hit.lua",
			["bracing"] = "effects/bullet_bracing_hit.lua",
			["backbracing"] = "effects/bullet_bracing_hit.lua",
			["armour"] = "effects/bullet_armor_hit.lua",
			["door"] = "effects/bullet_armor_hit.lua",
			["default"] = "effects/impact_light.lua",
			["folg"] = path .. "/effects/heal.lua",
			["folgdoor"] = path .. "/effects/heal.lua",
		},
	},
})


if dlc1Var_Active 
then
	local buzz = FindProjectile("buzzsaw")
	if buzz
	then
		local disc = DeepCopy(buzz)
		disc.SaveName = "disc"
		disc.ProjectileType = "mortar"
		disc.ProjectileSpriteMipMap = true
		disc.DrawBlurredProjectile = false
		disc.ProjectileSprite = nil
		disc.ProjectileMass = 30
		disc.ProjectileDrag = 0
		disc.ProjectileShootDownRadius = 50
		disc.AntiAirDamage = 100
		disc.AntiAirHitpoints = 50
		disc.Impact = 100000
		disc.ProjectileDamage = 85
		disc.ProjectileSplashDamage = 130
		disc.ProjectileSplashDamageMaxRadius = 100
		disc.WeaponDamageBonus = 40
		disc.RayDamage = 40
		disc.Projectile = {}
		disc.Projectile = 
		{
			Root =
			{
				Name = "Root",
				Angle = 0,
				Scale = 1.5,
				Sprite = path .. "/weapons/media/disc",
				Pivot = {0, 0},
				PivotOffset = {0, 0},
			},
		}
		
		disc.Effects.Impact = InheritType(disc.Effects.Impact, nil, 
		{
			["folg"] = "mods/dlc1_weapons/effects/impact_buzzsaw_armour.lua",
			["folgdoor"] = "mods/dlc1_weapons/effects/impact_buzzsaw_armour.lua",
		})
		disc.DamageMultiplier = 
		{ 
			{ SaveName = "bracing", Direct = 10, Ray = 5, Splash = 0 }, 
			{ SaveName = "backbracing", Direct = 6.5, Ray = 3.25, Splash = 0 },
			{ SaveName = "armour", Direct = 15, Ray = 22.5, Splash = 1 },
			{ SaveName = "door", Direct = 15, Ray = 22.5, Splash = 1 },
			{ SaveName = "folg", Direct = 12, Ray = 10, Splash = 1 },
			{ SaveName = "folgdoor", Direct = 12, Ray = 10, Splash = 1 },
			{ SaveName = "rope", Direct = 5, Ray = 5 },
			{ SaveName = "spudi", Direct = 8, Ray = 8 },		
			{ SaveName = "default", Direct = 1, Ray = 0, Splash = 0 },
			{ SaveName = "smoke", AntiAir = 0 },
			{ SaveName = "portal", Direct = 2, Ray = 2, Splash = 0 },
		}
		table.insert(Projectiles, disc)
	end
end
pelmen = { Effect = nil, Splash = false, Projectile = { Count = 1, Type = "pelmen", Speed = -0.001, StdDev = 0, }, Offset = 0, Terminate = false, }
table.insert(Projectiles,
{
	SaveName = "henkal",
	ProjectileType = "mortar",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 500.0,
	ProjectileDrag = 0,
	ProjectileIncendiary = false,
	
	DestroyShields = true,
	DeflectedByShields = false,
	--DisableShields = true,
	
	ExplodeOnTouch = false,
	CanBeShotDown = true,
	ProjectileThickness = 50.0,
	ProjectileShootDownRadius = 100,
	AntiAirDamage = 500.0,
	AntiAirHitpoints = 300,
	Impact = 0,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 500.0,
	ProjectileSplashDamage = 1,
	ProjectileSplashDamageMaxRadius = 0,
	ProjectileSplashMaxForce = 0,
	SpeedIndicatorFactor = 1,
	Gravity = 1000,
	CollidesWithBeams = true,
	CollidesWithProjectiles = true,
	MagneticModifierFriendly = 1,
	WeaponDamageBonus = 500.0,
	--DrawFromAge = 2/FrameRate,

	TrailEffect = "effects/cannon_trail.lua",

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Scale = 2,
			Sprite = path .. "/weapons/media/henkal",
		}
	},
		
	Effects =
	{
		Impact =
		{
			["default"] = { Effect = "effects/impact_heavy.lua", Splash = true, Projectile = { Count = 8, Type = "pelmeni", Speed = 500, StdDev = 0, AngleOffset = 0.8}, Offset = 0, Terminate = true},
			["foundations"] = "effects/impact_heavy_ground.lua",
			["rocks01"] = "effects/impact_heavy_ground.lua",
			["antiair"] = "effects/impact_heavy.lua",
		},
		--[[Age =
		{
			t1000 = { Effect = path .. "/effects/boba_hit.lua", Splash = true, Projectile = { Count = 8, Type = "pelmeni", Speed = 500, StdDev = 3.8 }, Offset = 0, Terminate = true, },
		},]]
	},
})
--[[ FCKNG 7 years 07.07.2024
if dlc2Var_Active  
then
	henk = FindProjectile("henkal")
	if henk then henk.Effects.Impact["default"] = { Effect = path .. "/effects/boba_hit.lua", Splash = true, Terminate = true } end
end
]]
table.insert(Projectiles,
{
	SaveName = "pelmeni",
	ProjectileType = "mortar",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 65.0,
	ProjectileDrag = 50,
	ProjectileIncendiary = false,
	DeflectedByShields = false,
	ExplodeOnTouch = false,
	CanBeShotDown = false,
	ProjectileThickness = 6.0,
	ProjectileShootDownRadius = 12,
	--AntiAirDamage = 0.0,
	--AntiAirHitpoints = 300,
	Impact = 0,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 0.0,
	ProjectileSplashDamage = 100,
	ProjectileSplashDamageMaxRadius = 250,
	ProjectileSplashMaxForce = -1200000,
	SpeedIndicatorFactor = 1,
	Gravity = 0,
	CollidesWithBeams = false,
	CollidesWithProjectiles = false,
	CollidesWithStructure = false,
	WeaponDamageBonus = 400.0,

	TrailEffect = nil,

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = 0,
			Scale = 1,
			Sprite = path .. "/weapons/media/pelmeni",
		}
	},
		
	Effects =
	{
		Impact =
		{
			["foundations"] = "effects/impact_heavy_ground.lua",
			["rocks01"] = "effects/impact_heavy_ground.lua"
		},
		Age =
		{
			t100 = pelmen,
			t320 = pelmen,
			t600 = pelmen,
			t1000 = pelmen,
			t1500 = pelmen,
			t2500 = pelmen,
			t10000 = { Effect = "effects/impact_heavy.lua", Splash = true, Terminate = true, }
		},
	},
})

table.insert(Projectiles,
{
	SaveName = "pelmen",
	ProjectileType = "mortar",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 12,
	ProjectileDrag = 0,
	ProjectileIncendiary = false,
	DeflectedByShields = false,
	ExplodeOnTouch = false,
	CanBeShotDown = false,
	ProjectileThickness = 1.0,
	ProjectileShootDownRadius = 2,
	--AntiAirDamage = 0.0,
	--AntiAirHitpoints = 300,
	Impact = 0,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 0.0,
	ProjectileSplashDamage = 50,
	ProjectileSplashDamageMaxRadius = 125,
	ProjectileSplashMaxForce = 500000,
	PenetrationDamage = 100000,
	PenetrationSpeedMultiplier = 1,
	SpeedIndicatorFactor = 1,
	Gravity = 0,
	CollidesWithBeams = false,
	CollidesWithProjectiles = false,
	CollidesWithStructure = false,
	WeaponDamageBonus = 200.0,

	TrailEffect = nil,

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Scale = 1,
			Sprite = path .. "/weapons/media/pelmen",
		}
	},
		
	Effects =
	{
		Impact = {},
		Age =
		{
			t6000 = { Effect = "effects/impact_medium.lua", Splash = true, Terminate = true, }
		},
	},
})

table.insert(Projectiles,
{
	SaveName = "alkobeam",
	ProjectileType = "beam",
	ProjectileSprite = path .. "/weapons/media/alkobeam",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 1.0,
	ProjectileDrag = 0.0,
	ProjectileIncendiary = false,
	--[[IncendiaryRadius = 40,
	IncendiaryRadiusHeated = 40,
	IncendiaryOffset = 25,
	IncendiaryHeatRate = 75,]]
	IgnitesBackgroundMaterials = false,
	IgnitesBackgroundMaterialsPassing = false,
	IgnitesBackgroundMaterialsPassingSource = false,
	DeflectedByShields = true,
	DeflectedByTerrain = false,
	ExplodeOnTouch = false,
	--AlwaysPassDevices = true,
	Impact = -2000000,
	BeamScrollRate = -10,
	BeamOcclusionDistance = 200,
	BeamOcclusionDistanceWater = 400,
	ProjectileDamage = 50,
	AntiAirDamage = 1,
	--MinPenetration = 160,
	SpeedIndicatorFactor = 0.05,
	ProjectileThickness = 30,
	
	Effects =
	{
		Impact =
		{
			["default"] = path .. "/effects/alkobeam_hit.lua",
			["shield"] = "mods/weapon_pack/effects/firebeam_absorb.lua",
		},
		Deflect =
		{
			["shield"] = path .. "/effects/alkobeam_hit.lua",
		},
	},

	DamageMultiplier =
	{
		{ SaveName = "reactor", Direct = 0, Splash = 0 },
		{ SaveName = "weapon", Direct = 2.4, Splash = 0 }, -- с каких-то пор device стали weapon :\
		{ SaveName = "structure", Direct = -2 },
	},
	--[[
	DamageMultiplier =
		{
			{ SaveName = "bracing", Direct = 1 }, 
			{ SaveName = "structure", Direct = 10 }, 
			{ SaveName = "device", Direct = 0 },
			{ SaveName = "weapon", Direct = 2 },
			{ SaveName = "projectile", AntiAir = -1 }, 
			{ SaveName = "default", Direct = 0.5 }, -- if not found then 1.0 is used
		},]]
})

daki =
{
	SaveName = "daki",
	ProjectileType = "mortar",
	ProjectileSprite = nil,
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 1,
	ProjectileDrag = 0,
	Impact = 100000,
	
	DestroyShields = false,
	DeflectedByShields = false,
	DisableShields = true,
	
	PassesThroughMaterials = false,
	ExplodeOnTouch = false,
	
	ProjectileThickness = 10.0,
	ProjectileShootDownRadius = 60,
	AntiAirDamage = 10.0,
	AntiAirHitpoints = 30,
	
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	
	ProjectileDamage = 400.0,
	ProjectileSplashDamage = 50.0,
	ProjectileSplashDamageMaxRadius = 100.0,
	ProjectileSplashMaxForce = 50000,
	WeaponDamageBonus = 50.0,
	--[[SpeedIndicatorFactor = 100,
	PenetrationSpeedMultiplier = 1,
	ReflectionSpeedMultiplier = 1,
	DeflectionSpeedMultiplier = 1,
	]]
	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Scale = 2,
			Sprite = path .. "/weapons/media/besh",
		}
	},

	TrailEffect = "effects/cannon_trail.lua",
	
	DamageMultiplier =
	{
		{ SaveName = "sandbags", Direct = 0.80, Splash = 0 },
		{ SaveName = "potatobags", Direct = 0.80, Splash = 0 },
	},

	Effects =
	{
		Impact =
		{
			--["foundations"] = "effects/impact_heavy_ground.lua",
			--["rocks01"] = "effects/impact_heavy_ground.lua",
			["default"] = path .. "/effects/daki_hit.lua",
		},	
		Deflect =
		{
			["armour"] = "effects/armor_ricochet.lua",
			["door"] = "effects/armor_ricochet.lua",
		},
	},
}
--[[daki1 = DeepCopy(daki)
daki1.SaveName = "daki1"
daki1.Projectile.Root.Sprite = path .. "/weapons/media/skit"
daki1.Effects.Age = {}
daki1.Effects.Age.t100 = { Effect = nil, Projectile = { Count = 1, Type = "daki2", Speed = 0, StdDev = 0}, Offset = 0, Terminate = false, Splash = false}

table.insert(Projectiles,daki1)]]
table.insert(Projectiles,daki)

table.insert(Projectiles,
{
    SaveName = "TeftelkaP",
    ProjectileType = "mortar",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = true,
    ProjectileMass = 12,
    ProjectileDrag = 0,
    ProjectileIncendiary = false,
    DeflectedByShields = true,
    ExplodeOnTouch = false,
    CanBeShotDown = false,
    ProjectileThickness = 3.0,
    ProjectileShootDownRadius = 2,
    AntiAirDamage = 40,
    AntiAirHitpoints = 40,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 15.0,
    ProjectileSplashDamage = 0,
    ProjectileSplashDamageMaxRadius = 0,
    ProjectileSplashMaxForce = 0,
    PenetrationDamage = 0,
    PenetrationSpeedMultiplier = 1,
    SpeedIndicatorFactor = 10,
    Gravity = 0,
    CollidesWithBeams = false,
    CollidesWithProjectiles = true,
    CollidesWithStructure = true,
    WeaponDamageBonus = 75.0,

    TrailEffect = path.."/effects/teftelka_trail.lua",

    Projectile =
    {
        Root =
        {
            Name = "Root",
            Angle = 90,
            Sprite = path .. "/weapons/media/TeftelkaP",
            Scale = 1,
        }
    },

    Effects =
    {
        Impact = 
        {
            ["default"] = "effects/impact_light.lua",
        },
        deflect =
        {
            ["shield"] = "effects/energy_shield_ricochet.lua",
            ["armour"] = "effects/armor_ricochet.lua",
        },
    },

	DamageMultiplier = 
	{ 
		{ SaveName = "balonP", AntiAir = 0.25 }
	},
})

table.insert(Projectiles,
{
    SaveName = "LopatkaP",
    ProjectileType = "mortar",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 120,
    ProjectileDrag = 0,
    ProjectileIncendiary = false,
    DeflectedByShields = false,
    ExplodeOnTouch = false,
    CanBeShotDown = false,
    ProjectileThickness = 1.0,
    ProjectileShootDownRadius = 10,
    AntiAirDamage = 40,
    AntiAirHitpoints = 40,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 15.0,
    ProjectileSplashDamage = 10,
    ProjectileSplashDamageMaxRadius = 250,
    ProjectileSplashMaxForce = 20000,
    PenetrationDamage = 751,
    PenetrationSpeedMultiplier = 1,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = false,
    --CollidesWithProjectiles = true,
    --CollidesWithStructure = true,
    WeaponDamageBonus = 155.0,
	DamageMultiplier = {
		{SaveName = "device", Direct = 1, Splash = 30},
		{SaveName = "weapon", Direct = 1, Splash = 45},
		{SaveName = "potatobags", Direct = 1, Splash = 100},
		{SaveName = "sandbags", Direct = 1, Splash = 100},
		{SaveName = "shield", Direct = 1, Splash = 5},
		{SaveName = "reactor", Direct = 7, Splash = 0 }},
		

    TrailEffect = "effects/sniper_trail.lua",

    Projectile =
    {
        Root =
        {
            Name = "Root",
            Angle = 270,
            Sprite = path .. "/weapons/media/LopatkaP",
            Scale = 3,
        }
    },

    Effects =
    {
        Impact = 
        {
            ["default"] = path .. "/effects/lopatka_hit.lua",
        },
        deflect =
        {
            ["shield"] = "effects/energy_shield_ricochet.lua",
            ["armour"] = "effects/armor_ricochet.lua",
        },
		Penetrate =
		{
			["default"] = "effects/bullet_bracing_hit.lua",
			["bracing"] = "effects/bullet_bracing_hit.lua",
			["armour"] = "effects/bullet_armor_hit.lua",
			["door"] = "effects/bullet_armor_hit.lua",
			["folg"] = "effects/bullet_armor_hit.lua",
			["folgdoor"] = "effects/bullet_armor_hit.lua",
			--["shield"] = { Effect = "effects/energy_shield_ricochet.lua", Terminate = false },
		},
    },
})

table.insert(Projectiles,
{
	SaveName = "antikeram",
	ProjectileType = "mortar",
	DrawBlurredProjectile = false,
	ProjectileMass = 1000.0,
	ProjectileDrag = 0,
	ProjectileIncendiary = true,
	IgnitesBackgroundMaterials = true,
	AlwaysIncendiary = true,
	DeflectedByShields = false,
	ExplodeOnTouch = true,
	CanBeShotDown = false,
	ProjectileThickness = 50.0,
	ProjectileShootDownRadius = 50,
	AntiAirDamage = 3000.0,
	AntiAirHitpoints = 3000,
	Impact = 1000000,
	DisableShields = false,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 500.0,
	ProjectileSplashDamage = 150.0,
	ProjectileSplashDamageMaxRadius = 700.0,
	ProjectileSplashMaxForce = 0,
	--PenetrationDamage = 0,
	--PenetrationSpeedMultiplier = 0.7,
	IncendiaryRadius = 700,
	IncendiaryRadiusHeated = 700,
	IncendiaryOffset = 50,
	SpeedIndicatorFactor = 1,
	Gravity = 0,
	CollidesWithBeams = false,
	CollidesWithProjectiles = false,
	MagneticModifierFriendly = 0,
	WeaponDamageBonus = 1000.0,

	TrailEffect = path .. "/effects/antikeram_trail.lua",

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = 90,
			Scale = 5,
			Sprite = path .. "/weapons/Antikeram/plazshar",
		}
	},
	
	DamageMultiplier = 
	{ 
		{ SaveName = "armour", Direct = 2, Splash = 3 },
		{ SaveName = "door", Direct = 2, Splash = 3 },
	},
		
	Effects =
	{
		Impact =
		{
			["default"] = "effects/impact_mortar_incendiary.lua",
			--["antiair"] = spawntoxic,
		},
	},
})
--Плазмаболлс--
ballun1 = 
{
    SaveName = "BallunatorP",
    ProjectileType = "mortar",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 120,
    ProjectileDrag = -20,
    ProjectileIncendiary = true,
    DeflectedByShields = true,
    ExplodeOnTouch = true,
    CanBeShotDown = true,
    ProjectileThickness = 5.0,
    ProjectileShootDownRadius = 15,
    AntiAirDamage = 500,
    AntiAirHitpoints = 500,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 180.0,
    ProjectileSplashDamage = 50,
    ProjectileSplashDamageMaxRadius = 200,
    ProjectileSplashMaxForce = 200000,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = false,
    CollidesWithProjectiles = true,
    --CollidesWithStructure = true,
    WeaponDamageBonus = 200.0,
	Gravity = 500,
	MaxAge = 60,
	CollidesWithLike = true,
	CollidesWithLikeTag = "Ballunator",
	
    TrailEffect = path.."/effects/ballunator_trail.lua",

    Projectile =
    {
        Root =
        {
            Name = "Root",
            Angle = 0,
            Sprite = path .. "/weapons/media/plazmabol",
            Scale = 2.2,
        }
    },
	DamageMultiplier = 
	{ 
		{ SaveName = "BallunatorP", AntiAir = 0.01},
		{ SaveName = "BallunatorPP", AntiAir = 0.01},
		{ SaveName = "BallunatorPPP", AntiAir = 0.01},
	},
    Effects =
    {
        Impact = 
        {
            --["default"] = path .. "/effects/BallunatorEffect.lua",
			["default"] = "effects/impact_medium.lua",
        },
        Deflect =
        {
			["shield"] = { Effect = "effects/energy_shield_ricochet.lua", RicochetFade = { BiteThreshold = 1, MinDuration = 1, MaxDuration = 1 } },
            ["armour"] = "effects/armor_ricochet.lua",
        },
		Age = {},
    },
}

ballun2 = DeepCopy(ballun1)
ballun2.SaveName = "BallunatorPP"
ballun2.ProjectileMass = ballun1.ProjectileMass*2
ballun2.ProjectileDrag = ballun1.ProjectileDrag*2
ballun2.ProjectileThickness = ballun1.ProjectileThickness*2
ballun2.ProjectileShootDownRadius = ballun1.ProjectileShootDownRadius*2
ballun2.AntiAirDamage = ballun1.AntiAirDamage*1.5
ballun2.AntiAirHitpoints = ballun1.AntiAirDamage*1.5
ballun2.ProjectileDamage = ballun1.ProjectileDamage*0.75
ballun2.ProjectileSplashDamage = ballun1.ProjectileSplashDamage*0.75
ballun2.ProjectileSplashDamageMaxRadius = 300
ballun2.ProjectileSplashMaxForce = ballun1.ProjectileSplashMaxForce*2
ballun2.Projectile.Root.Scale = ballun1.Projectile.Root.Scale*2

ballun3 = DeepCopy(ballun1)
ballun3.SaveName = "BallunatorPPP"
ballun3.ProjectileMass = ballun1.ProjectileMass*3
ballun3.ProjectileDrag = ballun1.ProjectileDrag*3
ballun3.ProjectileThickness = ballun1.ProjectileThickness*3
ballun3.ProjectileShootDownRadius = ballun1.ProjectileShootDownRadius*3
ballun3.AntiAirDamage = ballun1.AntiAirDamage*2
ballun3.AntiAirHitpoints = ballun1.AntiAirDamage*2
ballun3.ProjectileDamage = ballun1.ProjectileDamage*0.5
ballun3.ProjectileSplashDamage = ballun1.ProjectileSplashDamage*0.5
ballun3.ProjectileSplashDamageMaxRadius = 400
ballun3.ProjectileSplashMaxForce = ballun1.ProjectileSplashMaxForce*3
ballun3.Projectile.Root.Scale = ballun1.Projectile.Root.Scale*3
ballun3.CollidesWithLike = false

--ballun1.Effects.Impact["antiair"] = { Effect = nil, Projectile = { Count = 1, Type = "BallunatorPP" }, Splash = false, Terminate = true, KeepLifespan = true }
ballun1.Effects.Age.t1000000 = { Effect = nil, Projectile = { Count = 1, Type = "BallunatorPP" }, Splash = false, Terminate = true, KeepLifespan = false }
ballun2.Effects.Age.t1000000 = { Effect = nil, Projectile = { Count = 1, Type = "BallunatorPPP" }, Splash = false, Terminate = true, KeepLifespan = false }
--ballun2.Effects.Impact["antiair"] = { Effect = nil, Projectile = { Count = 1, Type = "BallunatorPPP" }, Splash = false, Terminate = true, KeepLifespan = true }

table.insert(Projectiles,ballun1)
table.insert(Projectiles,ballun2)
table.insert(Projectiles,ballun3)
--/Плазмаболлс--
table.insert(Projectiles,
{
    SaveName = "ZakvaskaP",
    ProjectileType = "missile",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 12,
    ProjectileDrag = 10,
    ProjectileIncendiary = false,
    DeflectedByShields = false,
    ExplodeOnTouch = true,
    CanBeShotDown = true,
    ProjectileThickness = 5.0,
    ProjectileShootDownRadius = 20,
    AntiAirDamage = 30,
    AntiAirHitpoints = 30,
    Impact = 500000,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 100.0,
    ProjectileSplashDamage = 50,
    ProjectileSplashDamageMaxRadius = 100,
    ProjectileSplashMaxForce = 2000,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = true,
    CollidesWithProjectiles = true,
    CollidesWithStructure = true,
    WeaponDamageBonus = 200.0,
	Gravity = 0,
	IgnitesBackgroundMaterials = true,
	IgnitesBackgroundMaterialsPassing = true,
	IgnitesBackgroundMaterialsPassingSource = false,
	
    TrailEffect = "mods/weapon_pack/effects/rocket_trail.lua",

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Sprite = path .. "/weapons/media/ZakvaskaP",
			Pivot = { 0, 0 },
			Scale = 1.2,

			ChildrenInFront =
			{
				{
					Name = "Flame",
					Angle = 90,
					Offset = { 0, 0.96 },
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
					Sprite = "missile_tail",
				},
			},
		}
	},

	Missile =
	{
		ThrustAngleExtent = 30,
		ErraticAngleExtentStdDev = 0.3,
		ErraticAngleExtentMax = 0.7,
		MaxSteerPerSecond = 250,
		MaxSteerPerSecondErratic = 400,
		ErraticAnglePeriodMean = 0.5,
		ErraticAnglePeriodStdDev = 0.05,
		RocketThrust = 6000,
		RocketThrustChange = 8000,
		ErraticThrust = 1.4,
		CruiseTargetDistance = 300,
		CruiseTargetDuration = .5,
		TargetRearOffsetDistance = 100000,
		MinTargetUpdateDistance = 2000,
	},

    Effects =
    {
        Impact = 
        {
			["default"] = { Effect = "mods/weapon_pack/effects/rocket_structure_hit.lua", Projectile = { Count = 1, Type = "ZakvaskaPKumar" }, Speed = 30, Splash = true, Terminate = true, KeepLifespan = false },
        },
        deflect =
        {
            ["shield"] = "effects/energy_shield_ricochet.lua",
            ["armour"] = "effects/armor_ricochet.lua",
        },
    },
})

table.insert(Projectiles,
{
    SaveName = "ZakvaskaPKumar",
    ProjectileType = "mortar",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 12,
    ProjectileDrag = 80,
    ProjectileIncendiary = false,
    DeflectedByShields = false,
    ExplodeOnTouch = true,
    CanBeShotDown = true,
    ProjectileThickness = 5.0,
    ProjectileShootDownRadius = 30,
    AntiAirDamage = 1,
    AntiAirHitpoints = 1,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 0.0,
    ProjectileSplashDamage = 80,
    ProjectileSplashDamageMaxRadius = 250,
    ProjectileSplashMaxForce = 200000,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = true,
    CollidesWithProjectiles = true,
    CollidesWithStructure = false,
    WeaponDamageBonus = 200.0,
	Gravity = 0,
	MaxAge = 20,
	
    TrailEffect = path.."/effects/zakvaska_trail.lua",

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = 0,
			Sprite = path .. "/weapons/media/empty",
			Pivot = { 0, 0 },
		}
	},

    Effects =
    {
        Impact = 														 
        {
            ["default"] = { Effect = path.. "/effects/zakvaska_hit.lua", Splash = true, Terminate = true },
        },
        deflect =
        {
            ["shield"] = "effects/energy_shield_ricochet.lua",
            ["armour"] = "effects/armor_ricochet.lua",
        },
		Age = {},
    },
})

table.insert(Projectiles,
{
	SaveName = "fleshbenk",
	ProjectileType = "missile",
	ProjectileSpriteMipMap = true,
	DrawBlurredProjectile = false,
	ProjectileMass = 10.0,
	ProjectileDrag = 10,
	DisableShields = true,
	DeflectedByShields = false,
	ExplodeOnTouch = true,
	CanBeShotDown = true,
	ProjectileThickness = 5.0,
	ProjectileShootDownRadius = 15,
	AntiAirDamage = 50,
    AntiAirHitpoints = 50,
	Impact = 10000,
	BeamTileRate = 0.02,
	BeamScrollRate = 0.0,
	ProjectileDamage = 10.0,
	ProjectileSplashDamage = 100.0,
	ProjectileSplashDamageMaxRadius = 350.0,
	ProjectileSplashMaxForce = 7500,
	SpeedIndicatorFactor = 0.5,
	CollidesWithBeams = true,
    CollidesWithProjectiles = true,
    CollidesWithStructure = true,
	IgnitesBackgroundMaterials = true,
	IgnitesBackgroundMaterialsPassing = true,
	IgnitesBackgroundMaterialsPassingSource = false,
	EMPSensitivity = 0,
	Gravity = 0,

	TrailEffect = "mods/weapon_pack/effects/rocket_trail.lua",

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Sprite = path .. "/weapons/fleshbenk/fleshkus",
			Pivot = { 0, 0 },
			Scale = 1.4,

			ChildrenInFront =
			{
				{
					Name = "Flame",
					Angle = 90,
					Offset = { 0, 0.8 },
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
					Sprite = "missile_tail",
				},
			},
		}
	},

	

	Missile =
	{
		ThrustAngleExtent = 30,
		ErraticAngleExtentStdDev = 0.3,
		ErraticAngleExtentMax = 0.6,
		MaxSteerPerSecond = 300,
		MaxSteerPerSecondErratic = 600,
		ErraticAnglePeriodMean = 0.3,
		ErraticAnglePeriodStdDev = 0.05,
		RocketThrust = 30000,
		RocketThrustChange = 1000,
		ErraticThrust = 1.4,
		CruiseTargetDistance = 300,
		CruiseTargetDuration = 0.5,
		TargetRearOffsetDistance = 100000,
		MinTargetUpdateDistance = 2000,
	},

	Effects =
	{
		Impact =
		{
			--["default"] = "effects/impact_medium.lua",
			["default"] = path .. "/effects/fleshbenk_hit.lua",
		},
	},
})

table.insert(Projectiles,
{
    SaveName = "spawner",
    ProjectileType = "mortar",
	ProjectileSprite = nil,
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 10,
    ProjectileDrag = 10,
    ProjectileIncendiary = false,
    DeflectedByShields = false,
    ExplodeOnTouch = false,
    CanBeShotDown = false,
    ProjectileThickness = 1.0,
    ProjectileShootDownRadius = 1,
    AntiAirDamage = 1,
    AntiAirHitpoints = 10,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 1.0,
    ProjectileSplashDamage = 0,
    ProjectileSplashDamageMaxRadius = 0,
    ProjectileSplashMaxForce = 0,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = false,
    CollidesWithProjectiles = false,
    CollidesWithStructure = false,
    WeaponDamageBonus = 0.0,
	Gravity = 1,
	MaxAge = 3.6,
	
    TrailEffect = nil,

    Effects =
    {
        Impact = {},
        deflect = {},
		Age = 
		{
			t1 = { Effect = nil, Projectile = {Count = 1, Type = nil}, Splash = false, Terminate = false},
			t500 = { Effect = nil, Projectile = {Count = 1, Type = nil}, Splash = false, Terminate = false},
			t1000 = { Effect = nil, Projectile = {Count = 1, Type = nil}, Splash = false, Terminate = false},
			t1500 = { Effect = nil, Projectile = {Count = 1, Type = nil}, Splash = false, Terminate = false},
			t2000 = { Effect = nil, Projectile = {Count = 1, Type = nil}, Splash = false, Terminate = false},
			t2500 = { Effect = nil, Projectile = {Count = 1, Type = nil}, Splash = false, Terminate = false},
			t3000 = { Effect = nil, Projectile = {Count = 1, Type = nil}, Splash = false, Terminate = true},
		},
    },
})

table.insert(Projectiles,
{
    SaveName = "spawnfleshfire",
    ProjectileType = "mortar",
	ProjectileSprite = nil,
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 1,
    ProjectileDrag = 1000,
    DeflectedByShields = false,
    ExplodeOnTouch = true,
    CanBeShotDown = false,
    ProjectileThickness = 1.0,
    ProjectileShootDownRadius = 1,
    AntiAirDamage = 1,
    AntiAirHitpoints = 1,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 1.0,
    ProjectileSplashDamage = 1,
    ProjectileSplashDamageMaxRadius = 300,
    ProjectileSplashMaxForce = 1,
	ProjectileIncendiary = true,
	AlwaysIncendiary = true,
	IgnitesBackgroundMaterials = true,
	IgnitesBackgroundMaterialsPassing = true,
	IgnitesBackgroundMaterialsPassingSource = false,
	IncendiaryRadius = 300,
	IncendiaryRadiusHeated = 300,
	IncendiaryOffset = 0,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = false,
    CollidesWithProjectiles = false,
    CollidesWithStructure = true,
    WeaponDamageBonus = 0.0,
	Gravity = 1,
	MaxAge = 0.02,
	
    TrailEffect = nil,

    Effects =
    {
        Impact = {},
        deflect = {},
		Age = 
		{
			t100 = { Effect = nil, Splash = true, Terminate = true},
		},
    },
})
spawnerspawnfleshfire = DeepCopy(FindProjectile("spawner"))
spawnerspawnfleshfire.SaveName = "spawnerfleshfire"
for k,v in pairs(spawnerspawnfleshfire.Effects.Age) do
	spawnerspawnfleshfire.Effects.Age[k].Projectile.Type = "spawnfleshfire"
end
table.insert(Projectiles,spawnerspawnfleshfire)

table.insert(Projectiles,
{
    SaveName = "spawnfleshalko",
    ProjectileType = "mortar",
	ProjectileSprite = nil,
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 1,
    ProjectileDrag = 1000,
    DeflectedByShields = false,
    ExplodeOnTouch = true,
    CanBeShotDown = false,
    ProjectileThickness = 1.0,
    ProjectileShootDownRadius = 1,
    AntiAirDamage = 1,
    AntiAirHitpoints = 1,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 1.0,
    ProjectileSplashDamage = 1,
    ProjectileSplashDamageMaxRadius = 300,
    ProjectileSplashMaxForce = -500000,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = false,
    CollidesWithProjectiles = false,
    CollidesWithStructure = true,
    WeaponDamageBonus = 0.0,
	Gravity = 1,
	MaxAge = 0.02,
	
    TrailEffect = nil,

    Effects =
    {
        Impact = {},
        deflect = {},
		Age = 
		{
			t100 = { Effect = nil, Splash = true, Terminate = true},
		},
    },
})
spawnerspawnfleshalko = DeepCopy(FindProjectile("spawner"))
spawnerspawnfleshalko.SaveName = "spawnerfleshalko"
for k,v in pairs(spawnerspawnfleshalko.Effects.Age) do
	spawnerspawnfleshalko.Effects.Age[k].Projectile.Type = "spawnfleshalko"
end
table.insert(Projectiles,spawnerspawnfleshalko)

table.insert(Projectiles,
{
    SaveName = "MandarinP",
    ProjectileType = "mortar",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 50,
    ProjectileDrag = 0,
    ProjectileIncendiary = false,
    DeflectedByShields = false,
    ExplodeOnTouch = false,
    CanBeShotDown = true,
    ProjectileThickness = 5.0,
    ProjectileShootDownRadius = 20,
    AntiAirDamage = 100,
    AntiAirHitpoints = 100,
    Impact = 500000,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 100.0,
    ProjectileSplashDamage = 50,
    ProjectileSplashDamageMaxRadius = 100,
    ProjectileSplashMaxForce = 2000,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = true,
    CollidesWithProjectiles = true,
    CollidesWithStructure = true,
    WeaponDamageBonus = 200.0,
	Gravity = 500,
	IgnitesBackgroundMaterials = true,
	IgnitesBackgroundMaterialsPassing = true,
	IgnitesBackgroundMaterialsPassingSource = false,
	
    TrailEffect = path.. "/effects/mandarin0_trail.lua",

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = -90,
			Sprite = path .. "/weapons/media/MandarinP",
			Pivot = { 0, 0.35 },
			Scale = 1.2,
		}
	},

    Effects =
    {
        Impact = 
        {
			["default"] = { Effect = "mods/weapon_pack/effects/rocket_structure_hit.lua", Projectile = { Count = 1, Speed = -200, Type = "MandarinPKumar" },  Splash = true, Terminate = true, KeepLifespan = false },
        },
        deflect =
        {
            ["shield"] = "effects/energy_shield_ricochet.lua",
            ["armour"] = "effects/armor_ricochet.lua",
        },
    },
})
table.insert(Projectiles,
{
    SaveName = "MandarinPKumarF",
    ProjectileType = "mortar",
	ProjectileSprite = nil,
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 10,
    ProjectileDrag = 0,
    DeflectedByShields = false,
    ExplodeOnTouch = true,
    CanBeShotDown = false,
    ProjectileThickness = 1.0,
    ProjectileShootDownRadius = 1,
    AntiAirDamage = 1,
    AntiAirHitpoints = 1,
	PenetrationDamage = 200,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 1.0,
    ProjectileSplashDamage = 1,
    ProjectileSplashDamageMaxRadius = 1,
    ProjectileSplashMaxForce = 0,
    SpeedIndicatorFactor = 1,
	ProjectileIncendiary = true,
	IncendiaryRadius = 150,
    CollidesWithBeams = false,
    CollidesWithProjectiles = false,
    CollidesWithStructure = true,
    WeaponDamageBonus = 0.0,
	Gravity = 1,
	MaxAge = 0.5,
	
    TrailEffect = nil,

    Effects =
    {
        Impact = {},
        deflect = {},
		Age = {},
    },
})
table.insert(Projectiles,
{
    SaveName = "MandarinPKumar",
    ProjectileType = "mortar",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 120,
    ProjectileDrag = 100,
    DeflectedByShields = false,
    ExplodeOnTouch = false,
    CanBeShotDown = true,
    ProjectileThickness = 5.0,
    ProjectileShootDownRadius = 200,
    AntiAirDamage = 300,
    AntiAirHitpoints = 300,
    Impact = 0,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 0.0,
    ProjectileSplashDamage = 30,
    ProjectileSplashDamageMaxRadius = 300,
    ProjectileSplashMaxForce = 10000,
	ProjectileIncendiary = true,
	IncendiaryRadius = 600,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = false,
    CollidesWithProjectiles = true,
    CollidesWithStructure = false,
    WeaponDamageBonus = 200.0,
	Gravity = 0,
	MaxAge = 20,
	MagneticModifierFriendly = 0,
	
    TrailEffect = path.."/effects/mandarin_trail.lua",

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = 0,
			Sprite = path .. "/weapons/media/empty",
			Pivot = { 0, 0 },
		}
	},

    Effects =
    {
        Impact = 														 
        {
			["default"] = { Effect = path.. "/effects/mandarin_hit.lua", Splash = true, Terminate = true, Projectile = { Count = 100, StdDev = 0, Speed = 1900, Type = "MandarinPKumarF", AngleOffset = 0.8 }},
        },
        deflect =
        {
            ["shield"] = "effects/energy_shield_ricochet.lua",
            ["armour"] = "effects/armor_ricochet.lua",
        },
		Age = {},
    },
})

for i=100, 200000, 100 do
	FindProjectile("MandarinPKumar")["Effects"]["Age"]["t" .. i] = { Splash = false, Terminate = false, Projectile = { Count = 1, StdDev = 0.2, Speed = -1900, Type = "MandarinPKumarP" }}
end

table.insert(Projectiles,
{
    SaveName = "MandarinPKumarP",
    ProjectileType = "mortar",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 100,
    ProjectileDrag = 0,
    ProjectileIncendiary = false,
    DeflectedByShields = false,
    ExplodeOnTouch = false,
    CanBeShotDown = false,
    ProjectileThickness = 5.0,
    ProjectileShootDownRadius = 10,
    AntiAirDamage = 10,
    AntiAirHitpoints = 10,
    Impact = 10000,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 30.0,
    ProjectileSplashDamage = 15,
    ProjectileSplashDamageMaxRadius = 100,
    ProjectileSplashMaxForce = 20000,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = true,
    CollidesWithProjectiles = true,
    CollidesWithStructure = true,
    WeaponDamageBonus = 20.0,
	Gravity = 480,
	MaxAge = 20,
	DamageMultiplier = 
	{
		{SaveName = "potatobags", Direct = 5, Splash = 10},--[[,{SaveName = Keram, Direct = 0.3, Spalsh = 1,}]]
		{SaveName = "sandbags", Direct = 5, Splash = 10},
	},
	
    TrailEffect = path.."/effects/mandarin_kumar_trail.lua",

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = 0,
			Sprite = path .. "/weapons/media/empty",
			Pivot = { 0, 0 },
		}
	},

    Effects =
    {
        Impact = 														 
        {
            ["default"] = "effects/impact_light.lua",
        },
        deflect =
        {
            ["shield"] = "effects/energy_shield_ricochet.lua",
            ["armour"] = "effects/armor_ricochet.lua",
        },
    },
})

table.insert(Sprites, 
{ 
	Name = "lezvie", 
	States =
	{
		lezvieturnaround =
		{
			RandomStartFrame = true,
			Frames =
			{
				{ texture = path .. "/weapons/media/lezvie1" },
				{ texture = path .. "/weapons/media/lezvie2" },
				{ texture = path .. "/weapons/media/lezvie3" },
				{ texture = path .. "/weapons/media/lezvie4" },
				{ texture = path .. "/weapons/media/lezvie5" },
				{ texture = path .. "/weapons/media/lezvie6" },
				duration = 0.05,
				blendColour = false,
				blendCoordinates = false,
				mipmap = true,
			},
			NextState = "lezvieturnaround",
		},
	},
})

table.insert(Projectiles,
{
    SaveName = "OvochechistkaP",
    ProjectileType = "mortar",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 0.25,
    ProjectileDrag = 0,
    ProjectileIncendiary = false,
    DeflectedByShields = false,
    ExplodeOnTouch = false,
    CanBeShotDown = false,
    ProjectileThickness = 5.0,
    ProjectileShootDownRadius = 10,
    AntiAirDamage = 30,
    AntiAirHitpoints = 30,
    Impact = 10000,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 30.0,
    ProjectileSplashDamage = 5,
    ProjectileSplashDamageMaxRadius = 50,
    ProjectileSplashMaxForce = 20000,
    SpeedIndicatorFactor = 1,
    CollidesWithBeams = true,
    CollidesWithProjectiles = true,
    CollidesWithStructure = true,
    WeaponDamageBonus = 10.0,
	Gravity = 280,
	MaxAge = 20,
	DamageMultiplier = {{ SaveName = "potatobags", Direct = 0, Splash = 0,},
						{ SaveName = "bracing", Direct = 2, Splash = 1.2,},
						{ SaveName = "balonP", AntiAir = 0.3 }},
	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = 0,
			Sprite = "lezvie",
			Pivot = { 0, 0 },
			Scale = 1
		}
	},	
    TrailEffect = "effects/sniper_trail.lua",

    Effects =
    {
        Impact = 														 
        {
            ["default"] = "effects/impact_light.lua",
        },
        deflect =
        {
            ["shield"] = "effects/energy_shield_ricochet.lua",
            ["armour"] = "effects/armor_ricochet.lua",
        },
    },
})

table.insert(Sprites, 
{ 
	Name = "balon_flame", 
	States =
	{
		animloop =
		{
			RandomStartFrame = false,
			Frames =
			{
				{ texture = path .. "/weapons/media/balonanim1" },
				{ texture = path .. "/weapons/media/balonanim2" },
				{ texture = path .. "/weapons/media/balonanim3" },
				{ texture = path .. "/weapons/media/balonanim4" },
				duration = 0.05,
				blendColour = false,
				blendCoordinates = false,
				mipmap = true,
			},
			NextState = "animloop",
		},
	},
})

table.insert(Projectiles,
{
    SaveName = "balonP",
    ProjectileType = "missile",
    ProjectileSpriteMipMap = true,
    DrawBlurredProjectile = false,
    ProjectileMass = 100,
    ProjectileDrag = 100,
    DeflectedByShields = false,
    ExplodeOnTouch = false,
    CanBeShotDown = true,
    ProjectileThickness = 100.0,
    ProjectileShootDownRadius = 150,
    AntiAirDamage = 500,
    AntiAirHitpoints = 500,
    Impact = 100000,
    BeamTileRate = 0.02,
    BeamScrollRate = 0.0,
    ProjectileDamage = 500.0,
    ProjectileSplashDamage = 160,
    ProjectileSplashDamageMaxRadius = 700,
    ProjectileSplashMaxForce = 600000,
	PenetrationDamage = 500,
	PenetrationSpeedMultiplier = 0.8,

	ProjectileIncendiary = true,
	IncendiaryRadius = 700,
	IncendiaryRadiusHeated = 700,
	IncendiaryOffset = 0,

    SpeedIndicatorFactor = 1,
    CollidesWithBeams = true,
    CollidesWithProjectiles = true,
    CollidesWithStructure = true,
    WeaponDamageBonus = 1000.0,
	Gravity = 0,
	IgnitesBackgroundMaterials = true,
	IgnitesBackgroundMaterialsPassing = true,
	IgnitesBackgroundMaterialsPassingSource = false,

	MagneticModifierEnemy = 0.1,
	FieldRadius = 120,
	FieldType = 4,
	FieldCreatesImpactProjectile = true,
	MagneticModifierFriendly = 0.02,
	FieldIntersectionNearest = false,

	DisableShields = false,
	EnemyCanTeleport = false,

	MaxAge = 120,

    TrailEffect = path .. "/effects/balon_trail.lua",

	DamageMultiplier = {
		{ SaveName = "laser", Block = 200 },
		{ SaveName = "firebeam", Block = 200 },
		{ SaveName = "magnabeam", Block = 200 },
		{ SaveName = "alkobeam", Block = 200 }
	},

	Projectile =
	{
		Root =
		{
			Name = "Root",
			Angle = 0,
			Sprite = path .. "/weapons/media/balon",
			Pivot = { 0, 0 },
			Scale = 1,

			ChildrenInFront =
			{
				{
					Name = "Flame",
					Angle = 0,
					Offset = { 0, 0 },
					Pivot = { 0, 0 },
					PivotOffset = { 0, 0 },
					Sprite = "balon_flame",
				},
			},
		}
	},

	Missile =
	{
		ThrustAngleExtent = 45,
		ErraticAngleExtentStdDev = 5,
		ErraticAngleExtentMax = 10,
		MaxSteerPerSecond = 100,
		MaxSteerPerSecondErratic = 150,
		ErraticAnglePeriodMean = 1,
		ErraticAnglePeriodStdDev = 0.2,
		ErraticThrust = 0,
		ErraticThrustMagneticField = 0.7,
		LaunchThrust = 0,
		RocketThrust = 50000,
		-- RocketThrustChange = 0,
		-- CruiseTargetDistance = 2000,
		CruiseTargetDuration = 0,
		TargetRearOffsetDistance = 0,
		MinTargetUpdateDistance = 0,
		DecoyFramesToRedirect = 60,
	},

    Effects =
    {
        Impact = 
        {
			["default"] = path .. "/effects/balon_hit.lua",
        },
        -- deflect =
        -- {
        --     ["shield"] = "effects/energy_shield_ricochet.lua",
        --     ["armour"] = "effects/armor_ricochet.lua",
        -- },
		Penetrate =
		{
			["default"] = "effects/bullet_bracing_hit.lua",
			["armour"] = "effects/bullet_armor_hit.lua",
			["door"] = "effects/bullet_armor_hit.lua",
			["folg"] = "effects/bullet_armor_hit.lua",
			["folgdoor"] = "effects/bullet_armor_hit.lua",
		},
    },
})

Vanilabuf =
{
	["machinegun"] = 1.5,
	["minigun"] = 1.5,
	["sniper"] = 1.5,
	["sniper2"] = 1.5,
	
	["mortar"] = 1.1,
	["mortar2"] = 1.1,
	["missile"] = 1.1,
	["missile2"] = 1.1,
	
	["shrapnel"] = 1.5,
	["shotgun"] = 1.5,
	["rocket"] = 1.1,
	["rocketemp"] = 1.1,
	
	["cannon20mm"] = 1.5,
	["cannon"] = 1.1,
}
if FindProjectile("damagedmissile2") then
	Vanilabuf.damagedmissile2 = 1.1
end
if dlc1Var_Active 
then
	if FindProjectile("howitzer") then Vanilabuf.howitzer = 1.1 end
	if FindProjectile("buzzsaw") then Vanilabuf.buzzsaw = 1.5 end
	if FindProjectile("smokebomb") then Vanilabuf.smokebomb = 1.5 end
end
if dlc2Var_Active 
then
	if FindProjectile("bomb") then Vanilabuf.bomb = 1.1 end
	if FindProjectile("paveway") then Vanilabuf.paveway = 1.1 end
	if FindProjectile("turret") then Vanilabuf.turret = 1.1 end
end

for k,v in pairs(Vanilabuf) do
	MakeAlkoVersion(k,	v)
end

local alkingMissile2 = FindProjectile("alkingmissile2")
if alkingMissile2 then
	alkingMissile2.Effects.Impact["antiair"] = { Effect = "effects/mortar_air_burst.lua", Projectile = { Count = 1, Type = "alkingdamagedmissile2", }, Splash = false, Terminate = true, KeepLifespan = true, }
end

LMbuffire = 
{
	["bdsm"] = 			{2, 	10, 	flamingTrail, 		nil, smallArmsFlare	},
	["pogreb"] = 		{1.25, 	5, 		flamingTrail, 		nil, smallArmsFlare	},
	["ogur4ik"] = 		{1.25, 	0.01, 	flamingSniperTrail, nil, smallArmsFlare	},
	["pot"] = 			{1.2, 	0.2, 	flamingSniperTrail, nil, smallArmsFlare	},
	["daki"] = 			{2, 	0.5, 	flamingTrail, 		150, nil			},
	["grotovuhamet"] = 	{1.25, 	nil, 	flamingTrail, 		250, nil			},
	["LopatkaP"] = 		{1.5, 	1, 		flamingTrail, 		150, nil			},
	["ZakvaskaP"] = 	{2, 	4, 		flamingTrail, 		100, nil			},
	["ZakvaskaPKumar"] ={1.2, 	2, 		flamingTrail, 		nil, nil			},
	["fleshbenk"] = 	{1.35, 	3, 		flamingTrail, 		400, nil			},
	["OvochechistkaP"] ={1.4, 	3, 		flamingTrail, 		60, nil				},
}
if dlc2Var_Active 
then
	LMbuffire.pogrebw = {1.25, 	5, 		flamingTrail, 		nil, smallArmsFlare	}
end
for k,v in pairs(LMbuffire) do
	MakeFlamingVersion(k,v[1],v[2],v[3],v[4],v[5])
end
FindProjectile("flamingZakvaskaP").Effects.Impact.default.Projectile.Type = "flamingZakvaskaPKumar"
FindProjectile("flamingZakvaskaPKumar").Effects.Age.t700 = { Effect = path.. "/effects/zakvaska_hit.lua", Splash = true, Terminate = true}
FindProjectile("flamingfleshbenk").Effects.Impact.default = { Effect = path .. "/effects/fleshbenkfire_hit.lua", Projectile = { Count = 1, Type = "spawnerfleshfire", Speed = -1}, Splash = true, Terminate = true}


LMbuf = 
{
	["ads"] = 1.5,
	["bdsm"] = 1.5,
	["grotovuhamet"] = 1.1,		["toxic"] = 1.5,
	["pogreb"] = 1.5,			["ogur4ik"] = 1.5,
	["pot"] = 1.5,
	--["disc"] = 1.5
	--["henkal"] = 1.5,			--["pelmeni"] = 1.5,		["pelmen"] = 1.5,
	["daki"] = 1.5,
	["LopatkaP"] = 2,
	["TeftelkaP"] = 1.5,
	["ZakvaskaP"] = 2,			["ZakvaskaPKumar"] = 1.2,
	["fleshbenk"] = 1.35,
	["OvochechistkaP"] = 1.5
}
if dlc1Var_Active 
then
	local buzz = FindProjectile("buzzsaw")
	if buzz 
	then
		--LMbuf = InheritType(LMbuf, nil, {["disc"] = 1.5})
		LMbuf.disc = 1.5
	end
end
if dlc2Var_Active 
then
	LMbuf.pogrebw = 1.5
end
for k,v in pairs(LMbuf) do
	MakeAlkoVersion(k,	v)
end

alkodak = FindProjectile("alkingdaki")
alkodak.ProjectileDrag = 10
alkodak.ProjectileMass = 10
alkodak.Gravity = 3000
FindProjectile("alkingfleshbenk").Effects.Impact.default = { Effect = path .. "/effects/fleshbenkalko_hit.lua", Projectile = { Count = 1, Type = "spawnerfleshalko", Speed = -1}, Splash = true, Terminate = true}

LMche =
{
	"alkinggrotovuhamet",
	"alkingpogreb",
	"alkingZakvaskaP",
	--"alkinghenkal",		"alkingpelmeni",
}
--[[
alkingpelmen = DeepCopy(pelmen)
alkingpelmen.Projectile.Type = "alkingpelmen"
]]

if dlc2Var_Active 
then
	table.insert(LMche, 3, "alkingpogrebw")
end

for k,v in pairs(LMche) do
	lol = FindProjectile(v)
	if k == 1 
	then 
		lol.Effects.Impact.default.Projectile.Type = "alkingtoxic"
		lol.Effects.Penetrate.default.Projectile.Type = "alkingtoxic"
	elseif v == "alkingpogreb" or v == "alkingpogrebw"
	then
		lol.Effects.Impact.antiair.Projectile.Type = "alkingogur4ik"
	elseif k == 4
	then
		lol.Effects.Impact.default.Projectile.Type = "alkingZakvaskaPKumar"
	--[[elseif k == 3
	then
		lol.Effects.Impact.default.Projectile.Type = "alkingpelmeni"
	else
		for k1,v1 in pairs(lol.Effects.Age) do
			if k1 ~= t10000 then lol.Effects.Age.k1 = alkingpelmen end
		end]]
	end
end

--[[

Ra..y..
Damage = 40,
DamageLimit = 3000,
Length = 50,
Offset = -0.1,
IncendiaryRadius = 0,
StopAtForeground = false,
ExcludeBackground = false,

if not ApplyModCalls then ApplyModCalls = {} end
function infprojunderwater()
  for k,v in ipairs(Projectiles) do
    if not v.длс_орбитал then v.MaxAgeUnderwater = 600 end
	if v.ProjectileType == "beam" then v.BeamOcclusionDistanceWater = 1000 end
  end
end
table.insert(ApplyModCalls, infprojunderwater)

]]