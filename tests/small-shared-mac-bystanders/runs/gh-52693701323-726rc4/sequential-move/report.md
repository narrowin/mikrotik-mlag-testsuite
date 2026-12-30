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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 3.865768 | 12.86597 | 12.86597 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 3.86576 | 12.86597 | 12.86597 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Learn the MAC on host1

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 96 | 13.894878 | 14.855269 | 14.855269 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth1 | eth.type == 0x88b5 | 12 | 13.865856 | 14.896684 | 14.896684 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 12 | 13.865864 | 14.896683 | 14.896683 | pass |

## Frame counts · Verify the old location during a silent interval

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 8 | 15.889418 | 16.865851 | 16.865851 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 8 | 15.889428 | 16.865853 | 16.865853 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.855269 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Move the MAC to host2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.855269 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 16.931003 | 31.070715 | 31.070715 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 72 | 16.931287 | 31.866097 | 31.866097 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 72 | 16.931282 | 31.866093 | 31.866093 | pass |

## Frame counts · Both shared MAC senders are silent, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 32.866104 | 41.866226 | 41.866226 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 32.866095 | 41.866225 | 41.866225 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.855269 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.070715 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.070822 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 574 | 42.865473 | 161.866117 | 161.866117 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 574 | 42.865481 | 161.866119 | 161.866119 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.855269 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.070715 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.070822 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 162.856299 | 191.856975 | 191.856975 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 162.856307 | 191.856976 | 191.856976 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.855269 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.070715 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.070822 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 926 frames (463 from 52:54:00:ba:62:01, 463 from 52:54:00:f0:fd:01), most in 10 s: 56, from 11.8658 s (Baseline before either shared MAC sender starts), most in 1 s: 12 · pass.
- switch2:eth1 · 926 frames (463 from 52:54:00:ba:62:01, 463 from 52:54:00:f0:fd:01), most in 10 s: 56, from 11.8658 s (Baseline before either shared MAC sender starts), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 385 samples, 0 unreachable, longest interval 0.500777 s.
- switch2 · 385 samples, 0 unreachable, longest interval 0.500467 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.137 | 3.363 | 163 | 118 |
| switch1 | ether2 | -0.137 | 3.363 | 20 | 17 |
| switch1 | ether3 | -0.137 | 3.363 | 13 | 5 |
| switch1 | ether4 | -0.137 | 3.363 | 12 | 6 |
| switch1 | ether5 | -0.137 | 3.363 | 13 | 6 |
| switch1 | ether6 | -0.137 | 3.363 | 40 | 34 |
| switch1 | ether7 | -0.137 | 3.363 | 40 | 34 |
| switch1 | bridge | -0.137 | 3.363 | 0 | 3 |
| switch1 | host1 | -0.137 | 3.363 | 13 | 5 |
| switch1 | host2 | -0.137 | 3.363 | 12 | 6 |
| switch1 | host3 | -0.137 | 3.363 | 13 | 6 |
| switch1 | host4 | -0.137 | 3.363 | 40 | 34 |
| switch1 | host5 | -0.137 | 3.363 | 40 | 34 |
| switch1 | lo | -0.137 | 3.363 | 1 | 1 |
| switch1 | mgmt | -0.137 | 3.363 | 165 | 115 |
| switch2 | ether1 | -0.137 | 3.363 | 190 | 131 |
| switch2 | ether2 | -0.137 | 3.363 | 17 | 20 |
| switch2 | ether3 | -0.137 | 3.363 | 10 | 6 |
| switch2 | ether4 | -0.137 | 3.363 | 11 | 5 |
| switch2 | ether5 | -0.137 | 3.363 | 11 | 5 |
| switch2 | ether6 | -0.137 | 3.363 | 39 | 33 |
| switch2 | ether7 | -0.137 | 3.363 | 38 | 33 |
| switch2 | bridge | -0.137 | 3.363 | 0 | 3 |
| switch2 | host1 | -0.137 | 3.363 | 10 | 6 |
| switch2 | host2 | -0.137 | 3.363 | 11 | 5 |
| switch2 | host3 | -0.137 | 3.363 | 11 | 5 |
| switch2 | host4 | -0.137 | 3.363 | 39 | 33 |
| switch2 | host5 | -0.137 | 3.363 | 38 | 33 |
| switch2 | lo | -0.137 | 3.363 | 1 | 1 |
| switch2 | mgmt | -0.137 | 3.363 | 192 | 128 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.363 | 13.363 | 171 | 129 |
| switch1 | ether2 | 3.363 | 13.363 | 28 | 25 |
| switch1 | ether3 | 3.363 | 13.363 | 13 | 10 |
| switch1 | ether4 | 3.363 | 13.363 | 12 | 11 |
| switch1 | ether5 | 3.363 | 13.363 | 12 | 11 |
| switch1 | ether6 | 3.363 | 13.363 | 108 | 107 |
| switch1 | ether7 | 3.363 | 13.363 | 108 | 107 |
| switch1 | host1 | 3.363 | 13.363 | 13 | 10 |
| switch1 | host2 | 3.363 | 13.363 | 12 | 11 |
| switch1 | host3 | 3.363 | 13.363 | 12 | 11 |
| switch1 | host4 | 3.363 | 13.363 | 108 | 107 |
| switch1 | host5 | 3.363 | 13.363 | 108 | 107 |
| switch1 | mgmt | 3.363 | 13.363 | 171 | 129 |
| switch2 | ether1 | 3.363 | 13.363 | 179 | 131 |
| switch2 | ether2 | 3.363 | 13.363 | 25 | 28 |
| switch2 | ether3 | 3.363 | 13.363 | 9 | 11 |
| switch2 | ether4 | 3.363 | 13.363 | 10 | 10 |
| switch2 | ether5 | 3.363 | 13.363 | 10 | 10 |
| switch2 | ether6 | 3.363 | 13.363 | 106 | 106 |
| switch2 | ether7 | 3.363 | 13.363 | 106 | 106 |
| switch2 | host1 | 3.363 | 13.363 | 9 | 11 |
| switch2 | host2 | 3.363 | 13.363 | 10 | 10 |
| switch2 | host3 | 3.363 | 13.363 | 10 | 10 |
| switch2 | host4 | 3.363 | 13.363 | 106 | 106 |
| switch2 | host5 | 3.363 | 13.363 | 106 | 106 |
| switch2 | mgmt | 3.363 | 13.363 | 179 | 131 |

