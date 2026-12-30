function MakeAlkoVersion(saveName, damageBoost, keepAge)
	local projectile = FindProjectile(saveName)
	if not projectile then Log("Error: MakeAlkoVersion unable to find " .. saveName) end

	local prefix = "alking"

	projectile.CollidesWithBeams = true
	projectile.Effects.Impact["alkobeam"] = { Effect = nil, Projectile = { Count = 1, Type = prefix .. saveName, StdDev = 0 }, Splash = false, Terminate = true, KeepLifespan = true, KeepHitpointLoss = true, KeepAge = keepAge, PosT = 1, Offset = 0 }

	local alkingProjectile = DeepCopy(projectile)
	alkingProjectile.SaveName = prefix .. saveName
	if projectile.ProjectileType == "bullet" then
		alkingProjectile.ProjectileType = "mortar"
	end

	alkingProjectile.TrailEffect = path .. "/effects/alko_trail.lua"

	alkingProjectile.Effects.Impact["alkobeam"] = { Splash = false, Terminate = false, }
	alkingProjectile.dlc2_Bombs = nil

	alkingProjectile.ProjectileDamage = damageBoost*(alkingProjectile.ProjectileDamage or 0)
	alkingProjectile.Impact = -20*math.abs(alkingProjectile.Impact or 50000)
	alkingProjectile.WeaponDamageBonus = damageBoost*(alkingProjectile.WeaponDamageBonus or 0)
	if alkingProjectile.ProjectileSplashDamage then
		alkingProjectile.ProjectileSplashDamage = damageBoost*alkingProjectile.ProjectileSplashDamage
		alkingProjectile.ProjectileSplashMaxForce = -3*math.abs(alkingProjectile.ProjectileSplashMaxForce or 100000)
	end

	table.insert(Projectiles, alkingProjectile)
end