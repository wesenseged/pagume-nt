-- SPDX-FileCopyrightText: 2026 Abenezer Wesenseged <wseged@proton.me>
-- SPDX-License-Identifier: GPL-3.0-or-later

local calendar = require("./libs/calendar.luau")

local dir = noctalia.pluginDir() or "."

local font = noctalia.getConfig("font_family")
local font_balderasu = noctalia.loadFont(font)
	or (noctalia.pluginDir() and noctalia.loadFont(noctalia.pluginDir() .. font))

local months = {
	[1] = "መስከረም",
	[2] = "ጥቅምት",
	[3] = "ኅዳር",
	[4] = "ታኅሣሥ",
	[5] = "ጥር",
	[6] = "የካቲት",
	[7] = "መጋቢት",
	[8] = "ሚያዝያ",
	[9] = "ግንቦት",
	[10] = "ሰኔ",
	[11] = "ሐምሌ",
	[12] = "ነሐሴ",
	[13] = "ጳጕሜን",
}

local days = {
	[0] = "እሁድ",
	[1] = "ሰኞ",
	[2] = "ማክሰኞ",
	[3] = "ረቡዕ",
	[4] = "ሐሙስ",
	[5] = "ዓርብ",
	[6] = "ቅዳሜ",
}

local greg_to_jdn = calendar.gregToJDN(2026, 12, 17)
local greg = calendar.jdnToGreg(greg_to_jdn)
local greg_to_eth = calendar.toEthiopian(greg.year, greg.month, greg.day)

function update()
	local day_color = noctalia.getConfig("day_color")
	local date_color = noctalia.getConfig("date_color")
	desktopWidget.setWantsSecondTicks(false)
	desktopWidget.render(ui.column({ gap = 6, align = "center" }, {
		ui.label({
			text = days[tonumber(os.date("%w"))],
			fontSize = 96,
			fontWeight = "bold",
			fontFamily = font_balderasu,
			color = day_color,
		}),
		ui.label({
			text = months[greg_to_eth.month] .. "  " .. greg_to_eth.day .. "  " .. greg_to_eth.year,
			fontSize = 32,
			fontWeight = "thin",
			color = date_color,
		}),
	}))
end
