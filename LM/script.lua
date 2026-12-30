dofile("scripts/forts.lua")
dofile(path .. "/utils/utils.lua")
dofile(path .. "/utils/startcloud.lua")
dofile(path .. "/utils/menu.lua")
----------------
local LM = {}
LM.ProjectileValue = {}
LM.ProjectileDebug = {["ProjectileShootDownRadius"]=Colour(255, 0, 0, 128),["ProjectileSplashDamageMaxRadius"]=Colour(255, 255, 0, 128),["IncendiaryRadiusHeated"]=Colour(255, 165, 0, 128),["IncendiaryRadius"]=Colour(255, 165, 0, 128),["FieldRadius"]=Colour(0, 100, 255, 128)}
LM.Ballunator = {["BallunatorP"]=0,["BallunatorPP"]=0,["BallunatorPPP"]=0}
local cursorPos = 0
local OnContextMenuDeviceOpen = false

Contextlang =
	{
		["English"] =
		{
			balonway = "Shoot'en ther",
			balonbuildway = {"The other player is already","building a flight path"},
		},
		["Russian"] = 
		{
			balonway = "Шмалять туда",
			balonbuildway = {"Другой игрок уже","строит путь полета"},
		},
	}

function Load(gameStart)
	--[=[ Legacy shared cap. The engine now counts all three beer tiers.
	data.popcap = {}
	data.cor = {}
	data.cor["name"] = {["core"]=0,["core2"]=0,["core3"]=0}
	]=]
	if gameStart or not data.firstCoreRefunded then
		data.firstCoreRefunded = {}
	end
	data.ProjectileTable = {}
	data.ProjTableHP = {}
	data.contextHUD = {}
	LM.mode = GetGameMode()

	data.lang = "English"
	if Language() == "Russian" then data.lang = "Russian" end
	-- startcloud(data.lang,520,50,"Tip")
	-- CreateMenu(data.lang)

	for i = 0, GetTeamCount() - 1 do
		local teamId = GetTeamId(i)
		LM.ProjectileValue[teamId] = {}
		for ii = 0, GetProjectileTypeCount(teamId) - 1 do
			local saveName = GetProjectileTypeSaveNameByIndex(ii, teamId)
			LM.ProjectileValue[teamId][saveName] = {}
			LM.ProjectileValue[teamId][saveName].ProjectileShootDownRadius = GetProjectileValue(saveName, teamId, COMMANDER_CURRENT, "ProjectileShootDownRadius", 0)
			LM.ProjectileValue[teamId][saveName].ProjectileSplashDamageMaxRadius = GetProjectileValue(saveName, teamId, COMMANDER_CURRENT, "ProjectileSplashDamageMaxRadius", 0)
			LM.ProjectileValue[teamId][saveName].IncendiaryRadiusHeated = GetProjectileValue(saveName, teamId, COMMANDER_CURRENT, "IncendiaryRadiusHeated", 0)
			LM.ProjectileValue[teamId][saveName].IncendiaryRadius = GetProjectileValue(saveName, teamId, COMMANDER_CURRENT, "IncendiaryRadius", 0)
			LM.ProjectileValue[teamId][saveName].FieldRadius = GetProjectileValue(saveName, teamId, COMMANDER_CURRENT, "FieldRadius", 0)
			-- IncendiaryOffset
		end
	end
end

function OnRestart()
	--[=[ Legacy shared cap reset.
	data.popcap = {}
	data.cor = {}
	data.cor["name"] = {["core"]=0,["core2"]=0,["core3"]=0}
	]=]
	data.firstCoreRefunded = {}
	--CreateMenu(lang)