**Learn the MAC on host1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.363 | 15.863 | 54 | 37 |
| switch1 | ether2 | 13.363 | 15.863 | 8 | 8 |
| switch1 | ether3 | 13.363 | 15.863 | 3 | 3 |
| switch1 | ether4 | 13.363 | 15.863 | 3 | 3 |
| switch1 | ether5 | 13.363 | 15.863 | 2 | 3 |
| switch1 | ether6 | 13.363 | 15.863 | 32 | 32 |
| switch1 | ether7 | 13.363 | 15.863 | 32 | 32 |
| switch1 | host1 | 13.363 | 15.863 | 3 | 3 |
| switch1 | host2 | 13.363 | 15.863 | 3 | 3 |
| switch1 | host3 | 13.363 | 15.863 | 2 | 3 |
| switch1 | host4 | 13.363 | 15.863 | 32 | 32 |
| switch1 | host5 | 13.363 | 15.863 | 32 | 32 |
| switch1 | mgmt | 13.363 | 15.863 | 54 | 36 |
| switch2 | ether1 | 13.363 | 15.863 | 57 | 41 |
| switch2 | ether2 | 13.363 | 15.863 | 8 | 8 |
| switch2 | ether3 | 13.363 | 15.863 | 2 | 99 |
| switch2 | ether4 | 13.363 | 15.863 | 2 | 3 |
| switch2 | ether5 | 13.363 | 15.863 | 98 | 3 |
| switch2 | ether6 | 13.363 | 15.863 | 31 | 32 |
| switch2 | ether7 | 13.363 | 15.863 | 32 | 32 |
| switch2 | host1 | 13.363 | 15.863 | 2 | 99 |
| switch2 | host2 | 13.363 | 15.863 | 2 | 3 |
| switch2 | host3 | 13.363 | 15.863 | 98 | 3 |
| switch2 | host4 | 13.363 | 15.863 | 31 | 32 |
| switch2 | host5 | 13.363 | 15.863 | 32 | 32 |
| switch2 | mgmt | 13.363 | 15.863 | 57 | 40 |

