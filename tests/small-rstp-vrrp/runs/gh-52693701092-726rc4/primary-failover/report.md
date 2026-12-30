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
| Power off the VRRP primary | host3:bond0 → 10.0.20.254 | 4 s | 27 at one ping every 100 ms | 2.70401 to 2.91299 s | pass |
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

- Data cables lost carrier and the guest was paused for 30.082 s.
- The new boot was detected at +28.079 s, with all lab checks passing at +29.869 s after power-on dispatch, against a 180 s recovery deadline.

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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.297045 | 13.297029 | 13.297029 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.297053 | 13.297028 | 13.297028 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 10 | 4.452282 | 13.461122 | 13.461122 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | -0.000962 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 10 | 4.452553 | 13.461381 | 13.461381 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | — | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 10 | 4.45251 | 13.461345 | 13.461345 | pass |

## Frame counts · Steady traffic on the backup

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 35.296881 | 44.297233 | 44.297233 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 35.296872 | 44.297237 | 44.297237 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 13.461122 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | -0.000962 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 10 | 35.090322 | 44.099261 | 44.099261 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 0 | — | — | 31.495405 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 10 | 35.090554 | 44.099421 | 44.099421 | pass |

## Frame counts · After the primary preempts

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 576 | 85.296574 | 204.307639 | 204.307639 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 576 | 85.296567 | 204.307632 | 204.307632 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 128 | 85.071591 | 204.189842 | 204.189842 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 12 | 93.959298 | 202.182867 | 202.182867 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 124 | 85.0718 | 204.190314 | 204.190314 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 8 | 112.18281 | 202.183396 | 202.183396 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 136 | 85.071771 | 204.190269 | 204.190269 | pass |

## Frame counts · Final observation

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 205.297107 | 234.30745 | 234.30745 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 205.297101 | 234.307447 | 234.307447 | pass |
| switch1:eth2 | eth.src == 00:00:5e:00:01:14 | 32 | 205.190915 | 234.219437 | 234.219437 | pass |
| switch2:eth2 | eth.src == 00:00:5e:00:01:14 | 3 | 218.887365 | 232.182402 | 232.182402 | pass |
| switch1:eth3 | eth.src == 00:00:5e:00:01:14 | 31 | 205.191119 | 234.219661 | 234.219661 | pass |
| switch2:eth3 | eth.src == 00:00:5e:00:01:14 | 2 | 232.182685 | 232.182694 | 232.182694 | pass |
| host3:bond0 | eth.src == 00:00:5e:00:01:14 | 34 | 205.19108 | 234.219622 | 234.219622 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 1140 frames (570 from 52:54:00:08:db:01, 570 from 52:54:00:5c:24:01), most in 10 s: 62, from 14.2968 s (Power off the VRRP primary), most in 1 s: 16 · pass.
- switch2:eth1 · 1140 frames (570 from 52:54:00:08:db:01, 570 from 52:54:00:5c:24:01), most in 10 s: 62, from 14.2968 s (Power off the VRRP primary), most in 1 s: 16 · pass.

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 365 samples, 1 unreachable, longest interval 53 s.
- vrrp-backup · 426 samples, 0 unreachable, longest interval 22.5002 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 426 samples, 0 unreachable, longest interval 22.5 s.
- switch2 · 426 samples, 0 unreachable, longest interval 22.5 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Power off the VRRP primary**: first state other than connected: none; first unreachable sample: none; traffic back: host4-to-host5-via-switch1 no outage, host4-to-host5-via-switch2 no outage, virtual-address at 17.055 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).
- **Restore power to the VRRP primary**: first state other than connected: none; first unreachable sample: none; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.328 | 3.672 | 195 | 143 |
| switch1 | ether2 | -0.328 | 3.672 | 52 | 37 |
| switch1 | ether3 | -0.328 | 3.672 | 20 | 64 |
| switch1 | ether4 | -0.328 | 3.672 | 31 | 12 |
| switch1 | ether5 | -0.328 | 3.672 | 69 | 13 |
| switch1 | ether6 | -0.328 | 3.672 | 50 | 47 |
| switch1 | ether7 | -0.328 | 3.672 | 50 | 47 |
| switch1 | bond-vrrp-backup | -0.328 | 3.672 | 31 | 12 |
| switch1 | bond-vrrp-primary | -0.328 | 3.672 | 20 | 64 |
| switch1 | bridge | -0.328 | 3.672 | 0 | 3 |
| switch1 | host3 | -0.328 | 3.672 | 69 | 13 |
| switch1 | host4 | -0.328 | 3.672 | 50 | 47 |
| switch1 | host5 | -0.328 | 3.672 | 50 | 47 |
| switch1 | lo | -0.328 | 3.672 | 1 | 1 |
| switch1 | mgmt | -0.328 | 3.672 | 199 | 139 |
| switch2 | ether1 | -0.328 | 3.672 | 184 | 141 |
| switch2 | ether2 | -0.328 | 3.672 | 37 | 51 |
| switch2 | ether3 | -0.328 | 3.672 | 55 | 16 |
| switch2 | ether4 | -0.328 | 3.672 | 22 | 12 |
| switch2 | ether5 | -0.328 | 3.672 | 24 | 45 |
| switch2 | ether6 | -0.328 | 3.672 | 50 | 45 |
| switch2 | ether7 | -0.328 | 3.672 | 50 | 45 |
| switch2 | bond-vrrp-backup | -0.328 | 3.672 | 22 | 12 |
| switch2 | bond-vrrp-primary | -0.328 | 3.672 | 55 | 16 |
| switch2 | bridge | -0.328 | 3.672 | 0 | 3 |
| switch2 | host3 | -0.328 | 3.672 | 24 | 45 |
| switch2 | host4 | -0.328 | 3.672 | 50 | 45 |
| switch2 | host5 | -0.328 | 3.672 | 50 | 45 |
| switch2 | lo | -0.328 | 3.672 | 1 | 1 |
| switch2 | mgmt | -0.328 | 3.672 | 186 | 136 |

