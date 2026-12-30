# PASS — sequential-move

Move one source MAC from host1 to host2 on separate MLAG bonds without overlapping transmissions. Measure sync traffic and independent pings.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline before either shared MAC sender starts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline before either shared MAC sender starts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Learn the MAC on host1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Learn the MAC on host1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the old location during a silent interval | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the old location during a silent interval | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Move the MAC to host2 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Move the MAC to host2 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, first 10 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, first 10 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Learn the MAC on host1 state** · pass
- Both peers learned the source on the first bond. · pass

**Verify the old location during a silent interval state** · pass
- Both peers learned the source on the first bond. · pass

**Move the MAC to host2 state** · pass
- Both peers learned the source on the second bond. · pass

**Both shared MAC senders are silent, next 120 s state** · pass
- Both peers learned the source on the second bond. · pass

**Both shared MAC senders are silent, last 30 s state** · pass
- Both peers learned the source on the second bond. · pass

**quiet window** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Learn the MAC on host1

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth2 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.
- switch2:eth2 · 12 flows, 96 packets, 1056 UDP payload bytes, 100%.

## Move the MAC to host2

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.
- switch2:eth3 · 175 flows, 1400 packets, 15400 UDP payload bytes, 100%.

## Path check · Baseline before either shared MAC sender starts

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 96 of 96 delivered pings.

## Frame counts · Baseline before either shared MAC sender starts

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.179006 | 13.188713 | 13.188713 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.17902 | 13.188717 | 13.188717 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Learn the MAC on host1

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 96 | 13.81251 | 14.770605 | 14.770605 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth1 | eth.type == 0x88b5 | 8 | 13.812758 | 14.809764 | 14.809764 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 8 | 13.812752 | 14.809768 | 14.809768 | pass |

## Frame counts · Verify the old location during a silent interval

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 8 | 15.810403 | 16.188578 | 16.188578 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 8 | 15.810397 | 16.188583 | 16.188583 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.770605 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Move the MAC to host2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.770605 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 16.829586 | 30.941455 | 30.941455 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 70 | 16.829822 | 31.190617 | 31.190617 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 70 | 16.829816 | 31.190621 | 31.190621 | pass |

