dofile("scripts/interpolate.lua")
Loop = 2
AngleTable =
{
	{ 0,	0 },
	{ 0.66,	120 },
	{ 1.33,	240 },
	{ Loop, 360},
}
Angle = 0
Timer = 0
function Update(delta)
	if Timer then 
		Timer = Timer + delta
		if Timer >= Loop then
			Timer = 0
			SetNodeAngle("LightBulb", 0)
			SetNodeAngle("Lever", 0)
		end
		Angle = InterpolateTable(AngleTable, Timer, 2)
		if Angle <= 120 
		then
			SetNodeAngle("LightBulb", 0)
		elseif Angle > 240 then
			SetNodeAngle("LightBulb", 120)
		else
			SetNodeAngle("LightBulb", 60)
		end
		SetNodeAngle("Lever", Angle)
	end
end
