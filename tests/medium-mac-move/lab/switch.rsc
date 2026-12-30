{{if or (eq .ShortName "access1") (eq .ShortName "access2")}}
# Both access switches stay up. Only the host selects a different cable.
/interface bonding add name=uplink mode=802.3ad slaves=ether2,ether3 lacp-rate=1sec
/interface bridge add name=bridge protocol-mode=none vlan-filtering=yes
/interface bridge port
add bridge=bridge interface=uplink pvid=110
add bridge=bridge interface=ether4 pvid=110
/interface bridge vlan add bridge=bridge untagged=uplink,ether4 vlan-ids=110
{{else}}
# The two access uplinks have distinct MLAG IDs.
/interface bonding
add name=host1 mode=802.3ad mlag-id=1 slaves=ether3 lacp-rate=1sec
add name=host2 mode=802.3ad mlag-id=2 slaves=ether4 lacp-rate=1sec
add name=access1 mode=802.3ad mlag-id=3 slaves=ether5 lacp-rate=1sec
add name=access2 mode=802.3ad mlag-id=4 slaves=ether6 lacp-rate=1sec
/interface bridge add name=bridge protocol-mode=none vlan-filtering=yes mlag-peer-port=ether2 mlag-priority={{if eq .ShortName "switch1"}}10{{else}}20{{end}} mlag-lacp-fallback={{.Env.MLAG_LACP_FALLBACK}}
/interface bridge port
add bridge=bridge interface=ether2
add bridge=bridge interface=host1 pvid=110
add bridge=bridge interface=host2 pvid=110
add bridge=bridge interface=access1 pvid=110
add bridge=bridge interface=access2 pvid=110
/interface bridge vlan add bridge=bridge tagged=ether2 untagged=host1,host2,access1,access2 vlan-ids=110
{{end}}
# Send the log to the collector from the management VRF via its management interface.
/system logging action add name=collector target=remote remote={{.Env.COLLECTOR}} vrf=clab-mgmt
# interface records port changes and script records test markers. Severity rules capture MLAG problems across topics.
/system logging add action=collector topics=interface
/system logging add action=collector topics=script
/system logging add action=collector topics=warning
/system logging add action=collector topics=error
/system logging add action=collector topics=critical

# RouterOS 7.26beta7 can leave remote logging silent after reboot. Reselect the VRF after its route is active.
# Allow 30 s for the route. On GitHub runners the first management reply can arrive after 10 s.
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
