/interface bonding
add name=bond-vrrp-primary mode=802.3ad slaves=ether2,ether3 lacp-rate=1sec
add name=bond-vrrp-backup mode=802.3ad slaves=ether4,ether5 lacp-rate=1sec
add name=host3 mode=802.3ad slaves=ether6,ether7 lacp-rate=1sec

/interface bridge add name=bridge vlan-filtering=yes protocol-mode=rstp priority=0x1000
/interface bridge port
add bridge=bridge interface=bond-vrrp-primary pvid=20 edge=yes
add bridge=bridge interface=bond-vrrp-backup pvid=20 edge=yes
add bridge=bridge interface=host3 pvid=20 edge=yes
/interface bridge vlan add bridge=bridge untagged=bond-vrrp-primary,bond-vrrp-backup,host3 vlan-ids=20

# Keep switch events and test markers together on the management network.
/system logging action add name=collector target=remote remote={{.Env.COLLECTOR}} vrf=clab-mgmt
/system logging
add action=collector topics=interface
add action=collector topics=script
add action=collector topics=warning
add action=collector topics=error
add action=collector topics=critical
add action=collector topics=stp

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