end
--------------
function Update(frame)

	cursorPos = ScreenToWorld(GetMousePos())

	if LM.mode == "Sandbox"
	then
		for sideId = 0, 2 do
			for i = 0, ProjectileCount(sideId) - 1 do
				local nodeId = GetProjectileId(sideId, i)
				if NodeExists(nodeId)
				then
					local pos = NodePosition(nodeId)
					for k, v in pairs(LM.ProjectileValue[NodeTeam(nodeId)][GetNodeProjectileSaveName(nodeId)]) do
						if LM.ProjectileDebug[k] and v > 0 
						then
							SpawnCircle(pos, v, LM.ProjectileDebug[k], physicsTimeStep)
						end
					end
				end
			end
		end
	end

	for k, v in pairs(data.ProjTableHP) do
		SetControlFrame(FRAME_WORLD)
		if NodeExists(k)
		then
			data.ProjTableHP[k].hp = GetProjectileAntiAirHitpoints(k)
			data.ProjTableHP[k].pos = NodePosition(k)
			SetControlAbsolutePos("", "ProjHPr" .. k, data.ProjTableHP[k].pos + Vec3(0, 70))
			SetControlProgress("", "ProjHPr" .. k, 0, data.ProjTableHP[k].hp/500)
			if v.chektarget > 0 and v.chektarget < 3 and Vec3Length(v.pos - data.ProjTableHP[k].pathway[v.chektarget]) < 200
			then
				data.ProjTableHP[k].chektarget = v.chektarget + 1
				SetMissileTarget(k, data.ProjTableHP[k].pathway[v.chektarget])
			end
		else
			data.ProjTableHP[k] = nil
			DeleteControl("", "ProjHPr" .. k)
		end
	end

	for k, v in pairs(data.contextHUD) do
		local LocalClientIndex = GetLocalClientIndex()
		if v.TeamId == LocalClientIndex
		then
			local LocalSelectedDeviceId = GetLocalSelectedDeviceId()
			SendScriptEvent("updatepossandclick", tostring(k) .. ",Vec3" .. tostring(cursorPos) .. "," .. tostring(LocalClientIndex) .. "," .. tostring(LocalSelectedDeviceId), "script.lua", true)
		end
	end
end
--------------
function OnKey(key, down)
	if LM.mode == "Sandbox" and key == "p" and down
	then
		Notice("Press \"P\"")
		-- for k, v in pairs(LM) do
		-- 	Notice(k.." | "..type(v).." | "..tostring(v))
		-- end
		for k, v in pairs(data.ProjTableHP) do
			Notice(tostring(GetProjectileTarget(k)))
			Notice(tostring(GetMissileTarget(k)))
		end
		Notice("End \"P\"")
	end
	if key == "mouse left" and down
	then
		for k, v in pairs(data.contextHUD) do
			local SendClientIndex = GetLocalClientIndex()
			if v.TeamId == SendClientIndex and data.contextHUD[k].canclick
			then
				SetSpriteState("contextHUD" .. k, "contextHUD" .. k .. "button", "Pressed")
				SendScriptEvent("pressbuildpath", tostring(k) .. "," .. tostring(SendClientIndex), "script.lua", true)
				AddMouseAccessory("PressG", "PressG", 0, -20, 60, 40)
				AddMouseAccessory("Path", path .. "/ui/textures/contextHUD/charge_scale", -60, 30, 140, 50)
			end
		end
	elseif key == "mouse right" and down
	then
		for k, v in pairs(data.contextHUD) do
			if v.whobuild == GetLocalClientIndex()
			then
				for k1, v1 in ipairs(data.contextHUD[k].buildpath) do
					DeleteMouseAccessory("Path" .. k1)
					DeleteControl("", "worldHUD" .. k .. "charge_rocket" .. k1)
				end
				SendScriptEvent("pressmouseright", tostring(k), "script.lua", true)
				DeleteMouseAccessory("PressG")
				DeleteMouseAccessory("Path")
			end
		end
	elseif key == "g" and down
	then
		for k, v in pairs(data.contextHUD) do
			local LocalClientIndex = GetLocalClientIndex()
			if v.whobuild == LocalClientIndex
			then
				SendScriptEvent("pressG", tostring(k) .. ",Vec3" .. tostring(cursorPos) .. "," .. tostring(LocalClientIndex), "script.lua", true)
			end
		end
	end
end
--------------
function OnWeaponFired(teamId, saveName, weaponId, projectileNodeId, projectileNodeIdFrom)
	-- Notice("GetWeaponClientId(weaponId): " .. tostring(GetWeaponClientId(weaponId)))
	if saveName == "bdsmpoon"
	then
		data.ProjectileTable[projectileNodeId] = {teamId = teamId, weaponId = weaponId, startnodepos = NodePosition(projectileNodeId)}
	elseif saveName == "balon"
	then
		-- Log("Call - OnWeaponFired(teamId, saveName, weaponId, projectileNodeId, projectileNodeIdFrom)")
		-- Log("Parameters - ("..teamId..","..saveName..","..weaponId..","..projectileNodeId..","..projectileNodeIdFrom..")") 
		-- SendScriptEvent("balonfire", tostring(weaponId) .. "," .. tostring(projectileNodeId), "script.lua", true)
		data.ProjTableHP[projectileNodeId] = {hp = GetProjectileAntiAirHitpoints(projectileNodeId), pos = NodePosition(projectileNodeId), chektarget = 0, pathway = {}}
		if #data.contextHUD[weaponId].buildpath == 3
		then
			data.ProjTableHP[projectileNodeId].pathway = data.contextHUD[weaponId].buildpath
			ScheduleCall(5, callseeway, projectileNodeId)
		end
		AddSpriteControl("", "ProjHPr" .. projectileNodeId, path .. "/ui/textures/contextHUD/krasn", ANCHOR_CENTER_CENTER, Vec3(200, 40), data.ProjTableHP[projectileNodeId].pos + Vec3(0, 70), true)
		AddSpriteControl("ProjHPr" .. projectileNodeId, "ProjHP" .. projectileNodeId, path .. "/ui/textures/contextHUD/hp_bar", ANCHOR_CENTER_CENTER, Vec3(258, 70), Vec3(0, -2), true)
	end

	-- Log("Call - OnWeaponFired(teamId, saveName, weaponId, projectileNodeId, projectileNodeIdFrom)")
	-- Log("Parameters - ("..teamId..","..saveName..","..weaponId..","..projectileNodeId..","..projectileNodeIdFrom..")")
