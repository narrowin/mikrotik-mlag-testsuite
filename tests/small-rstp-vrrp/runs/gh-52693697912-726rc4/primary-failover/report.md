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
| Power off the VRRP primary | host3:bond0 → 10.0.20.254 | 4 s | 26 at one ping every 100 ms | 2.60001 to 2.80898 s | pass |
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

- Data cables lost carrier and the guest was paused for 30.067 s.
- The new boot was detected at +28.028 s, with all lab checks passing at +29.841 s after power-on dispatch, against a 180 s recovery deadline.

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
- host4-to-host5-via-switch1 requests at host4:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 97 of 97 delivered pings.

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
- host4-to-host5-via-switch1 requests at host4:eth1 · 289 of 289 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 289 of 289 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 289 of 289 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 289 of 289 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 289 of 289 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 289 of 289 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 289 of 289 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 289 of 289 delivered pings.

## Frame counts · Steady traffic on the primary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.812226 | 13.821903 | 13.821903 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.812222 | 13.821902 | 13.821902 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 10 | 4.260146 | 13.269205 | 13.269205 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 2.970301 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 10 | 4.260311 | 13.269338 | 13.269338 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 2.970579 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 10 | 4.260282 | 13.269305 | 13.269305 | pass |

## Frame counts · Steady traffic on the backup

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 34.823759 | 43.831822 | 43.831822 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 34.823751 | 43.831826 | 43.831826 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 13.269205 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 2.970301 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 10 | 34.889363 | 43.89847 | 43.89847 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 32.878329 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 10 | 34.889469 | 43.898546 | 43.898546 | pass |

## Frame counts · After the primary preempts

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 572 | 84.822015 | 203.831537 | 203.831537 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 572 | 84.822022 | 203.831537 | 203.831537 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 128 | 85.11141 | 204.23627 | 204.23627 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 13 | 94.336908 | 200.672 | 200.672 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 124 | 85.111533 | 204.23647 | 204.23647 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 8 | 110.676615 | 200.672406 | 200.672406 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 137 | 85.111507 | 204.236417 | 204.236417 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 204.831429 | 233.831286 | 233.831286 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 204.831438 | 233.831283 | 233.831283 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 32 | 205.237397 | 234.269006 | 234.269006 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 3 | 212.095951 | 230.677875 | 230.677875 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 31 | 205.237591 | 234.269159 | 234.269159 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 2 | 230.678521 | 230.678547 | 230.678547 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 34 | 205.237551 | 234.269124 | 234.269124 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 1148 frames (574 from 52:54:00:02:2c:01, 574 from 52:54:00:d4:b4:01), most in 10 s: 64, from -0.00038 s (before the quiet window), most in 1 s: 24 · pass.
- switch2:eth1 · 1148 frames (574 from 52:54:00:02:2c:01, 574 from 52:54:00:d4:b4:01), most in 10 s: 64, from -0.000378 s (before the quiet window), most in 1 s: 24 · pass.

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 365 samples, 1 unreachable, longest interval 53 s.
- vrrp-backup · 425 samples, 0 unreachable, longest interval 23 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 425 samples, 0 unreachable, longest interval 23 s.
- switch2 · 425 samples, 0 unreachable, longest interval 23 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Power off the VRRP primary**: first state other than connected: none; first unreachable sample: none; traffic back: host4-to-host5-via-switch1 no outage, host4-to-host5-via-switch2 no outage, virtual-address at 16.848 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).
- **Restore power to the VRRP primary**: first state other than connected: none; first unreachable sample: none; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.171 | 3.829 | 72 | 48 |
| switch1 | ether2 | -0.171 | 3.829 | 37 | 34 |
| switch1 | ether3 | -0.171 | 3.829 | 16 | 52 |
| switch1 | ether4 | -0.171 | 3.829 | 19 | 8 |
| switch1 | ether5 | -0.171 | 3.829 | 58 | 6 |
| switch1 | ether6 | -0.171 | 3.829 | 46 | 41 |
| switch1 | ether7 | -0.171 | 3.829 | 46 | 41 |
| switch1 | bond-vrrp-backup | -0.171 | 3.829 | 19 | 8 |
| switch1 | bond-vrrp-primary | -0.171 | 3.829 | 16 | 52 |
| switch1 | bridge | -0.171 | 3.829 | 0 | 3 |
| switch1 | host3 | -0.171 | 3.829 | 58 | 6 |
| switch1 | host4 | -0.171 | 3.829 | 46 | 41 |
| switch1 | host5 | -0.171 | 3.829 | 46 | 41 |
| switch1 | lo | -0.171 | 3.829 | 1 | 1 |
| switch1 | mgmt | -0.171 | 3.829 | 74 | 50 |
| switch2 | ether1 | -0.171 | 3.829 | 136 | 101 |
| switch2 | ether2 | -0.171 | 3.829 | 28 | 32 |
| switch2 | ether3 | -0.171 | 3.829 | 39 | 11 |
| switch2 | ether4 | -0.171 | 3.829 | 9 | 8 |
| switch2 | ether5 | -0.171 | 3.829 | 14 | 35 |
| switch2 | ether6 | -0.171 | 3.829 | 35 | 35 |
| switch2 | ether7 | -0.171 | 3.829 | 36 | 35 |
| switch2 | bond-vrrp-backup | -0.171 | 3.829 | 9 | 8 |
| switch2 | bond-vrrp-primary | -0.171 | 3.829 | 39 | 11 |
| switch2 | host3 | -0.171 | 3.829 | 14 | 35 |
| switch2 | host4 | -0.171 | 3.829 | 35 | 35 |
| switch2 | host5 | -0.171 | 3.829 | 36 | 35 |
| switch2 | mgmt | -0.171 | 3.829 | 136 | 101 |

