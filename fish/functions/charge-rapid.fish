function charge-rapid --description 'Enable rapid charging'
    echo Standard | sudo tee /sys/class/power_supply/BAT0/charge_types > /dev/null
    sleep 1
    echo Fast | sudo tee /sys/class/power_supply/BAT0/charge_types > /dev/null
end
