-- ALT statt SUPER: SUPER fängt der Rechner ab, von dem aus man per VNC zugreift
local mod = "ALT"

hl.bind(mod .. " + v", hl.dsp.exec_cmd("foot"))
hl.bind(mod .. " + Return", hl.dsp.exec_cmd("foot"))
hl.bind(mod .. " + e", hl.dsp.exec_cmd("nemo"))
hl.bind(mod .. " + q", hl.dsp.window.close())
hl.bind(mod .. " + t", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + f", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mod .. " + SHIFT + m", hl.dsp.exit())

for key, dir in pairs({ LEFT = "l", RIGHT = "r", UP = "u", DOWN = "d" }) do
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = dir }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.swap({ direction = dir }))
end

-- code:10 bis code:18 sind die Tasten 1 bis 9, unabhängig vom Layout
for i = 1, 9 do
    local key = "code:" .. (i + 9)
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = tostring(i) }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = tostring(i) }))
end