**Steady traffic on the primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.672 | 13.672 | 170 | 119 |
| switch1 | ether2 | 3.672 | 13.672 | 34 | 22 |
| switch1 | ether3 | 3.672 | 13.672 | 9 | 103 |
| switch1 | ether4 | 3.672 | 13.672 | 18 | 8 |
| switch1 | ether5 | 3.672 | 13.672 | 104 | 10 |
| switch1 | ether6 | 3.672 | 13.672 | 96 | 96 |
| switch1 | ether7 | 3.672 | 13.672 | 96 | 96 |
| switch1 | bond-vrrp-backup | 3.672 | 13.672 | 18 | 8 |
| switch1 | bond-vrrp-primary | 3.672 | 13.672 | 9 | 103 |
| switch1 | host3 | 3.672 | 13.672 | 115 | 11 |
| switch1 | host4 | 3.672 | 13.672 | 106 | 107 |
| switch1 | host5 | 3.672 | 13.672 | 106 | 107 |
| switch1 | mgmt | 3.672 | 13.672 | 186 | 130 |
| switch2 | ether1 | 3.672 | 13.672 | 183 | 126 |
| switch2 | ether2 | 3.672 | 13.672 | 24 | 37 |
| switch2 | ether3 | 3.672 | 13.672 | 105 | 9 |
| switch2 | ether4 | 3.672 | 13.672 | 9 | 9 |
| switch2 | ether5 | 3.672 | 13.672 | 9 | 106 |
| switch2 | ether6 | 3.672 | 13.672 | 105 | 106 |
| switch2 | ether7 | 3.672 | 13.672 | 105 | 106 |
| switch2 | bond-vrrp-backup | 3.672 | 13.672 | 9 | 9 |
| switch2 | bond-vrrp-primary | 3.672 | 13.672 | 105 | 9 |
| switch2 | host3 | 3.672 | 13.672 | 9 | 106 |
| switch2 | host4 | 3.672 | 13.672 | 105 | 106 |
| switch2 | host5 | 3.672 | 13.672 | 105 | 106 |
| switch2 | mgmt | 3.672 | 13.672 | 183 | 126 |

