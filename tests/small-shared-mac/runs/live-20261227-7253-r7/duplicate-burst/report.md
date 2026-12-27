# FAIL — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- Step Only host1 sends from its MAC is fail.
- Step Only host1 sends from its MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 7584 frames in 10 s, above the limit of 300, switch2:eth1: 7584 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 2 at one ping every 100 ms | 0 to 0.209391 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 6 at one ping every 100 ms | 0 to 0.211922 s | fail |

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
- switch1:eth1 · 44429 frames (22928 from 52:54:00:f5:05:01, 21501 from 52:54:00:f5:06:01), most in 10 s: 7584, from 4.46325 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 1109 · fail: 7584 frames in 10 s, above the limit of 300.
- switch2:eth1 · 44429 frames (22928 from 52:54:00:f5:05:01, 21501 from 52:54:00:f5:06:01), most in 10 s: 7584, from 4.46326 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 1109 · fail: 7584 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.01262 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00904 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.130 | 14.872 | 88 | 71 |
| switch1 | ether2 | -0.130 | 14.872 | 4091 | 3868 |
| switch1 | ether3 | -0.130 | 14.872 | 165 | 164 |
| switch1 | ether4 | -0.130 | 14.872 | 27 | 111 |
| switch1 | ether5 | -0.130 | 14.872 | 262 | 167 |
| switch1 | bridge | -0.130 | 14.872 | 0 | 2 |
| switch1 | host1 | -0.130 | 14.872 | 165 | 164 |
| switch1 | host2 | -0.130 | 14.872 | 27 | 111 |
| switch1 | host3 | -0.130 | 14.872 | 262 | 167 |
| switch1 | mgmt | -0.130 | 14.872 | 89 | 65 |
| switch2 | ether1 | -0.130 | 14.872 | 109 | 89 |
| switch2 | ether2 | -0.130 | 14.872 | 3868 | 4091 |
| switch2 | ether3 | -0.130 | 14.872 | 22 | 16 |
| switch2 | ether4 | -0.130 | 14.872 | 19 | 19 |
| switch2 | ether5 | -0.130 | 14.872 | 21 | 15 |
| switch2 | bridge | -0.130 | 14.872 | 0 | 2 |
| switch2 | host1 | -0.130 | 14.872 | 22 | 16 |
| switch2 | host2 | -0.130 | 14.872 | 19 | 19 |
| switch2 | host3 | -0.130 | 14.872 | 21 | 15 |
| switch2 | mgmt | -0.130 | 14.872 | 110 | 80 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.872 | 134.917 | 202 | 172 |
| switch1 | ether2 | 14.872 | 134.917 | 17185 | 16097 |
| switch1 | ether3 | 14.872 | 134.917 | 1283 | 1287 |
| switch1 | ether4 | 14.872 | 134.917 | 140 | 116 |
| switch1 | ether5 | 14.872 | 134.917 | 1292 | 1290 |
| switch1 | bridge | 14.872 | 134.917 | 0 | 8 |
| switch1 | host1 | 14.872 | 134.917 | 1283 | 1287 |
| switch1 | host2 | 14.872 | 134.917 | 140 | 116 |
| switch1 | host3 | 14.872 | 134.917 | 1292 | 1290 |
| switch1 | mgmt | 14.872 | 134.917 | 206 | 169 |
| switch2 | ether1 | 14.872 | 134.923 | 201 | 175 |
| switch2 | ether2 | 14.872 | 134.923 | 16097 | 17183 |
| switch2 | ether3 | 14.872 | 134.923 | 131 | 118 |
| switch2 | ether4 | 14.872 | 134.923 | 123 | 129 |
| switch2 | ether5 | 14.872 | 134.923 | 123 | 116 |
| switch2 | bridge | 14.872 | 134.923 | 0 | 8 |
| switch2 | host1 | 14.872 | 134.923 | 131 | 118 |
| switch2 | host2 | 14.872 | 134.923 | 123 | 129 |
| switch2 | host3 | 14.872 | 134.923 | 123 | 116 |
| switch2 | mgmt | 14.872 | 134.923 | 205 | 172 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.917 | 164.929 | 53 | 62 |
| switch1 | ether2 | 134.917 | 164.929 | 1543 | 1431 |
| switch1 | ether3 | 134.917 | 164.929 | 305 | 320 |
| switch1 | ether4 | 134.917 | 164.929 | 51 | 28 |
| switch1 | ether5 | 134.917 | 164.929 | 322 | 323 |
| switch1 | bridge | 134.917 | 164.929 | 0 | 2 |
| switch1 | host1 | 134.917 | 164.929 | 305 | 320 |
| switch1 | host2 | 134.917 | 164.929 | 51 | 28 |
| switch1 | host3 | 134.917 | 164.929 | 322 | 323 |
| switch1 | mgmt | 134.917 | 164.929 | 53 | 63 |
| switch2 | ether1 | 134.923 | 164.928 | 60 | 59 |
| switch2 | ether2 | 134.923 | 164.928 | 1431 | 1545 |
| switch2 | ether3 | 134.923 | 164.928 | 44 | 29 |
| switch2 | ether4 | 134.923 | 164.928 | 31 | 51 |
| switch2 | ether5 | 134.923 | 164.928 | 32 | 28 |
| switch2 | bridge | 134.923 | 164.928 | 0 | 2 |
| switch2 | host1 | 134.923 | 164.928 | 44 | 29 |
| switch2 | host2 | 134.923 | 164.928 | 31 | 51 |
| switch2 | host3 | 134.923 | 164.928 | 32 | 28 |
| switch2 | mgmt | 134.923 | 164.928 | 60 | 60 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.289 | test | duplicate-burst started in lab shortdup1 |
| -0.510 | state | lab state before the test, try 1: pass |
| -0.462 | switch1 log | script,info networka duplicate-burst start |
| -0.413 | switch2 log | script,info networka duplicate-burst start |
| -0.408 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.132 | state | check before the steps: pass |
| -0.132 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.132 | state | Both switches run with spanning tree off. pass |
| -0.132 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.131 | state | watching MLAG state on switch1, switch2 |
| -0.130 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.130 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | capture | started at host1:bond0 |
| -0.118 | capture | started at host2:eth1 |
| -0.117 | capture | started at host2:eth2 |
| -0.117 | capture | started at host2:shared-mac |
| -0.117 | capture | started at host3:bond0 |
| -0.117 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.831 | quiet window | clean |
| 3.831 | step | host2 sends 96 datagrams from host1's MAC |
| 14.940 | step | Only host1 sends from its MAC |
| 24.321 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, reply absent at source |
| 118.090 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 134.950 | step | Only host1 sends from its MAC, last 30 s |
| 138.605 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 140.379 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 146.171 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 147.818 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 152.500 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 152.652 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 157.886 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 161.679 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 165.069 | state | MLAG-state sampling stopped |
| 165.069 | steps | last step ended |
| 165.970 | state | check after the steps: pass |
| 165.970 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 165.970 | state | Both switches run with spanning tree off. pass |
| 165.970 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.970 | streams | measurement ended; captures wait for final replies |
| 166.485 | stopped | captures and streams stopped |
| 166.523 | switch1 log | script,info networka duplicate-burst end |
| 166.586 | switch2 log | script,info networka duplicate-burst end |
| 166.600 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