**Steady traffic on the primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.829 | 13.829 | 184 | 122 |
| switch1 | ether2 | 3.829 | 13.829 | 37 | 24 |
| switch1 | ether3 | 3.829 | 13.829 | 13 | 115 |
| switch1 | ether4 | 3.829 | 13.829 | 23 | 9 |
| switch1 | ether5 | 3.829 | 13.829 | 115 | 11 |
| switch1 | ether6 | 3.829 | 13.829 | 106 | 107 |
| switch1 | ether7 | 3.829 | 13.829 | 106 | 107 |
| switch1 | bond-vrrp-backup | 3.829 | 13.829 | 23 | 9 |
| switch1 | bond-vrrp-primary | 3.829 | 13.829 | 13 | 115 |
| switch1 | host3 | 3.829 | 13.829 | 115 | 11 |
| switch1 | host4 | 3.829 | 13.829 | 106 | 107 |
| switch1 | host5 | 3.829 | 13.829 | 106 | 107 |
| switch1 | mgmt | 3.829 | 13.829 | 184 | 122 |
| switch2 | ether1 | 3.829 | 13.829 | 180 | 130 |
| switch2 | ether2 | 3.829 | 13.829 | 26 | 39 |
| switch2 | ether3 | 3.829 | 13.829 | 114 | 9 |
| switch2 | ether4 | 3.829 | 13.829 | 18 | 9 |
| switch2 | ether5 | 3.829 | 13.829 | 15 | 106 |
| switch2 | ether6 | 3.829 | 13.829 | 111 | 106 |
| switch2 | ether7 | 3.829 | 13.829 | 110 | 106 |
| switch2 | bond-vrrp-backup | 3.829 | 13.829 | 18 | 9 |
| switch2 | bond-vrrp-primary | 3.829 | 13.829 | 114 | 9 |
| switch2 | bridge | 3.829 | 13.829 | 0 | 3 |
| switch2 | host3 | 3.829 | 13.829 | 15 | 106 |
| switch2 | host4 | 3.829 | 13.829 | 111 | 106 |
| switch2 | host5 | 3.829 | 13.829 | 110 | 106 |
| switch2 | lo | 3.829 | 13.829 | 1 | 1 |
| switch2 | mgmt | 3.829 | 13.829 | 182 | 131 |

