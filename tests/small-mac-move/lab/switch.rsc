/interface bonding add name=host1 mode=802.3ad mlag-id=11 slaves=ether3 lacp-rate=1sec
/interface bonding add name=host2 mode=802.3ad mlag-id=12 slaves=ether4 lacp-rate=1sec
# The bonded peer link lab keeps the defaults below; its production variant sets the three PEER_BOND_ values.
{{if eq .Env.BONDED_PEER_LINK "yes"}}/interface bonding add name=peer-bond mode=802.3ad slaves=ether2,ether6 lacp-rate={{with .Env.PEER_BOND_LACP_RATE}}{{.}}{{else}}1sec{{end}} lacp-strict={{with .Env.PEER_BOND_LACP_STRICT}}{{.}}{{else}}yes{{end}} min-links={{with .Env.PEER_BOND_MIN_LINKS}}{{.}}{{else}}1{{end}}
{{end}}
# Lower MLAG priority elects switch1. Fixed bridge MACs let the gate verify the shared LACP system.
{{ $peerPort := "ether2" }}{{if eq .Env.BONDED_PEER_LINK "yes"}}{{ $peerPort = "peer-bond" }}{{end}}/interface bridge add name=bridge vlan-filtering=yes protocol-mode=none mlag-peer-port={{$peerPort}} mlag-lacp-fallback={{.Env.MLAG_LACP_FALLBACK}} mlag-priority={{if eq .ShortName "switch1"}}10{{else}}20{{end}} auto-mac=no admin-mac=02:00:00:11:01:{{if eq .ShortName "switch1"}}01{{else}}02{{end}} ageing-time={{.Env.SMALL_MAC_MOVE_AGE}} frame-types=admit-only-vlan-tagged
/interface bridge port add bridge=bridge interface={{$peerPort}} frame-types=admit-only-vlan-tagged
/interface bridge port add bridge=bridge interface=host1 pvid=110 edge=yes
/interface bridge port add bridge=bridge interface=host2 pvid=110 edge=yes
# The third host's MAC can move between these regular bridge ports.
/interface bridge port add bridge=bridge interface=ether5 pvid=110 edge=yes
/interface bridge vlan add bridge=bridge tagged={{$peerPort}} untagged=host1,host2,ether5 vlan-ids=110

/system logging action add name=collector target=remote remote={{with .Env.COLLECTOR}}{{.}}{{else}}172.30.101.10{{end}} vrf=clab-mgmt
/system logging add action=collector topics=interface
/system logging add action=collector topics=script
/system logging add action=collector topics=warning
/system logging add action=collector topics=error
/system logging add action=collector topics=critical
{{- /* Unset, COLLECTOR_EXTRA_TOPICS renders nothing here; the trim markers keep the file as it was without it. */}}
{{- with .Env.COLLECTOR_EXTRA_TOPICS}}
# The production peer bond lab also sends the topics in COLLECTOR_EXTRA_TOPICS.
/system logging add action=collector topics={{.}}
{{- end}}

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
