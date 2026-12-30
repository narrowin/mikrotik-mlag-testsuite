# The same MLAG ID on both peers presents each device with one LACP partner.
/interface bonding
add name=bond-vrrp-primary mode=802.3ad mlag-id=1 slaves=ether3 lacp-rate=1sec
add name=bond-vrrp-backup mode=802.3ad mlag-id=2 slaves=ether4 lacp-rate=1sec
add name=host3 mode=802.3ad mlag-id=3 slaves=ether5 lacp-rate=1sec
add name=host4 mode=802.3ad mlag-id=4 slaves=ether6 lacp-rate=1sec
add name=host5 mode=802.3ad mlag-id=5 slaves=ether7 lacp-rate=1sec

# The MLAG pair is the RSTP root. Switch1 is the MLAG primary.
/interface bridge add name=bridge vlan-filtering=yes protocol-mode=rstp priority=0x1000 mlag-peer-port=ether2 mlag-priority={{if eq .ShortName "switch1"}}10{{else}}20{{end}} mlag-lacp-fallback={{.Env.MLAG_LACP_FALLBACK}}
/interface bridge port
add bridge=bridge interface=ether2
add bridge=bridge interface=bond-vrrp-primary pvid=20 edge=yes
add bridge=bridge interface=bond-vrrp-backup pvid=20 edge=yes
add bridge=bridge interface=host3 pvid=20 edge=yes
add bridge=bridge interface=host4 pvid=10 edge=yes
add bridge=bridge interface=host5 pvid=10 edge=yes
/interface bridge vlan add bridge=bridge tagged=ether2 vlan-ids=10,20

# Keep switch events and test markers together on the management network.
/system logging action add name=collector target=remote remote={{.Env.COLLECTOR}} vrf=clab-mgmt
/system logging
add action=collector topics=interface
add action=collector topics=script
add action=collector topics=warning
add action=collector topics=error
add action=collector topics=critical
add action=collector topics=stp

# CHR can leave remote logging silent after a reboot. Reselect the VRF once its route is active.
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
