local yOffset = 544
local yFinal = 0
local str
Changes = {}

local easingFunction = EaseInOutCubic
local animationTimer = Timer.new()

local is_active = false
local is_app_updating = false

-- help mode: plain text popup, no update action, scrollable with the D-pad / stick
local is_help = false
local scroll = 0
local maxScroll = 0

function Changes.load(string)
	str = string .. "\n\n" .. Language[Settings.Language].MESSAGE.PRESS_TO_UPDATE
	is_active = true
	is_help = false
	scroll, maxScroll = 0, 0
	yFinal = (544 - (Font.getTextHeight(FONT20, str) + 20)) / 2
	Timer.reset(animationTimer)
end

---Opens a read-only text popup (no update). Long texts scroll with UP/DOWN; X or O closes it
function Changes.loadHelp(text)
	str = text
	is_active = true
	is_help = true
	scroll = 0
	local h = Font.getTextHeight(FONT20, str) + 20
	if h > 524 then
		yFinal = 10
		maxScroll = h - 524
	else
		yFinal = (544 - h) / 2
		maxScroll = 0
	end
	Timer.reset(animationTimer)
end

function Changes.close(pad)
	if is_help then
		if Controls.check(pad, SCE_CTRL_UP) or Controls.check(pad, SCE_CTRL_LEFT) then
			scroll = math.max(0, scroll - 12)
		elseif Controls.check(pad, SCE_CTRL_DOWN) or Controls.check(pad, SCE_CTRL_RIGHT) then
			scroll = math.min(maxScroll, scroll + 12)
		elseif Controls.check(pad, SCE_CTRL_REAL_CIRCLE) or Controls.check(pad, SCE_CTRL_REAL_CROSS) then
			if math.ceil(yOffset - yFinal) < 10 then
				is_active = false
				Timer.reset(animationTimer)
				return Controls.check(pad, SCE_CTRL_REAL_CIRCLE) and SCE_CTRL_REAL_CIRCLE or SCE_CTRL_REAL_CROSS
			end
		end
		return
	end
	if not is_app_updating then
		if Controls.check(pad, SCE_CTRL_REAL_CIRCLE) then
			if math.ceil(yOffset - yFinal) < 10 then
				is_active = false
				Timer.reset(animationTimer)
				return SCE_CTRL_REAL_CIRCLE
			end
		elseif Controls.check(pad, SCE_CTRL_REAL_CROSS) then
			Settings.updateApp()
			is_app_updating = true
		end
	end
end

function Changes.update()
	local time = Timer.getTime(animationTimer)
	if is_active then
		time = math.max(1 - time / 800, 0)
	else
		time = math.min(time / 800, 1)
	end
	yOffset = yFinal + 544 * easingFunction(time)
	if is_app_updating and not Settings.isAppUpdating() then
		is_app_updating = false
		is_active = false
	end
end

function Changes.draw()
	if str and yOffset < 544 then
		if is_help then
			local top = yOffset - scroll
			Graphics.fillRect(60, 900, math.max(0, top), math.min(544, top + Font.getTextHeight(FONT20, str) + 20), Color.new(0, 0, 0, 230))
			Font.print(FONT20, 80, top + 10, str, COLOR_WHITE)
			if maxScroll > 0 then
				local barH = 524 * 524 / (524 + maxScroll)
				Graphics.fillRect(894, 898, yOffset + (524 - barH) * scroll / maxScroll, yOffset + (524 - barH) * scroll / maxScroll + barH, COLOR_WHITE)
			end
			return
		end
		Graphics.fillRect(60, 900, yOffset, yOffset + Font.getTextHeight(FONT20, str) + 20, Color.new(0, 0, 0, 220))
		local s = str
		if is_app_updating then
			s = (str:match("(.+)\n(.-)\n(.-)$") .. "\n" .. "(" .. BytesToStr(Network.getDownloadedBytes()) .. "/" .. SettingsFunctions.GetLastVpkSize() .. ") " .. Language[Settings.Language].SETTINGS.PleaseWait)
		end
		Font.print(FONT20, 80, yOffset + 10, s, COLOR_WHITE)
	end
end

function Changes.isActive()
	return is_active
end
