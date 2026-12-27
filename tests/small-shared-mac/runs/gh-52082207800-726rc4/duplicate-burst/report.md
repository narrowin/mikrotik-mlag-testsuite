# FAIL — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- Step Only host1 sends from its MAC is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 14457 frames in 10 s, above the limit of 300, switch2:eth1: 14457 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 5 at one ping every 100 ms | 0 to 0.209018 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## host2 sends 96 datagrams from host1's MAC

**pass**
- Destination capture · 0 lost, 0 duplicates.
- host2:eth1 · 12 flows, 96 packets, 1056 UDP payload bytes, 100%.
- host2:eth2 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 63657 frames (33147 from 52:54:00:b0:d8:01, 30510 from 52:54:00:b9:24:01), most in 10 s: 14457, from 3.9074 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 4206 · fail: 14457 frames in 10 s, above the limit of 300.
- switch2:eth1 · 63657 frames (33147 from 52:54:00:b0:d8:01, 30510 from 52:54:00:b9:24:01), most in 10 s: 14457, from 3.90741 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 4206 · fail: 14457 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.00017 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00014 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.219 | 14.781 | 120 | 88 |
| switch1 | ether2 | -0.219 | 14.781 | 7551 | 7074 |
| switch1 | ether3 | -0.219 | 14.781 | 167 | 165 |
| switch1 | ether4 | -0.219 | 14.781 | 30 | 113 |
| switch1 | ether5 | -0.219 | 14.781 | 266 | 164 |
| switch1 | bridge | -0.219 | 14.781 | 0 | 3 |
| switch1 | host1 | -0.219 | 14.781 | 167 | 165 |
| switch1 | host2 | -0.219 | 14.781 | 30 | 113 |
| switch1 | host3 | -0.219 | 14.781 | 266 | 164 |
| switch1 | lo | -0.219 | 14.781 | 1 | 1 |
| switch1 | mgmt | -0.219 | 14.781 | 122 | 86 |
| switch2 | ether1 | -0.219 | 14.782 | 128 | 84 |
| switch2 | ether2 | -0.219 | 14.782 | 7012 | 7487 |
| switch2 | ether3 | -0.219 | 14.782 | 26 | 17 |
| switch2 | ether4 | -0.219 | 14.782 | 22 | 21 |
| switch2 | ether5 | -0.219 | 14.782 | 24 | 16 |
| switch2 | bridge | -0.219 | 14.782 | 0 | 3 |
| switch2 | host1 | -0.219 | 14.782 | 27 | 18 |
| switch2 | host2 | -0.219 | 14.782 | 23 | 22 |
| switch2 | host3 | -0.219 | 14.782 | 25 | 17 |
| switch2 | lo | -0.219 | 14.782 | 1 | 1 |
| switch2 | mgmt | -0.219 | 14.782 | 136 | 86 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.781 | 134.784 | 208 | 157 |
| switch1 | ether2 | 14.781 | 134.784 | 25570 | 23404 |
| switch1 | ether3 | 14.781 | 134.784 | 1290 | 1282 |
| switch1 | ether4 | 14.781 | 134.784 | 141 | 115 |
| switch1 | ether5 | 14.781 | 134.784 | 1296 | 1282 |
| switch1 | bridge | 14.781 | 134.784 | 4 | 16 |
| switch1 | host1 | 14.781 | 134.784 | 1290 | 1282 |
| switch1 | host2 | 14.781 | 134.784 | 141 | 115 |
| switch1 | host3 | 14.781 | 134.784 | 1296 | 1282 |
| switch1 | lo | 14.781 | 134.784 | 4 | 4 |
| switch1 | mgmt | 14.781 | 134.784 | 215 | 163 |
| switch2 | ether1 | 14.782 | 134.784 | 211 | 162 |
| switch2 | ether2 | 14.782 | 134.784 | 23466 | 25635 |
| switch2 | ether3 | 14.782 | 134.784 | 135 | 117 |
| switch2 | ether4 | 14.782 | 134.784 | 131 | 126 |
| switch2 | ether5 | 14.782 | 134.784 | 133 | 116 |
| switch2 | bridge | 14.782 | 134.784 | 4 | 16 |
| switch2 | host1 | 14.782 | 134.784 | 134 | 116 |
| switch2 | host2 | 14.782 | 134.784 | 130 | 125 |
| switch2 | host3 | 14.782 | 134.784 | 132 | 115 |
| switch2 | lo | 14.782 | 134.784 | 4 | 4 |
| switch2 | mgmt | 14.782 | 134.784 | 212 | 164 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.784 | 164.784 | 53 | 38 |
| switch1 | ether2 | 134.784 | 164.784 | 70 | 70 |
| switch1 | ether3 | 134.784 | 164.784 | 322 | 319 |
| switch1 | ether4 | 134.784 | 164.784 | 32 | 29 |
| switch1 | ether5 | 134.784 | 164.784 | 322 | 319 |
| switch1 | bridge | 134.784 | 164.784 | 0 | 3 |
| switch1 | host1 | 134.784 | 164.784 | 322 | 319 |
| switch1 | host2 | 134.784 | 164.784 | 32 | 29 |
| switch1 | host3 | 134.784 | 164.784 | 322 | 319 |
| switch1 | lo | 134.784 | 164.784 | 1 | 1 |
| switch1 | mgmt | 134.784 | 164.784 | 55 | 40 |
| switch2 | ether1 | 134.784 | 164.784 | 51 | 41 |
| switch2 | ether2 | 134.784 | 164.784 | 70 | 70 |
| switch2 | ether3 | 134.784 | 164.784 | 32 | 29 |
| switch2 | ether4 | 134.784 | 164.784 | 32 | 29 |
| switch2 | ether5 | 134.784 | 164.784 | 32 | 29 |
| switch2 | bridge | 134.784 | 164.784 | 0 | 3 |
| switch2 | host1 | 134.784 | 164.784 | 32 | 29 |
| switch2 | host2 | 134.784 | 164.784 | 32 | 29 |
| switch2 | host3 | 134.784 | 164.784 | 32 | 29 |
| switch2 | lo | 134.784 | 164.784 | 1 | 1 |
| switch2 | mgmt | 134.784 | 164.784 | 53 | 43 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.116 | test | duplicate-burst started in lab small-shared-mac |
| -0.537 | state | lab state before the test, try 1: pass |
| -0.501 | switch1 log | script,info networka duplicate-burst start |
| -0.472 | switch2 log | script,info networka duplicate-burst start |
| -0.471 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.220 | state | check before the steps: pass |
| -0.220 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.220 | state | Both switches run with spanning tree off. pass |
| -0.220 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.219 | state | watching MLAG state on switch1, switch2 |
| -0.219 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.219 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:eth1 |
| -0.058 | capture | started at host2:eth2 |
| -0.058 | capture | started at host2:shared-mac |
| -0.058 | capture | started at host3:bond0 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch2:eth1 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.859 | quiet window | clean |
| 3.860 | step | host2 sends 96 datagrams from host1's MAC |
| 14.892 | step | Only host1 sends from its MAC |
| 16.536 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 27.144 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 29.016 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 43.367 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 53.040 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 56.296 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 56.296 | switch2 log | bridge,warning "bridge" peer link down |
| 56.316 | switch1 log | bridge,warning "bridge" peer disconnected |
| 56.316 | switch1 log | bridge,warning "bridge" peer link down |
| 134.892 | step | Only host1 sends from its MAC, last 30 s |
| 164.893 | state | MLAG-state sampling stopped |
| 164.893 | steps | last step ended |
| 165.777 | state | check after the steps: pass |
| 165.777 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 165.777 | state | Both switches run with spanning tree off. pass |
| 165.777 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.777 | streams | measurement ended; captures wait for final replies |
| 166.291 | stopped | captures and streams stopped |
| 166.320 | switch1 log | script,info networka duplicate-burst end |
| 166.361 | switch2 log | script,info networka duplicate-burst end |
| 166.367 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