**Power off the VRRP primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.672 | 34.672 | 409 | 283 |
| switch1 | ether2 | 13.672 | 34.672 | 101 | 100 |
| switch1 | ether3 | 13.672 | 34.672 | 2 | 18 |
| switch1 | ether4 | 13.672 | 34.672 | 31 | 229 |
| switch1 | ether5 | 13.672 | 34.672 | 246 | 23 |
| switch1 | ether6 | 13.672 | 34.672 | 238 | 234 |
| switch1 | ether7 | 13.672 | 34.672 | 238 | 234 |
| switch1 | bond-vrrp-backup | 13.672 | 34.672 | 31 | 229 |
| switch1 | bond-vrrp-primary | 13.672 | 34.672 | 2 | 18 |
| switch1 | bridge | 13.672 | 34.672 | 0 | 3 |
| switch1 | host3 | 13.672 | 34.672 | 235 | 22 |
| switch1 | host4 | 13.672 | 34.672 | 228 | 223 |
| switch1 | host5 | 13.672 | 34.672 | 228 | 223 |
| switch1 | lo | 13.672 | 34.672 | 1 | 1 |
| switch1 | mgmt | 13.672 | 34.672 | 393 | 273 |
| switch2 | ether1 | 13.672 | 34.672 | 392 | 275 |
| switch2 | ether2 | 13.672 | 34.672 | 98 | 98 |
| switch2 | ether3 | 13.672 | 34.672 | 7 | 0 |
| switch2 | ether4 | 13.672 | 34.672 | 221 | 33 |
| switch2 | ether5 | 13.672 | 34.672 | 36 | 223 |
| switch2 | ether6 | 13.672 | 34.672 | 226 | 222 |
| switch2 | ether7 | 13.672 | 34.672 | 226 | 222 |
| switch2 | bond-vrrp-backup | 13.672 | 34.672 | 221 | 33 |
| switch2 | bond-vrrp-primary | 13.672 | 34.672 | 7 | 0 |
| switch2 | bridge | 13.672 | 34.672 | 0 | 3 |
| switch2 | host3 | 13.672 | 34.672 | 36 | 223 |
| switch2 | host4 | 13.672 | 34.672 | 226 | 222 |
| switch2 | host5 | 13.672 | 34.672 | 226 | 222 |
| switch2 | lo | 13.672 | 34.672 | 1 | 1 |
| switch2 | mgmt | 13.672 | 34.672 | 393 | 276 |

**Steady traffic on the backup**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.672 | 44.672 | 163 | 111 |
| switch1 | ether2 | 34.672 | 44.672 | 29 | 20 |
| switch1 | ether4 | 34.672 | 44.672 | 8 | 103 |
| switch1 | ether5 | 34.672 | 44.672 | 103 | 9 |
| switch1 | ether6 | 34.672 | 44.672 | 94 | 95 |
| switch1 | ether7 | 34.672 | 44.672 | 94 | 95 |
| switch1 | bond-vrrp-backup | 34.672 | 44.672 | 8 | 103 |
| switch1 | host3 | 34.672 | 44.672 | 115 | 10 |
| switch1 | host4 | 34.672 | 44.672 | 105 | 106 |
| switch1 | host5 | 34.672 | 44.672 | 105 | 106 |
| switch1 | mgmt | 34.672 | 44.672 | 183 | 122 |
| switch2 | ether1 | 34.672 | 44.672 | 178 | 123 |
| switch2 | ether2 | 34.672 | 44.672 | 24 | 34 |
| switch2 | ether4 | 34.672 | 44.672 | 105 | 9 |
| switch2 | ether5 | 34.672 | 44.672 | 9 | 106 |
| switch2 | ether6 | 34.672 | 44.672 | 105 | 106 |
| switch2 | ether7 | 34.672 | 44.672 | 105 | 106 |
| switch2 | bond-vrrp-backup | 34.672 | 44.672 | 105 | 9 |
| switch2 | host3 | 34.672 | 44.672 | 9 | 106 |
| switch2 | host4 | 34.672 | 44.672 | 105 | 106 |
| switch2 | host5 | 34.672 | 44.672 | 105 | 106 |
| switch2 | mgmt | 34.672 | 44.672 | 178 | 123 |

