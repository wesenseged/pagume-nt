-- SPDX-FileCopyrightText: 2026 Abenezer Wesenseged <wseged@proton.me>
-- SPDX-License-Identifier: GPL-3.0-or-later

local M = {}

local JD_EPOCH_OFFSET_AMETE_MIHRET = 1724220
local JD_OFFSET = 1

function M.gregToJDN(year, month, day)
	local a = math.floor((14 - month) / 12)
	local y = year + 4800 - a
	local m = month + 12 * a - 3

	return (
		day
		+ math.floor((153 * m + 2) / 5)
		+ 365 * y
		+ math.floor(y / 4)
		- math.floor(y / 100)
		+ math.floor(y / 400)
		- 32045
	)
end

function M.jdnToGreg(jdn)
	local a = jdn + 32044
	local b = math.floor((4 * a + 3) / 146097)
	local c = a - math.floor((146097 * b) / 4)
	local d = math.floor((4 * c + 3) / 1461)
	local e = c - math.floor((1461 * d) / 4)
	local m = math.floor((5 * e + 2) / 153)
	local day = e - math.floor((153 * m + 2) / 5) + 1
	local month = m + 3 - 12 * math.floor(m / 10)
	local year = b * 100 + d - 4800 + math.floor(m / 10)
	return { year = year, month = month, day = day }
end

function M.ethToJDN(year, month, day)
	local leapDays = math.floor((year - 1) / 4)
	local daysInYear = 30 * (month - 1) + (day - 1)

	return JD_EPOCH_OFFSET_AMETE_MIHRET + 365 * (year - 1) + leapDays + daysInYear
end

function M.isEthiopianLeapYear(year)
	return (year + 1) % 4 == 0
end

function M.isGregorianLeapYear(year)
	return (year % 4 == 0 and year % 100 ~= 0) or (year % 400 == 0)
end

function M.jdnToEth(jdn)
	local r = jdn - JD_EPOCH_OFFSET_AMETE_MIHRET
	local year = math.floor((r + 366) / 365.25)

	local newYearJDN = M.ethToJDN(year, 1, 1)
	local daysPassed = jdn - newYearJDN

	if daysPassed < 0 then
		year -= 1
		daysPassed = jdn - M.ethToJDN(year, 1, 1)
	end

	local leap = M.isEthiopianLeapYear(year)
	local maxDays = if leap then 366 else 365
	if daysPassed >= maxDays then
		year += 1
		daysPassed = jdn - M.ethToJDN(year, 1, 1)
	end

	local month, day
	if daysPassed < 30 * 12 then
		month = math.floor(daysPassed / 30) + 1
		day = (daysPassed % 30) + 1
	else
		month = 13
		day = daysPassed - 30 * 12 + 1
		local maxPagumeDays = if leap then 6 else 5
		if day > maxPagumeDays then
			day = maxPagumeDays
		end
	end

	return { year = year, month = month, day = day }
end

function M.toGregorian(ethYear, ethMonth, ethDay)
	local jdnEth = M.ethToJDN(ethYear, ethMonth, ethDay)
	local jdnGreg = jdnEth + JD_OFFSET
	return M.jdnToGreg(jdnGreg)
end

function M.toEthiopian(gregYear, gregMonth, gregDay)
	local jdnGreg = M.gregToJDN(gregYear, gregMonth, gregDay)
	local jdnEth = jdnGreg - JD_OFFSET
	return M.jdnToEth(jdnEth)
end

-- function M.firstWeekdayOfMonth(ethYear, ethMonth)
--     local gDate = M.toGregorian(ethYear, ethMonth, 1)
--     local d = get(gDate.year, gDate.month - 1, gDate.day)
--     return (d.getDay() + 6) % 7
--   end

return M
