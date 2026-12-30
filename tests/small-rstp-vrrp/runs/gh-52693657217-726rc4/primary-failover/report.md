# PASS — primary-failover

Power off the VRRP primary to move the virtual MAC to the backup's MLAG bond, then restore power to observe preemption and watch for a sync storm.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic on the primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic on the primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic on the primary | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power off the VRRP primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power off the VRRP primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power off the VRRP primary | host3:bond0 → 10.0.20.254 | 4 s | 35 at one ping every 100 ms | 3.53598 to 3.74398 s | pass |
| Steady traffic on the backup | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic on the backup | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic on the backup | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore power to the VRRP primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore power to the VRRP primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore power to the VRRP primary | host3:bond0 → 10.0.20.254 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| After the primary preempts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the primary preempts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the primary preempts | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power off the VRRP primary state** · pass
- The backup owns the virtual address and both MLAG peers learn its MAC on the backup bond. · pass

**Final observation state** · pass
- The primary owns the virtual address and both MLAG peers learn its MAC on the primary bond. · pass

**Power loss of vrrp-primary** · pass

- Data cables lost carrier and the guest was paused for 30.106 s.
- The new boot was detected at +27.880 s, with all lab checks passing at +29.723 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Steady traffic on the primary

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 96 of 96 delivered pings.

## Path check · Steady traffic on the backup

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 96 of 96 delivered pings.

## Path check · Final observation

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 288 of 288 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 288 of 288 delivered pings.

## Frame counts · Steady traffic on the primary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.35771 | 13.357753 | 13.357753 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.357702 | 13.357747 | 13.357747 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 10 | 4.277843 | 13.286483 | 13.286483 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | -0.001143 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 10 | 4.278249 | 13.28673 | 13.28673 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | — | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 10 | 4.278201 | 13.286696 | 13.286696 | pass |

## Frame counts · Steady traffic on the backup

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 35.35742 | 44.358184 | 44.358184 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 35.357414 | 44.358182 | 44.358182 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 14.287684 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | -0.001143 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 10 | 34.913098 | 43.922063 | 43.922063 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 30.930866 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 10 | 34.913335 | 43.922291 | 43.922291 | pass |

