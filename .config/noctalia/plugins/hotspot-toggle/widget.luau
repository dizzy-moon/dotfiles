--!nolint FunctionUnused

noctalia.setUpdateInterval(5000)

local label = noctalia.getConfig("label")
local glyph_on = noctalia.getConfig("glyph_on")
local glyph_off = noctalia.getConfig("glyph_off")
local glyph = glyph_off
local hotspot_toggle_function = noctalia.getConfig("hotspot_toggle_function")

barWidget.setTooltip(noctalia.tr("tooltip"))

function update()
	render()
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