**Restore power to the VRRP primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.672 | 84.172 | 423 | 282 |
| switch1 | ether2 | 44.672 | 84.172 | 178 | 121 |
| switch1 | ether3 | 44.672 | 84.172 | 71 | 295 |
| switch1 | ether4 | 44.672 | 84.172 | 94 | 240 |
| switch1 | ether5 | 44.672 | 84.172 | 502 | 41 |
| switch1 | ether6 | 44.672 | 84.172 | 427 | 424 |
| switch1 | ether7 | 44.672 | 84.172 | 427 | 424 |
| switch1 | bond-vrrp-backup | 44.672 | 84.172 | 94 | 240 |
| switch1 | bond-vrrp-primary | 44.672 | 84.172 | 71 | 295 |
| switch1 | bridge | 44.672 | 84.172 | 0 | 3 |
| switch1 | host3 | 44.672 | 84.172 | 490 | 40 |
| switch1 | host4 | 44.672 | 84.172 | 416 | 413 |
| switch1 | host5 | 44.672 | 84.172 | 416 | 413 |
| switch1 | lo | 44.672 | 84.172 | 1 | 1 |
| switch1 | mgmt | 44.672 | 84.172 | 404 | 266 |
| switch2 | ether1 | 44.672 | 84.172 | 406 | 274 |
| switch2 | ether2 | 44.672 | 84.172 | 117 | 173 |
| switch2 | ether3 | 44.672 | 84.172 | 264 | 45 |
| switch2 | ether4 | 44.672 | 84.172 | 220 | 45 |
| switch2 | ether5 | 44.672 | 84.172 | 62 | 413 |
| switch2 | ether6 | 44.672 | 84.172 | 415 | 412 |
| switch2 | ether7 | 44.672 | 84.172 | 415 | 412 |
| switch2 | bond-vrrp-backup | 44.672 | 84.172 | 220 | 45 |
| switch2 | bond-vrrp-primary | 44.672 | 84.172 | 264 | 45 |
| switch2 | bridge | 44.672 | 84.172 | 0 | 3 |
| switch2 | host3 | 44.672 | 84.172 | 62 | 413 |
| switch2 | host4 | 44.672 | 84.172 | 415 | 412 |
| switch2 | host5 | 44.672 | 84.172 | 415 | 412 |
| switch2 | lo | 44.672 | 84.172 | 1 | 1 |
| switch2 | mgmt | 44.672 | 84.172 | 407 | 269 |

**After the primary preempts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 84.172 | 204.172 | 2156 | 1471 |
| switch1 | ether2 | 84.172 | 204.172 | 455 | 337 |
| switch1 | ether3 | 84.172 | 204.172 | 148 | 1413 |
| switch1 | ether4 | 84.172 | 204.172 | 265 | 125 |
| switch1 | ether5 | 84.172 | 204.172 | 1437 | 123 |
| switch1 | ether6 | 84.172 | 204.172 | 1284 | 1271 |
| switch1 | ether7 | 84.172 | 204.172 | 1284 | 1271 |
| switch1 | bond-vrrp-backup | 84.172 | 204.172 | 265 | 125 |
| switch1 | bond-vrrp-primary | 84.172 | 204.172 | 148 | 1413 |
| switch1 | bridge | 84.172 | 204.172 | 0 | 12 |
| switch1 | host3 | 84.172 | 204.172 | 1437 | 123 |
| switch1 | host4 | 84.172 | 204.172 | 1284 | 1271 |
| switch1 | host5 | 84.172 | 204.172 | 1284 | 1271 |
| switch1 | lo | 84.172 | 204.172 | 4 | 4 |
| switch1 | mgmt | 84.172 | 204.172 | 2164 | 1478 |
| switch2 | ether1 | 84.172 | 204.172 | 2148 | 1510 |
| switch2 | ether2 | 84.172 | 204.172 | 337 | 455 |
| switch2 | ether3 | 84.172 | 204.172 | 1299 | 138 |
| switch2 | ether4 | 84.172 | 204.172 | 150 | 125 |
| switch2 | ether5 | 84.172 | 204.172 | 166 | 1274 |
| switch2 | ether6 | 84.172 | 204.172 | 1282 | 1269 |
| switch2 | ether7 | 84.172 | 204.172 | 1282 | 1269 |
| switch2 | bond-vrrp-backup | 84.172 | 204.172 | 150 | 125 |
| switch2 | bond-vrrp-primary | 84.172 | 204.172 | 1299 | 138 |
| switch2 | bridge | 84.172 | 204.172 | 0 | 12 |
| switch2 | host3 | 84.172 | 204.172 | 166 | 1274 |
| switch2 | host4 | 84.172 | 204.172 | 1282 | 1269 |
| switch2 | host5 | 84.172 | 204.172 | 1282 | 1269 |
| switch2 | lo | 84.172 | 204.172 | 4 | 4 |
| switch2 | mgmt | 84.172 | 204.172 | 2156 | 1517 |

