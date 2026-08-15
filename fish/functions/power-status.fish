function power-status --description 'View complete custom power profile layout'
    set -l cons (cat /sys/bus/platform/drivers/ideapad_acpi/VPC2004:00/conservation_mode)
    set -l active_profile (powerprofilesctl get)
    set -l hz (hyprctl monitors -j | jaq -r '.[] | select(.name == "eDP-1") | .refreshRate' | cut -d'.' -f1)

    echo "==============================================="
    echo "⭐ LENOVO PERFORMANCE & BATTERY PANEL ⭐"
    echo "==============================================="
    if test "$cons" = "1"; echo "🔋 Conservation Cap : ENABLED (80% Safety Boundary)"; else; echo "❌ Conservation Cap : DISABLED"; end
    echo "⚙️  Linux CPU Profile : $active_profile"
    echo "🖥️  Monitor Rate     : $hz Hz"
    echo "==============================================="
end