## Frame counts · After the primary preempts

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 568 | 85.357739 | 204.390702 | 204.390702 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 568 | 85.357732 | 204.390695 | 204.390695 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 127 | 85.490412 | 203.608538 | 203.608538 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 12 | 93.394956 | 202.654522 | 202.654522 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 123 | 85.490662 | 203.608856 | 203.608856 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 8 | 112.656492 | 202.655297 | 202.655297 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 135 | 85.490623 | 203.608817 | 203.608817 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 136 | 205.357743 | 234.398582 | 234.398582 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 136 | 205.357734 | 234.398571 | 234.398571 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 32 | 204.609628 | 233.638771 | 233.638771 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 3 | 218.322877 | 232.65334 | 232.65334 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 31 | 204.609855 | 233.639065 | 233.639065 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 2 | 232.653786 | 232.653827 | 232.653827 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 34 | 204.609821 | 233.639022 | 233.639022 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 1120 frames (560 from 52:54:00:0f:04:01, 560 from 52:54:00:5b:2a:01), most in 10 s: 60, from 61.3605 s (Restore power to the VRRP primary), most in 1 s: 12 · pass.
- switch2:eth1 · 1120 frames (560 from 52:54:00:0f:04:01, 560 from 52:54:00:5b:2a:01), most in 10 s: 60, from 61.3605 s (Restore power to the VRRP primary), most in 1 s: 12 · pass.

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 366 samples, 1 unreachable, longest interval 52.5021 s.
- vrrp-backup · 426 samples, 0 unreachable, longest interval 22.5012 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 426 samples, 0 unreachable, longest interval 22.5 s.
- switch2 · 426 samples, 0 unreachable, longest interval 22.5 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Power off the VRRP primary**: first state other than connected: none; first unreachable sample: none; traffic back: host4-to-host5-via-switch1 no outage, host4-to-host5-via-switch2 no outage, virtual-address at 17.883 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).
- **Restore power to the VRRP primary**: first state other than connected: none; first unreachable sample: none; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.187 | 3.813 | 193 | 136 |
| switch1 | ether2 | -0.187 | 3.813 | 39 | 29 |
| switch1 | ether3 | -0.187 | 3.813 | 20 | 47 |
| switch1 | ether4 | -0.187 | 3.813 | 27 | 9 |
| switch1 | ether5 | -0.187 | 3.813 | 54 | 9 |
| switch1 | ether6 | -0.187 | 3.813 | 40 | 35 |
| switch1 | ether7 | -0.187 | 3.813 | 39 | 35 |
| switch1 | bond-vrrp-backup | -0.187 | 3.813 | 27 | 9 |
| switch1 | bond-vrrp-primary | -0.187 | 3.813 | 20 | 47 |
| switch1 | bridge | -0.187 | 3.813 | 0 | 3 |
| switch1 | host3 | -0.187 | 3.813 | 65 | 10 |
| switch1 | host4 | -0.187 | 3.813 | 50 | 45 |
| switch1 | host5 | -0.187 | 3.813 | 49 | 45 |
| switch1 | lo | -0.187 | 3.813 | 1 | 1 |
| switch1 | mgmt | -0.187 | 3.813 | 212 | 148 |
| switch2 | ether1 | -0.187 | 3.813 | 207 | 149 |
| switch2 | ether2 | -0.187 | 3.813 | 31 | 42 |
| switch2 | ether3 | -0.187 | 3.813 | 50 | 14 |
| switch2 | ether4 | -0.187 | 3.813 | 16 | 11 |
| switch2 | ether5 | -0.187 | 3.813 | 21 | 44 |
| switch2 | ether6 | -0.187 | 3.813 | 48 | 44 |
| switch2 | ether7 | -0.187 | 3.813 | 48 | 44 |
| switch2 | bond-vrrp-backup | -0.187 | 3.813 | 16 | 11 |
| switch2 | bond-vrrp-primary | -0.187 | 3.813 | 50 | 14 |
| switch2 | bridge | -0.187 | 3.813 | 0 | 3 |
| switch2 | host3 | -0.187 | 3.813 | 21 | 44 |
| switch2 | host4 | -0.187 | 3.813 | 48 | 44 |
| switch2 | host5 | -0.187 | 3.813 | 48 | 44 |
| switch2 | lo | -0.187 | 3.813 | 1 | 1 |
| switch2 | mgmt | -0.187 | 3.813 | 209 | 148 |

**Steady traffic on the primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.813 | 13.813 | 181 | 125 |
| switch1 | ether2 | 3.813 | 13.813 | 37 | 24 |
| switch1 | ether3 | 3.813 | 13.813 | 11 | 115 |
| switch1 | ether4 | 3.813 | 13.813 | 22 | 9 |
| switch1 | ether5 | 3.813 | 13.813 | 115 | 10 |
| switch1 | ether6 | 3.813 | 13.813 | 106 | 106 |
| switch1 | ether7 | 3.813 | 13.813 | 106 | 106 |
| switch1 | bond-vrrp-backup | 3.813 | 13.813 | 22 | 9 |
| switch1 | bond-vrrp-primary | 3.813 | 13.813 | 11 | 115 |
| switch1 | host3 | 3.813 | 13.813 | 104 | 9 |
| switch1 | host4 | 3.813 | 13.813 | 96 | 96 |
| switch1 | host5 | 3.813 | 13.813 | 96 | 96 |
| switch1 | mgmt | 3.813 | 13.813 | 164 | 111 |
| switch2 | ether1 | 3.813 | 13.813 | 183 | 131 |
| switch2 | ether2 | 3.813 | 13.813 | 24 | 37 |
| switch2 | ether3 | 3.813 | 13.813 | 105 | 9 |
| switch2 | ether4 | 3.813 | 13.813 | 9 | 9 |
| switch2 | ether5 | 3.813 | 13.813 | 9 | 105 |
| switch2 | ether6 | 3.813 | 13.813 | 105 | 105 |
| switch2 | ether7 | 3.813 | 13.813 | 105 | 105 |
| switch2 | bond-vrrp-backup | 3.813 | 13.813 | 9 | 9 |
| switch2 | bond-vrrp-primary | 3.813 | 13.813 | 105 | 9 |
| switch2 | host3 | 3.813 | 13.813 | 9 | 105 |
| switch2 | host4 | 3.813 | 13.813 | 105 | 105 |
| switch2 | host5 | 3.813 | 13.813 | 105 | 105 |
| switch2 | mgmt | 3.813 | 13.813 | 183 | 130 |

