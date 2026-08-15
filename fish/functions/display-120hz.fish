function display-120hz --description 'Set display to 120Hz'
    hyprctl eval 'hl.monitor({ output = "eDP-1", mode = "2880x1800@120.00Hz", position = "auto", scale = "1.6", bitdepth = 10, cm = "dcip3" })'
end
