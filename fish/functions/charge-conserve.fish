function charge-conserve --description 'Cap battery charge at 80 percent'
    echo Standard | sudo tee /sys/class/power_supply/BAT0/charge_types > /dev/null
    sleep 1
    echo Long_Life | sudo tee /sys/class/power_supply/BAT0/charge_types > /dev/null
end