**Verify the old location during a silent interval**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 15.863 | 16.863 | 21 | 14 |
| switch1 | ether2 | 15.863 | 16.863 | 2 | 2 |
| switch1 | ether3 | 15.863 | 16.863 | 1 | 1 |
| switch1 | ether4 | 15.863 | 16.863 | 1 | 1 |
| switch1 | ether5 | 15.863 | 16.863 | 1 | 1 |
| switch1 | ether6 | 15.863 | 16.863 | 11 | 11 |
| switch1 | ether7 | 15.863 | 16.863 | 11 | 11 |
| switch1 | host1 | 15.863 | 16.863 | 1 | 1 |
| switch1 | host2 | 15.863 | 16.863 | 1 | 1 |
| switch1 | host3 | 15.863 | 16.863 | 1 | 1 |
| switch1 | host4 | 15.863 | 16.863 | 11 | 11 |
| switch1 | host5 | 15.863 | 16.863 | 11 | 11 |
| switch1 | mgmt | 15.863 | 16.863 | 21 | 14 |
| switch2 | ether1 | 15.863 | 16.863 | 23 | 17 |
| switch2 | ether2 | 15.863 | 16.863 | 3 | 3 |
| switch2 | ether3 | 15.863 | 16.863 | 1 | 1 |
| switch2 | ether4 | 15.863 | 16.863 | 1 | 1 |
| switch2 | ether5 | 15.863 | 16.863 | 1 | 1 |
| switch2 | ether6 | 15.863 | 16.863 | 11 | 11 |
| switch2 | ether7 | 15.863 | 16.863 | 11 | 11 |
| switch2 | host1 | 15.863 | 16.863 | 1 | 1 |
| switch2 | host2 | 15.863 | 16.863 | 1 | 1 |
| switch2 | host3 | 15.863 | 16.863 | 1 | 1 |
| switch2 | host4 | 15.863 | 16.863 | 11 | 11 |
| switch2 | host5 | 15.863 | 16.863 | 11 | 11 |
| switch2 | mgmt | 15.863 | 16.863 | 23 | 17 |

**Move the MAC to host2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 16.863 | 31.863 | 278 | 193 |
| switch1 | ether2 | 16.863 | 31.863 | 42 | 39 |
| switch1 | ether3 | 16.863 | 31.863 | 23 | 14 |
| switch1 | ether4 | 16.863 | 31.863 | 22 | 15 |
| switch1 | ether5 | 16.863 | 31.863 | 22 | 15 |
| switch1 | ether6 | 16.863 | 31.863 | 166 | 159 |
| switch1 | ether7 | 16.863 | 31.863 | 166 | 159 |
| switch1 | bridge | 16.863 | 31.863 | 0 | 3 |
| switch1 | host1 | 16.863 | 31.863 | 23 | 14 |
| switch1 | host2 | 16.863 | 31.863 | 22 | 15 |
| switch1 | host3 | 16.863 | 31.863 | 22 | 15 |
| switch1 | host4 | 16.863 | 31.863 | 166 | 159 |
| switch1 | host5 | 16.863 | 31.863 | 166 | 159 |
| switch1 | lo | 16.863 | 31.863 | 1 | 1 |
| switch1 | mgmt | 16.863 | 31.863 | 280 | 195 |
| switch2 | ether1 | 16.863 | 31.863 | 276 | 188 |
| switch2 | ether2 | 16.863 | 31.863 | 38 | 41 |
| switch2 | ether3 | 16.863 | 31.863 | 19 | 15 |
| switch2 | ether4 | 16.863 | 31.863 | 20 | 1414 |
| switch2 | ether5 | 16.863 | 31.863 | 1420 | 14 |
| switch2 | ether6 | 16.863 | 31.863 | 164 | 158 |
| switch2 | ether7 | 16.863 | 31.863 | 164 | 158 |
| switch2 | bridge | 16.863 | 31.863 | 0 | 3 |
| switch2 | host1 | 16.863 | 31.863 | 19 | 15 |
| switch2 | host2 | 16.863 | 31.863 | 20 | 1414 |
| switch2 | host3 | 16.863 | 31.863 | 1420 | 14 |
| switch2 | host4 | 16.863 | 31.863 | 164 | 158 |
| switch2 | host5 | 16.863 | 31.863 | 164 | 158 |
| switch2 | lo | 16.863 | 31.863 | 1 | 1 |
| switch2 | mgmt | 16.863 | 31.863 | 278 | 190 |