end

function OnProjectileDestroyed(nodeId, teamId, saveName, structureIdHit, destroyType)
	data.ProjectileTable[nodeId] = nil
	local HitTeamId = GetStructureTeam(structureIdHit)
	-- local FireTeamId = GetProjectileClientId(nodeId)
	-- Notice("OnProjectileDestroyed")
	-- Notice("HitTeamId: " .. tostring(HitTeamId))
	-- Notice("FireTeamId: " .. tostring(FireTeamId)) --sideid
	-- Notice("teamId: " .. tostring(teamId))
	if (saveName == "balonP" or saveName == "antikeram") and (destroyType == DESTROYTYPE_HITSTRUCTURE or destroyType == DESTROYTYPE_HITDEVICE or destroyType == DESTROYTYPE_UNKNOWN) and teamId ~= HitTeamId
	then
		-- Notice("OnProjectileDestroyed1")
		local EnemyResources = GetTeamResources(HitTeamId)
		if saveName == "antikeram"
		then
			-- Notice("OnProjectileDestroyed2")
			AddResources(HitTeamId, {metal = 0, energy = -EnemyResources.energy}, false, Vec3(0,0,0))
			AddResources(teamId, {metal = 0, energy = EnemyResources.energy}, false, Vec3(0,0,0))
		else
			-- Notice("OnProjectileDestroyed22")
			AddResources(HitTeamId, {metal = -EnemyResources.metal, energy = 0}, false, Vec3(0,0,0))
			AddResources(teamId, {metal = EnemyResources.metal, energy = 0}, false, Vec3(0,0,0))
		end
	end