## Frame counts · Both shared MAC senders are silent, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 44 | 32.182545 | 41.199369 | 41.199369 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 44 | 32.182552 | 41.199372 | 41.199372 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.770605 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 30.941455 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 30.941529 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 568 | 42.178951 | 161.219786 | 161.219786 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 568 | 42.178957 | 161.219781 | 161.219781 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.770605 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 30.941455 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 30.941529 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 162.197354 | 191.219569 | 191.219569 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 162.197347 | 191.219566 | 191.219566 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.770605 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 30.941455 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 30.941529 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 918 frames (459 from 52:54:00:13:69:01, 459 from 52:54:00:57:af:01), most in 10 s: 52, from 1.17918 s (quiet window), most in 1 s: 11 · pass.
- switch2:eth1 · 918 frames (459 from 52:54:00:13:69:01, 459 from 52:54:00:57:af:01), most in 10 s: 52, from 1.17919 s (quiet window), most in 1 s: 11 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 385 samples, 0 unreachable, longest interval 0.500975 s.
- switch2 · 385 samples, 0 unreachable, longest interval 0.500467 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.124 | 3.376 | 195 | 139 |
| switch1 | ether2 | -0.124 | 3.376 | 22 | 19 |
| switch1 | ether3 | -0.124 | 3.376 | 14 | 5 |
| switch1 | ether4 | -0.124 | 3.376 | 13 | 6 |
| switch1 | ether5 | -0.124 | 3.376 | 13 | 6 |
| switch1 | ether6 | -0.124 | 3.376 | 41 | 34 |
| switch1 | ether7 | -0.124 | 3.376 | 41 | 34 |
| switch1 | bridge | -0.124 | 3.376 | 0 | 3 |
| switch1 | host1 | -0.124 | 3.376 | 14 | 5 |
| switch1 | host2 | -0.124 | 3.376 | 13 | 6 |
| switch1 | host3 | -0.124 | 3.376 | 13 | 6 |
| switch1 | host4 | -0.124 | 3.376 | 41 | 34 |
| switch1 | host5 | -0.124 | 3.376 | 41 | 34 |
| switch1 | lo | -0.124 | 3.376 | 1 | 1 |
| switch1 | mgmt | -0.124 | 3.376 | 197 | 136 |
| switch2 | ether1 | -0.124 | 3.376 | 182 | 128 |
| switch2 | ether2 | -0.124 | 3.376 | 19 | 22 |
| switch2 | ether3 | -0.124 | 3.376 | 11 | 6 |
| switch2 | ether4 | -0.124 | 3.376 | 11 | 6 |
| switch2 | ether5 | -0.124 | 3.376 | 12 | 5 |
| switch2 | ether6 | -0.124 | 3.376 | 40 | 33 |
| switch2 | ether7 | -0.124 | 3.376 | 40 | 33 |
| switch2 | bridge | -0.124 | 3.376 | 0 | 3 |
| switch2 | host1 | -0.124 | 3.376 | 11 | 6 |
| switch2 | host2 | -0.124 | 3.376 | 11 | 6 |
| switch2 | host3 | -0.124 | 3.376 | 12 | 5 |
| switch2 | host4 | -0.124 | 3.376 | 40 | 33 |
| switch2 | host5 | -0.124 | 3.376 | 40 | 33 |
| switch2 | lo | -0.124 | 3.376 | 1 | 1 |
| switch2 | mgmt | -0.124 | 3.376 | 184 | 125 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.376 | 13.376 | 176 | 133 |
| switch1 | ether2 | 3.376 | 13.376 | 28 | 25 |
| switch1 | ether3 | 3.376 | 13.376 | 13 | 10 |
| switch1 | ether4 | 3.376 | 13.376 | 12 | 11 |
| switch1 | ether5 | 3.376 | 13.376 | 12 | 11 |
| switch1 | ether6 | 3.376 | 13.376 | 108 | 107 |
| switch1 | ether7 | 3.376 | 13.376 | 108 | 107 |
| switch1 | host1 | 3.376 | 13.376 | 13 | 10 |
| switch1 | host2 | 3.376 | 13.376 | 12 | 11 |
| switch1 | host3 | 3.376 | 13.376 | 12 | 11 |
| switch1 | host4 | 3.376 | 13.376 | 108 | 107 |
| switch1 | host5 | 3.376 | 13.376 | 108 | 107 |
| switch1 | mgmt | 3.376 | 13.376 | 176 | 132 |
| switch2 | ether1 | 3.376 | 13.376 | 178 | 120 |
| switch2 | ether2 | 3.376 | 13.376 | 25 | 28 |
| switch2 | ether3 | 3.376 | 13.376 | 9 | 11 |
| switch2 | ether4 | 3.376 | 13.376 | 10 | 10 |
| switch2 | ether5 | 3.376 | 13.376 | 10 | 10 |
| switch2 | ether6 | 3.376 | 13.376 | 106 | 106 |
| switch2 | ether7 | 3.376 | 13.376 | 106 | 106 |
| switch2 | host1 | 3.376 | 13.376 | 9 | 11 |
| switch2 | host2 | 3.376 | 13.376 | 10 | 10 |
| switch2 | host3 | 3.376 | 13.376 | 10 | 10 |
| switch2 | host4 | 3.376 | 13.376 | 106 | 106 |
| switch2 | host5 | 3.376 | 13.376 | 106 | 106 |
| switch2 | mgmt | 3.376 | 13.376 | 178 | 119 |