**Both shared MAC senders are silent, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 31.863 | 41.863 | 186 | 129 |
| switch1 | ether2 | 31.863 | 41.863 | 24 | 24 |
| switch1 | ether3 | 31.863 | 41.863 | 9 | 10 |
| switch1 | ether4 | 31.863 | 41.863 | 9 | 10 |
| switch1 | ether5 | 31.863 | 41.863 | 9 | 10 |
| switch1 | ether6 | 31.863 | 41.863 | 105 | 106 |
| switch1 | ether7 | 31.863 | 41.863 | 105 | 106 |
| switch1 | host1 | 31.863 | 41.863 | 9 | 10 |
| switch1 | host2 | 31.863 | 41.863 | 9 | 10 |
| switch1 | host3 | 31.863 | 41.863 | 9 | 10 |
| switch1 | host4 | 31.863 | 41.863 | 105 | 106 |
| switch1 | host5 | 31.863 | 41.863 | 105 | 106 |
| switch1 | mgmt | 31.863 | 41.863 | 186 | 129 |
| switch2 | ether1 | 31.863 | 41.863 | 188 | 131 |
| switch2 | ether2 | 31.863 | 41.863 | 24 | 24 |
| switch2 | ether3 | 31.863 | 41.863 | 9 | 10 |
| switch2 | ether4 | 31.863 | 41.863 | 9 | 10 |
| switch2 | ether5 | 31.863 | 41.863 | 9 | 10 |
| switch2 | ether6 | 31.863 | 41.863 | 105 | 106 |
| switch2 | ether7 | 31.863 | 41.863 | 105 | 106 |
| switch2 | host1 | 31.863 | 41.863 | 9 | 10 |
| switch2 | host2 | 31.863 | 41.863 | 9 | 10 |
| switch2 | host3 | 31.863 | 41.863 | 9 | 10 |
| switch2 | host4 | 31.863 | 41.863 | 105 | 106 |
| switch2 | host5 | 31.863 | 41.863 | 105 | 106 |
| switch2 | mgmt | 31.863 | 41.863 | 188 | 131 |

**Both shared MAC senders are silent, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.863 | 161.863 | 2136 | 1467 |
| switch1 | ether2 | 41.863 | 161.863 | 311 | 305 |
| switch1 | ether3 | 41.863 | 161.863 | 137 | 115 |
| switch1 | ether4 | 41.863 | 161.863 | 135 | 117 |
| switch1 | ether5 | 41.863 | 161.863 | 135 | 117 |
| switch1 | ether6 | 41.863 | 161.863 | 1289 | 1271 |
| switch1 | ether7 | 41.863 | 161.863 | 1289 | 1271 |
| switch1 | bridge | 41.863 | 161.863 | 0 | 12 |
| switch1 | host1 | 41.863 | 161.863 | 137 | 115 |
| switch1 | host2 | 41.863 | 161.863 | 135 | 117 |
| switch1 | host3 | 41.863 | 161.863 | 135 | 117 |
| switch1 | host4 | 41.863 | 161.863 | 1289 | 1271 |
| switch1 | host5 | 41.863 | 161.863 | 1289 | 1271 |
| switch1 | lo | 41.863 | 161.863 | 4 | 4 |
| switch1 | mgmt | 41.863 | 161.863 | 2144 | 1474 |
| switch2 | ether1 | 41.863 | 161.863 | 2153 | 1513 |
| switch2 | ether2 | 41.863 | 161.863 | 307 | 313 |
| switch2 | ether3 | 41.863 | 161.863 | 129 | 117 |
| switch2 | ether4 | 41.863 | 161.863 | 131 | 115 |
| switch2 | ether5 | 41.863 | 161.863 | 131 | 115 |
| switch2 | ether6 | 41.863 | 161.863 | 1285 | 1269 |
| switch2 | ether7 | 41.863 | 161.863 | 1285 | 1269 |
| switch2 | bridge | 41.863 | 161.863 | 0 | 12 |
| switch2 | host1 | 41.863 | 161.863 | 129 | 117 |
| switch2 | host2 | 41.863 | 161.863 | 131 | 115 |
| switch2 | host3 | 41.863 | 161.863 | 131 | 115 |
| switch2 | host4 | 41.863 | 161.863 | 1285 | 1269 |
| switch2 | host5 | 41.863 | 161.863 | 1285 | 1269 |
| switch2 | lo | 41.863 | 161.863 | 4 | 4 |
| switch2 | mgmt | 41.863 | 161.863 | 2161 | 1520 |

