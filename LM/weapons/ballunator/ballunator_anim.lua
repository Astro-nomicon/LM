dofile("scripts/interpolate.lua")
Loop = 1
AngleTable =
{
	{ 0,	0 },
	{ 0.33,	120 },
	{ 0.66,	240 },
	{ Loop, 360},
}
Angle = 0
Timer = 0
function Update(delta)
	if Timer then 
		Timer = Timer + delta
		if Timer >= Loop then
			Timer = 0
			SetNodeAngle("vent", 0)
		end
		Angle = InterpolateTable(AngleTable, Timer, 2)
		SetNodeAngle("vent", Angle)
	end
end
