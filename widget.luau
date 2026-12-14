local day_color = noctalia.getConfig("day_color")

function update()
	desktopWidget.setWantsSecondTicks(true) -- tick update() on second boundaries
	desktopWidget.render(ui.column({ gap = 10, align = "center" }, {
		ui.label({ text = os.date("%H:%M:%S"), fontSize = 32, fontWeight = "bold", color = day_color }),
		ui.row({ gap = 8 }, {
			ui.button({ text = "Ping", variant = "primary", onClick = "ping" }),
		}),
	}))
end

function ping()
	noctalia.notify("Desktop widget", "button clicked")
end