**Learn the MAC on host1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.376 | 15.376 | 41 | 26 |
| switch1 | ether2 | 13.376 | 15.376 | 6 | 6 |
| switch1 | ether3 | 13.376 | 15.376 | 2 | 2 |
| switch1 | ether4 | 13.376 | 15.376 | 2 | 2 |
| switch1 | ether5 | 13.376 | 15.376 | 2 | 2 |
| switch1 | ether6 | 13.376 | 15.376 | 22 | 22 |
| switch1 | ether7 | 13.376 | 15.376 | 22 | 22 |
| switch1 | host1 | 13.376 | 15.376 | 2 | 2 |
| switch1 | host2 | 13.376 | 15.376 | 2 | 2 |
| switch1 | host3 | 13.376 | 15.376 | 2 | 2 |
| switch1 | host4 | 13.376 | 15.376 | 22 | 22 |
| switch1 | host5 | 13.376 | 15.376 | 22 | 22 |
| switch1 | mgmt | 13.376 | 15.376 | 41 | 26 |
| switch2 | ether1 | 13.376 | 15.376 | 43 | 27 |
| switch2 | ether2 | 13.376 | 15.376 | 6 | 6 |
| switch2 | ether3 | 13.376 | 15.376 | 1 | 98 |
| switch2 | ether4 | 13.376 | 15.376 | 2 | 2 |
| switch2 | ether5 | 13.376 | 15.376 | 97 | 2 |
| switch2 | ether6 | 13.376 | 15.376 | 21 | 22 |
| switch2 | ether7 | 13.376 | 15.376 | 21 | 22 |
| switch2 | host1 | 13.376 | 15.376 | 1 | 98 |
| switch2 | host2 | 13.376 | 15.376 | 2 | 2 |
| switch2 | host3 | 13.376 | 15.376 | 97 | 2 |
| switch2 | host4 | 13.376 | 15.376 | 21 | 22 |
| switch2 | host5 | 13.376 | 15.376 | 21 | 22 |
| switch2 | mgmt | 13.376 | 15.376 | 43 | 27 |

**Verify the old location during a silent interval**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 15.376 | 16.376 | 24 | 18 |
| switch1 | ether2 | 15.376 | 16.376 | 2 | 2 |
| switch1 | ether3 | 15.376 | 16.376 | 1 | 1 |
| switch1 | ether4 | 15.376 | 16.376 | 1 | 1 |
| switch1 | ether5 | 15.376 | 16.376 | 1 | 1 |
| switch1 | ether6 | 15.376 | 16.376 | 10 | 10 |
| switch1 | ether7 | 15.376 | 16.376 | 10 | 10 |
| switch1 | host1 | 15.376 | 16.376 | 1 | 1 |
| switch1 | host2 | 15.376 | 16.376 | 1 | 1 |
| switch1 | host3 | 15.376 | 16.376 | 1 | 1 |
| switch1 | host4 | 15.376 | 16.376 | 10 | 10 |
| switch1 | host5 | 15.376 | 16.376 | 10 | 10 |
| switch1 | mgmt | 15.376 | 16.376 | 24 | 18 |
| switch2 | ether1 | 15.376 | 16.376 | 21 | 14 |
| switch2 | ether2 | 15.376 | 16.376 | 2 | 2 |
| switch2 | ether3 | 15.376 | 16.376 | 1 | 1 |
| switch2 | ether4 | 15.376 | 16.376 | 1 | 1 |
| switch2 | ether5 | 15.376 | 16.376 | 1 | 1 |
| switch2 | ether6 | 15.376 | 16.376 | 10 | 10 |
| switch2 | ether7 | 15.376 | 16.376 | 10 | 10 |
| switch2 | host1 | 15.376 | 16.376 | 1 | 1 |
| switch2 | host2 | 15.376 | 16.376 | 1 | 1 |
| switch2 | host3 | 15.376 | 16.376 | 1 | 1 |
| switch2 | host4 | 15.376 | 16.376 | 10 | 10 |
| switch2 | host5 | 15.376 | 16.376 | 10 | 10 |
| switch2 | mgmt | 15.376 | 16.376 | 21 | 14 |

