dofile("scripts/interpolate.lua")

ReloadTime = 100
Per = ReloadTime/24/24
AngleTable = {}
for k = 1, 24, 1 do
	for i = 1, 24, 1 do
		table.insert(AngleTable, i, {Per*(i*k-1), 15*(i-1)})
	end
end
Angle = 0

function Update(delta)
	if FireTimer then
		FireTimer = FireTimer + delta
		
		Angle = InterpolateTable(AngleTable, FireTimer, 2)
		for i = 1, 24, 1 do
			SetNodeAngle("lampa"..tostring(i), Angle*i)
		end
		

		if FireTimer > ReloadTime then
			FireTimer = nil
			for i = 1, 24, 1 do
				SetNodeAngle("lampa"..tostring(i), 15*i)
			end
		end
	end
end

function OnWeaponFired()
	FireTimer = 0
end