**Final observation**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 204.172 | 234.172 | 534 | 370 |
| switch1 | ether2 | 204.172 | 234.172 | 114 | 84 |
| switch1 | ether3 | 204.172 | 234.172 | 36 | 352 |
| switch1 | ether4 | 204.172 | 234.172 | 66 | 31 |
| switch1 | ether5 | 204.172 | 234.172 | 359 | 30 |
| switch1 | ether6 | 204.172 | 234.172 | 321 | 318 |
| switch1 | ether7 | 204.172 | 234.172 | 322 | 317 |
| switch1 | bond-vrrp-backup | 204.172 | 234.172 | 66 | 31 |
| switch1 | bond-vrrp-primary | 204.172 | 234.172 | 36 | 352 |
| switch1 | bridge | 204.172 | 234.172 | 0 | 3 |
| switch1 | host3 | 204.172 | 234.172 | 359 | 30 |
| switch1 | host4 | 204.172 | 234.172 | 321 | 318 |
| switch1 | host5 | 204.172 | 234.172 | 322 | 317 |
| switch1 | lo | 204.172 | 234.172 | 1 | 1 |
| switch1 | mgmt | 204.172 | 234.172 | 536 | 372 |
| switch2 | ether1 | 204.172 | 234.172 | 535 | 378 |
| switch2 | ether2 | 204.172 | 234.172 | 84 | 114 |
| switch2 | ether3 | 204.172 | 234.172 | 324 | 34 |
| switch2 | ether4 | 204.172 | 234.172 | 37 | 31 |
| switch2 | ether5 | 204.172 | 234.172 | 42 | 318 |
| switch2 | ether6 | 204.172 | 234.172 | 322 | 318 |
| switch2 | ether7 | 204.172 | 234.172 | 322 | 318 |
| switch2 | bond-vrrp-backup | 204.172 | 234.172 | 37 | 31 |
| switch2 | bond-vrrp-primary | 204.172 | 234.172 | 324 | 34 |
| switch2 | bridge | 204.172 | 234.172 | 0 | 3 |
| switch2 | host3 | 204.172 | 234.172 | 42 | 318 |
| switch2 | host4 | 204.172 | 234.172 | 322 | 318 |
| switch2 | host5 | 204.172 | 234.172 | 322 | 318 |
| switch2 | lo | 204.172 | 234.172 | 1 | 1 |
| switch2 | mgmt | 204.172 | 234.172 | 537 | 380 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 1063 samples, 0 unreachable, longest interval 22.5834 s.
- host5 · 1063 samples, 0 unreachable, longest interval 22.5832 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.126 | 3.876 | 42 | 47 |
| host4 | eth2 | -0.126 | 3.876 | 42 | 42 |
| host5 | eth1 | -0.127 | 3.875 | 42 | 47 |
| host5 | eth2 | -0.127 | 3.875 | 42 | 42 |