**Move the MAC to host2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 16.376 | 31.876 | 296 | 206 |
| switch1 | ether2 | 16.376 | 31.876 | 45 | 42 |
| switch1 | ether3 | 16.376 | 31.876 | 24 | 15 |
| switch1 | ether4 | 16.376 | 31.876 | 23 | 16 |
| switch1 | ether5 | 16.376 | 31.876 | 23 | 16 |
| switch1 | ether6 | 16.376 | 31.876 | 177 | 170 |
| switch1 | ether7 | 16.376 | 31.876 | 177 | 170 |
| switch1 | bridge | 16.376 | 31.876 | 0 | 3 |
| switch1 | host1 | 16.376 | 31.876 | 24 | 15 |
| switch1 | host2 | 16.376 | 31.876 | 23 | 16 |
| switch1 | host3 | 16.376 | 31.876 | 23 | 16 |
| switch1 | host4 | 16.376 | 31.876 | 177 | 170 |
| switch1 | host5 | 16.376 | 31.876 | 177 | 170 |
| switch1 | lo | 16.376 | 31.876 | 1 | 1 |
| switch1 | mgmt | 16.376 | 31.876 | 298 | 208 |
| switch2 | ether1 | 16.376 | 31.876 | 300 | 207 |
| switch2 | ether2 | 16.376 | 31.876 | 42 | 45 |
| switch2 | ether3 | 16.376 | 31.876 | 20 | 16 |
| switch2 | ether4 | 16.376 | 31.876 | 20 | 1415 |
| switch2 | ether5 | 16.376 | 31.876 | 1421 | 15 |
| switch2 | ether6 | 16.376 | 31.876 | 175 | 169 |
| switch2 | ether7 | 16.376 | 31.876 | 175 | 169 |
| switch2 | bridge | 16.376 | 31.876 | 0 | 3 |
| switch2 | host1 | 16.376 | 31.876 | 20 | 16 |
| switch2 | host2 | 16.376 | 31.876 | 20 | 1415 |
| switch2 | host3 | 16.376 | 31.876 | 1421 | 15 |
| switch2 | host4 | 16.376 | 31.876 | 175 | 169 |
| switch2 | host5 | 16.376 | 31.876 | 175 | 169 |
| switch2 | lo | 16.376 | 31.876 | 1 | 1 |
| switch2 | mgmt | 16.376 | 31.876 | 302 | 209 |

**Both shared MAC senders are silent, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 31.876 | 41.876 | 164 | 110 |
| switch1 | ether2 | 31.876 | 41.876 | 19 | 19 |
| switch1 | ether3 | 31.876 | 41.876 | 8 | 9 |
| switch1 | ether4 | 31.876 | 41.876 | 8 | 9 |
| switch1 | ether5 | 31.876 | 41.876 | 8 | 9 |
| switch1 | ether6 | 31.876 | 41.876 | 95 | 96 |
| switch1 | ether7 | 31.876 | 41.876 | 95 | 96 |
| switch1 | host1 | 31.876 | 41.876 | 9 | 10 |
| switch1 | host2 | 31.876 | 41.876 | 9 | 10 |
| switch1 | host3 | 31.876 | 41.876 | 9 | 10 |
| switch1 | host4 | 31.876 | 41.876 | 105 | 106 |
| switch1 | host5 | 31.876 | 41.876 | 105 | 106 |
| switch1 | mgmt | 31.876 | 41.876 | 187 | 123 |
| switch2 | ether1 | 31.876 | 41.876 | 182 | 122 |
| switch2 | ether2 | 31.876 | 41.876 | 22 | 22 |
| switch2 | ether3 | 31.876 | 41.876 | 9 | 10 |
| switch2 | ether4 | 31.876 | 41.876 | 10 | 10 |
| switch2 | ether5 | 31.876 | 41.876 | 9 | 10 |
| switch2 | ether6 | 31.876 | 41.876 | 105 | 106 |
| switch2 | ether7 | 31.876 | 41.876 | 105 | 106 |
| switch2 | host1 | 31.876 | 41.876 | 9 | 10 |
| switch2 | host2 | 31.876 | 41.876 | 10 | 10 |
| switch2 | host3 | 31.876 | 41.876 | 9 | 10 |
| switch2 | host4 | 31.876 | 41.876 | 105 | 106 |
| switch2 | host5 | 31.876 | 41.876 | 105 | 106 |
| switch2 | mgmt | 31.876 | 41.876 | 182 | 122 |