**Both shared MAC senders are silent, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 161.863 | 191.863 | 532 | 369 |
| switch1 | ether2 | 161.863 | 191.863 | 76 | 76 |
| switch1 | ether3 | 161.863 | 191.863 | 32 | 29 |
| switch1 | ether4 | 161.863 | 191.863 | 32 | 29 |
| switch1 | ether5 | 161.863 | 191.863 | 32 | 29 |
| switch1 | ether6 | 161.863 | 191.863 | 320 | 317 |
| switch1 | ether7 | 161.863 | 191.863 | 320 | 317 |
| switch1 | bridge | 161.863 | 191.863 | 0 | 3 |
| switch1 | host1 | 161.863 | 191.863 | 32 | 29 |
| switch1 | host2 | 161.863 | 191.863 | 32 | 29 |
| switch1 | host3 | 161.863 | 191.863 | 32 | 29 |
| switch1 | host4 | 161.863 | 191.863 | 320 | 317 |
| switch1 | host5 | 161.863 | 191.863 | 320 | 317 |
| switch1 | lo | 161.863 | 191.863 | 1 | 1 |
| switch1 | mgmt | 161.863 | 191.863 | 534 | 371 |
| switch2 | ether1 | 161.863 | 191.863 | 542 | 383 |
| switch2 | ether2 | 161.863 | 191.863 | 78 | 78 |
| switch2 | ether3 | 161.863 | 191.863 | 32 | 29 |
| switch2 | ether4 | 161.863 | 191.863 | 32 | 29 |
| switch2 | ether5 | 161.863 | 191.863 | 32 | 29 |
| switch2 | ether6 | 161.863 | 191.863 | 320 | 317 |
| switch2 | ether7 | 161.863 | 191.863 | 320 | 317 |
| switch2 | bridge | 161.863 | 191.863 | 0 | 3 |
| switch2 | host1 | 161.863 | 191.863 | 32 | 29 |
| switch2 | host2 | 161.863 | 191.863 | 32 | 29 |
| switch2 | host3 | 161.863 | 191.863 | 32 | 29 |
| switch2 | host4 | 161.863 | 191.863 | 320 | 317 |
| switch2 | host5 | 161.863 | 191.863 | 320 | 317 |
| switch2 | lo | 161.863 | 191.863 | 1 | 1 |
| switch2 | mgmt | 161.863 | 191.863 | 544 | 385 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 961 samples, 0 unreachable, longest interval 0.200672 s.
- host2 · 961 samples, 0 unreachable, longest interval 0.20107 s.
- host4 · 961 samples, 0 unreachable, longest interval 0.200349 s.
- host5 · 961 samples, 0 unreachable, longest interval 0.200935 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.136 | 3.666 | 5 | 8 |
| host1 | eth2 | -0.136 | 3.666 | 4 | 9 |
| host2 | eth1 | -0.136 | 3.666 | 4 | 9 |
| host2 | eth2 | -0.136 | 3.666 | 4 | 9 |
| host4 | eth1 | -0.136 | 3.665 | 40 | 45 |
| host4 | eth2 | -0.136 | 3.665 | 40 | 45 |
| host5 | eth1 | -0.135 | 3.666 | 41 | 44 |
| host5 | eth2 | -0.135 | 3.666 | 40 | 45 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.666 | 13.670 | 11 | 9 |
| host1 | eth2 | 3.666 | 13.670 | 10 | 13 |
| host2 | eth1 | 3.666 | 13.670 | 10 | 10 |
| host2 | eth2 | 3.666 | 13.670 | 11 | 12 |
| host4 | eth1 | 3.665 | 13.670 | 107 | 108 |
| host4 | eth2 | 3.665 | 13.670 | 106 | 106 |
| host5 | eth1 | 3.666 | 13.671 | 107 | 108 |
| host5 | eth2 | 3.666 | 13.671 | 106 | 106 |

