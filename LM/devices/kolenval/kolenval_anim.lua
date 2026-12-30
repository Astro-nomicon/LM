dofile("scripts/interpolate.lua")

deltaangle = {155,135,45,25}
Loop = 1
Timer = {Loop/4,Loop/2,0,Loop/4*3}

Angle1 = -90
AngleTable1 =
{
	{ 0,	Angle1 },
	{ Loop/2,	Angle1+90 },
	{ Loop, Angle1+180 },
}
Angle2 = 180
AngleTable2 =
{
	{ 0,	Angle2 },
	{ Loop/3,	Angle2-120 },
	{ Loop/3*2,	Angle2-240 },
	{ Loop, Angle2-360},
}

function Update(delta)
	for i = 1, 4, 1 do
		Timer[i] = Timer[i] + delta
		if Timer[i] >= Loop then
			Timer[i] = 0
		end
		Angle1 = InterpolateTable(AngleTable1, Timer[i], 2)
		Angle2 = InterpolateTable(AngleTable2, Timer[i], 2)
		SetNodeAngle("pist"..tostring(i).."0", Angle1-deltaangle[i])
		SetNodeAngle("pist"..tostring(i).."1", Angle2)
		SetNodeAngle("pistend"..tostring(i), Angle1+180)
	end
end
