# FAIL — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- Step Only host1 sends from its MAC is fail.
- Step Only host1 sends from its MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 4607 frames in 10 s, above the limit of 300, switch2:eth1: 4607 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 7 at one ping every 100 ms | 0.205307 to 0.411021 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 18 at one ping every 100 ms | 0.106602 to 0.32558 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 8 at one ping every 100 ms | 0 to 0.21419 s | fail |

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
- switch1:eth1 · 24783 frames (12389 from 52:54:00:f5:02:01, 12394 from 52:54:00:f5:06:01), most in 10 s: 4607, from 21.9762 s (Only host1 sends from its MAC), most in 1 s: 601 · fail: 4607 frames in 10 s, above the limit of 300.
- switch2:eth1 · 24783 frames (12389 from 52:54:00:f5:02:01, 12394 from 52:54:00:f5:06:01), most in 10 s: 4607, from 21.9762 s (Only host1 sends from its MAC), most in 1 s: 601 · fail: 4607 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.0952 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.02128 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.138 | 14.864 | 116 | 100 |
| switch1 | ether2 | -0.138 | 14.864 | 1709 | 1693 |
| switch1 | ether3 | -0.138 | 14.864 | 166 | 178 |
| switch1 | ether4 | -0.138 | 14.864 | 51 | 120 |
| switch1 | ether5 | -0.138 | 14.864 | 274 | 180 |
| switch1 | host1 | -0.138 | 14.864 | 166 | 178 |
| switch1 | host2 | -0.138 | 14.864 | 51 | 120 |
| switch1 | host3 | -0.138 | 14.864 | 274 | 180 |
| switch1 | mgmt | -0.138 | 14.864 | 116 | 88 |
| switch2 | ether1 | -0.138 | 14.867 | 104 | 100 |
| switch2 | ether2 | -0.138 | 14.867 | 1688 | 1705 |
| switch2 | ether3 | -0.138 | 14.867 | 26 | 23 |
| switch2 | ether4 | -0.138 | 14.867 | 21 | 35 |
| switch2 | ether5 | -0.138 | 14.867 | 22 | 22 |
| switch2 | host1 | -0.138 | 14.867 | 26 | 23 |
| switch2 | host2 | -0.138 | 14.867 | 21 | 35 |
| switch2 | host3 | -0.138 | 14.867 | 22 | 22 |
| switch2 | mgmt | -0.138 | 14.867 | 104 | 88 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.864 | 135.014 | 222 | 238 |
| switch1 | ether2 | 14.864 | 135.014 | 9506 | 9504 |
| switch1 | ether3 | 14.864 | 135.014 | 1248 | 1286 |
| switch1 | ether4 | 14.864 | 135.014 | 167 | 113 |
| switch1 | ether5 | 14.864 | 135.014 | 1292 | 1286 |
| switch1 | bridge | 14.864 | 135.014 | 0 | 8 |
| switch1 | host1 | 14.864 | 135.014 | 1248 | 1286 |
| switch1 | host2 | 14.864 | 135.014 | 167 | 113 |
| switch1 | host3 | 14.864 | 135.014 | 1292 | 1286 |
| switch1 | mgmt | 14.864 | 135.014 | 223 | 233 |
| switch2 | ether1 | 14.867 | 134.941 | 227 | 245 |
| switch2 | ether2 | 14.867 | 134.941 | 9504 | 9505 |
| switch2 | ether3 | 14.867 | 134.941 | 148 | 114 |
| switch2 | ether4 | 14.867 | 134.941 | 119 | 165 |
| switch2 | ether5 | 14.867 | 134.941 | 121 | 112 |
| switch2 | bridge | 14.867 | 134.941 | 0 | 8 |
| switch2 | host1 | 14.867 | 134.941 | 148 | 114 |
| switch2 | host2 | 14.867 | 134.941 | 119 | 165 |
| switch2 | host3 | 14.867 | 134.941 | 121 | 112 |
| switch2 | mgmt | 14.867 | 134.941 | 228 | 240 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 135.014 | 165.027 | 54 | 61 |
| switch1 | ether2 | 135.014 | 165.027 | 1152 | 1149 |
| switch1 | ether3 | 135.014 | 165.027 | 305 | 322 |
| switch1 | ether4 | 135.014 | 165.027 | 48 | 28 |
| switch1 | ether5 | 135.014 | 165.027 | 322 | 323 |
| switch1 | bridge | 135.014 | 165.027 | 0 | 2 |
| switch1 | host1 | 135.014 | 165.027 | 305 | 322 |
| switch1 | host2 | 135.014 | 165.027 | 48 | 28 |
| switch1 | host3 | 135.014 | 165.027 | 322 | 323 |
| switch1 | mgmt | 135.014 | 165.027 | 55 | 62 |
| switch2 | ether1 | 134.941 | 164.974 | 55 | 58 |
| switch2 | ether2 | 134.941 | 164.974 | 1149 | 1152 |
| switch2 | ether3 | 134.941 | 164.974 | 39 | 30 |
| switch2 | ether4 | 134.941 | 164.974 | 30 | 48 |
| switch2 | ether5 | 134.941 | 164.974 | 29 | 29 |
| switch2 | bridge | 134.941 | 164.974 | 0 | 2 |
| switch2 | host1 | 134.941 | 164.974 | 39 | 30 |
| switch2 | host2 | 134.941 | 164.974 | 30 | 48 |
| switch2 | host3 | 134.941 | 164.974 | 29 | 29 |
| switch2 | mgmt | 134.941 | 164.974 | 56 | 59 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.888 | test | duplicate-burst started in lab shortdup1 |
| -0.542 | state | lab state before the test, try 1: pass |
| -0.494 | switch1 log | script,info networka duplicate-burst start |
| -0.437 | switch2 log | script,info networka duplicate-burst start |
| -0.422 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | Both switches show MLAG connected. pass |
| -0.140 | state | Both switches run with spanning tree off. pass |
| -0.140 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.139 | state | watching MLAG state on switch1, switch2 |
| -0.138 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.138 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | capture | started at host1:bond0 |
| -0.117 | capture | started at host2:eth1 |
| -0.116 | capture | started at host2:eth2 |
| -0.116 | capture | started at host2:shared-mac |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.345 | quiet window | clean |
| 4.346 | step | host2 sends 96 datagrams from host1's MAC |
| 4.888 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.205 to 0.411 s, reply absent at source |
| 5.301 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 9.069 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 9.274 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, reply absent at source |
| 11.219 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 15.847 | step | Only host1 sends from its MAC |
| 45.892 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 47.115 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.226 s, reply absent at source |
| 47.744 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.214 s, reply absent at source |
| 51.223 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 56.339 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 61.320 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 61.409 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 66.324 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 66.399 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 70.003 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.224 s, reply absent at source |
| 71.401 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 73.478 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.326 s, reply absent at source |
| 77.078 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 83.851 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.201 s, reply absent at source |
| 86.424 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 91.410 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 92.533 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 96.421 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 99.809 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 106.538 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 111.593 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 115.317 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, reply absent at source |
| 116.511 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 117.962 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 119.408 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.232 s, reply absent at source |
| 121.512 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 121.813 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.23 s, reply absent at source |
| 122.535 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 126.608 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 131.772 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 134.524 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.217 s, reply absent at source |
| 135.454 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 135.850 | step | Only host1 sends from its MAC, last 30 s |
| 136.900 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, reply absent at source |
| 138.253 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 138.762 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 142.051 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 145.127 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 151.092 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 156.827 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.214 s, reply absent at source |
| 159.537 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 165.859 | state | MLAG-state sampling stopped |
| 165.866 | steps | last step ended |
| 167.386 | state | check after the steps: pass |
| 167.386 | state | Both switches show MLAG connected. pass |
| 167.386 | state | Both switches run with spanning tree off. pass |
| 167.386 | state | Both cables of every host are eligible in its LACP bond. pass |
| 167.387 | streams | measurement ended; captures wait for final replies |
| 167.951 | stopped | captures and streams stopped |
| 168.032 | switch1 log | script,info networka duplicate-burst end |
| 168.162 | switch2 log | script,info networka duplicate-burst end |
| 168.202 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