**Power off the VRRP primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.829 | 34.329 | 362 | 258 |
| switch1 | ether2 | 13.829 | 34.329 | 89 | 89 |
| switch1 | ether3 | 13.829 | 34.329 | 0 | 4 |
| switch1 | ether4 | 13.829 | 34.329 | 29 | 219 |
| switch1 | ether5 | 13.829 | 34.329 | 224 | 21 |
| switch1 | ether6 | 13.829 | 34.329 | 217 | 213 |
| switch1 | ether7 | 13.829 | 34.329 | 217 | 213 |
| switch1 | bond-vrrp-backup | 13.829 | 34.329 | 29 | 219 |
| switch1 | bond-vrrp-primary | 13.829 | 34.329 | 0 | 4 |
| switch1 | bridge | 13.829 | 34.329 | 0 | 3 |
| switch1 | host3 | 13.829 | 34.329 | 224 | 21 |
| switch1 | host4 | 13.829 | 34.329 | 217 | 213 |
| switch1 | host5 | 13.829 | 34.329 | 217 | 213 |
| switch1 | lo | 13.829 | 34.329 | 1 | 1 |
| switch1 | mgmt | 13.829 | 34.329 | 364 | 259 |
| switch2 | ether1 | 13.829 | 34.329 | 385 | 272 |
| switch2 | ether2 | 13.829 | 34.329 | 95 | 96 |
| switch2 | ether3 | 13.829 | 34.329 | 9 | 1 |
| switch2 | ether4 | 13.829 | 34.329 | 218 | 32 |
| switch2 | ether5 | 13.829 | 34.329 | 36 | 223 |
| switch2 | ether6 | 13.829 | 34.329 | 226 | 222 |
| switch2 | ether7 | 13.829 | 34.329 | 226 | 222 |
| switch2 | bond-vrrp-backup | 13.829 | 34.329 | 218 | 32 |
| switch2 | bond-vrrp-primary | 13.829 | 34.329 | 9 | 1 |
| switch2 | bridge | 13.829 | 34.329 | 0 | 3 |
| switch2 | host3 | 13.829 | 34.329 | 36 | 223 |
| switch2 | host4 | 13.829 | 34.329 | 226 | 222 |
| switch2 | host5 | 13.829 | 34.329 | 226 | 222 |
| switch2 | lo | 13.829 | 34.329 | 1 | 1 |
| switch2 | mgmt | 13.829 | 34.329 | 386 | 273 |

**Steady traffic on the backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.329 | 44.329 | 180 | 122 |
| switch1 | ether2 | 34.329 | 44.329 | 34 | 24 |
| switch1 | ether4 | 34.329 | 44.329 | 10 | 116 |
| switch1 | ether5 | 34.329 | 44.329 | 116 | 10 |
| switch1 | ether6 | 34.329 | 44.329 | 105 | 105 |
| switch1 | ether7 | 34.329 | 44.329 | 105 | 105 |
| switch1 | bond-vrrp-backup | 34.329 | 44.329 | 10 | 116 |
| switch1 | host3 | 34.329 | 44.329 | 116 | 10 |
| switch1 | host4 | 34.329 | 44.329 | 105 | 105 |
| switch1 | host5 | 34.329 | 44.329 | 105 | 105 |
| switch1 | mgmt | 34.329 | 44.329 | 180 | 122 |
| switch2 | ether1 | 34.329 | 44.329 | 183 | 123 |
| switch2 | ether2 | 34.329 | 44.329 | 24 | 34 |
| switch2 | ether4 | 34.329 | 44.329 | 105 | 10 |
| switch2 | ether5 | 34.329 | 44.329 | 9 | 106 |
| switch2 | ether6 | 34.329 | 44.329 | 105 | 106 |
| switch2 | ether7 | 34.329 | 44.329 | 105 | 106 |
| switch2 | bond-vrrp-backup | 34.329 | 44.329 | 105 | 10 |
| switch2 | host3 | 34.329 | 44.329 | 9 | 106 |
| switch2 | host4 | 34.329 | 44.329 | 105 | 106 |
| switch2 | host5 | 34.329 | 44.329 | 105 | 106 |
| switch2 | mgmt | 34.329 | 44.329 | 183 | 123 |

