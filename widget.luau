local day_color = noctalia.getConfig("day_color")
local days = {
	[0] = "እሁድ",
	[1] = "ሰኞ",
	[2] = "ማክሰኞ",
	[3] = "ረቡዕ",
	[4] = "ሐሙስ",
	[5] = "ዓርብ",
	[6] = "ቅዳሜ",
}

function update()
	desktopWidget.setWantsSecondTicks(true) -- tick update() on second boundaries
	desktopWidget.render(ui.column({ gap = 6, align = "center" }, {
		ui.label({ text = days[tonumber(os.date("%w"))], fontSize = 96, fontWeight = "bold", color = day_color }),
		ui.label({ text = os.date("%H:%M:%S"), fontSize = 64, fontWeight = "bold", color = day_color }),
	}))
end