**Power off the VRRP primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.813 | 34.313 | 400 | 287 |
| switch1 | ether2 | 13.813 | 34.313 | 93 | 102 |
| switch1 | ether3 | 13.813 | 34.313 | 1 | 18 |
| switch1 | ether4 | 13.813 | 34.313 | 31 | 208 |
| switch1 | ether5 | 13.813 | 34.313 | 225 | 23 |
| switch1 | ether6 | 13.813 | 34.313 | 227 | 224 |
| switch1 | ether7 | 13.813 | 34.313 | 227 | 224 |
| switch1 | bond-vrrp-backup | 13.813 | 34.313 | 31 | 208 |
| switch1 | bond-vrrp-primary | 13.813 | 34.313 | 1 | 18 |
| switch1 | bridge | 13.813 | 34.313 | 0 | 3 |
| switch1 | host3 | 13.813 | 34.313 | 225 | 23 |
| switch1 | host4 | 13.813 | 34.313 | 227 | 224 |
| switch1 | host5 | 13.813 | 34.313 | 227 | 224 |
| switch1 | lo | 13.813 | 34.313 | 1 | 1 |
| switch1 | mgmt | 13.813 | 34.313 | 401 | 288 |
| switch2 | ether1 | 13.813 | 34.313 | 374 | 272 |
| switch2 | ether2 | 13.813 | 34.313 | 100 | 90 |
| switch2 | ether3 | 13.813 | 34.313 | 6 | 1 |
| switch2 | ether4 | 13.813 | 34.313 | 210 | 31 |
| switch2 | ether5 | 13.813 | 34.313 | 35 | 214 |
| switch2 | ether6 | 13.813 | 34.313 | 216 | 213 |
| switch2 | ether7 | 13.813 | 34.313 | 216 | 213 |
| switch2 | bond-vrrp-backup | 13.813 | 34.313 | 210 | 31 |
| switch2 | bond-vrrp-primary | 13.813 | 34.313 | 6 | 1 |
| switch2 | bridge | 13.813 | 34.313 | 0 | 3 |
| switch2 | host3 | 13.813 | 34.313 | 35 | 214 |
| switch2 | host4 | 13.813 | 34.313 | 216 | 213 |
| switch2 | host5 | 13.813 | 34.313 | 216 | 213 |
| switch2 | lo | 13.813 | 34.313 | 1 | 1 |
| switch2 | mgmt | 13.813 | 34.313 | 375 | 273 |

**Steady traffic on the backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.313 | 44.313 | 193 | 140 |
| switch1 | ether2 | 34.313 | 44.313 | 34 | 24 |
| switch1 | ether4 | 34.313 | 44.313 | 9 | 115 |
| switch1 | ether5 | 34.313 | 44.313 | 115 | 9 |
| switch1 | ether6 | 34.313 | 44.313 | 105 | 105 |
| switch1 | ether7 | 34.313 | 44.313 | 105 | 105 |
| switch1 | bond-vrrp-backup | 34.313 | 44.313 | 9 | 115 |
| switch1 | host3 | 34.313 | 44.313 | 115 | 9 |
| switch1 | host4 | 34.313 | 44.313 | 105 | 105 |
| switch1 | host5 | 34.313 | 44.313 | 105 | 105 |
| switch1 | mgmt | 34.313 | 44.313 | 193 | 140 |
| switch2 | ether1 | 34.313 | 44.313 | 189 | 136 |
| switch2 | ether2 | 34.313 | 44.313 | 24 | 34 |
| switch2 | ether4 | 34.313 | 44.313 | 105 | 9 |
| switch2 | ether5 | 34.313 | 44.313 | 9 | 105 |
| switch2 | ether6 | 34.313 | 44.313 | 105 | 105 |
| switch2 | ether7 | 34.313 | 44.313 | 105 | 105 |
| switch2 | bond-vrrp-backup | 34.313 | 44.313 | 105 | 9 |
| switch2 | host3 | 34.313 | 44.313 | 9 | 105 |
| switch2 | host4 | 34.313 | 44.313 | 105 | 105 |
| switch2 | host5 | 34.313 | 44.313 | 105 | 105 |
| switch2 | mgmt | 34.313 | 44.313 | 189 | 136 |