**Learn the MAC on host1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.670 | 15.872 | 98 | 2 |
| host1 | eth2 | 13.670 | 15.872 | 2 | 2 |
| host2 | eth1 | 13.670 | 15.872 | 2 | 2 |
| host2 | eth2 | 13.670 | 15.872 | 2 | 2 |
| host4 | eth1 | 13.670 | 15.871 | 24 | 24 |
| host4 | eth2 | 13.670 | 15.871 | 24 | 24 |
| host5 | eth1 | 13.671 | 15.872 | 24 | 24 |
| host5 | eth2 | 13.671 | 15.872 | 24 | 24 |

**Verify the old location during a silent interval**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 15.872 | 16.872 | 1 | 1 |
| host1 | eth2 | 15.872 | 16.872 | 1 | 1 |
| host2 | eth1 | 15.872 | 16.872 | 1 | 1 |
| host2 | eth2 | 15.872 | 16.872 | 1 | 1 |
| host4 | eth1 | 15.871 | 16.871 | 10 | 10 |
| host4 | eth2 | 15.871 | 16.871 | 10 | 10 |
| host5 | eth1 | 15.872 | 16.872 | 10 | 10 |
| host5 | eth2 | 15.872 | 16.872 | 10 | 10 |

**Move the MAC to host2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 16.872 | 32.078 | 15 | 19 |
| host1 | eth2 | 16.872 | 32.078 | 14 | 23 |
| host2 | eth1 | 16.872 | 32.078 | 1414 | 20 |
| host2 | eth2 | 16.872 | 32.078 | 15 | 22 |
| host4 | eth1 | 16.871 | 32.078 | 161 | 168 |
| host4 | eth2 | 16.871 | 32.078 | 160 | 166 |
| host5 | eth1 | 16.872 | 32.078 | 161 | 168 |
| host5 | eth2 | 16.872 | 32.078 | 160 | 166 |

**Both shared MAC senders are silent, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 32.078 | 42.083 | 10 | 9 |
| host1 | eth2 | 32.078 | 42.083 | 10 | 9 |
| host2 | eth1 | 32.078 | 42.083 | 10 | 9 |
| host2 | eth2 | 32.078 | 42.083 | 10 | 9 |
| host4 | eth1 | 32.078 | 42.083 | 107 | 106 |
| host4 | eth2 | 32.078 | 42.083 | 107 | 106 |
| host5 | eth1 | 32.078 | 42.083 | 107 | 106 |
| host5 | eth2 | 32.078 | 42.083 | 107 | 106 |

**Both shared MAC senders are silent, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 42.083 | 161.938 | 117 | 129 |
| host1 | eth2 | 42.083 | 161.938 | 115 | 137 |
| host2 | eth1 | 42.083 | 161.938 | 115 | 131 |
| host2 | eth2 | 42.083 | 161.938 | 117 | 135 |
| host4 | eth1 | 42.083 | 161.937 | 1269 | 1287 |
| host4 | eth2 | 42.083 | 161.937 | 1267 | 1283 |
| host5 | eth1 | 42.083 | 161.938 | 1269 | 1287 |
| host5 | eth2 | 42.083 | 161.938 | 1267 | 1283 |

