function prevent-sleep --wraps='systemd-inhibit --what=handle-lid-switch:sleep:idle --who="Overnight Download" --why="100GB AB Download Manager file" fish' --description 'alias prevent-sleep=systemd-inhibit --what=handle-lid-switch:sleep:idle --who="Overnight Download" --why="100GB AB Download Manager file" fish'
    systemd-inhibit --what=handle-lid-switch:sleep:idle --who="Overnight Download" --why="100GB AB Download Manager file" fish $argv
end
