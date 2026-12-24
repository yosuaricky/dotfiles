function syshealth --description 'Check failed systemd units and current boot errors'
    echo (set_color --bold f9e2af)"===> Failed Systemd Units <==="(set_color normal)
    systemctl --failed
    echo # New line
    echo (set_color --bold fab387)"===> Current Boot Errors (Priority 3) <==="(set_color normal)
    journalctl -p 3 -xb --no-pager
    echo # New line
    echo (set_color --bold a6e3a1)"===> Battery health <==="(set_color normal)
    upower -i /org/freedesktop/UPower/devices/battery_BAT0 | grep -E "state|percentage|energy-full|capacity|charge-cycles"
    echo # New line
    echo (set_color --bold 89b4fa)"===> Trim history <==="(set_color normal)
    journalctl -u fstrim.service -n 10 --no-pager
    echo # New line
    echo (set_color --bold cba6f7)"===> NVME wear <==="(set_color normal)
    sudo smartctl -A /dev/nvme0n1 | grep -iE "percentage used|data units written"
    echo # New line
    echo (set_color --bold 89dceb)"===> Orphan packages <==="(set_color normal)
    pacman -Qdtq || echo None
    echo # New line
    echo (set_color --bold f5c2e7)"===> Pacdiff (.pacnew/.pacsave) <==="(set_color normal)
    pacdiff -o | rg . || echo None

end