**Restore power to the VRRP primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.329 | 84.329 | 428 | 285 |
| switch1 | ether2 | 44.329 | 84.329 | 176 | 117 |
| switch1 | ether3 | 44.329 | 84.329 | 73 | 305 |
| switch1 | ether4 | 44.329 | 84.329 | 95 | 227 |
| switch1 | ether5 | 44.329 | 84.329 | 497 | 41 |
| switch1 | ether6 | 44.329 | 84.329 | 422 | 419 |
| switch1 | ether7 | 44.329 | 84.329 | 422 | 419 |
| switch1 | bond-vrrp-backup | 44.329 | 84.329 | 95 | 227 |
| switch1 | bond-vrrp-primary | 44.329 | 84.329 | 73 | 305 |
| switch1 | bridge | 44.329 | 84.329 | 0 | 3 |
| switch1 | host3 | 44.329 | 84.329 | 497 | 41 |
| switch1 | host4 | 44.329 | 84.329 | 422 | 419 |
| switch1 | host5 | 44.329 | 84.329 | 422 | 419 |
| switch1 | lo | 44.329 | 84.329 | 1 | 1 |
| switch1 | mgmt | 44.329 | 84.329 | 429 | 280 |
| switch2 | ether1 | 44.329 | 84.329 | 420 | 286 |
| switch2 | ether2 | 44.329 | 84.329 | 115 | 173 |
| switch2 | ether3 | 44.329 | 84.329 | 272 | 49 |
| switch2 | ether4 | 44.329 | 84.329 | 215 | 44 |
| switch2 | ether5 | 44.329 | 84.329 | 61 | 417 |
| switch2 | ether6 | 44.329 | 84.329 | 417 | 415 |
| switch2 | ether7 | 44.329 | 84.329 | 417 | 415 |
| switch2 | bond-vrrp-backup | 44.329 | 84.329 | 215 | 44 |
| switch2 | bond-vrrp-primary | 44.329 | 84.329 | 272 | 49 |
| switch2 | bridge | 44.329 | 84.329 | 0 | 3 |
| switch2 | host3 | 44.329 | 84.329 | 61 | 417 |
| switch2 | host4 | 44.329 | 84.329 | 417 | 415 |
| switch2 | host5 | 44.329 | 84.329 | 417 | 415 |
| switch2 | lo | 44.329 | 84.329 | 1 | 1 |
| switch2 | mgmt | 44.329 | 84.329 | 421 | 281 |

