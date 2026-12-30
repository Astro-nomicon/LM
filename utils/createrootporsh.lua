function createrootporsh(num_, ang_, pivot_, spritepist_, scalepist_, spriteporsh_, scaleporsh_)
	local num = num_ or 0
	local ang = ang_ or 0
	local pivot = pivot_ or {0, 0}
	local spritepist = spritepist_ or nil
	local scalepist = scalepist_ or 1
	local spriteporsh = spriteporsh_ or nil
	local scaleporsh = scaleporsh_ or 1
	local porsh =
	{
		Name = "pist"..tostring(num).."0",
		Angle = -90-ang,
		Pivot = pivot,
		PivotOffset = {0.41304347826086957, 0.022727272727272728},
		Sprite = spritepist,
		Scale = scalepist,
			
		ChildrenBehind =
		{
			{
				Name = "pist"..tostring(num).."1",
				Angle = 180,
				Pivot = { 0.4, 0 },
				PivotOffset = {0.41304347826086957, 0.022727272727272728},
				Sprite = spritepist,
					
				ChildrenBehind =
				{
					{
						Name = "pistend"..tostring(num),
						Angle = 90,
						Pivot = { 0.4, 0 },
						PivotOffset = {-0.35051546391752575, 0},
						Sprite = spriteporsh,
						Scale = scaleporsh/scalepist,
					}
				}
			}
		}
	}
	return porsh
end