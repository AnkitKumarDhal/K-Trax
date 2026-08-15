function battery-mode
    set -l bat_path /sys/class/power_supply/BAT0/charge_types
    if test (count $argv) -eq 0
        cat $bat_path
        return
    end
    switch $argv[1]
        case conserve
            echo "Long_Life" | sudo tee $bat_path
        case fast
            echo "Fast" | sudo tee $bat_path
        case normal
            echo "Standard" | sudo tee $bat_path
        case '*'
            echo "Usage: battery-mode [conserve|fast|normal]"
    end
end