**Steady traffic on the primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.876 | 13.881 | 106 | 106 |
| host4 | eth2 | 3.876 | 13.881 | 105 | 105 |
| host5 | eth1 | 3.875 | 13.880 | 106 | 106 |
| host5 | eth2 | 3.875 | 13.880 | 105 | 105 |

**Power off the VRRP primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.881 | 34.691 | 222 | 226 |
| host4 | eth2 | 13.881 | 34.691 | 221 | 225 |
| host5 | eth1 | 13.880 | 34.690 | 222 | 226 |
| host5 | eth2 | 13.880 | 34.690 | 221 | 225 |

**Steady traffic on the backup**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 34.691 | 44.695 | 106 | 105 |
| host4 | eth2 | 34.691 | 44.695 | 106 | 105 |
| host5 | eth1 | 34.690 | 44.695 | 106 | 105 |
| host5 | eth2 | 34.690 | 44.695 | 106 | 105 |

**Restore power to the VRRP primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 44.695 | 84.487 | 421 | 424 |
| host4 | eth2 | 44.695 | 84.487 | 420 | 423 |
| host5 | eth1 | 44.695 | 84.487 | 421 | 424 |
| host5 | eth2 | 44.695 | 84.487 | 420 | 423 |

**After the primary preempts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 84.487 | 204.545 | 1272 | 1285 |
| host4 | eth2 | 84.487 | 204.545 | 1271 | 1284 |
| host5 | eth1 | 84.487 | 204.545 | 1272 | 1285 |
| host5 | eth2 | 84.487 | 204.545 | 1271 | 1284 |

