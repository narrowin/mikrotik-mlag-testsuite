/interface bridge add name=bridge protocol-mode=none vlan-filtering=no
/interface bridge port
add bridge=bridge interface=ether2 learn=yes
add bridge=bridge interface=ether3 learn=yes
add bridge=bridge interface=ether4 learn=yes

# Keep switch events and test markers together on the management network.
/system logging action add name=collector target=remote remote={{.Env.COLLECTOR}} vrf=clab-mgmt
/system logging
add action=collector topics=interface
add action=collector topics=script
add action=collector topics=warning
add action=collector topics=error
add action=collector topics=critical

# Reselect the management VRF once its route is active after a reboot.
/system scheduler add name=refresh-collector start-time=startup policy=read,write on-event={
    :for attempt from=1 to=30 do={
        :if ([:len [/ip route find where routing-table=clab-mgmt dst-address=0.0.0.0/0 active]] > 0) do={
            /system logging action set [find where name="collector"] vrf=main
            /system logging action set [find where name="collector"] vrf=clab-mgmt
            :return ""
        }
        :delay 1s
    }
    :log error "collector logging could not find the active management route"
}
