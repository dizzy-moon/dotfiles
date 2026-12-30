--!nolint FunctionUnused

local label = noctalia.getConfig("label")
local tooltip = noctalia.tr("tooltip")
local glyph_on = noctalia.getConfig("glyph_on")
local glyph_off = noctalia.getConfig("glyph_off")
local hotspot_toggle_function = noctalia.getConfig("hotspot_toggle_function")
local hotspot_state_function = noctalia.getConfig("hotspot_state_function")
local glyph = "wifi-question"

barWidget.setTooltip(tooltip)

function update()
	if hotspot_state_function and hotspot_state_function ~= "" then
		noctalia.runAsync({ "zsh", "-ic", hotspot_state_function }, function(res)
			if res.timedOut then
				noctalia.notifyError("Timed out", noctalia.tr("messages.error.async_timeout"))
			end
			if res.exitCode == 0 then
				glyph = glyph_on
			else
				glyph = glyph_off
			end
		end, 1000)
	end
	render()
	noctalia.setUpdateInterval(5000)
end

function render()
	barWidget.setText(label)
	barWidget.setGlyph(glyph)
end

function onClick()
	if hotspot_toggle_function and hotspot_toggle_function ~= "" then
		local cmd = { "zsh", "-ic", hotspot_toggle_function }
		noctalia.runAsync(cmd, function(res)
			if res.timedOut then
				noctalia.notifyError("Timed out", noctalia.tr("messages.error.async_timeout"))
				return
			end
			if res.exitCode == 0 then
				noctalia.osd.show(glyph_on, noctalia.tr("messages.info.hotspot_up"), {})
				glyph = glyph_on
			else
				noctalia.osd.show(glyph_off, noctalia.tr("messages.info.hotspot_down"), {})
				glyph = glyph_off
			end
			render()
		end, 5000)
	else
		noctalia.notify(noctalia.tr("messages.error.missing_function"))
	end
end
