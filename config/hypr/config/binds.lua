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
hl.bind(mainMod .. " + minus",                          hl.dsp.exec_cmd("hyprctl dispatch resizeactive -30 0"), { description = "Ancho -30 px" })
hl.bind(mainMod .. " + equal",                          hl.dsp.exec_cmd("hyprctl dispatch resizeactive 30 0"), { description = "Ancho +30 px" })
hl.bind(mainMod .. " + SHIFT + minus",                  hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 -30"), { description = "Alto -30 px" })
hl.bind(mainMod .. " + SHIFT + equal",                  hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 30"), { description = "Alto +30 px" })
hl.bind(mainMod .. " + ALT + Left",                     hl.dsp.exec_cmd("hyprctl dispatch resizeactive -20 0"), { description = "Ancho -20 px" })
hl.bind(mainMod .. " + ALT + Right",                    hl.dsp.exec_cmd("hyprctl dispatch resizeactive 20 0"), { description = "Ancho +20 px" })
hl.bind(mainMod .. " + ALT + Up",                       hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 -20"), { description = "Alto -20 px" })
hl.bind(mainMod .. " + ALT + Down",                     hl.dsp.exec_cmd("hyprctl dispatch resizeactive 0 20"), { description = "Alto +20 px" })

-- Posición y Modos
hl.bind("CONTROL + " .. mainMod .. " + backslash",      hl.dsp.exec_cmd("hyprctl dispatch centerwindow"), { description = "Centrar ventana" })
hl.bind("CONTROL + " .. mainMod .. " + ALT + backslash",hl.dsp.exec_cmd("hyprctl dispatch resizeactive exact 55% 70% ; hyprctl dispatch centerwindow"), { description = "Centrar grande" })
hl.bind(mainMod .. " + ALT + backslash",                hl.dsp.exec_cmd("hyprctl dispatch setfloating ; hyprctl dispatch pin ; hyprctl dispatch resizeactive exact 30% 30%"), { description = "Flotante fija" })
hl.bind(mainMod .. " + P",                              hl.dsp.exec_cmd("hyprctl dispatch pin"), { description = "Fijar ventana" })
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
hl.bind(mainMod .. " + I",                              hl.dsp.window.move({ workspace = "special" }), { description = "Minimizar (Super+S para verla)" })

--------------------------------------------------------------------------------
---- 👥 GRUPOS DE VENTANAS
--------------------------------------------------------------------------------

-- 5. Grupos de ventanas
hl.bind("ALT + Tab",                                    hl.dsp.window.cycle_next(), { description = "Ciclar ventanas" })
hl.bind("SHIFT + ALT + Tab",                            hl.dsp.exec_cmd("hyprctl dispatch changegroupactive b"), { description = "Pestaña anterior" })
hl.bind("CONTROL + ALT + Tab",                          hl.dsp.exec_cmd("hyprctl dispatch changegroupactive f"), { description = "Pestaña siguiente" })
hl.bind("CONTROL + SHIFT + ALT + Tab",                  hl.dsp.exec_cmd("hyprctl dispatch changegroupactive b"), { description = "Pestaña anterior" })
hl.bind(mainMod .. " + comma",                          hl.dsp.exec_cmd("hyprctl dispatch togglegroup"), { description = "Crear o quitar grupo" })
hl.bind(mainMod .. " + U",                              hl.dsp.exec_cmd("hyprctl dispatch moveoutofgroup"), { description = "Sacar del grupo" })
hl.bind(mainMod .. " + SHIFT + comma",                  hl.dsp.exec_cmd("hyprctl dispatch lockactivegroup toggle"), { description = "Bloquear grupo" })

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
