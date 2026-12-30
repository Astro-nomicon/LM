dofile("scripts/interpolate.lua")

FireEnd = 29.5
--5cos(x)/x^2
AngleTable =
{
	{ 0,		0	},
	{ 0.596,	-224 },
	{ 0.921,	-161 },
	{ 1.558,	-187 },
	{ 1.874,	-175 },
	{ 2.190,	-183 },
	{ 2.505,	-177 },
	{ 2.821,	-182 },
	{ 3,		-180 },
	{ 28,		-180 },
	{ FireEnd,	0  },
}
Angle = 0

function Update(delta)
	if FireTimer then
		FireTimer = FireTimer + delta
		
		Angle = InterpolateTable(AngleTable, FireTimer, 2)
		SetNodeAngle("Head2", Angle)

		if FireTimer > FireEnd then
			FireTimer = nil
			SetNodeAngle("Head2", 0)
		end
	end
end

function OnWeaponFired()
	FireTimer = 0
end
