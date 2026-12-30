dofile("scripts/interpolate.lua")
Loop = 2
Loop2 = 1.5
AngleTable =
{
	{ 0,	0 },
	{ 0.8,	-7 },
	{ 1.6,	7 },
	{ Loop, 0},
}
AngleTable2 =
{
	{ 0,	3 },
	{ 0.5,	-4 },
	{ 1,	10 },
	{ Loop2, 3},
}
Angle = 0
Angle2 = 3
Timer = 0
Timer2 = 0
function Update(delta)
	if Timer then 
		Timer = Timer + delta
		if Timer >= Loop then
			Timer = 0
		end
		Angle = InterpolateTable(AngleTable, Timer, 2)
		SetNodeAngle("Head2", Angle)
		
		Timer2 = Timer2 + delta
		if Timer2 >= Loop2 then
			Timer2 = 0
		end
		Angle2 = InterpolateTable(AngleTable2, Timer2, 2)
		SetNodeAngle("Head3", Angle2)
	end
end
