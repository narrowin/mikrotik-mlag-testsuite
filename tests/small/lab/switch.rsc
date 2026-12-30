# Both switches give a host's bond its number as mlag-id, and lacp-rate=1sec lets a cable rejoin in seconds, not 30 to 90 s.{{/* LACP_STRICT yes, in Small strict only, withdraws a host bond with no negotiated member, so MLAG forwards through the peer link. */}}
/interface bonding add name=host1 mode=802.3ad mlag-id=1 slaves=ether3 lacp-rate=1sec{{if eq .Env.LACP_STRICT "yes"}} lacp-strict=yes min-links=1{{end}}
/interface bonding add name=host2 mode=802.3ad mlag-id=2 slaves=ether4 lacp-rate=1sec{{if eq .Env.LACP_STRICT "yes"}} lacp-strict=yes min-links=1{{end}}
/interface bonding add name=host3 mode=802.3ad mlag-id=3 slaves=ether5 lacp-rate=1sec{{if eq .Env.LACP_STRICT "yes"}} lacp-strict=yes min-links=1{{end}}
{{if eq (index .Env "SHARED_MAC_BYSTANDERS") "yes"}}/interface bonding add name=host4 mode=802.3ad mlag-id=4 slaves=ether6 lacp-rate=1sec
/interface bonding add name=host5 mode=802.3ad mlag-id=5 slaves=ether7 lacp-rate=1sec
{{end -}}
# MLAG carries the host VLAN tagged on the peer link. VLAN 10 matches the host subnet 10.0.10.0/24.{{/* STP_MODE none keeps spanning tree off. Any other mode makes the MLAG pair the root, with the same priority and port settings on both peers. */}}
# The lower mlag-priority makes switch1 the MLAG primary in every deploy, so a test can name the role it reboots.
/interface bridge add name=bridge vlan-filtering=yes protocol-mode={{.Env.STP_MODE}}{{if ne .Env.STP_MODE "none"}} priority=0x1000{{end}} mlag-peer-port=ether2 mlag-priority={{if eq .ShortName "switch1"}}10{{else}}20{{end}}{{if ne .Env.MLAG_LACP_FALLBACK "default"}} mlag-lacp-fallback={{.Env.MLAG_LACP_FALLBACK}}{{end}}{{with index .Env "MLAG_HEARTBEAT"}}{{if ne . "default"}} mlag-heartbeat={{.}}{{end}}{{end}}
/interface bridge port add bridge=bridge interface=ether2
/interface bridge port add bridge=bridge interface=host1 pvid=10{{if ne .Env.STP_MODE "none"}} edge=yes{{end}}
/interface bridge port add bridge=bridge interface=host2 pvid=10{{if ne .Env.STP_MODE "none"}} edge=yes{{end}}
/interface bridge port add bridge=bridge interface=host3 pvid=10{{if ne .Env.STP_MODE "none"}} edge=yes{{end}}
{{if eq (index .Env "SHARED_MAC_BYSTANDERS") "yes"}}/interface bridge port add bridge=bridge interface=host4 pvid=10
/interface bridge port add bridge=bridge interface=host5 pvid=10
{{end -}}
/interface bridge vlan add bridge=bridge tagged=ether2 vlan-ids=10
# Send the log to the collector from the management VRF via its management interface.
/system logging action add name=collector target=remote remote={{.Env.COLLECTOR}} vrf=clab-mgmt
# interface records port changes and script records test markers. Severity rules capture MLAG problems across topics.
/system logging add action=collector topics=interface
/system logging add action=collector topics=script
/system logging add action=collector topics=warning
/system logging add action=collector topics=error
/system logging add action=collector topics=critical{{if ne .Env.STP_MODE "none"}}
# stp records port role and state changes when spanning tree is on.
/system logging add action=collector topics=stp{{end}}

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
