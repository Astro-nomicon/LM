function startcloud(lang,x,y,typ)
	data.MainStrings =
	{
		["English"] =
		{
			"Have time to buy the first beer for the game on the promotion!!!",
			"It immediately returns 100% of its value.",
			"You can find it in the devices tab.",
			"Attention beer is limited, no more than 5 pieces in any variations (improvements).",
			"Click here to close ... of course, if you can use letters.",
		},
		["Russian"] = 
		{
			"Успейте приобрести первое пиво за катку по акции!!!",
			"Оно сразу же возвращает 100% своей стоймости.",
			"Найти его можно во вкладке устройств.",
			"Внимание пиво лимитированно, не более 5 штук в любых вариациях (улучшениях).",
			"Тыкайте сюды, чтобы закрыть ... если конечно вы в буквы умеете.",
		},
	}	
	AddButtonControl("HUD", "cloud", path.."/ui/textures/cloud.png", ANCHOR_CENTER_CENTER, Vec3(560, 150), Vec3(x, y), "Normal")
	for k,v in pairs(data.MainStrings[lang]) do
		AddTextControl("cloud", "start"..tostring(k), v, ANCHOR_CENTER_CENTER, Vec3(0, (k-3)*12), false, typ)
	end
end