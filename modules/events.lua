hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    -- Nur lokal erreichbar, Zugriff über SSH-Tunnel
    hl.exec_cmd("wayvnc --keyboard=ch-de 127.0.0.1 5900")
end)