**After the primary preempts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 84.329 | 204.329 | 2112 | 1429 |
| switch1 | ether2 | 84.329 | 204.329 | 453 | 335 |
| switch1 | ether3 | 84.329 | 204.329 | 146 | 1411 |
| switch1 | ether4 | 84.329 | 204.329 | 266 | 125 |
| switch1 | ether5 | 84.329 | 204.329 | 1435 | 121 |
| switch1 | ether6 | 84.329 | 204.329 | 1284 | 1271 |
| switch1 | ether7 | 84.329 | 204.329 | 1284 | 1271 |
| switch1 | bond-vrrp-backup | 84.329 | 204.329 | 266 | 125 |
| switch1 | bond-vrrp-primary | 84.329 | 204.329 | 146 | 1411 |
| switch1 | bridge | 84.329 | 204.329 | 0 | 12 |
| switch1 | host3 | 84.329 | 204.329 | 1435 | 121 |
| switch1 | host4 | 84.329 | 204.329 | 1284 | 1271 |
| switch1 | host5 | 84.329 | 204.329 | 1284 | 1271 |
| switch1 | lo | 84.329 | 204.329 | 4 | 4 |
| switch1 | mgmt | 84.329 | 204.329 | 2120 | 1437 |
| switch2 | ether1 | 84.329 | 204.329 | 2118 | 1439 |
| switch2 | ether2 | 84.329 | 204.329 | 335 | 453 |
| switch2 | ether3 | 84.329 | 204.329 | 1300 | 139 |
| switch2 | ether4 | 84.329 | 204.329 | 151 | 125 |
| switch2 | ether5 | 84.329 | 204.329 | 168 | 1274 |
| switch2 | ether6 | 84.329 | 204.329 | 1284 | 1269 |
| switch2 | ether7 | 84.329 | 204.329 | 1284 | 1269 |
| switch2 | bond-vrrp-backup | 84.329 | 204.329 | 151 | 125 |
| switch2 | bond-vrrp-primary | 84.329 | 204.329 | 1300 | 139 |
| switch2 | bridge | 84.329 | 204.329 | 0 | 12 |
| switch2 | host3 | 84.329 | 204.329 | 168 | 1274 |
| switch2 | host4 | 84.329 | 204.329 | 1284 | 1269 |
| switch2 | host5 | 84.329 | 204.329 | 1284 | 1269 |
| switch2 | lo | 84.329 | 204.329 | 4 | 4 |
| switch2 | mgmt | 84.329 | 204.329 | 2126 | 1447 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 204.329 | 234.329 | 532 | 365 |
| switch1 | ether2 | 204.329 | 234.329 | 113 | 84 |
| switch1 | ether3 | 204.329 | 234.329 | 36 | 353 |
| switch1 | ether4 | 204.329 | 234.329 | 67 | 32 |
| switch1 | ether5 | 204.329 | 234.329 | 360 | 30 |
| switch1 | ether6 | 204.329 | 234.329 | 322 | 318 |
| switch1 | ether7 | 204.329 | 234.329 | 322 | 318 |
| switch1 | bond-vrrp-backup | 204.329 | 234.329 | 67 | 32 |
| switch1 | bond-vrrp-primary | 204.329 | 234.329 | 36 | 353 |
| switch1 | bridge | 204.329 | 234.329 | 0 | 3 |
| switch1 | host3 | 204.329 | 234.329 | 360 | 30 |
| switch1 | host4 | 204.329 | 234.329 | 322 | 318 |
| switch1 | host5 | 204.329 | 234.329 | 322 | 318 |
| switch1 | lo | 204.329 | 234.329 | 1 | 1 |
| switch1 | mgmt | 204.329 | 234.329 | 534 | 366 |
| switch2 | ether1 | 204.329 | 234.329 | 527 | 355 |
| switch2 | ether2 | 204.329 | 234.329 | 84 | 113 |
| switch2 | ether3 | 204.329 | 234.329 | 324 | 34 |
| switch2 | ether4 | 204.329 | 234.329 | 37 | 32 |
| switch2 | ether5 | 204.329 | 234.329 | 41 | 318 |
| switch2 | ether6 | 204.329 | 234.329 | 320 | 317 |
| switch2 | ether7 | 204.329 | 234.329 | 320 | 317 |
| switch2 | bond-vrrp-backup | 204.329 | 234.329 | 37 | 32 |
| switch2 | bond-vrrp-primary | 204.329 | 234.329 | 324 | 34 |
| switch2 | bridge | 204.329 | 234.329 | 0 | 3 |
| switch2 | host3 | 204.329 | 234.329 | 41 | 318 |
| switch2 | host4 | 204.329 | 234.329 | 320 | 317 |
| switch2 | host5 | 204.329 | 234.329 | 320 | 317 |
| switch2 | lo | 204.329 | 234.329 | 1 | 1 |
| switch2 | mgmt | 204.329 | 234.329 | 529 | 356 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 1061 samples, 0 unreachable, longest interval 22.6573 s.
- host5 · 1061 samples, 0 unreachable, longest interval 22.6528 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.171 | 3.831 | 42 | 46 |
| host4 | eth2 | -0.171 | 3.831 | 42 | 47 |
| host5 | eth1 | -0.171 | 3.831 | 42 | 46 |
| host5 | eth2 | -0.171 | 3.831 | 42 | 46 |

