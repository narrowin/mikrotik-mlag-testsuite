# FAIL — duplicate-burst-primary-long

Keep host1 sending through the MLAG primary. Send 1400 UDP datagrams from the same MAC on host2's MLAG bond through the MLAG primary in about 14 s and measure the sync frames on the peer link through 160 s after the burst.

- Step Only host1 sends from its MAC is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 18709 frames in 10 s, above the limit of 300, switch2:eth1: 18709 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG primary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG primary | host1:bond0 → host3:bond0 | 5 s | 3 at one ping every 100 ms | 0 to 0.209012 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 1 at one ping every 100 ms | 0 to 0.208987 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Host2 sends 1400 datagrams through the MLAG primary

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 175 flows, 1400 packets, 15400 UDP payload bytes, 100%.
- switch2:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.

## Path check · Baseline with one sender on the MLAG primary

**pass**
- host1-to-host3 requests at host1:eth1 · 96 of 96 delivered pings.
- host1-to-host3 requests at switch1:eth2 · 96 of 96 delivered pings.

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 106993 frames (55320 from 52:54:00:b0:e4:01, 51673 from 52:54:00:d0:48:01), most in 10 s: 18709, from 13.8549 s (Host2 sends 1400 datagrams through the MLAG primary), most in 1 s: 6022 · fail: 18709 frames in 10 s, above the limit of 300.
- switch2:eth1 · 106996 frames (55321 from 52:54:00:b0:e4:01, 51675 from 52:54:00:d0:48:01), most in 10 s: 18709, from 13.8549 s (Host2 sends 1400 datagrams through the MLAG primary), most in 1 s: 6022 · fail: 18709 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 0 unreachable, longest interval 5.00012 s.
- switch2 · 38 samples, 0 unreachable, longest interval 5.00008 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.168 | 9.832 | 129 | 90 |
| switch1 | ether2 | -0.168 | 9.832 | 34 | 31 |
| switch1 | ether3 | -0.168 | 9.832 | 113 | 110 |
| switch1 | ether4 | -0.168 | 9.832 | 19 | 11 |
| switch1 | ether5 | -0.168 | 9.832 | 113 | 110 |
| switch1 | bridge | -0.168 | 9.832 | 0 | 3 |
| switch1 | host1 | -0.168 | 9.832 | 113 | 110 |
| switch1 | host2 | -0.168 | 9.832 | 19 | 11 |
| switch1 | host3 | -0.168 | 9.832 | 113 | 110 |
| switch1 | lo | -0.168 | 9.832 | 1 | 1 |
| switch1 | mgmt | -0.168 | 9.832 | 131 | 88 |
| switch2 | ether1 | -0.168 | 9.832 | 18 | 13 |
| switch2 | ether2 | -0.168 | 9.832 | 29 | 31 |
| switch2 | ether3 | -0.168 | 9.832 | 16 | 10 |
| switch2 | ether4 | -0.168 | 9.832 | 14 | 12 |
| switch2 | ether5 | -0.168 | 9.832 | 16 | 10 |
| switch2 | bridge | -0.168 | 9.832 | 0 | 3 |
| switch2 | host1 | -0.168 | 9.832 | 16 | 10 |
| switch2 | host2 | -0.168 | 9.832 | 14 | 12 |
| switch2 | host3 | -0.168 | 9.832 | 16 | 10 |
| switch2 | lo | -0.168 | 9.832 | 1 | 1 |
| switch2 | mgmt | -0.168 | 9.832 | 20 | 15 |