**Both shared MAC senders are silent, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.876 | 161.876 | 2127 | 1459 |
| switch1 | ether2 | 41.876 | 161.876 | 307 | 301 |
| switch1 | ether3 | 41.876 | 161.876 | 137 | 115 |
| switch1 | ether4 | 41.876 | 161.876 | 135 | 117 |
| switch1 | ether5 | 41.876 | 161.876 | 135 | 117 |
| switch1 | ether6 | 41.876 | 161.876 | 1289 | 1271 |
| switch1 | ether7 | 41.876 | 161.876 | 1289 | 1271 |
| switch1 | bridge | 41.876 | 161.876 | 0 | 12 |
| switch1 | host1 | 41.876 | 161.876 | 136 | 114 |
| switch1 | host2 | 41.876 | 161.876 | 134 | 116 |
| switch1 | host3 | 41.876 | 161.876 | 134 | 116 |
| switch1 | host4 | 41.876 | 161.876 | 1279 | 1261 |
| switch1 | host5 | 41.876 | 161.876 | 1279 | 1261 |
| switch1 | lo | 41.876 | 161.876 | 4 | 4 |
| switch1 | mgmt | 41.876 | 161.876 | 2112 | 1453 |
| switch2 | ether1 | 41.876 | 161.876 | 2095 | 1422 |
| switch2 | ether2 | 41.876 | 161.876 | 302 | 308 |
| switch2 | ether3 | 41.876 | 161.876 | 129 | 117 |
| switch2 | ether4 | 41.876 | 161.876 | 131 | 115 |
| switch2 | ether5 | 41.876 | 161.876 | 131 | 115 |
| switch2 | ether6 | 41.876 | 161.876 | 1285 | 1269 |
| switch2 | ether7 | 41.876 | 161.876 | 1285 | 1269 |
| switch2 | bridge | 41.876 | 161.876 | 0 | 12 |
| switch2 | host1 | 41.876 | 161.876 | 129 | 117 |
| switch2 | host2 | 41.876 | 161.876 | 131 | 115 |
| switch2 | host3 | 41.876 | 161.876 | 131 | 115 |
| switch2 | host4 | 41.876 | 161.876 | 1285 | 1269 |
| switch2 | host5 | 41.876 | 161.876 | 1285 | 1269 |
| switch2 | lo | 41.876 | 161.876 | 4 | 4 |
| switch2 | mgmt | 41.876 | 161.876 | 2103 | 1429 |

**Both shared MAC senders are silent, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 161.876 | 191.876 | 532 | 366 |
| switch1 | ether2 | 161.876 | 191.876 | 76 | 76 |
| switch1 | ether3 | 161.876 | 191.876 | 32 | 29 |
| switch1 | ether4 | 161.876 | 191.876 | 32 | 29 |
| switch1 | ether5 | 161.876 | 191.876 | 32 | 29 |
| switch1 | ether6 | 161.876 | 191.876 | 320 | 317 |
| switch1 | ether7 | 161.876 | 191.876 | 320 | 317 |
| switch1 | bridge | 161.876 | 191.876 | 0 | 3 |
| switch1 | host1 | 161.876 | 191.876 | 32 | 29 |
| switch1 | host2 | 161.876 | 191.876 | 32 | 29 |
| switch1 | host3 | 161.876 | 191.876 | 32 | 29 |
| switch1 | host4 | 161.876 | 191.876 | 320 | 317 |
| switch1 | host5 | 161.876 | 191.876 | 320 | 317 |
| switch1 | lo | 161.876 | 191.876 | 1 | 1 |
| switch1 | mgmt | 161.876 | 191.876 | 534 | 368 |
| switch2 | ether1 | 161.876 | 191.876 | 524 | 363 |
| switch2 | ether2 | 161.876 | 191.876 | 76 | 76 |
| switch2 | ether3 | 161.876 | 191.876 | 32 | 29 |
| switch2 | ether4 | 161.876 | 191.876 | 32 | 29 |
| switch2 | ether5 | 161.876 | 191.876 | 32 | 29 |
| switch2 | ether6 | 161.876 | 191.876 | 320 | 317 |
| switch2 | ether7 | 161.876 | 191.876 | 320 | 317 |
| switch2 | bridge | 161.876 | 191.876 | 0 | 3 |
| switch2 | host1 | 161.876 | 191.876 | 32 | 29 |
| switch2 | host2 | 161.876 | 191.876 | 32 | 29 |
| switch2 | host3 | 161.876 | 191.876 | 32 | 29 |
| switch2 | host4 | 161.876 | 191.876 | 320 | 317 |
| switch2 | host5 | 161.876 | 191.876 | 320 | 317 |
| switch2 | lo | 161.876 | 191.876 | 1 | 1 |
| switch2 | mgmt | 161.876 | 191.876 | 526 | 365 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 961 samples, 0 unreachable, longest interval 0.201255 s.
- host2 · 961 samples, 0 unreachable, longest interval 0.201095 s.
- host4 · 961 samples, 0 unreachable, longest interval 0.201042 s.
- host5 · 961 samples, 0 unreachable, longest interval 0.200554 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.124 | 3.677 | 4 | 8 |
| host1 | eth2 | -0.124 | 3.677 | 4 | 9 |
| host2 | eth1 | -0.123 | 3.678 | 4 | 8 |
| host2 | eth2 | -0.123 | 3.678 | 4 | 9 |
| host4 | eth1 | -0.123 | 3.678 | 40 | 45 |
| host4 | eth2 | -0.123 | 3.678 | 40 | 44 |
| host5 | eth1 | -0.123 | 3.679 | 41 | 44 |
| host5 | eth2 | -0.123 | 3.679 | 40 | 44 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.677 | 13.681 | 11 | 9 |
| host1 | eth2 | 3.677 | 13.681 | 10 | 13 |
| host2 | eth1 | 3.678 | 13.681 | 9 | 10 |
| host2 | eth2 | 3.678 | 13.681 | 10 | 12 |
| host4 | eth1 | 3.678 | 13.683 | 107 | 108 |
| host4 | eth2 | 3.678 | 13.683 | 106 | 106 |
| host5 | eth1 | 3.679 | 13.682 | 108 | 109 |
| host5 | eth2 | 3.679 | 13.682 | 107 | 107 |

