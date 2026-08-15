function charge-full --description 'Allow battery to charge to 100 percent'
    echo Standard | sudo tee /sys/class/power_supply/BAT0/charge_types > /dev/null
end
