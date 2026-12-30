dofile("scripts/interpolate.lua")

FireEnd = 180
AngleTable =
{
	{ 0,            15	},
    { 2,	        15 },
    { 5,	        -5 },
	{ FireEnd - 1,	-5 },
    { FireEnd,	    15 },
}
Angle = 15

function Update(delta)
	if FireTimer then
		FireTimer = FireTimer + delta
		
		Angle = InterpolateTable(AngleTable, FireTimer, 2)
		SetNodeAngle("Stick", Angle)
        SetNodeAngle("Empty", -Angle*2)

		if FireTimer > FireEnd then
			FireTimer = nil
            SetNodeAngle("Stick", 15)
			SetNodeAngle("Empty", -15)
		end
	end
end

function OnWeaponFired()
	FireTimer = 0
end
