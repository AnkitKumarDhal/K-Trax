function display-60hz --description 'Set display to 60Hz'
    hyprctl eval 'hl.monitor({ output = "eDP-1", mode = "2880x1800@60.00Hz", position = "auto", scale = "1.6", bitdepth = 10, cm = "dcip3" })'
end
