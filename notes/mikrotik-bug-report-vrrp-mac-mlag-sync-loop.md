# MLAG peers continuously resync the VRRP MAC and one peer drops traffic to it

## Summary

After a fresh boot, one MLAG pair sometimes starts sending FDB sync messages for the VRRP virtual MAC `00:00:5E:00:01:27` on VID 390 over the peer port continuously, hundreds to thousands per second. While this runs, 5–16% of frames to the VRRP MAC are lost. On 7.26beta7 it ran for over an hour without clearing until we intervened. Disabling and enabling the bridge port toward the VRRP router on the affected peer stops it.

## Versions

- RouterOS 7.26beta7: seen on about half of fresh boots (6 December 2026).
- RouterOS 7.26beta8 (build 2026-11-27 11:26:29): seen on 1 of 6 fresh boots (7 December 2026).
- Platform: CHR arm64, official `mikrotik/chr` container image, run under containerlab. 1 vCPU, 288 MiB RAM per router. No switch chip; all forwarding is in software.

## Topology

Two sites, dc1 and dc2. Each site has:

- An MLAG core pair (core1 MLAG priority 10, core2 priority 20, peer port `ether2`).
- A distribution MLAG pair, connected to the core pair by an `mlag-id=31` bond.
- A firewall CHR with an LACP bond to both cores (`mlag-id=32` on the cores).

The two core pairs are joined by a 2-member DCI bond, `mlag-id=33`, one member per core. The two firewalls run VRRP vrid 39 on `vlan390` (VIP 198.18.40.1); dc1 has priority 150 and is master, dc2 has 100. VLAN 390 is the only VLAN on the cores. STP is off.

The fault was always on the dc1 core pair, the pair attached to the VRRP master.

## Config of each core (dc1-core2 shown)

```text
/interface bonding add name=dist mode=802.3ad mlag-id=31 slaves=ether3 lacp-rate=1sec
/interface bonding add name=firewall mode=802.3ad mlag-id=32 slaves=ether5 lacp-rate=1sec
/interface bonding add name=dci mode=802.3ad mlag-id=33 slaves=ether4 lacp-rate=1sec
/interface bridge add name=bridge vlan-filtering=yes protocol-mode=none mlag-peer-port=ether2 mlag-priority=20
/interface bridge port add bridge=bridge interface=ether2
/interface bridge port add bridge=bridge interface=dist
/interface bridge port add bridge=bridge interface=firewall
/interface bridge port add bridge=bridge interface=dci
/interface bridge vlan add bridge=bridge tagged=ether2,dist,firewall,dci vlan-ids=390
```

## Config of each firewall (dc1 shown)

```text
/interface bonding add name=cores mode=802.3ad slaves=ether2,ether3 lacp-rate=1sec
/interface vlan add name=vlan390 interface=cores vlan-id=390
/ip address add address=198.18.40.2/24 interface=vlan390
/interface vrrp add name=vrrp390 interface=vlan390 vrid=39 priority=150
/ip address add address=198.18.40.1/32 interface=vrrp390
```

## What we see

Measured about 2.5 minutes after boot on 7.26beta8:

| | Faulty boot | Healthy boots (5) |
| --- | --- | --- |
| MLAG frames (ethertype 0x88B5) received by dc1-core1 on the peer port in 3 s | 13,506 | 13 |
| Same on the dc2 core pair | 13 | 13–16 |
| Loss of 150 pings to the VRRP VIP from a dc1 host | 14% | 0% |
| Loss of 150 pings to the VRRP VIP from a dc2 host | 13% | 0% |
| dc1-core2 CPU load | 55–78% | not measured |

Every 112-byte sync frame from dc1-core2 (source `52:54:00:78:08:01`) is the same apart from its sequence numbers. Each carries two records for the VRRP MAC on VID 390 (`0x0186`), one with code `2103` and one with `2003`:

```text
0x0000:  0180 c200 000e 5254 0078 0801 88b5 0060
0x0010:  0000 0000 1da0 f302 49c9 ed6c 5010 0800
0x0020:  0000 0000 0024 4d32 0400 0008 8601 0000
0x0030:  0500 0009 0201 0000 0903 0200 0009 2103
0x0040:  0000 3106 0000 5e00 0127 0024 4d32 0400
0x0050:  0008 8601 0000 0500 0009 0201 0000 0903
0x0060:  0200 0009 2003 0000 3106 0000 5e00 0127
```

In a 2 s capture, all 848 sync frames of 112 bytes had this content.

Host table during the fault: dc1-core1 shows the VRRP MAC as dynamic and learned from the peer (flags `D E`) on `firewall`. dc1-core2 shows it as dynamic and learned locally (flag `D`) on `firewall`. Both entries stay stable during the fault.

On 7.26beta7, captures inside the CHR container showed that the lost frames reached dc1-core2 on its DCI or dist interface and never left it on any interface.

## How often

- 7.26beta7: about half of fresh boots.
- 7.26beta8: 1 of 6 fresh boots. The other 5 boots stayed healthy for the time measured.

## What clears it and what does not

- Clears it: `/interface bridge port disable [find interface=firewall]` and then enable on dc1-core2. The sync storm and the loss both stop.
- Does not start it: on a running healthy lab, moving VRRP master to dc2 and back.
- Does not prevent it: `frame-types=admit-only-vlan-tagged` on the peer ports (tested on 7.26beta7).

## Logs

On the faulty 7.26beta7 boot, dc1-core2 logged once at startup, two seconds after the bridge came up:

```text
bridge,warning "bridge" peer failed to sync fdb: 52:54:00:78:05:01 vid: 0 - possible vlan misconfiguration
```

`52:54:00:78:05:01` is dc1-core2's own bridge MAC. The same kind of warning also appears on boots that do not show the fault, so it does not mark the fault. On the faulty 7.26beta8 boot, no FDB sync warning was logged. The logs show no other bridge or MLAG warning; VRRP settled once at boot (dc1 master, dc2 backup) and did not change afterwards.

## Changelogs checked

7.25 includes "bridge - fix VRRP MAC behavior in MLAG setups" and "bridge - fix MLAG MAC handling when used with VRRP". 7.25.2 and 7.26beta7 rate-limit the FDB sync warning. 7.26beta8 has no MLAG, VRRP or FDB entry. The fault is present after all of these.

## Attachments

From the faulty 7.26beta8 boot (`test-results/large-vrrpsync-726beta8/deploy1/`):

- `dc1-core1-peerlink-xx.txt`, `dc2-core1-peerlink-xx.txt`: peer port captures with hex.
- `*-host-vid390.txt`: `/interface bridge host print detail where vid=390` on all 8 switches.
- `dc1-firewall-`, `dc2-firewall-`, `dc1-core1-`, `dc1-core2-vrrp-log-resource.txt`: `/interface vrrp print detail`, `/log print`, `/system resource print`.
- `syslog/switches.log`: remote syslog of all 10 routers.
- `dc1-ping`, `dc2-ping`: ping results to the VIP.