**Learn the MAC on host1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.681 | 15.681 | 98 | 2 |
| host1 | eth2 | 13.681 | 15.681 | 2 | 2 |
| host2 | eth1 | 13.681 | 15.682 | 2 | 2 |
| host2 | eth2 | 13.681 | 15.682 | 2 | 2 |
| host4 | eth1 | 13.683 | 15.684 | 22 | 22 |
| host4 | eth2 | 13.683 | 15.684 | 22 | 22 |
| host5 | eth1 | 13.682 | 15.683 | 21 | 21 |
| host5 | eth2 | 13.682 | 15.683 | 21 | 21 |

**Verify the old location during a silent interval**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 15.681 | 16.682 | 1 | 1 |
| host1 | eth2 | 15.681 | 16.682 | 1 | 1 |
| host2 | eth1 | 15.682 | 16.682 | 1 | 1 |
| host2 | eth2 | 15.682 | 16.682 | 1 | 1 |
| host4 | eth1 | 15.684 | 16.684 | 10 | 10 |
| host4 | eth2 | 15.684 | 16.684 | 10 | 10 |
| host5 | eth1 | 15.683 | 16.683 | 10 | 10 |
| host5 | eth2 | 15.683 | 16.683 | 10 | 10 |

**Move the MAC to host2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 16.682 | 31.887 | 15 | 19 |
| host1 | eth2 | 16.682 | 31.887 | 14 | 23 |
| host2 | eth1 | 16.682 | 31.888 | 1415 | 20 |
| host2 | eth2 | 16.682 | 31.888 | 16 | 22 |
| host4 | eth1 | 16.684 | 31.889 | 162 | 169 |
| host4 | eth2 | 16.684 | 31.889 | 161 | 167 |
| host5 | eth1 | 16.683 | 31.888 | 162 | 169 |
| host5 | eth2 | 16.683 | 31.888 | 161 | 167 |

**Both shared MAC senders are silent, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 31.887 | 41.891 | 10 | 9 |
| host1 | eth2 | 31.887 | 41.891 | 10 | 9 |
| host2 | eth1 | 31.888 | 41.892 | 10 | 9 |
| host2 | eth2 | 31.888 | 41.892 | 10 | 9 |
| host4 | eth1 | 31.889 | 41.893 | 106 | 105 |
| host4 | eth2 | 31.889 | 41.893 | 106 | 105 |
| host5 | eth1 | 31.888 | 41.891 | 106 | 105 |
| host5 | eth2 | 31.888 | 41.891 | 106 | 105 |

**Both shared MAC senders are silent, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.891 | 161.942 | 117 | 129 |
| host1 | eth2 | 41.891 | 161.942 | 115 | 137 |
| host2 | eth1 | 41.892 | 161.942 | 115 | 131 |
| host2 | eth2 | 41.892 | 161.942 | 117 | 135 |
| host4 | eth1 | 41.893 | 161.942 | 1271 | 1289 |
| host4 | eth2 | 41.893 | 161.942 | 1269 | 1285 |
| host5 | eth1 | 41.891 | 161.941 | 1271 | 1289 |
| host5 | eth2 | 41.891 | 161.941 | 1269 | 1285 |

