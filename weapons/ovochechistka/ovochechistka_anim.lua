dofile("scripts/interpolate.lua")

FireEnd = 14.5
--5cos(x)/x^2
AngleTable =
{
	{ 0,		0	},
	{ 0.596,	75 },
	{ 0.921,	54 },
	{ 1.558,	62 },
	{ 1.874,	58 },
	{ 2.190,	61 },
	{ 2.505,	59 },
	{ 2.821,	61 },
	{ 3,		60 },
	{ 13,		60 },
	{ FireEnd,	0  },
}
Angle = 0

function Update(delta)
	if FireTimer then
		FireTimer = FireTimer + delta
		
		Angle = InterpolateTable(AngleTable, FireTimer, 2)
		SetNodeAngle("Head1", Angle)

		if FireTimer > FireEnd then
			FireTimer = nil
			SetNodeAngle("Head1", 0)
		end
	end
end

function OnWeaponFired()
	FireTimer = 0
end