end
---------------
function OnTerrainHit(terrainId, damage, projectileNodeId, projectileSaveName, surfaceType, pos, normal, reflectedByEnemy)
	if data.ProjectileTable[projectileNodeId] and surfaceType ~= 2 and surfaceType ~= 3
	then
		-- Notice("surfaceType = "..tostring(surfaceType).." -> SurfaceSaveName = "..tostring(GetSurfaceSaveName(surfaceType)))
		-- Notice("terrainId = "..tostring(terrainId))
		-- SpawnCircle(pos + Vec3(0,0,-1000), 20, Colour(255, 0, 0, 128), 2)
		local VertexCount = GetBlockVertexCount(terrainId)
		-- Notice("VertexCount = "..tostring(VertexCount))
		for i = 0, VertexCount - 1 do
			local ns = GetBlockVertexPos(terrainId, i)
			local ne = GetBlockVertexPos(terrainId, (i + 1) % VertexCount)
			if Vec3IsBetween(ns, ne, pos)
			then
				local teamId = data.ProjectileTable[projectileNodeId].teamId
				-- Notice(tostring(i).." -> "..tostring((i + 1) % VertexCount))
				-- Notice(tostring("Free point - ")..tostring(pos)..tostring(" | Point in chain - ")..tostring(ns)..tostring(" | Next point in chain - ")..tostring(ne))
				-- SpawnCircle(ns + Vec3(0,0,-1000), 30, Colour(255, 0, 255, 128), 2)
				-- SpawnCircle(ne + Vec3(0,0,-1000), 30, Colour(255, 0, 255, 128), 2)
				local points = ns
				local pointe = ne
				if Vec3Length(ns - ne) >= 100
				then
					if Vec3Length(ns - pos) < 50
					then
						pointe = GetPointAlongLine(ns, ne, 100)
						-- SpawnCircle(ns + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
						-- SpawnCircle(pointe + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
					elseif Vec3Length(ne - pos) < 50
					then
						points = GetPointAlongLine(ne, ns, 100)
						-- SpawnCircle(ne + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
						-- SpawnCircle(points + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
					else
						points = GetPointAlongLine(pos, ns, 50)
						pointe = GetPointAlongLine(pos, ne, 50)
						-- SpawnCircle(points + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
						-- SpawnCircle(pointe + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
					end
				else
					-- SpawnCircle(ns + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
					-- SpawnCircle(ne + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
				end
				local mid = GetPointAlongLine(ne, ns, Vec3Length(ns - ne) / 2)
				local pointnormal = IsPointInBlock(mid + normal, terrainId) and (mid - normal) or (mid + normal)
				local pointn = Vec3NormalFrom3Points(points, pointe, pointnormal, 50 * math.sqrt(2))
				-- SpawnCircle(pointn + Vec3(0,0,-1000), 20, Colour(0, 0, 255, 128), 2)
				local originNodeId = GetSide(teamId) == 1 and GetDevicePlatformB(data.ProjectileTable[projectileNodeId].weaponId) or GetDevicePlatformA(data.ProjectileTable[projectileNodeId].weaponId)
				local side = GetSide(teamId)
				EnableMaterial("ghost", true, side)
				local pointnid = CreateNode(teamId, "ghost", originNodeId, pointn)
				EnableMaterial("ghost", false, side)
				EnableMaterial("groosha2", true, side)
				CreateNode(teamId, "groosha2", pointnid, points)
				CreateNode(teamId, "groosha2", pointnid, pointe)
				EnableMaterial("groosha2", false, side)
				DestroyLink(teamId, originNodeId, pointnid)
			end
		end
		data.ProjectileTable[projectileNodeId] = nil
	end
end

function OnLinkHit(nodeIdA, nodeIdB, objectId, objectTeamId, objectSaveName, damage, pos, reflectedByEnemy)
	if data.ProjectileTable[objectId]
	then
		local posA = NodePosition(nodeIdA)
		local posB = NodePosition(nodeIdB)
		local finalpos = Vec3NormalFrom3Points(posA, posB, data.ProjectileTable[objectId].startnodepos, math.sqrt(85 ^ 2 - (Vec3Length(posA - posB) / 2) ^ 2))
		local teamId = NodeTeam(nodeIdA)
		local side = GetSide(teamId)
		EnableMaterial("groosha", true, side)
		EnableMaterial("groosha2", true, side)
		local nodeIdNew = CreateNode(teamId, "groosha", nodeIdA, finalpos)
		CreateLink(teamId, "groosha2", nodeIdNew, nodeIdB)
		EnableMaterial("groosha", false, side)
		EnableMaterial("groosha2", false, side)
		data.ProjectileTable[objectId] = nil
	end
end
--------------
function OnDeviceHit(teamId, deviceId, saveName, newHealth, projectileNodeId, projectileTeamId, pos, reflectedByEnemy)
	local projsaveName = GetNodeProjectileSaveName(projectileNodeId)
	if saveName == "potatobags"
	then
		if projsaveName == "OvochechistkaP" or projsaveName == "alkingOvochechistkaP" or projsaveName == "flamingOvochechistkaP"
		then
			UpgradeDevice(deviceId, "potatobags1")
		end
	end
end
--------------
--[=[ Legacy beer counter and forced salvage, kept for rollback.
function OnDeviceCreated(teamId, deviceId, saveName, nodeA, nodeB, t, upgradedId)
	if saveName == "core"
	then
		local Teamact = GetDeviceTeamIdActual(deviceId)
		if data.popcap[Teamact]==nil
		then
			data.popcap[Teamact] = 1
			AddResources(Teamact, {metal = 200, energy = 1000}, false, {x = 0, y = 0, z = 0})			
		else
			data.popcap[Teamact] = data.popcap[Teamact] + 1
			if data.popcap[Teamact] > 5 then ScheduleCall(0.1, DestroyDeviceById, deviceId) end		
		end
	end
end 
]=]

-- The first beer is still free once per team, regardless of level or later sales.
function OnDeviceCreated(teamId, deviceId, saveName, nodeA, nodeB, t, upgradedId)
	if saveName ~= "core" then return end
	local owner = GetDeviceTeamIdActual(deviceId)
	if not data.firstCoreRefunded[owner] then
		data.firstCoreRefunded[owner] = true
		AddResources(owner, {metal = 200, energy = 1000}, false, {x = 0, y = 0, z = 0})
	end
end

function OnDeviceDeleted(teamId, deviceId, saveName, nodeA, nodeB, t)
	--[=[ Legacy beer counter on sale.
	if data.cor.name[saveName] 
	then 
		local Teamact = GetDeviceTeamIdActual(deviceId)
		data.popcap[Teamact] = data.popcap[Teamact] - 1
	elseif data.contextHUD[deviceId]
	]=]
	if data.contextHUD[deviceId]
	then
		if data.contextHUD[deviceId].whobuild == GetLocalClientIndex()
		then
			for k1, v1 in ipairs(data.contextHUD[deviceId].buildpath) do
				DeleteMouseAccessory("Path" .. k1)
				DeleteControl("", "worldHUD" .. deviceId .. "charge_rocket" .. k1)
			end
			DeleteMouseAccessory("PressG")
			DeleteMouseAccessory("Path")
		end
		data.contextHUD[deviceId] = nil
	end
end

function OnDeviceDestroyed(teamId, deviceId, saveName, nodeA, nodeB, t)
	--[=[ Legacy beer counter on destruction.
	if data.cor.name[saveName] 
	then
		local Teamact = GetDeviceTeamIdActual(deviceId)
		data.popcap[Teamact] = data.popcap[Teamact] - 1
	elseif data.contextHUD[deviceId]
	]=]
	if data.contextHUD[deviceId]
	then
		if data.contextHUD[deviceId].whobuild == GetLocalClientIndex()
		then
			for k1, v1 in ipairs(data.contextHUD[deviceId].buildpath) do
				DeleteMouseAccessory("Path" .. k1)
				DeleteControl("", "worldHUD" .. deviceId .. "charge_rocket" .. k1)
			end
			DeleteMouseAccessory("PressG")
			DeleteMouseAccessory("Path")
		end
		data.contextHUD[deviceId] = nil
	end
end

--[=[ Legacy HUD restriction. The native cap handles placement.
function OnDeviceSelected(saveName)
	local Teamloc = GetLocalTeamId()
	if saveName == "core" and data.popcap[Teamloc] and data.popcap[Teamloc]>4 
	then 
		Deselect()
	end
end
]=]
----------------------------
function OnControlActivated(name, code, doubleClick)
	if name == "cloud"
	then
		DeleteControl("HUD", "cloud")
	--	-M-E-N-U-
	elseif name == "Menu-open"
	then
		ShowControl("HUD", "Menu-open", false)
		ShowControl("HUD", "Menu", true)
	elseif name == "Menu-close"
	then
		if TTshow
		then
			ShowControl("TTMenu", "TT", false)
			SetControlSprite("TT-open", "TT-buttom")
			TTshow = false
		end
		ShowControl("HUD", "Menu", false)
		ShowControl("HUD", "Menu-open", true)
	-- Технологии
	elseif name == "Menu1"
	then
		ShowControl("Menu", "MainMenu", false)
		ShowControl("Menu", "TTMenu", true)
	elseif name == "TT-open" or name == "TT"
	then
		if TTshow
		then
			ShowControl("TTMenu", "TT", false)
			SetControlSprite("TT-open", "TT-buttom")
			TTshow = false
		else
			ShowControl("TTMenu", "TT", true)
			SetControlSprite("TT-open", path.."/ui/textures/Menu/TTB-S.png")
			TTshow = true
		end
	elseif name == "TTMenu-back"
	then
		if TTshow
		then
			ShowControl("TTMenu", "TT", false)
			SetControlSprite("TT-open", "TT-buttom")
			TTshow = false
		end
		ShowControl("Menu", "TTMenu", false)
		ShowControl("Menu", "MainMenu", true)
	-- Экономика
		elseif name == "Menu2"
	then
		ShowControl("Menu", "MainMenu", false)
		ShowControl("Menu", "EcoMenu", true)
	elseif name == "EcoMenu-back"
	then
		ShowControl("Menu", "EcoMenu", false)
		ShowControl("Menu", "MainMenu", true)
	-- Оружия	
	elseif name == "Menu3"
	then
		ShowControl("Menu", "MainMenu", false)
		ShowControl("Menu", "WeapMenu", true)
	elseif name == "WeapMenu-back"
	then
		ShowControl("Menu", "WeapMenu", false)
		ShowControl("Menu", "MainMenu", true)
	-- Материалы
	elseif name == "Menu4"
	then
		ShowControl("Menu", "MainMenu", false)
		ShowControl("Menu", "MatMenu", true)
	elseif name == "MatMenu-back"
	then
		ShowControl("Menu", "MatMenu", false)
		ShowControl("Menu", "MainMenu", true)
	-- Титры
		elseif name == "Menu5"
	then
		ShowControl("Menu", "MainMenu", false)
		ShowControl("Menu", "CredMenu", true)
	elseif name == "CredMenu-back"
	then
		ShowControl("Menu", "CredMenu", false)
		ShowControl("Menu", "MainMenu", true)
	end
end

----------------------------
--[[
function OnDeviceCompleted(teamId, deviceId, saveName)
	if saveName == "bobertek"
	then
	
	end
end]]
----------------------------
function OnProjectileCollision(teamIdA, nodeIdA, saveNameA, teamIdB, nodeIdB, saveNameB)
	if LM.Ballunator[saveNameA] and LM.Ballunator[saveNameB]
	then
		if saveNameA == saveNameB
		then
			if teamIdA == teamIdB
			then
				DestroyProjectile(nodeIdB)
				SetNodeProjectileAgeTrigger(nodeIdA, 60.1-GetNodeProjectileTimeRemaining(nodeIdA))
			end
		else
			local nI = nodeIdB
			local sN = saveNameA
			local nIup = nodeIdA
			if saveNameA.."P" == saveNameB or saveNameA.."PP" == saveNameB
			then
				nI = nodeIdA
				sN = saveNameB
				nIup = nodeIdB
			end
			DestroyProjectile(nI)
			if sN == "BallunatorPP"
			then
				SetNodeProjectileAgeTrigger(nIup, 60.1-GetNodeProjectileTimeRemaining(nIup))
			end
		end
	end
end

function OnContextMenuDevice(deviceTeamId, deviceId, saveName)
	if saveName == "balon" and not IsDeviceAvailable(deviceId) and IsDeviceFullyBuilt(deviceId) and IsWeaponReadyToFire(deviceId) and not OnContextMenuDeviceOpen
	then
		-- Log("Call - OnContextMenuDevice(deviceTeamId, deviceId, saveName)")
		-- Log("Parameters - ("..deviceTeamId..","..deviceId..","..saveName..")") 
		OnContextMenuDeviceOpen = true
		local SendLocalClientIndex = GetLocalClientIndex()
		SendScriptEvent("clickonbalon", tostring(deviceId) .. "," .. tostring(SendLocalClientIndex), "script.lua", true)
	end
end

function clickonbalon(deviceId, SendLocalClientIndex)
	SetControlFrame(FRAME_WORLD)
	if data.contextHUD[deviceId] == nil
	then
		data.contextHUD[deviceId] = {}
		data.contextHUD[deviceId].pos = GetDeviceCentrePosition(deviceId) + Vec3(0, 80)
		data.contextHUD[deviceId].canclick = false
		data.contextHUD[deviceId].whobuild = nil
		data.contextHUD[deviceId].buildpath = {}
		AddSpriteControl("", "contextHUD" .. deviceId, path .. "/ui/textures/contextHUD/balonwindow", ANCHOR_CENTER_CENTER, Vec3(400, 150), GetDeviceCentrePosition(deviceId) + Vec3(0, 80), true)
		AddSpriteControl("contextHUD" .. deviceId, "contextHUD" .. deviceId .. "fire", "balonwindow_fire", ANCHOR_CENTER_CENTER, Vec3(400, 150), Vec3(0,0), true)
		AddSpriteControl("contextHUD" .. deviceId, "contextHUD" .. deviceId .. "charge_scale", path .. "/ui/textures/contextHUD/charge_scale", ANCHOR_CENTER_CENTER, Vec3(140, 50), Vec3(0,-12), true)
		AddSpriteControl("contextHUD" .. deviceId .. "charge_scale", "contextHUD" .. deviceId .. "charge_rocket1", path .. "/ui/textures/contextHUD/charge_rocket", ANCHOR_CENTER_CENTER, Vec3(25, 28), Vec3(-37, 2), true)
		AddSpriteControl("contextHUD" .. deviceId .. "charge_scale", "contextHUD" .. deviceId .. "charge_rocket2", path .. "/ui/textures/contextHUD/charge_rocket", ANCHOR_CENTER_CENTER, Vec3(25, 28), Vec3(0, 2), true)
		AddSpriteControl("contextHUD" .. deviceId .. "charge_scale", "contextHUD" .. deviceId .. "charge_rocket3", path .. "/ui/textures/contextHUD/charge_rocket", ANCHOR_CENTER_CENTER, Vec3(25, 28), Vec3(37, 2), true)
		AddSpriteControl("contextHUD" .. deviceId, "contextHUD" .. deviceId .. "button", "balonbuttom", ANCHOR_CENTER_CENTER, Vec3(230, 60), Vec3(0,30), true)
		AddTextControl("contextHUD" .. deviceId .. "button", "contextHUDbalonway", Contextlang[data.lang].balonway, ANCHOR_CENTER_CENTER, Vec3(0,0), true, "Normal")
		AddSpriteControl("contextHUD" .. deviceId, "contextHUDbalonbuildway" .. deviceId, path.."/effects/media/blank", ANCHOR_CENTER_CENTER, Vec3(1, 1), Vec3(0, 0), true)
		for k,v in pairs(Contextlang[data.lang].balonbuildway) do
			AddTextControl("contextHUDbalonbuildway" .. deviceId, "contextHUDbalonbuildway" .. deviceId .. k, v, ANCHOR_CENTER_CENTER, Vec3(0, -5+k*20), true, "Normal")
		end
		ShowControl("contextHUD" .. deviceId .. "charge_scale", "contextHUD" .. deviceId .. "charge_rocket1", false)
		ShowControl("contextHUD" .. deviceId .. "charge_scale", "contextHUD" .. deviceId .. "charge_rocket2", false)
		ShowControl("contextHUD" .. deviceId .. "charge_scale", "contextHUD" .. deviceId .. "charge_rocket3", false)
		ShowControl("contextHUD" .. deviceId, "contextHUDbalonbuildway" .. deviceId, false)
		ShowControl("contextHUD" .. deviceId, "contextHUD" .. deviceId .. "button", false)
		ShowControl("", "contextHUD" .. deviceId, false)
	end

	data.contextHUD[deviceId].TeamId = SendLocalClientIndex
	if SendLocalClientIndex == GetLocalClientIndex()
	then
		ShowControl("", "contextHUD" .. deviceId, true)
		if data.contextHUD[deviceId].whobuild
		then
			ShowControl("contextHUD" .. deviceId, "contextHUDbalonbuildway" .. deviceId, true)
			ShowControl("contextHUD" .. deviceId, "contextHUD" .. deviceId .. "button", false)
		else
			ShowControl("contextHUD" .. deviceId, "contextHUDbalonbuildway" .. deviceId, false)
			ShowControl("contextHUD" .. deviceId, "contextHUD" .. deviceId .. "button", true)
		end
	end

end

function balonfire(weaponId, projectileNodeId)
	data.ProjTableHP[projectileNodeId] = {hp = GetProjectileAntiAirHitpoints(projectileNodeId), pos = NodePosition(projectileNodeId), chektarget = 0, pathway = {}}
	if #data.contextHUD[weaponId].buildpath == 3
	then
		data.ProjTableHP[projectileNodeId].pathway = data.contextHUD[weaponId].buildpath
		ScheduleCall(5, callseeway, projectileNodeId)
	end
	AddSpriteControl("", "ProjHPr" .. projectileNodeId, path .. "/ui/textures/contextHUD/krasn", ANCHOR_CENTER_CENTER, Vec3(200, 40), data.ProjTableHP[projectileNodeId].pos + Vec3(0, 70), true)
	AddSpriteControl("ProjHPr" .. projectileNodeId, "ProjHP" .. projectileNodeId, path .. "/ui/textures/contextHUD/hp_bar", ANCHOR_CENTER_CENTER, Vec3(258, 70), Vec3(0, -2), true)
end

function callseeway(projectileNodeId)
	if NodeExists(projectileNodeId) 
	then 
		data.ProjTableHP[projectileNodeId].chektarget = 1
		SetMissileTarget(projectileNodeId, data.ProjTableHP[projectileNodeId].pathway[1])
	end
end

function pressbuildpath(k, SendClientIndex)
	data.contextHUD[k].whobuild = SendClientIndex
	for k1, v1 in ipairs(data.contextHUD[k].buildpath) do
		ShowControl("contextHUD" .. k .. "charge_scale", "contextHUD" .. k .. "charge_rocket" .. k1, false)
	end
	data.contextHUD[k].buildpath = {}
end

function pressmouseright(k)
	for k1, v1 in ipairs(data.contextHUD[k].buildpath) do
		ShowControl("contextHUD" .. k .. "charge_scale", "contextHUD" .. k .. "charge_rocket" .. k1, false)
	end
	data.contextHUD[k].whobuild = nil
	data.contextHUD[k].buildpath = {}
end

function pressG(k, cursorPos, LocalClientIndex)
	table.insert(data.contextHUD[k].buildpath, cursorPos)
	ShowControl("contextHUD" .. k .. "charge_scale", "contextHUD" .. k .. "charge_rocket" .. #data.contextHUD[k].buildpath, true)
	if #data.contextHUD[k].buildpath == 3
	then
		data.contextHUD[k].whobuild = nil
	end
	if LocalClientIndex == GetLocalClientIndex()
	then
		AddMouseAccessory("Path" .. #data.contextHUD[k].buildpath, path .. "/ui/textures/contextHUD/charge_rocket", -40 + 38*(#data.contextHUD[k].buildpath-1), 43, 25, 28)
		SetControlFrame(FRAME_WORLD)
		AddSpriteControl("", "worldHUD" .. k .. "charge_rocket" .. #data.contextHUD[k].buildpath, path .. "/ui/textures/contextHUD/charge_rocket", ANCHOR_CENTER_CENTER, Vec3(50, 56), cursorPos, true)
		if #data.contextHUD[k].buildpath == 3
		then
			DeleteMouseAccessory("PressG")
			ScheduleCall(1, DeleteMouseAccessory, "Path")
			ScheduleCall(1, DeleteMouseAccessory, "Path1")
			ScheduleCall(1, DeleteMouseAccessory, "Path2")
			ScheduleCall(1, DeleteMouseAccessory, "Path3")
			ScheduleCall(1, DeleteControl, "", "worldHUD" .. k .. "charge_rocket1")
			ScheduleCall(1, DeleteControl, "", "worldHUD" .. k .. "charge_rocket2")
			ScheduleCall(1, DeleteControl, "", "worldHUD" .. k .. "charge_rocket3")
		end
	end
end

function updatepossandclick(deviceId, cursorPos, LocalClientIndex, LocalSelectedDeviceId)
	local Loc = GetLocalClientIndex()
	SetControlFrame(FRAME_WORLD)
	if deviceId ~= LocalSelectedDeviceId or not IsWeaponReadyToFire(deviceId)
	then
		data.contextHUD[deviceId].TeamId = nil
		if LocalClientIndex == Loc
		then
			OnContextMenuDeviceOpen = false
			ShowControl("", "contextHUD" .. deviceId, false)
		end
	else
		data.contextHUD[deviceId].pos = GetDeviceCentrePosition(deviceId) + Vec3(0, 80)
		SetControlAbsolutePos("", "contextHUD" .. deviceId, data.contextHUD[deviceId].pos)
	end

	if math.abs(cursorPos.x - data.contextHUD[deviceId].pos.x) < 100 and math.abs(cursorPos.y - data.contextHUD[deviceId].pos.y - 30) < 20
	then
		if not data.contextHUD[deviceId].canclick
		then
			data.contextHUD[deviceId].canclick = true
			if LocalClientIndex == Loc
			then
				SetSpriteState("contextHUD" .. deviceId, "contextHUD" .. deviceId .. "button", "Rollover")
			end
		end
	elseif data.contextHUD[deviceId].canclick
	then
		data.contextHUD[deviceId].canclick = false
		if LocalClientIndex == Loc
		then
			SetSpriteState("contextHUD" .. deviceId, "contextHUD" .. deviceId .. "button", "Normal")
		end
	end
end
--[[ FCKNG 7 years 07.08.2024
function OnWeaponFired(teamId, saveName, weaponId, projectileNodeId, projectileNodeIdFrom)
	if dlc2Var_Active 
	then
		if saveName == "boba"
		then
			--local P = GetWeaponHardpointPosition(weaponId)
			table.insert(LM.ProjTab, {saveName = "henkal", teamId = teamId, --[HardPos = P, Pos = P] Pos = Vec3(0,0,0), nodeId = projectileNodeId})
		elseif saveName == "chaos_source" then ScheduleCall(0.01, DestroyDeviceById, weaponId)
		end
	end
end

function OnProjectileDestroyed(nodeId, teamId, saveName, structureIdHit, destroyType)
	if dlc2Var_Active 
	then
		for k, v in pairs(LM.ProjTab) do
			if nodeId == v.nodeId
			then
				-- щит = DESTROYTYPE_UNKNOWN ??? пАчему, что еще туда входит ???
				if destroyType == DESTROYTYPE_HITSTRUCTURE or destroyType == DESTROYTYPE_HITDEVICE or destroyType == DESTROYTYPE_UNKNOWN
				then
					EnableWeapon("chaos_source", true, teamId)
					local chaosId = dlc2_CreateFloatingDevice(teamId, "chaos_source", v.Pos, 0.0)
					ScheduleCall(0.1, FireWeapon, chaosId, v.Pos-Vec3(0,100,0), 0.0, FIREFLAG_NORMAL)
					EnableWeapon("chaos_source", false, teamId)
				end
				table.remove(LM.ProjTab, k)
			end
		end
	end
end

function OnLinkHit(nodeIdA, nodeIdB, objectId, objectTeamId, objectSaveName, damage, pos, reflectedByEnemy)
	if dlc2Var_Active 
	then
		for k, v in pairs(LM.ProjTab) do
			if objectId == v.nodeId
			then
				v.Pos = pos
			end
		end
	end
end

function OnDeviceHit(teamId, deviceId, saveName, newHealth, projectileNodeId, projectileTeamId, pos, reflectedByEnemy)
	if dlc2Var_Active 
	then
		for k, v in pairs(LM.ProjTab) do
			if projectileNodeId == v.nodeId
			then
				v.Pos = pos
			end
		end
	end
]]
