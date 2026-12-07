--!nonstrict
-- Stand Up - session service. Owns the timer so bar rebuilds (any config or theme change) don't reset it.
-- Cycle: sitting (countdown) -> alert (waits for "I stood up") -> walking (countdown) -> sitting.
-- Publishes "status" for the widget and listens to "command" (widget clicks) and IPC.

local RENOTIFY_SECONDS = 5 * 60 -- repeat the alert while it is ignored

local phase = "sitting" -- sitting | alert | walking | paused
local deadline = 0 -- os.time() at which the current phase ends
local pausedFrom = "sitting"
local pausedLeft = 0
local nextNotify = 0
local walksToday = 0
local today = os.date("%Y-%m-%d")
local sitMinutes = 0 -- value the running countdown was started with

local function minutesSetting(key, fallback)
    local value = tonumber(noctalia.getConfig(key))
    return if value and value > 0 then value else fallback
end

local function publish()
    noctalia.state.set("status", {
        phase = phase,
        deadline = deadline,
        pausedLeft = pausedLeft,
        walksToday = walksToday,
    })
end

local function startSitting()
    phase = "sitting"
    sitMinutes = minutesSetting("sit_minutes", 40)
    deadline = os.time() + sitMinutes * 60
end

local function startWalking()
    phase = "walking"
    deadline = os.time() + minutesSetting("walk_minutes", 5) * 60
    walksToday += 1
end

local function notifyAlert()
    noctalia.notify(noctalia.tr("notify.alert-title"), noctalia.tr("notify.alert-body"), {
        actions = { { id = "stood-up", label = noctalia.tr("notify.action-stood-up") } },
        onAction = "onAlertAction",
    })
    nextNotify = os.time() + RENOTIFY_SECONDS
end

local function standUp()
    if phase == "sitting" or phase == "alert" then
        startWalking()
    end
end

local function togglePause()
    if phase == "paused" then
        phase = pausedFrom
        deadline = os.time() + pausedLeft
    else
        pausedFrom = if phase == "walking" then "walking" else "sitting"
        pausedLeft = math.max(0, deadline - os.time())
        phase = "paused"
    end
end

local function handle(action)
    if action == "stood-up" then
        standUp()
    elseif action == "pause" then
        togglePause()
    elseif action == "click" then
        if phase == "paused" then togglePause() else standUp() end
    end
    publish()
end

function update()
    local now = os.time()
    local date = os.date("%Y-%m-%d")
    if date ~= today then
        today = date
        walksToday = 0
        publish()
    end

    if phase == "sitting" and now >= deadline then
        phase = "alert"
        notifyAlert()
        publish()
    elseif phase == "alert" and now >= nextNotify then
        notifyAlert()
    elseif phase == "walking" and now >= deadline then
        noctalia.notify(noctalia.tr("notify.done-title"), noctalia.tr("notify.done-body"))
        startSitting()
        publish()
    end
end

function onAlertAction(actionId)
    if actionId == "stood-up" then
        handle("stood-up")
    end
end

-- Keybinds: noctalia msg plugin gaen17/stand-up:service all <stood-up|pause>
function onIpc(event)
    handle(event)
end

-- New minutes apply right away to a running sitting countdown; any other config change keeps it.
function onConfigChanged()
    if phase == "sitting" and minutesSetting("sit_minutes", 40) ~= sitMinutes then
        startSitting()
        publish()
    end
end

noctalia.state.watch("command", function(cmd)
    if type(cmd) == "table" and type(cmd.action) == "string" then
        handle(cmd.action)
    end
end)

noctalia.setUpdateInterval(1000)
startSitting()
publish()
