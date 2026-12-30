--Vec3(1066.6600341797, 600)
Menu = {}
Menu.width = 200
Menu.height = 300
function CreateMenu(lang)
	MenuStrings =
	{
		["English"] =
		{
			Close = {"C","L","O","S","E"},
			Open = {"M","E","N","U"},
			MainMenu = {"Technologies","Economy","Weapons","Materials","Credits"},
			Back = "Back",
			TTMenu = 
			{
				TTB = {"Technology","tree"},
				Tip = {"An upgrade center is","not required to upgrade"," beer degenerator.","Beer degenerator of the","higher level also gives","access to lower levels."},
			},
		
			NCS = {"Not coming","soon.","Don't","stay","tuned for","updates"},
		},
		["Russian"] = 
		{
			Close = {"З","А","К","Р","Ы","Т","Ь"},
			Open = {"М","Е","Н","Ю"},
			MainMenu = {"Технологии","Экономика","Оружия","Материалы","Титры"},
			Back = "Назад",
			TTMenu = 
			{
				TTB = {"Дерево","технологий"},
				Tip = {"Для улучшения пивного","дегенератора центр","улучшений не требуется.","Пивн. деген. большего","уровня также дает","доступ к меньшим уровням."},
			},
			
			NCS = {"Не скоро","...","Не","следите","за","обнов-ми"},
		},
	}
	-- Main --
	AddSpriteControl("HUD", "Menu", path.."/ui/textures/Menu/Menu.png", ANCHOR_RIGHT_CENTER, Vec3(Menu.width, Menu.height), Vec3(1080, 300), false)
	AddSpriteControl("Menu", "MainMenu", path.."/effects/media/blank", ANCHOR_CENTER_CENTER, Vec3(0, 0), Vec3(-Menu.width/2+5, 0), false)
	for k,v in pairs(MenuStrings[lang].MainMenu) do
		AddSpriteControl("MainMenu", "MainMenuMenuB"..k, path.."/ui/textures/Menu/MenuB.png", ANCHOR_CENTER_CENTER, Vec3(Menu.width/1.2, Menu.height/6), Vec3(0, -Menu.height/3+(k-1)*35), false)
		AddTextButtonControl("MainMenuMenuB"..k, "Menu"..k, v, ANCHOR_CENTER_CENTER, Vec3(0, 0), false, "ListTitle")
	end
	AddButtonControl("Menu", "Menu-close", "Menu-switch", ANCHOR_CENTER_CENTER, Vec3(-Menu.width/5.5, Menu.height/2), Vec3(-Menu.width+Menu.width/14, 0), "Normal")
	style = "ListTitle"
	if lang == "Russian" then style = "Readout" end
	n = #MenuStrings[lang].Close
	for k,letter in ipairs(MenuStrings[lang].Close) do
		AddTextControl("Menu-close", "Menu-switch-"..letter, letter, ANCHOR_CENTER_CENTER, Vec3(-3, (-(n-1)/2+(k-1))*80/(n-1)), false, style)
	end
	AddSpriteControl("MainMenu", "WhereBeer", path.."/ui/textures/Menu/WhereBeer.png", ANCHOR_CENTER_CENTER, Vec3(Menu.width*0.83, Menu.width*0.3), Vec3(-3, 100), false)
	ShowControl("HUD", "Menu", false)
	-- Open --
	AddButtonControl("HUD", "Menu-open", "Menu-switch", ANCHOR_CENTER_CENTER, Vec3(Menu.width/5.5, Menu.height/2), Vec3(1050, 300), "Normal")
	for k,letter in ipairs(MenuStrings[lang].Open) do
		AddTextControl("Menu-open", "Menu-switch-"..letter, letter, ANCHOR_CENTER_CENTER, Vec3(3, -36+(k-1)*24), false, "ListTitle")
	end
	-- TT --
	AddSpriteControl("Menu", "TTMenu", path.."/effects/media/blank", ANCHOR_CENTER_CENTER, Vec3(0, 0), Vec3(-Menu.width/2+8, 0), false)
	AddSpriteControl("TTMenu", "TTBox", path.."/ui/textures/Menu/TTBox.png", ANCHOR_CENTER_CENTER, Vec3(Menu.width*0.75, Menu.width*0.75), Vec3(0, -55), false)
	AddButtonControl("TTBox", "TT-open", "TT-buttom", ANCHOR_CENTER_CENTER, Vec3(Menu.width*0.65, Menu.width*0.65), Vec3(0, -5), "Normal")
	for k,v in pairs(MenuStrings[lang].TTMenu.TTB) do
		AddTextControl("TTBox", "TTBoxText", v, ANCHOR_CENTER_CENTER, Vec3(0, 35+(k-1)*20), false, "ListTitle")
	end
	AddButtonControl("TTMenu", "TT", path.."/ui/textures/Menu/TechTree.png", ANCHOR_CENTER_CENTER, Vec3(800, 400), Vec3(-550, -50), "Normal")
	ShowControl("TTMenu", "TT", false)
	--local TTshow = false
	AddSpriteControl("TTMenu", "TTMenuBox", path.."/ui/textures/Menu/MenuBox.png", ANCHOR_CENTER_CENTER, Vec3(Menu.width*0.75, Menu.width*0.35), Vec3(0, 60), false)
	for k,v in pairs(MenuStrings[lang].TTMenu.Tip) do
		AddTextControl("TTMenuBox", "TTMenuBoxText", v, ANCHOR_CENTER_CENTER, Vec3(0, -25+(k-1)*10), false, "Tip")
	end
	AddSpriteControl("TTMenu", "TTMenuMenuB", path.."/ui/textures/Menu/MenuB.png", ANCHOR_CENTER_CENTER, Vec3(Menu.width/1.2, Menu.height/6), Vec3(0, 3.3*35), false)
	AddTextButtonControl("TTMenuMenuB", "TTMenu-back", MenuStrings[lang].Back, ANCHOR_CENTER_CENTER, Vec3(0, 0), false, "ListTitle")
	ShowControl("Menu", "TTMenu", false)
	
	
	-- Eco --
	CreateNCSpage("Eco")
	
	-- Weapons --
	CreateNCSpage("Weap")

	-- Materials --
	CreateNCSpage("Mat")

	-- Credits --
	CreateNCSpage("Cred")

	
	-- stylestext = {"Normal","Heading","Title","Result","Readout","Tip","Objective","Console","Fine","ListTitle"}
	-- for k,v in pairs(stylestext) do
	-- 	AddTextButtonControl("HUD", "styles="..v, "Нормал", ANCHOR_CENTER_CENTER, Vec3(567.5, 30+(k-1)*40), false, v)
	-- end
	-- stylesbuttom = {"Normal","Heading","Highlight","SelfHighlight","SliderBar"} --"Stop", "Go"
	-- for k,v in pairs(stylesbuttom) do
	-- 	AddButtonControl("HUD", "styles="..v, "adsb", ANCHOR_CENTER_CENTER, Vec3(50, 50), Vec3(467.5, 30+(k-1)*60), v)
	-- end
	
end

function CreateNCSpage(page)
	AddSpriteControl("Menu", page .. "Menu", path.."/effects/media/blank", ANCHOR_CENTER_CENTER, Vec3(0, 0), Vec3(-Menu.width/2+8, 0), false)
	for k,v in pairs(MenuStrings[lang].NCS) do
		AddTextControl(page .. "Menu", page .. "NCS", v, ANCHOR_CENTER_CENTER, Vec3(0, -90+(k-1)*30), false, "Heading")
	end
	AddSpriteControl(page .. "Menu", page .. "MenuMenuB", path.."/ui/textures/Menu/MenuB.png", ANCHOR_CENTER_CENTER, Vec3(Menu.width/1.2, Menu.height/6), Vec3(0, 3.3*35), false)
	AddTextButtonControl(page .. "MenuMenuB", page .. "Menu-back", MenuStrings[lang].Back, ANCHOR_CENTER_CENTER, Vec3(0, 0), false, "ListTitle")
	ShowControl("Menu", page .. "Menu", false)
end
