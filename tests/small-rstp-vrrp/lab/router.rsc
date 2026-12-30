# The one-port LAN bridge follows the standalone VRRP lab's CHR config.
/interface bonding add name=uplink mode=802.3ad slaves=ether2,ether3 lacp-rate=1sec
/interface bridge add name=lan protocol-mode=none
/interface bridge port add bridge=lan interface=uplink
/interface vrrp add name=vrrp-lan interface=lan vrid=20 version=3 v3-protocol=ipv4 priority={{.Env.VRRP_PRIORITY}} interval=1s preemption-mode=yes
/ip address
add address={{.Env.LAN_ADDRESS}}/24 interface=lan
add address=10.0.20.254/32 interface=vrrp-lan network=10.0.20.254

# Record VRRP and interface events with the same collector as the MLAG peers.
/system logging action add name=collector target=remote remote={{.Env.COLLECTOR}} vrf=clab-mgmt
/system logging
add action=collector topics=interface
add action=collector topics=script
add action=collector topics=vrrp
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