**Host2 sends 1400 datagrams through the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 9.832 | 34.832 | 36 | 32 |
| switch1 | ether2 | 9.832 | 34.832 | 17199 | 16166 |
| switch1 | ether3 | 9.832 | 34.832 | 263 | 265 |
| switch1 | ether4 | 9.832 | 34.832 | 36 | 1424 |
| switch1 | ether5 | 9.832 | 34.832 | 1669 | 265 |
| switch1 | bridge | 9.832 | 34.832 | 0 | 3 |
| switch1 | host1 | 9.832 | 34.832 | 263 | 265 |
| switch1 | host2 | 9.832 | 34.832 | 36 | 1424 |
| switch1 | host3 | 9.832 | 34.832 | 1669 | 265 |
| switch1 | lo | 9.832 | 34.832 | 1 | 1 |
| switch1 | mgmt | 9.832 | 34.832 | 38 | 34 |
| switch2 | ether1 | 9.832 | 34.832 | 39 | 36 |
| switch2 | ether2 | 9.832 | 34.832 | 16166 | 17199 |
| switch2 | ether3 | 9.832 | 34.832 | 33 | 25 |
| switch2 | ether4 | 9.832 | 34.832 | 29 | 32 |
| switch2 | ether5 | 9.832 | 34.832 | 30 | 24 |
| switch2 | bridge | 9.832 | 34.832 | 0 | 3 |
| switch2 | host1 | 9.832 | 34.832 | 33 | 25 |
| switch2 | host2 | 9.832 | 34.832 | 29 | 32 |
| switch2 | host3 | 9.832 | 34.832 | 30 | 24 |
| switch2 | lo | 9.832 | 34.832 | 1 | 1 |
| switch2 | mgmt | 9.832 | 34.832 | 41 | 37 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.832 | 154.832 | 191 | 158 |
| switch1 | ether2 | 34.832 | 154.832 | 38047 | 35433 |
| switch1 | ether3 | 34.832 | 154.832 | 1289 | 1278 |
| switch1 | ether4 | 34.832 | 154.832 | 136 | 115 |
| switch1 | ether5 | 34.832 | 154.832 | 1292 | 1278 |
| switch1 | bridge | 34.832 | 154.832 | 4 | 16 |
| switch1 | host1 | 34.832 | 154.832 | 1289 | 1278 |
| switch1 | host2 | 34.832 | 154.832 | 136 | 115 |
| switch1 | host3 | 34.832 | 154.832 | 1292 | 1278 |
| switch1 | lo | 34.832 | 154.832 | 4 | 4 |
| switch1 | mgmt | 34.832 | 154.832 | 198 | 164 |
| switch2 | ether1 | 34.832 | 154.832 | 195 | 166 |
| switch2 | ether2 | 34.832 | 154.832 | 35433 | 38047 |
| switch2 | ether3 | 34.832 | 154.832 | 134 | 116 |
| switch2 | ether4 | 34.832 | 154.832 | 130 | 121 |
| switch2 | ether5 | 34.832 | 154.832 | 131 | 115 |
| switch2 | bridge | 34.832 | 154.832 | 4 | 16 |
| switch2 | host1 | 34.832 | 154.832 | 134 | 116 |
| switch2 | host2 | 34.832 | 154.832 | 130 | 121 |
| switch2 | host3 | 34.832 | 154.832 | 131 | 115 |
| switch2 | lo | 34.832 | 154.832 | 4 | 4 |
| switch2 | mgmt | 34.832 | 154.832 | 202 | 172 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 154.832 | 184.832 | 47 | 34 |
| switch1 | ether2 | 154.832 | 184.832 | 74 | 74 |
| switch1 | ether3 | 154.832 | 184.832 | 323 | 319 |
| switch1 | ether4 | 154.832 | 184.832 | 33 | 29 |
| switch1 | ether5 | 154.832 | 184.832 | 323 | 319 |
| switch1 | bridge | 154.832 | 184.832 | 0 | 3 |
| switch1 | host1 | 154.832 | 184.832 | 323 | 319 |
| switch1 | host2 | 154.832 | 184.832 | 33 | 29 |
| switch1 | host3 | 154.832 | 184.832 | 323 | 319 |
| switch1 | lo | 154.832 | 184.832 | 1 | 1 |
| switch1 | mgmt | 154.832 | 184.832 | 49 | 35 |
| switch2 | ether1 | 154.832 | 184.832 | 56 | 39 |
| switch2 | ether2 | 154.832 | 184.832 | 74 | 74 |
| switch2 | ether3 | 154.832 | 184.832 | 33 | 29 |
| switch2 | ether4 | 154.832 | 184.832 | 33 | 29 |
| switch2 | ether5 | 154.832 | 184.832 | 33 | 29 |
| switch2 | bridge | 154.832 | 184.832 | 0 | 3 |
| switch2 | host1 | 154.832 | 184.832 | 33 | 29 |
| switch2 | host2 | 154.832 | 184.832 | 33 | 29 |
| switch2 | host3 | 154.832 | 184.832 | 33 | 29 |
| switch2 | lo | 154.832 | 184.832 | 1 | 1 |
| switch2 | mgmt | 154.832 | 184.832 | 58 | 41 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.044 | test | duplicate-burst-primary-long started in lab small-shared-mac |
| -0.506 | state | lab state before the test, try 1: pass |
| -0.467 | switch1 log | script,info networka duplicate-burst-primary-long start |
| -0.425 | switch2 log | script,info networka duplicate-burst-primary-long start |
| -0.420 | switch log | marker 'networka duplicate-burst-primary-long start' written on switch1, switch2 |
| -0.169 | state | check before the steps: pass |
| -0.169 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.169 | state | Both switches run with spanning tree off. pass |
| -0.169 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.169 | state | watching MLAG state on switch1, switch2 |
| -0.168 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.168 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.107 | capture | started at host1:bond0 |
| -0.107 | capture | started at switch1:eth2 |
| -0.057 | capture | started at host1:eth1 |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch1:eth3 |
| -0.057 | capture | started at switch2:eth1 |
| -0.057 | capture | started at switch2:eth3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.817 | quiet window | clean |
| 3.817 | step | Baseline with one sender on the MLAG primary |
| 13.817 | step | Host2 sends 1400 datagrams through the MLAG primary |
| 22.258 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch1:eth2 0 of 1 |
| 32.243 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch1:eth2 0 of 1 |
| 33.906 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch1:eth2 0 of 1 |
| 38.037 | step | Only host1 sends from its MAC |
| 84.035 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch1:eth2 0 of 1 |
| 87.972 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 87.972 | switch2 log | bridge,warning "bridge" peer link down |
| 87.991 | switch1 log | bridge,warning "bridge" peer disconnected |
| 87.991 | switch1 log | bridge,warning "bridge" peer link down |
| 158.038 | step | Only host1 sends from its MAC, last 30 s |
| 188.038 | state | MLAG-state sampling stopped |
| 188.039 | steps | last step ended |
| 188.912 | state | check after the steps: pass |
| 188.912 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 188.912 | state | Both switches run with spanning tree off. pass |
| 188.912 | state | Both cables of every host are eligible in its LACP bond. pass |
| 188.912 | streams | measurement ended; captures wait for final replies |
| 189.430 | stopped | captures and streams stopped |
| 189.464 | switch1 log | script,info networka duplicate-burst-primary-long end |
| 189.493 | switch2 log | script,info networka duplicate-burst-primary-long end |
| 189.497 | switch log | marker 'networka duplicate-burst-primary-long end' written on switch1, switch2 |