**Steady traffic on the primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.831 | 13.837 | 107 | 106 |
| host4 | eth2 | 3.831 | 13.837 | 106 | 105 |
| host5 | eth1 | 3.831 | 13.837 | 107 | 106 |
| host5 | eth2 | 3.831 | 13.837 | 106 | 105 |

**Power off the VRRP primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.837 | 34.446 | 218 | 223 |
| host4 | eth2 | 13.837 | 34.446 | 217 | 222 |
| host5 | eth1 | 13.837 | 34.445 | 218 | 223 |
| host5 | eth2 | 13.837 | 34.445 | 217 | 222 |

**Steady traffic on the backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 34.446 | 44.450 | 106 | 105 |
| host4 | eth2 | 34.446 | 44.450 | 106 | 105 |
| host5 | eth1 | 34.445 | 44.450 | 106 | 105 |
| host5 | eth2 | 34.445 | 44.450 | 106 | 105 |

**Restore power to the VRRP primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 44.450 | 84.313 | 423 | 426 |
| host4 | eth2 | 44.450 | 84.313 | 422 | 425 |
| host5 | eth1 | 44.450 | 84.309 | 423 | 426 |
| host5 | eth2 | 44.450 | 84.309 | 422 | 425 |

**After the primary preempts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 84.313 | 204.364 | 1271 | 1284 |
| host4 | eth2 | 84.313 | 204.364 | 1270 | 1283 |
| host5 | eth1 | 84.309 | 204.364 | 1271 | 1284 |
| host5 | eth2 | 84.309 | 204.364 | 1270 | 1283 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 204.364 | 234.377 | 318 | 322 |
| host4 | eth2 | 204.364 | 234.377 | 318 | 322 |
| host5 | eth1 | 204.364 | 234.377 | 318 | 322 |
| host5 | eth2 | 204.364 | 234.377 | 318 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.159 | test | primary-failover started in lab small-rstp-vrrp |
| -0.574 | state | lab state before the test, try 1: pass |
| -0.539 | switch1 log | script,info networka primary-failover start |
| -0.497 | switch2 log | script,info networka primary-failover start |
| -0.462 | vrrp-backup log | script,info networka primary-failover start |
| -0.435 | vrrp-primary log | script,info networka primary-failover start |
| -0.433 | switch log | marker 'networka primary-failover start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.172 | state | check before the steps: pass |
| -0.172 | state | All four CHRs run the selected RouterOS build. pass |
| -0.172 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.172 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.172 | state | Both peers use the selected fallback setting. pass |
| -0.172 | state | The two router bonds can collect and distribute on both members. pass |
| -0.172 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.172 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.172 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.172 | state | watching MLAG state on switch1, switch2 |
| -0.172 | state | watching host bonds on host4, host5 |
| -0.172 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.171 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.171 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.171 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:b4:05 |
| -0.171 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:b4:05 |
| -0.171 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:b4:06 |
| -0.171 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:b4:06 |
| -0.170 | vrrp-primary VRRP | master (read ended at -0.127 s) |
| -0.170 | vrrp-backup VRRP | backup (read ended at -0.137 s) |
| -0.059 | capture | started at host3:bond0 |
| -0.059 | capture | started at host4:bond0 |
| -0.059 | capture | started at host4:eth1 |
| -0.059 | capture | started at host4:eth2 |
| -0.059 | capture | started at host5:bond0 |
| -0.059 | capture | started at host5:eth1 |
| -0.059 | capture | started at host5:eth2 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch1:eth2 |
| -0.059 | capture | started at switch1:eth3 |
| -0.059 | capture | started at switch2:eth1 |
| -0.059 | capture | started at switch2:eth2 |
| -0.059 | capture | started at switch2:eth3 |
| -0.006 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.942 | quiet window | clean |
| 3.942 | step | Steady traffic on the primary |
| 13.942 | step | Power off the VRRP primary |
| 14.179 | power | cutting power to vrrp-primary |
| 14.225 | switch1 log | interface,info bond-vrrp-primary link down |
| 14.225 | switch2 log | interface,info bond-vrrp-primary link down |
| 14.248 | virtual-address | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.809 s, reply absent at source; lost requests seen at host4:eth1 0 of 26, host4:eth2 0 of 26, host5:eth1 0 of 26, host5:eth2 0 of 26; lost replies seen at host4:eth1 0 of 26, host4:eth2 0 of 26, host5:eth1 0 of 26, host5:eth2 0 of 26 |
| 14.330 | vrrp-primary VRRP | unreachable: Device did not acknowledge the command (read ended at 67.225 s) |
| 14.530 | power | vrrp-primary off and all data cables down |
| 14.726 | switch2 log | interface,info ether3 link down |
| 14.983 | switch1 log | interface,info ether3 link down |
| 16.872 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 17.330 | vrrp-backup VRRP | master (read ended at 17.373 s) |
| 34.560 | state | Power off the VRRP primary pass |
| 34.560 | step | Steady traffic on the backup |
| 44.560 | step | Restore power to the VRRP primary |
| 44.598 | power | restoring power to vrrp-primary |
| 44.804 | switch2 log | interface,info bond-vrrp-primary link up |
| 44.805 | switch1 log | interface,info bond-vrrp-primary link up |
| 44.809 | switch1 log | bridge,stp bond-vrrp-primary:0  becomes Designated |
| 44.809 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_SYNCED |
| 44.809 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_LEARN |
| 44.809 | switch1 log | bridge,stp bond-vrrp-primary:0  learning |
| 44.809 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_FORWARD |
| 44.809 | switch1 log | bridge,stp bond-vrrp-primary:0  forwarding |
| 44.809 | switch2 log | bridge,stp bond-vrrp-primary:0  becomes Designated |
| 44.809 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_SYNCED |
| 44.809 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_LEARN |
| 44.809 | switch2 log | bridge,stp bond-vrrp-primary:0  learning |
| 44.809 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_FORWARD |
| 44.809 | switch2 log | bridge,stp bond-vrrp-primary:0  forwarding |
| 44.828 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 44.830 | vrrp-backup VRRP | backup (read ended at 67.442 s) |
| 44.985 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 61.095 | vrrp-primary log | vrrp,info vrrp-lan now MASTER, master down timer |
| 61.096 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 67.330 | vrrp-primary VRRP | master (read ended at 67.537 s) |
| 67.582 | power | vrrp-primary running and all data cables up |
| 74.438 | recovery | full lab state after the power loss of vrrp-primary: pass |
| 84.438 | step | After the primary preempts |
| 204.439 | step | Final observation |
| 234.483 | state | Final observation pass |
| 234.484 | state | MLAG-state sampling stopped |
| 234.484 | state | host-bond sampling stopped |
| 234.484 | state | VRRP sampling stopped |
| 234.484 | steps | last step ended |
| 235.357 | state | check after the steps: pass |
| 235.357 | state | All four CHRs run the selected RouterOS build. pass |
| 235.357 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 235.357 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 235.357 | state | Both peers use the selected fallback setting. pass |
| 235.357 | state | The two router bonds can collect and distribute on both members. pass |
| 235.357 | state | Both bond members of all three hosts can collect and distribute. pass |
| 235.357 | state | The primary owns the VRRP address and the backup is ready. pass |
| 235.357 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 235.358 | streams | measurement ended; captures wait for final replies |
| 235.871 | stopped | captures and streams stopped |
| 235.909 | switch1 log | script,info networka primary-failover end |
| 235.942 | switch2 log | script,info networka primary-failover end |
| 235.969 | vrrp-backup log | script,info networka primary-failover end |
| 236.004 | vrrp-primary log | script,info networka primary-failover end |
| 236.004 | switch log | marker 'networka primary-failover end' written on switch1, switch2, vrrp-backup, vrrp-primary |