**Both shared MAC senders are silent, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 161.938 | 191.951 | 29 | 32 |
| host1 | eth2 | 161.938 | 191.951 | 29 | 32 |
| host2 | eth1 | 161.938 | 191.951 | 29 | 32 |
| host2 | eth2 | 161.938 | 191.951 | 29 | 32 |
| host4 | eth1 | 161.937 | 191.951 | 318 | 321 |
| host4 | eth2 | 161.937 | 191.951 | 318 | 321 |
| host5 | eth1 | 161.938 | 191.951 | 318 | 321 |
| host5 | eth2 | 161.938 | 191.951 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.057 | test | sequential-move started in lab small-shared-mac-bystanders |
| -0.449 | state | lab state before the test, try 1: pass |
| -0.417 | switch1 log | script,info networka sequential-move start |
| -0.391 | switch2 log | script,info networka sequential-move start |
| -0.389 | switch log | marker 'networka sequential-move start' written on switch1, switch2 |
| -0.138 | state | check before the steps: pass |
| -0.138 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.138 | state | Both switches run with spanning tree off. pass |
| -0.138 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.138 | state | Both bridges use a heartbeat interval of 5s. pass |
| -0.138 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.138 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.138 | state | watching MLAG state on switch1, switch2 |
| -0.138 | state | watching host bonds on host1, host2, host4, host5 |
| -0.137 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.137 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.136 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ba:62:05 |
| -0.136 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ba:62:05 |
| -0.136 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:ba:62:03 |
| -0.136 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:ba:62:03 |
| -0.136 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:ba:62:02 |
| -0.136 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:ba:62:02 |
| -0.135 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ba:62:06 |
| -0.135 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ba:62:06 |
| -0.059 | capture | started at host1:shared-mac |
| -0.059 | capture | started at host2:shared-mac |
| -0.059 | capture | started at host3:bond0 |
| -0.059 | capture | started at host4:bond0 |
| -0.059 | capture | started at host4:eth1 |
| -0.059 | capture | started at host4:eth2 |
| -0.059 | capture | started at host5:bond0 |
| -0.059 | capture | started at host5:eth1 |
| -0.059 | capture | started at host5:eth2 |
| -0.059 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch1:eth2 |
| -0.058 | capture | started at switch1:eth3 |
| -0.058 | capture | started at switch1:eth4 |
| -0.058 | capture | started at switch1:eth5 |
| -0.058 | capture | started at switch1:eth6 |
| -0.058 | capture | started at switch2:eth1 |
| -0.058 | capture | started at switch2:eth2 |
| -0.058 | capture | started at switch2:eth3 |
| -0.058 | capture | started at switch2:eth4 |
| -0.058 | capture | started at switch2:eth5 |
| -0.058 | capture | started at switch2:eth6 |
| -0.004 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.001 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.850 | quiet window | clean |
| 3.850 | step | Baseline before either shared MAC sender starts |
| 13.850 | step | Learn the MAC on host1 |
| 15.883 | state | Learn the MAC on host1 pass |
| 15.883 | step | Verify the old location during a silent interval |
| 16.888 | state | Verify the old location during a silent interval pass |
| 16.888 | step | Move the MAC to host2 |
| 32.097 | state | Move the MAC to host2 pass |
| 32.097 | step | Both shared MAC senders are silent, first 10 s |
| 42.097 | step | Both shared MAC senders are silent, next 120 s |
| 162.103 | state | Both shared MAC senders are silent, next 120 s pass |
| 162.103 | step | Both shared MAC senders are silent, last 30 s |
| 192.109 | state | Both shared MAC senders are silent, last 30 s pass |
| 192.109 | state | MLAG-state sampling stopped |
| 192.109 | state | host-bond sampling stopped |
| 192.109 | steps | last step ended |
| 192.983 | state | check after the steps: pass |
| 192.983 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 192.983 | state | Both switches run with spanning tree off. pass |
| 192.983 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 192.983 | state | Both bridges use a heartbeat interval of 5s. pass |
| 192.983 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 192.983 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 192.983 | streams | measurement ended; captures wait for final replies |
| 193.498 | stopped | captures and streams stopped |
| 193.535 | switch1 log | script,info networka sequential-move end |
| 193.573 | switch2 log | script,info networka sequential-move end |
| 193.574 | switch log | marker 'networka sequential-move end' written on switch1, switch2 |
