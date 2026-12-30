function CreateDevice(Enabled,SaveName,FileName,AnimationScript,Prerequisite,PopulationCap,BuildOnGroundOnly,IgnitePlatformOnDestruct,Tech,BuildTimeComplete,MetalCost,EnergyCost,itsUP,where)
	local Icon = nil
	if not itsUP then Icon = SaveName .. "-icon" end
	
	local anim = nil
	if AnimationScript then anim = path .. "/devices/" .. SaveName .. "/" .. SaveName .. "_anim.lua" end
	
	local pathFN = SaveName
	if FileName then pathFN = FileName end
	
	local DEV = 
	{
		Enabled = Enabled,
		SaveName = SaveName,
		FileName = path .. "/devices/" .. pathFN .. "/" .. SaveName .. ".lua",
		Icon = Icon,
		Detail = SaveName .. "detail",
		AnimationScript = anim,
		SelectEffect = "ui/hud/devices/ui_devices",
		Prerequisite = Prerequisite,
		PopulationCap = PopulationCap,
		MaxUpAngle = StandardMaxUpAngle,
		BuildOnGroundOnly = BuildOnGroundOnly,
		IgnitePlatformOnDestruct = IgnitePlatformOnDestruct,
		Tech = Tech,
		ObserverBuildEvent = true,
		BuildTimeComplete = BuildTimeComplete,
		ScrapPeriod = BuildTimeComplete/10,
		MetalCost = MetalCost,
		EnergyCost = EnergyCost,
		MetalRepairCost = MetalCost/2,
		EnergyRepairCost = EnergyCost/2,
		MetalReclaimMin = 0,
		MetalReclaimMax = 1/2,
		EnergyReclaimMin = 0,
		EnergyReclaimMax = 1/2
		
		--PrerequisiteAlt - -_-
		--HideFromEditor - Скрыть в редакторе карт (bool)
		--NoReclaim - Запрет разбора (bool)
		--HasDummy - Призрак фантома (bool)
		--ShowDetails - Показывает параметры в детайлах (bool)
		--CanMove - Можно ли передвигать (bool)
		--TeamOwned - (bool)
		--AlignToCursorNormal - (bool)
		--AllowOverlap - (bool)
		--ScoreWeight - (int/float)
		--SpotterTarget - (bool)
		--ValidityFlags - чек вент
	}	
	table.insert(Devices, IndexOfDevice(where) + 1, DEV)
end

function CreateUpgrades(SaveName,Enabled,SaveNameUP,Prerequisite,BuildDuration,MetalCost,EnergyCost)
	local DEV = FindDevice(SaveName)
	local DEVUP = FindDevice(SaveNameUP)
	if DEV then
		if not DEV.Upgrades then DEV.Upgrades = {} end
		table.insert(DEV.Upgrades,
		{
			Enabled = Enabled,
			SaveName = SaveNameUP,
			Prerequisite = Prerequisite or DEVUP.Prerequisite,
			BuildDuration = BuildDuration or (DEVUP.BuildTimeComplete-DEV.BuildTimeComplete),
			MetalCost = MetalCost or DEVUP.MetalCost-DEV.MetalCost,
			EnergyCost = EnergyCost or DEVUP.EnergyCost-DEV.EnergyCost
			
			--Button = "hud-context-blank"
		})
	end
end