**Restore power to the VRRP primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.313 | 84.313 | 439 | 308 |
| switch1 | ether2 | 44.313 | 84.313 | 181 | 121 |
| switch1 | ether3 | 44.313 | 84.313 | 71 | 286 |
| switch1 | ether4 | 44.313 | 84.313 | 95 | 243 |
| switch1 | ether5 | 44.313 | 84.313 | 500 | 41 |
| switch1 | ether6 | 44.313 | 84.313 | 424 | 421 |
| switch1 | ether7 | 44.313 | 84.313 | 424 | 421 |
| switch1 | bond-vrrp-backup | 44.313 | 84.313 | 95 | 243 |
| switch1 | bond-vrrp-primary | 44.313 | 84.313 | 71 | 286 |
| switch1 | bridge | 44.313 | 84.313 | 0 | 3 |
| switch1 | host3 | 44.313 | 84.313 | 500 | 41 |
| switch1 | host4 | 44.313 | 84.313 | 424 | 421 |
| switch1 | host5 | 44.313 | 84.313 | 424 | 421 |
| switch1 | lo | 44.313 | 84.313 | 1 | 1 |
| switch1 | mgmt | 44.313 | 84.313 | 440 | 303 |
| switch2 | ether1 | 44.313 | 84.313 | 444 | 306 |
| switch2 | ether2 | 44.313 | 84.313 | 121 | 181 |
| switch2 | ether3 | 44.313 | 84.313 | 254 | 44 |
| switch2 | ether4 | 44.313 | 84.313 | 233 | 45 |
| switch2 | ether5 | 44.313 | 84.313 | 61 | 420 |
| switch2 | ether6 | 44.313 | 84.313 | 422 | 419 |
| switch2 | ether7 | 44.313 | 84.313 | 422 | 419 |
| switch2 | bond-vrrp-backup | 44.313 | 84.313 | 233 | 45 |
| switch2 | bond-vrrp-primary | 44.313 | 84.313 | 254 | 44 |
| switch2 | bridge | 44.313 | 84.313 | 0 | 3 |
| switch2 | host3 | 44.313 | 84.313 | 61 | 420 |
| switch2 | host4 | 44.313 | 84.313 | 422 | 419 |
| switch2 | host5 | 44.313 | 84.313 | 422 | 419 |
| switch2 | lo | 44.313 | 84.313 | 1 | 1 |
| switch2 | mgmt | 44.313 | 84.313 | 445 | 301 |

