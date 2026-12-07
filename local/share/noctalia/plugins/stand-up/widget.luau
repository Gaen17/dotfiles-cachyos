--!nonstrict
-- Stand Up - bar widget (thin client). The timer lives in service.luau; this only shows the
-- published "status" and forwards clicks through the "command" channel.

local status = { phase = "sitting", deadline = os.time(), pausedLeft = 0, walksToday = 0 }
local sent = 0

local function send(action)
    sent += 1 -- a changing field so repeated clicks still notify the watcher
    noctalia.state.set("command", { action = action, n = sent, at = os.clock() })
end

local function render()
    local phase = status.phase
    local left = math.max(0, (status.deadline or 0) - os.time())
    if phase == "sitting" then
        barWidget.setGlyph("armchair")
        barWidget.setGlyphColor("on_surface")
        barWidget.setColor("on_surface")
        barWidget.setText(`{math.ceil(left / 60)}m`)
    elseif phase == "alert" then
        barWidget.setGlyph("bell-ringing")
        barWidget.setGlyphColor("error")
        barWidget.setColor("error")
        barWidget.setText(noctalia.tr("bar.alert"))
    elseif phase == "walking" then
        barWidget.setGlyph("walk")
        barWidget.setGlyphColor("primary")
        barWidget.setColor("primary")
        barWidget.setText(string.format("%d:%02d", left // 60, left % 60))
    else
        barWidget.setGlyph("player-pause")
        barWidget.setGlyphColor("on_surface_variant")
        barWidget.setColor("on_surface_variant")
        barWidget.setText(noctalia.tr("bar.paused"))
    end
    barWidget.setTooltip(`{noctalia.tr("tooltip.walks-today")}: {status.walksToday or 0}\n{noctalia.tr("tooltip.help")}`)
end

local function applyStatus(value)
    if type(value) == "table" then
        status = value
    end
    render()
end

function update()
    render()
end

function onClick()
    send("click")
end

function onRightClick()
    send("pause")
end

-- Same path as a click, reachable from a keybind or a test: ...:widget all <click|pause>
function onIpc(event)
    send(event)
end

noctalia.setUpdateInterval(1000)
applyStatus(noctalia.state.get("status"))
noctalia.state.watch("status", applyStatus)
