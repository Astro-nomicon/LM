function CreateWeapon(Enabled,SaveName,FileName,GroupButton,AnimationScript,Prerequisite,PopulationCap,MaxWeaponGroupSize,BuildOnGroundOnly,IgnitePlatformOnDestruct,MaxSpotterAssistance,BuildTimeComplete,MetalCost,EnergyCost,CompatibleGroupTypes,itsUP,where)

	local Icon = SaveName .. "-icon"
	if itsUP then Icon = nil end
	
	local pathFN = SaveName
	if FileName then pathFN = FileName end
	
	local anim = nil
	if AnimationScript then anim = path .. "/weapons/" .. pathFN .. "/" .. SaveName .. "_anim.lua" end
	
	local Preq = {	[1]={{"core"},{"core2"},{"core3"}},
					[2]={{"core2"},{"core3"}}, [21]="maxwell", [22]="kolenval",
					[3]="core3", [31]={{"core3","maxwell"}}, [32]={{"core3","kolenval"}}}
	
	local DEV = 
	{
		Enabled = Enabled,
		SaveName = SaveName,
		FileName = path .. "/weapons/" .. pathFN .. "/" .. SaveName .. ".lua",
		Icon = Icon,
		Detail = SaveName .. "detail",
		AnimationScript = anim,
		GroupButton = GroupButton or SaveName .. "-group",
		SelectEffect = "ui/hud/weapons/ui_weapons",
		Prerequisite = Preq[Prerequisite] or nil,
		PopulationCap = PopulationCap,
		MaxWeaponGroupSize = MaxWeaponGroupSize,
		MaxUpAngle = StandardMaxUpAngle,
		BuildOnGroundOnly = BuildOnGroundOnly,
		IgnitePlatformOnDestruct = IgnitePlatformOnDestruct,
		ObserverBuildEvent = true,
		RequiresSpotterToFire = false,								--необходимость целеуказателя
		SpotterFactor = 0,											--целеуказатель (0/1)
		MaxSpotterAssistance = MaxSpotterAssistance,				--что-то типо улучшения если есть снайпер? (int/float)
		BuildTimeComplete = BuildTimeComplete,
		ScrapPeriod = BuildTimeComplete/10,
		MetalCost = MetalCost,
		EnergyCost = EnergyCost,
		MetalRepairCost = MetalCost/2,
		EnergyRepairCost = EnergyCost/2,
		MetalReclaimMin = 0,
		MetalReclaimMax = 1/2,
		EnergyReclaimMin = 0,
		EnergyReclaimMax = 1/2,
		CompatibleGroupTypes = CompatibleGroupTypes or {SaveName}
		
		--CanMove - (bool)
		--FireGroupWhenDoorBlocks - (bool)
		--DrawBlurredProjectile - (bool)
		--Inverted - (boll)
		--InvertedType - (string)
		--RequiresLand - (bool)
		--RequiresWater - (bool)
		--MinBuildDepth - (int/float)
	}	
	table.insert(Weapons, IndexOfWeapon(where[1]) + where[2], DEV)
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