**After the primary preempts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 84.313 | 204.313 | 2171 | 1543 |
| switch1 | ether2 | 84.313 | 204.313 | 450 | 335 |
| switch1 | ether3 | 84.313 | 204.313 | 148 | 1410 |
| switch1 | ether4 | 84.313 | 204.313 | 265 | 125 |
| switch1 | ether5 | 84.313 | 204.313 | 1433 | 120 |
| switch1 | ether6 | 84.313 | 204.313 | 1284 | 1271 |
| switch1 | ether7 | 84.313 | 204.313 | 1284 | 1271 |
| switch1 | bond-vrrp-backup | 84.313 | 204.313 | 265 | 125 |
| switch1 | bond-vrrp-primary | 84.313 | 204.313 | 148 | 1410 |
| switch1 | bridge | 84.313 | 204.313 | 0 | 12 |
| switch1 | host3 | 84.313 | 204.313 | 1433 | 120 |
| switch1 | host4 | 84.313 | 204.313 | 1284 | 1271 |
| switch1 | host5 | 84.313 | 204.313 | 1284 | 1271 |
| switch1 | lo | 84.313 | 204.313 | 4 | 4 |
| switch1 | mgmt | 84.313 | 204.313 | 2179 | 1550 |
| switch2 | ether1 | 84.313 | 204.313 | 2204 | 1560 |
| switch2 | ether2 | 84.313 | 204.313 | 335 | 450 |
| switch2 | ether3 | 84.313 | 204.313 | 1301 | 139 |
| switch2 | ether4 | 84.313 | 204.313 | 149 | 127 |
| switch2 | ether5 | 84.313 | 204.313 | 168 | 1274 |
| switch2 | ether6 | 84.313 | 204.313 | 1283 | 1270 |
| switch2 | ether7 | 84.313 | 204.313 | 1283 | 1270 |
| switch2 | bond-vrrp-backup | 84.313 | 204.313 | 149 | 127 |
| switch2 | bond-vrrp-primary | 84.313 | 204.313 | 1301 | 139 |
| switch2 | bridge | 84.313 | 204.313 | 0 | 12 |
| switch2 | host3 | 84.313 | 204.313 | 168 | 1274 |
| switch2 | host4 | 84.313 | 204.313 | 1283 | 1270 |
| switch2 | host5 | 84.313 | 204.313 | 1283 | 1270 |
| switch2 | lo | 84.313 | 204.313 | 4 | 4 |
| switch2 | mgmt | 84.313 | 204.313 | 2212 | 1568 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 204.313 | 234.313 | 541 | 382 |
| switch1 | ether2 | 204.313 | 234.313 | 110 | 80 |
| switch1 | ether3 | 204.313 | 234.313 | 36 | 352 |
| switch1 | ether4 | 204.313 | 234.313 | 66 | 32 |
| switch1 | ether5 | 204.313 | 234.313 | 359 | 30 |
| switch1 | ether6 | 204.313 | 234.313 | 321 | 318 |
| switch1 | ether7 | 204.313 | 234.313 | 322 | 317 |
| switch1 | bond-vrrp-backup | 204.313 | 234.313 | 66 | 32 |
| switch1 | bond-vrrp-primary | 204.313 | 234.313 | 36 | 352 |
| switch1 | bridge | 204.313 | 234.313 | 0 | 3 |
| switch1 | host3 | 204.313 | 234.313 | 359 | 30 |
| switch1 | host4 | 204.313 | 234.313 | 321 | 318 |
| switch1 | host5 | 204.313 | 234.313 | 322 | 317 |
| switch1 | lo | 204.313 | 234.313 | 1 | 1 |
| switch1 | mgmt | 204.313 | 234.313 | 543 | 384 |
| switch2 | ether1 | 204.313 | 234.313 | 542 | 391 |
| switch2 | ether2 | 204.313 | 234.313 | 80 | 110 |
| switch2 | ether3 | 204.313 | 234.313 | 325 | 34 |
| switch2 | ether4 | 204.313 | 234.313 | 37 | 32 |
| switch2 | ether5 | 204.313 | 234.313 | 42 | 319 |
| switch2 | ether6 | 204.313 | 234.313 | 322 | 318 |
| switch2 | ether7 | 204.313 | 234.313 | 322 | 318 |
| switch2 | bond-vrrp-backup | 204.313 | 234.313 | 37 | 32 |
| switch2 | bond-vrrp-primary | 204.313 | 234.313 | 325 | 34 |
| switch2 | bridge | 204.313 | 234.313 | 0 | 3 |
| switch2 | host3 | 204.313 | 234.313 | 42 | 319 |
| switch2 | host4 | 204.313 | 234.313 | 322 | 318 |
| switch2 | host5 | 204.313 | 234.313 | 322 | 318 |
| switch2 | lo | 204.313 | 234.313 | 1 | 1 |
| switch2 | mgmt | 204.313 | 234.313 | 544 | 392 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 1063 samples, 0 unreachable, longest interval 22.3915 s.
- host5 · 1063 samples, 0 unreachable, longest interval 22.3676 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.186 | 3.816 | 42 | 42 |
| host4 | eth2 | -0.186 | 3.816 | 42 | 47 |
| host5 | eth1 | -0.186 | 3.816 | 42 | 42 |
| host5 | eth2 | -0.186 | 3.816 | 42 | 47 |