**Final observation**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 204.545 | 234.559 | 317 | 320 |
| host4 | eth2 | 204.545 | 234.559 | 316 | 321 |
| host5 | eth1 | 204.545 | 234.559 | 316 | 321 |
| host5 | eth2 | 204.545 | 234.559 | 316 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.382 | test | primary-failover started in lab small-rstp-vrrp |
| -0.718 | state | lab state before the test, try 1: pass |
| -0.692 | switch1 log | script,info networka primary-failover start |
| -0.665 | switch2 log | script,info networka primary-failover start |
| -0.641 | vrrp-backup log | script,info networka primary-failover start |
| -0.605 | vrrp-primary log | script,info networka primary-failover start |
| -0.596 | switch log | marker 'networka primary-failover start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.329 | state | check before the steps: pass |
| -0.329 | state | All four CHRs run the selected RouterOS build. pass |
| -0.329 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.329 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.329 | state | Both peers use the selected fallback setting. pass |
| -0.329 | state | The two router bonds can collect and distribute on both members. pass |
| -0.329 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.329 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.329 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.329 | state | watching MLAG state on switch1, switch2 |
| -0.328 | state | watching host bonds on host4, host5 |
| -0.328 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.328 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.328 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.327 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5c:24:05 |
| -0.327 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5c:24:05 |
| -0.327 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5c:24:06 |
| -0.327 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5c:24:06 |
| -0.326 | vrrp-primary VRRP | master (read ended at -0.282 s) |
| -0.326 | vrrp-backup VRRP | backup (read ended at -0.282 s) |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host4:bond0 |
| -0.061 | capture | started at host4:eth1 |
| -0.061 | capture | started at host4:eth2 |
| -0.061 | capture | started at host5:bond0 |
| -0.061 | capture | started at host5:eth1 |
| -0.061 | capture | started at host5:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch1:eth2 |
| -0.061 | capture | started at switch1:eth3 |
| -0.061 | capture | started at switch2:eth1 |
| -0.061 | capture | started at switch2:eth2 |
| -0.061 | capture | started at switch2:eth3 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.981 | quiet window | clean |
| 3.981 | step | Steady traffic on the primary |
| 13.981 | step | Power off the VRRP primary |
| 14.246 | power | cutting power to vrrp-primary |
| 14.333 | switch1 log | interface,info bond-vrrp-primary link down |
| 14.334 | switch2 log | interface,info bond-vrrp-primary link down |
| 14.351 | virtual-address | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.913 s, reply absent at source; lost requests seen at host4:eth1 0 of 27, host4:eth2 0 of 27, host5:eth1 0 of 27, host5:eth2 0 of 27; lost replies seen at host4:eth1 0 of 27, host4:eth2 0 of 27, host5:eth1 0 of 27, host5:eth2 0 of 27 |
| 14.429 | switch2 log | interface,info ether3 link down |
| 14.668 | power | vrrp-primary off and all data cables down |
| 14.674 | vrrp-primary VRRP | unreachable: Device did not acknowledge the command (read ended at 67.350 s) |
| 14.867 | switch1 log | interface,info ether3 link down |
| 17.064 | vrrp-backup log | vrrp,info vrrp-lan now MASTER, master down timer |
| 17.174 | vrrp-backup VRRP | master (read ended at 17.217 s) |
| 34.698 | state | Power off the VRRP primary pass |
| 34.698 | step | Steady traffic on the backup |
| 44.698 | step | Restore power to the VRRP primary |
| 44.750 | power | restoring power to vrrp-primary |
| 45.022 | switch2 log | interface,info bond-vrrp-primary link up |
| 45.023 | switch1 log | interface,info bond-vrrp-primary link up |
| 45.025 | switch2 log | bridge,stp bond-vrrp-primary:0  becomes Designated |
| 45.025 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_SYNCED |
| 45.025 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_LEARN |
| 45.025 | switch2 log | bridge,stp bond-vrrp-primary:0  learning |
| 45.025 | switch2 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_FORWARD |
| 45.025 | switch2 log | bridge,stp bond-vrrp-primary:0  forwarding |
| 45.026 | switch1 log | bridge,stp bond-vrrp-primary:0  becomes Designated |
| 45.026 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_SYNCED |
| 45.026 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_LEARN |
| 45.026 | switch1 log | bridge,stp bond-vrrp-primary:0  learning |
| 45.026 | switch1 log | bridge,stp,debug bond-vrrp-primary:0  role transition DESIGNATED\_FORWARD |
| 45.026 | switch1 log | bridge,stp bond-vrrp-primary:0  forwarding |
| 45.174 | vrrp-backup VRRP | backup (read ended at 67.671 s) |
| 45.431 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 45.873 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 56.174 | vrrp-primary log | system,error,critical login failure for user admin from fe80::5054:1ff:fe4a:ce00 via rest-api |
| 62.054 | vrrp-primary log | vrrp,info vrrp-lan now MASTER, master down timer |
| 62.055 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP, got higher priority 200 from 10.0.20.101 |
| 67.674 | vrrp-primary VRRP | master (read ended at 67.902 s) |
| 67.795 | power | vrrp-primary running and all data cables up |
| 74.619 | recovery | full lab state after the power loss of vrrp-primary: pass |
| 84.620 | step | After the primary preempts |
| 204.620 | step | Final observation |
| 234.656 | state | Final observation pass |
| 234.657 | state | MLAG-state sampling stopped |
| 234.657 | state | host-bond sampling stopped |
| 234.657 | state | VRRP sampling stopped |
| 234.657 | steps | last step ended |
| 235.535 | state | check after the steps: pass |
| 235.535 | state | All four CHRs run the selected RouterOS build. pass |
| 235.535 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 235.535 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| 235.535 | state | Both peers use the selected fallback setting. pass |
| 235.535 | state | The two router bonds can collect and distribute on both members. pass |
| 235.535 | state | Both bond members of all three hosts can collect and distribute. pass |
| 235.535 | state | The primary owns the VRRP address and the backup is ready. pass |
| 235.535 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| 235.535 | streams | measurement ended; captures wait for final replies |
| 236.052 | stopped | captures and streams stopped |
| 236.074 | switch1 log | script,info networka primary-failover end |
| 236.100 | switch2 log | script,info networka primary-failover end |
| 236.140 | vrrp-backup log | script,info networka primary-failover end |
| 236.175 | vrrp-primary log | script,info networka primary-failover end |
| 236.180 | switch log | marker 'networka primary-failover end' written on switch1, switch2, vrrp-backup, vrrp-primary |
