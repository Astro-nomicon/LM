dofile("scripts/interpolate.lua")

FireEnd = 2
AngleTable =
{
	{ 0,		-10,	},
	{ 0.1,		30, },
	{ 0.5,		30, },
	{ FireEnd,	-10,  },
}

Angle = -10

function Update(delta)
	if FireTimer then
		FireTimer = FireTimer + delta
		
		Angle = InterpolateTable(AngleTable, FireTimer, 2)
		SetNodeAngle("Stick", Angle)
		SetNodeAngle("kyk", Angle)
		
		if FireTimer > FireEnd then
			FireTimer = nil
			SetNodeAngle("Stick", -10)
			SetNodeAngle("kyk", -10)
		end
	end
end

function OnWeaponFired()
	FireTimer = 0
end