**Steady traffic on the primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.816 | 13.820 | 106 | 106 |
| host4 | eth2 | 3.816 | 13.820 | 105 | 105 |
| host5 | eth1 | 3.816 | 13.820 | 106 | 106 |
| host5 | eth2 | 3.816 | 13.820 | 105 | 105 |

**Power off the VRRP primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.820 | 34.628 | 221 | 225 |
| host4 | eth2 | 13.820 | 34.628 | 220 | 224 |
| host5 | eth1 | 13.820 | 34.628 | 221 | 225 |
| host5 | eth2 | 13.820 | 34.628 | 220 | 224 |

**Steady traffic on the backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 34.628 | 44.632 | 106 | 105 |
| host4 | eth2 | 34.628 | 44.632 | 106 | 105 |
| host5 | eth1 | 34.628 | 44.632 | 106 | 105 |
| host5 | eth2 | 34.628 | 44.632 | 106 | 105 |

**Restore power to the VRRP primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 44.632 | 84.430 | 422 | 425 |
| host4 | eth2 | 44.632 | 84.430 | 421 | 424 |
| host5 | eth1 | 44.632 | 84.407 | 422 | 425 |
| host5 | eth2 | 44.632 | 84.407 | 421 | 424 |

**After the primary preempts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 84.430 | 204.480 | 1271 | 1284 |
| host4 | eth2 | 84.430 | 204.480 | 1270 | 1283 |
| host5 | eth1 | 84.407 | 204.461 | 1271 | 1284 |
| host5 | eth2 | 84.407 | 204.461 | 1270 | 1283 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 204.480 | 234.492 | 319 | 321 |
| host4 | eth2 | 204.480 | 234.492 | 318 | 322 |
| host5 | eth1 | 204.461 | 234.473 | 318 | 323 |
| host5 | eth2 | 204.461 | 234.473 | 318 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.262 | test | primary-failover started in lab small-rstp-vrrp |
| -0.588 | state | lab state before the test, try 1: pass |
| -0.565 | switch1 log | script,info networka primary-failover start |
| -0.534 | switch2 log | script,info networka primary-failover start |
| -0.499 | vrrp-backup log | script,info networka primary-failover start |
| -0.459 | vrrp-primary log | script,info networka primary-failover start |
| -0.455 | switch log | marker 'networka primary-failover start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.188 | state | check before the steps: pass |
| -0.188 | state | All four CHRs run the selected RouterOS build. pass |
| -0.188 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.188 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.188 | state | Both peers use the selected fallback setting. pass |
| -0.188 | state | The two router bonds can collect and distribute on both members. pass |
| -0.188 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.188 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.188 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.187 | state | watching MLAG state on switch1, switch2 |
| -0.187 | state | watching host bonds on host4, host5 |
| -0.187 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.187 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.187 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.186 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:2a:05 |
| -0.186 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:2a:05 |
| -0.186 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:2a:06 |
| -0.186 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:2a:06 |
| -0.185 | vrrp-backup VRRP | backup (read ended at -0.149 s) |
| -0.184 | vrrp-primary VRRP | master (read ended at -0.158 s) |
| -0.063 | capture | started at host3:bond0 |
| -0.062 | capture | started at host4:bond0 |
| -0.062 | capture | started at host4:eth1 |
| -0.062 | capture | started at host4:eth2 |
| -0.062 | capture | started at host5:bond0 |
| -0.062 | capture | started at host5:eth1 |
| -0.062 | capture | started at host5:eth2 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch1:eth2 |
| -0.062 | capture | started at switch1:eth3 |
| -0.062 | capture | started at switch2:eth1 |
| -0.062 | capture | started at switch2:eth2 |
| -0.062 | capture | started at switch2:eth3 |
| -0.008 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.006 | quiet window | clean |
| 4.007 | step | Steady traffic on the primary |
| 14.007 | step | Power off the VRRP primary |
| 14.306 | power | cutting power to vrrp-primary |
| 14.341 | switch2 log | interface,info bond-vrrp-primary link down |
| 14.341 | switch1 log | interface,info bond-vrrp-primary link down |
| 14.347 | virtual-address | 35 pings lost at one ping every 100 ms, traffic stopped for 3.536 to 3.744 s, reply absent at source; lost requests seen at host4:eth1 0 of 35, host4:eth2 0 of 35, host5:eth1 0 of 35, host5:eth2 0 of 35; lost replies seen at host4:eth1 0 of 35, host4:eth2 0 of 35, host5:eth1 0 of 35, host5:eth2 0 of 35 |
| 14.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.406 | switch1 log | interface,info ether3 link down |
| 14.738 | power | vrrp-primary off and all data cables down |
| 14.816 | vrrp-primary VRRP | unreachable: Device did not acknowledge the command (read ended at 67.308 s) |
| 15.098 | switch2 log | interface,info ether3 link down |
| 17.892 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 18.315 | vrrp-backup VRRP | master (read ended at 18.348 s) |
| 34.773 | state | Power off the VRRP primary pass |
| 34.773 | step | Steady traffic on the backup |
| 44.773 | step | Restore power to the VRRP primary |
| 44.844 | power | restoring power to vrrp-primary |
| 45.107 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 45.139 | switch1 log | interface,info bond-vrrp-primary link up |
| 45.139 | switch2 log | interface,info bond-vrrp-primary link up |
| 45.141 | switch2 log | bridge,stp bond-vrrp-primary:0  becomes Designated |
| 45.141 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_SYNCED |
| 45.141 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_LEARN |
| 45.141 | switch2 log | bridge,stp bond-vrrp-primary:0  learning |
| 45.141 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_FORWARD |
| 45.142 | switch1 log | bridge,stp bond-vrrp-primary:0  becomes Designated |
| 45.142 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_SYNCED |
| 45.142 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_LEARN |
| 45.142 | switch1 log | bridge,stp bond-vrrp-primary:0  learning |
| 45.142 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_FORWARD |
| 45.142 | switch1 log | bridge,stp bond-vrrp-primary:0  forwarding |
| 45.144 | switch2 log | bridge,stp bond-vrrp-primary:0  forwarding |
| 45.315 | vrrp-backup VRRP | backup (read ended at 67.569 s) |
| 45.408 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 58.260 | vrrp-primary log | system,error,critical login failure for user admin from fe80::5054:1ff:fe76:8b00 via rest-api |
| 62.469 | vrrp-primary log | vrrp,info vrrp-lan now MASTER, master down timer |
| 62.471 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 67.318 | vrrp-primary VRRP | master (read ended at 67.594 s) |
| 67.696 | power | vrrp-primary running and all data cables up |
| 74.567 | recovery | full lab state after the power loss of vrrp-primary: pass |
| 84.568 | step | After the primary preempts |
| 204.568 | step | Final observation |
| 234.614 | state | Final observation pass |
| 234.615 | state | MLAG-state sampling stopped |
| 234.615 | state | host-bond sampling stopped |
| 234.615 | state | VRRP sampling stopped |
| 234.615 | steps | last step ended |
| 235.495 | state | check after the steps: pass |
| 235.495 | state | All four CHRs run the selected RouterOS build. pass |
| 235.495 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 235.495 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 235.495 | state | Both peers use the selected fallback setting. pass |
| 235.495 | state | The two router bonds can collect and distribute on both members. pass |
| 235.495 | state | Both bond members of all three hosts can collect and distribute. pass |
| 235.495 | state | The primary owns the VRRP address and the backup is ready. pass |
| 235.495 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 235.495 | streams | measurement ended; captures wait for final replies |
| 236.010 | stopped | captures and streams stopped |
| 236.045 | switch1 log | script,info networka primary-failover end |
| 236.084 | switch2 log | script,info networka primary-failover end |
| 236.109 | vrrp-backup log | script,info networka primary-failover end |
| 236.153 | vrrp-primary log | script,info networka primary-failover end |
| 236.156 | switch log | marker 'networka primary-failover end' written on switch1, switch2, vrrp-backup, vrrp-primary |
