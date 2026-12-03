function bt
    set -l usage 'usage: bt airpods|mouse|off'

    if test (count $argv) -ne 1
        echo "$usage" >&2
        return 1
    end

    # set mac address variables as universal variables
    set -l mac

    switch "$argv[1]"
        case off
            echo "turning off bluetooth..."
            doas rfkill block bluetooth; or return
            doas rc-service --ifstarted bluetooth stop; or return
            echo "bluetooth service stopped and bluetooth rkilled."
            return

        case airpods
            set mac $bt_airpods_mac

        case mouse
            set mac $bt_mouse_mac

        case '*'
            echo "$usage" >&2
            return 1
    end

    if test -z "$mac"
        echo "no mac address set for $argv[1]. set bt_$argv[1]_mac" >&2
        return 1
    end

    echo "enabling bluetooth..."
    doas rfkill unblock bluetooth; or return
    doas rc-service --ifnotstarted bluetooth start; or return
    sleep 0.3
    bluetoothctl --timeout 10 connect "$mac"
end