**Both shared MAC senders are silent, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 161.942 | 191.955 | 29 | 32 |
| host1 | eth2 | 161.942 | 191.955 | 29 | 32 |
| host2 | eth1 | 161.942 | 191.956 | 29 | 32 |
| host2 | eth2 | 161.942 | 191.956 | 29 | 32 |
| host4 | eth1 | 161.942 | 191.955 | 318 | 321 |
| host4 | eth2 | 161.942 | 191.955 | 318 | 321 |
| host5 | eth1 | 161.941 | 191.955 | 318 | 321 |
| host5 | eth2 | 161.941 | 191.955 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.030 | test | sequential-move started in lab small-shared-mac-bystanders |
| -0.460 | state | lab state before the test, try 1: pass |
| -0.424 | switch1 log | script,info networka sequential-move start |
| -0.386 | switch2 log | script,info networka sequential-move start |
| -0.384 | switch log | marker 'networka sequential-move start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.125 | state | Both switches run with spanning tree off. pass |
| -0.125 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.125 | state | Both bridges use a heartbeat interval of 5s. pass |
| -0.125 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.125 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.125 | state | watching MLAG state on switch1, switch2 |
| -0.125 | state | watching host bonds on host1, host2, host4, host5 |
| -0.124 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:57:af:02 |
| -0.124 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:57:af:02 |
| -0.123 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:af:03 |
| -0.123 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:af:03 |
| -0.123 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:af:06 |
| -0.123 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:af:06 |
| -0.123 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:af:05 |
| -0.123 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:57:af:05 |
| -0.057 | capture | started at host1:shared-mac |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at host4:bond0 |
| -0.057 | capture | started at host4:eth1 |
| -0.057 | capture | started at host4:eth2 |
| -0.057 | capture | started at host5:bond0 |
| -0.057 | capture | started at host5:eth1 |
| -0.057 | capture | started at host5:eth2 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch1:eth2 |
| -0.057 | capture | started at switch1:eth3 |
| -0.057 | capture | started at switch1:eth4 |
| -0.057 | capture | started at switch1:eth5 |
| -0.057 | capture | started at switch1:eth6 |
| -0.057 | capture | started at switch2:eth1 |
| -0.057 | capture | started at switch2:eth2 |
| -0.057 | capture | started at switch2:eth3 |
| -0.057 | capture | started at switch2:eth4 |
| -0.057 | capture | started at switch2:eth5 |
| -0.057 | capture | started at switch2:eth6 |
| -0.004 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.001 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.780 | quiet window | clean |
| 3.780 | step | Baseline before either shared MAC sender starts |
| 13.780 | step | Learn the MAC on host1 |
| 15.792 | state | Learn the MAC on host1 pass |
| 15.793 | step | Verify the old location during a silent interval |
| 16.796 | state | Verify the old location during a silent interval pass |
| 16.796 | step | Move the MAC to host2 |
| 31.964 | state | Move the MAC to host2 pass |
| 31.964 | step | Both shared MAC senders are silent, first 10 s |
| 41.964 | step | Both shared MAC senders are silent, next 120 s |
| 161.970 | state | Both shared MAC senders are silent, next 120 s pass |
| 161.970 | step | Both shared MAC senders are silent, last 30 s |
| 191.974 | state | Both shared MAC senders are silent, last 30 s pass |
| 191.975 | state | MLAG-state sampling stopped |
| 192.020 | state | host-bond sampling stopped |
| 192.021 | steps | last step ended |
| 192.882 | state | check after the steps: pass |
| 192.882 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 192.882 | state | Both switches run with spanning tree off. pass |
| 192.882 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 192.882 | state | Both bridges use a heartbeat interval of 5s. pass |
| 192.882 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 192.882 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 192.882 | streams | measurement ended; captures wait for final replies |
| 193.396 | stopped | captures and streams stopped |
| 193.431 | switch1 log | script,info networka sequential-move end |
| 193.476 | switch2 log | script,info networka sequential-move end |
| 193.482 | switch log | marker 'networka sequential-move end' written on switch1, switch2 |
