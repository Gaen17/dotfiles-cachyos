local mainMod = "SUPER"
local launchPrefix = "uwsm app -- " -- Si no usas UWSM, déjalo como ""

--------------------------------------------------------------------------------
---- 🐚 SISTEMA Y SHELL
--------------------------------------------------------------------------------

-- 1. Sistema y shell
hl.bind("SUPER + SUPER_L",                            hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"), { release = true, non_consuming = true, description = "Abrir launcher" })
hl.bind("CONTROL + ALT + Delete",                       hl.dsp.exec_cmd("noctalia msg panel-toggle session"), { description = "Menú de sesión" })
hl.bind(mainMod .. " + N",                              hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"), { description = "Centro de control" })
hl.bind("CONTROL + ALT + C",                            hl.dsp.exec_cmd("noctalia msg notification-clear-active"), { description = "Limpiar avisos" })
hl.bind(mainMod .. " + Tab",                            hl.dsp.exec_cmd("noctalia msg window-switcher hold"), { description = "Cambiar de ventana" })
hl.bind(mainMod .. " + F1",                             hl.dsp.exec_cmd("noctalia msg panel-toggle kenn/keybind-cheatsheet:cheatsheet"), { description = "Ver atajos" })
hl.bind(mainMod .. " + L",                              hl.dsp.exec_cmd("noctalia msg session lock"), { description = "Bloquear pantalla" })
hl.bind("CONTROL + " .. mainMod .. " + SHIFT + R",      hl.dsp.exec_cmd("noctalia msg config-reload"), { release = true, description = "Recargar Noctalia" })
hl.bind(mainMod .. " + ALT + W",                        hl.dsp.exec_cmd("noctalia msg desktop-widgets-toggle"), { description = "Alternar widgets" })

hl.bind(mainMod .. " + A",                              hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"), { description = "Selector de fondos" })
hl.bind(mainMod .. " + Z",                              hl.dsp.exec_cmd("noctalia msg settings-toggle"), { description = "Ajustes de Noctalia" })

--------------------------------------------------------------------------------
---- 🪟 GESTIÓN DE VENTANAS
--------------------------------------------------------------------------------

-- 2. Foco y movimiento
-- Foco
hl.bind(mainMod .. " + Left",                           hl.dsp.focus({ direction = "left" }), { description = "Foco a la izquierda" })
hl.bind(mainMod .. " + Right",                          hl.dsp.focus({ direction = "right" }), { description = "Foco a la derecha" })
hl.bind(mainMod .. " + Up",                             hl.dsp.focus({ direction = "up" }), { description = "Foco arriba" })
hl.bind(mainMod .. " + Down",                           hl.dsp.focus({ direction = "down" }), { description = "Foco abajo" })

-- Mover Ventanas
hl.bind(mainMod .. " + SHIFT + Left",                   hl.dsp.window.move({ direction = "l" }), { description = "Mover a la izquierda" })
hl.bind(mainMod .. " + SHIFT + Right",                  hl.dsp.window.move({ direction = "r" }), { description = "Mover a la derecha" })
hl.bind(mainMod .. " + SHIFT + Up",                     hl.dsp.window.move({ direction = "u" }), { description = "Mover arriba" })
hl.bind(mainMod .. " + SHIFT + Down",                   hl.dsp.window.move({ direction = "d" }), { description = "Mover abajo" })

-- 3. Tamaño y modo de ventana
-- Redimensionar
hl.bind(mainMod .. " + minus",                          hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { description = "Ancho -30 px" })
hl.bind(mainMod .. " + equal",                          hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { description = "Ancho +30 px" })
hl.bind(mainMod .. " + SHIFT + minus",                  hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { description = "Alto -30 px" })
hl.bind(mainMod .. " + SHIFT + equal",                  hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { description = "Alto +30 px" })
hl.bind(mainMod .. " + ALT + Left",                     hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { description = "Ancho -20 px" })
hl.bind(mainMod .. " + ALT + Right",                    hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { description = "Ancho +20 px" })
hl.bind(mainMod .. " + ALT + Up",                       hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { description = "Alto -20 px" })
hl.bind(mainMod .. " + ALT + Down",                     hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { description = "Alto +20 px" })

-- Posición y Modos
hl.bind("CONTROL + " .. mainMod .. " + backslash",      hl.dsp.window.center(), { description = "Centrar ventana" })
hl.bind(mainMod .. " + ALT + backslash",                function() hl.dispatch(hl.dsp.window.float({ action = "toggle" })); hl.dispatch(hl.dsp.window.pin({ action = "toggle" })) end, { description = "Flotante fija" })
hl.bind(mainMod .. " + P",                              hl.dsp.window.pin({ action = "toggle" }), { description = "Fijar ventana" })
hl.bind(mainMod .. " + F",                              hl.dsp.window.fullscreen(), { description = "Pantalla completa" })
hl.bind(mainMod .. " + D",                              hl.dsp.window.fullscreen({ mode = 1 }), { description = "Maximizar" })
hl.bind(mainMod .. " + ALT + Space",                    hl.dsp.window.float({ action = "toggle" }), { description = "Alternar flotante" })
hl.bind(mainMod .. " + Q",                              hl.dsp.window.close(), { description = "Cerrar ventana" })

-- Mover & Redimensionar con Mouse
hl.bind(mainMod .. " + mouse:272",                      hl.dsp.window.drag(), { description = "Mover con el mouse" })
hl.bind(mainMod .. " + mouse:273",                      hl.dsp.window.resize(), { description = "Tamaño con el mouse" })

--------------------------------------------------------------------------------
---- 🗺️ WORKSPACES (ÁREAS DE TRABAJO)
--------------------------------------------------------------------------------

-- 4. Workspaces
-- Cambiar de Workspace (1-9 y 0)
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i,                      hl.dsp.focus({ workspace = i }), { description = "Ir al workspace " .. i })
end
hl.bind(mainMod .. " + 0",                              hl.dsp.focus({ workspace = 10 }), { description = "Ir al workspace 10" })
for i = 1, 9 do
    hl.bind("CONTROL + " .. mainMod .. " + " .. i,      hl.dsp.focus({ workspace = i * 10 }), { description = "Ir a la decena " .. i })
end
for i = 1, 9 do
    hl.bind(mainMod .. " + ALT + " .. i,                hl.dsp.window.move({ workspace = i }), { description = "Enviar a workspace " .. i })
end
hl.bind(mainMod .. " + ALT + 0",                        hl.dsp.window.move({ workspace = 10 }), { description = "Enviar a workspace 10" })
for i = 1, 9 do
    hl.bind("CONTROL + " .. mainMod .. " + ALT + " .. i,hl.dsp.window.move({ workspace = i * 10 }), { description = "Enviar a decena " .. i })
end

-- Navegación Relativa
hl.bind(mainMod .. " + mouse_down",                     hl.dsp.focus({ workspace = "r+1" }), { description = "Siguiente (rueda)" }) -- includes empty workspaces
hl.bind(mainMod .. " + mouse_up",                       hl.dsp.focus({ workspace = "r-1" }), { description = "Anterior (rueda)" })
hl.bind("CONTROL + " .. mainMod .. " + Right",          hl.dsp.focus({ workspace = "m+1" }), { description = "Siguiente (monitor)" })
hl.bind("CONTROL + " .. mainMod .. " + Left",           hl.dsp.focus({ workspace = "m-1" }), { description = "Anterior (monitor)" })
hl.bind(mainMod .. " + Next",                           hl.dsp.focus({ workspace = "m+1" }), { description = "Siguiente (monitor)" })
hl.bind(mainMod .. " + Prior",                          hl.dsp.focus({ workspace = "m-1" }), { description = "Anterior (monitor)" })
hl.bind("CONTROL + " .. mainMod .. " + mouse_down",     hl.dsp.focus({ workspace = "+10" }), { description = "Avanzar 10 (rueda)" })
hl.bind("CONTROL + " .. mainMod .. " + mouse_up",       hl.dsp.focus({ workspace = "-10" }), { description = "Atrás 10 (rueda)" })

-- Mover Ventana a Workspaces
hl.bind(mainMod .. " + ALT + Next",                     hl.dsp.window.move({ workspace = "e+1" }), { description = "Al siguiente ocupado" })
hl.bind(mainMod .. " + ALT + Prior",                    hl.dsp.window.move({ workspace = "e-1" }), { description = "Al anterior ocupado" })
hl.bind("CONTROL + " .. mainMod .. " + SHIFT + Right",  hl.dsp.window.move({ workspace = "m+1" }), { description = "Mover al siguiente" })
hl.bind("CONTROL + " .. mainMod .. " + SHIFT + Left",   hl.dsp.window.move({ workspace = "m-1" }), { description = "Mover al anterior" })

-- Escritorio (tipo Win+D): workspace vacio; repetir para volver
local beforeDesktop
hl.bind(mainMod .. " + H", function()
    local current = hl.get_active_workspace()
    if current and current.name == "desktop" then
        hl.dispatch(hl.dsp.focus({ workspace = beforeDesktop or "previous" }))
    else
        beforeDesktop = current and current.addressable_name
        hl.dispatch(hl.dsp.focus({ workspace = "name:desktop" }))
    end
end, { description = "Mostrar u ocultar escritorio" })

-- Workspace Especial (Scratchpad)
hl.bind(mainMod .. " + S",                              hl.dsp.workspace.toggle_special(), { description = "Mostrar scratchpad" })
hl.bind("CONTROL + " .. mainMod .. " + SHIFT + Up",     hl.dsp.window.move({ workspace = "special" }), { description = "Enviar al scratchpad" })
hl.bind("CONTROL + " .. mainMod .. " + SHIFT + Down",   hl.dsp.window.move({ workspace = "e+0" }), { description = "Sacar del scratchpad" })
hl.bind(mainMod .. " + ALT + S",                        hl.dsp.window.move({ workspace = "special" }), { description = "Enviar al scratchpad" })
-- Minimize like Windows: hides the focused window; on a minimized window (shown with Super+S) it brings it back
local function toggleMinimize()
    local win = hl.get_active_window()
    if not win then return end
    if win.workspace and win.workspace.special then
        local ws = hl.get_active_workspace()
        hl.dispatch(hl.dsp.window.move({ workspace = ws and ws.addressable_name or "e+0" }))
        if hl.get_active_special_workspace() then hl.dispatch(hl.dsp.workspace.toggle_special()) end
    else
        hl.dispatch(hl.dsp.window.move({ workspace = "special", follow = false }))
    end
end
hl.bind(mainMod .. " + X", toggleMinimize, { description = "Minimizar o restaurar ventana" })

--------------------------------------------------------------------------------
---- 👥 GRUPOS DE VENTANAS
--------------------------------------------------------------------------------

-- 5. Grupos de ventanas
hl.bind("ALT + Tab",                                    hl.dsp.window.cycle_next(), { description = "Ciclar ventanas" })
hl.bind("SHIFT + ALT + Tab",                            hl.dsp.group.prev(), { description = "Pestaña anterior" })
hl.bind("CONTROL + ALT + Tab",                          hl.dsp.group.next(), { description = "Pestaña siguiente" })
hl.bind("CONTROL + SHIFT + ALT + Tab",                  hl.dsp.group.prev(), { description = "Pestaña anterior" })
hl.bind(mainMod .. " + comma",                          hl.dsp.group.toggle(), { description = "Crear o quitar grupo" })
hl.bind(mainMod .. " + U",                              hl.dsp.window.move({ out_of_group = true }), { description = "Sacar del grupo" })
hl.bind(mainMod .. " + SHIFT + comma",                  hl.dsp.group.lock(), { description = "Bloquear grupo" })

--------------------------------------------------------------------------------
---- 🚀 APLICACIONES
--------------------------------------------------------------------------------

-- 6. Aplicaciones
hl.bind(mainMod .. " + Return",                         hl.dsp.exec_cmd(launchPrefix .. TERMINAL), { description = "Terminal" })
hl.bind(mainMod .. " + W",                              hl.dsp.exec_cmd(launchPrefix .. BROWSER), { description = "Navegador" })
hl.bind("CONTROL + ALT + D",                            hl.dsp.exec_cmd(launchPrefix .. "vesktop"), { description = "Vesktop" })
hl.bind(mainMod .. " + E",                              hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER), { description = "Archivos" })
hl.bind("CONTROL + ALT + V",                            hl.dsp.exec_cmd("pavucontrol"), { description = "Control de volumen" })
hl.bind(mainMod .. " + M",                              hl.dsp.exec_cmd("noctalia msg panel-toggle control-center media"), { description = "Controles multimedia" })

--------------------------------------------------------------------------------
---- 🛠️ UTILIDADES Y HARDWARE
--------------------------------------------------------------------------------

-- 7. Capturas y grabación
-- Capturas y Grabación
hl.bind("Print",                                        hl.dsp.exec_cmd("noctalia msg screenshot-annotate"), { description = "Captura anotada" })
hl.bind(mainMod .. " + SHIFT + S",                      hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"), { description = "Captura de región" })
hl.bind(mainMod .. " + SHIFT + W",                      hl.dsp.exec_cmd("hyprshot -m window --clipboard-only"), { description = "Captura de ventana" })
hl.bind(mainMod .. " + Print",                          hl.dsp.exec_cmd("hyprshot -m output"), { description = "Captura de pantalla" })
hl.bind(mainMod .. " + SHIFT + R",                      hl.dsp.exec_cmd("noctalia msg plugin noctalia/screen_recorder:service all toggle"), { description = "Grabar / detener grabación" })
hl.bind(mainMod .. " + SHIFT + ALT + S",                hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"), { description = "Captura completa" })
hl.bind(mainMod .. " + SHIFT + X",                      hl.dsp.exec_cmd("hyprpicker -a -n"), { description = "Selector de color" })

-- 8. Audio, brillo y energía
-- Brillo y Controles de Audio
hl.bind("XF86MonBrightnessUp",                          hl.dsp.exec_cmd("brightnessctl set +5%"), { locked = true, repeating = true, description = "Subir brillo" })
hl.bind("XF86MonBrightnessDown",                        hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true, description = "Bajar brillo" })
hl.bind("CONTROL + " .. mainMod .. " + Space",          hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Reproducir o pausar" })
hl.bind("XF86AudioPlay",                                hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Reproducir o pausar" })
hl.bind("CONTROL + " .. mainMod .. " + equal",          hl.dsp.exec_cmd("playerctl next"),       { locked = true, description = "Pista siguiente" })
hl.bind("XF86AudioNext",                                hl.dsp.exec_cmd("playerctl next"),       { locked = true, description = "Pista siguiente" })
hl.bind("CONTROL + " .. mainMod .. " + minus",          hl.dsp.exec_cmd("playerctl previous"),   { locked = true, description = "Pista anterior" })
hl.bind("XF86AudioPrev",                                hl.dsp.exec_cmd("playerctl previous"),   { locked = true, description = "Pista anterior" })
hl.bind("XF86AudioStop",                                hl.dsp.exec_cmd("playerctl stop"),       { locked = true, description = "Detener" })
hl.bind("XF86AudioMicMute",                             hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, description = "Silenciar micrófono" })
hl.bind("XF86AudioMute",                                hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),   { locked = true, description = "Silenciar audio" })
hl.bind(mainMod .. " + SHIFT + M",                      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),   { locked = true, description = "Silenciar audio" })
hl.bind("XF86AudioRaiseVolume",                         hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true, description = "Subir volumen" })
hl.bind("XF86AudioLowerVolume",                         hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),       { locked = true, repeating = true, description = "Bajar volumen" })
hl.bind(mainMod .. " + SHIFT + L",                      hl.dsp.exec_cmd("systemctl suspend"), { description = "Suspender" })

-- 9. Portapapeles y emojis
-- Portapapeles y Emojis
hl.bind(mainMod .. " + V",                              hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"), { description = "Portapapeles" })
hl.bind(mainMod .. " + period",                         hl.dsp.exec_cmd("noctalia msg panel-toggle launcher /emo"), { description = "Emojis" })
