# FAIL — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- After the steps, host1-to-host3: 1 ping lost in total at one ping every 100 ms, longest measured outage 0 to 0.211322 s, 0 duplicated.
- Step Only host1 sends from its MAC is fail.
- Step Only host1 sends from its MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 7295 frames in 10 s, above the limit of 300, switch2:eth1: 7295 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 29 at one ping every 100 ms | 0 to 0.238497 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 13 at one ping every 100 ms | 0 to 0.220194 s | fail |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · fail

- host1:bond0 → host3:bond0 · 1 ping lost in total at one ping every 100 ms, longest measured outage 0 to 0.211322 s · 0 duplicates

## host2 sends 96 datagrams from host1's MAC

**pass**
- Destination capture · 0 lost, 0 duplicates.
- host2:eth1 · 12 flows, 96 packets, 1056 UDP payload bytes, 100%.
- host2:eth2 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 32658 frames (16622 from 52:54:00:f5:04:01, 16036 from 52:54:00:f5:05:01), most in 10 s: 7295, from 4.25442 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 964 · fail: 7295 frames in 10 s, above the limit of 300.
- switch2:eth1 · 32658 frames (16622 from 52:54:00:f5:04:01, 16036 from 52:54:00:f5:05:01), most in 10 s: 7295, from 4.25443 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 964 · fail: 7295 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.02409 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00819 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.129 | 14.873 | 111 | 93 |
| switch1 | ether2 | -0.129 | 14.873 | 3811 | 3809 |
| switch1 | ether3 | -0.129 | 14.873 | 163 | 167 |
| switch1 | ether4 | -0.129 | 14.873 | 25 | 114 |
| switch1 | ether5 | -0.129 | 14.873 | 262 | 167 |
| switch1 | bridge | -0.129 | 14.873 | 0 | 2 |
| switch1 | host1 | -0.129 | 14.873 | 163 | 167 |
| switch1 | host2 | -0.129 | 14.873 | 25 | 114 |
| switch1 | host3 | -0.129 | 14.873 | 262 | 167 |
| switch1 | mgmt | -0.129 | 14.873 | 110 | 83 |
| switch2 | ether1 | -0.128 | 14.879 | 106 | 92 |
| switch2 | ether2 | -0.128 | 14.879 | 3809 | 3811 |
| switch2 | ether3 | -0.128 | 14.879 | 27 | 20 |
| switch2 | ether4 | -0.128 | 14.879 | 22 | 26 |
| switch2 | ether5 | -0.128 | 14.879 | 24 | 19 |
| switch2 | host1 | -0.128 | 14.879 | 27 | 20 |
| switch2 | host2 | -0.128 | 14.879 | 22 | 26 |
| switch2 | host3 | -0.128 | 14.879 | 24 | 19 |
| switch2 | mgmt | -0.128 | 14.879 | 107 | 85 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.873 | 129.922 | 214 | 223 |
| switch1 | ether2 | 14.873 | 129.922 | 10511 | 10114 |
| switch1 | ether3 | 14.873 | 129.922 | 1183 | 1240 |
| switch1 | ether4 | 14.873 | 129.922 | 187 | 110 |
| switch1 | ether5 | 14.873 | 129.922 | 1245 | 1243 |
| switch1 | bridge | 14.873 | 129.922 | 0 | 8 |
| switch1 | host1 | 14.873 | 129.922 | 1183 | 1240 |
| switch1 | host2 | 14.873 | 129.922 | 187 | 110 |
| switch1 | host3 | 14.873 | 129.922 | 1245 | 1243 |
| switch1 | mgmt | 14.873 | 129.922 | 216 | 219 |
| switch2 | ether1 | 14.879 | 134.914 | 219 | 237 |
| switch2 | ether2 | 14.879 | 134.914 | 10552 | 10987 |
| switch2 | ether3 | 14.879 | 134.914 | 160 | 119 |
| switch2 | ether4 | 14.879 | 134.914 | 123 | 186 |
| switch2 | ether5 | 14.879 | 134.914 | 123 | 115 |
| switch2 | bridge | 14.879 | 134.914 | 0 | 8 |
| switch2 | host1 | 14.879 | 134.914 | 160 | 119 |
| switch2 | host2 | 14.879 | 134.914 | 123 | 186 |
| switch2 | host3 | 14.879 | 134.914 | 123 | 115 |
| switch2 | mgmt | 14.879 | 134.914 | 221 | 233 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 129.922 | 164.934 | 66 | 70 |
| switch1 | ether2 | 129.922 | 164.934 | 2233 | 2057 |
| switch1 | ether3 | 129.922 | 164.934 | 356 | 377 |
| switch1 | ether4 | 129.922 | 164.934 | 56 | 33 |
| switch1 | ether5 | 129.922 | 164.934 | 378 | 377 |
| switch1 | bridge | 129.922 | 164.934 | 0 | 2 |
| switch1 | host1 | 129.922 | 164.934 | 356 | 377 |
| switch1 | host2 | 129.922 | 164.934 | 56 | 33 |
| switch1 | host3 | 129.922 | 164.934 | 378 | 377 |
| switch1 | mgmt | 129.922 | 164.934 | 67 | 71 |
| switch2 | ether1 | 134.914 | 164.928 | 47 | 56 |
| switch2 | ether2 | 134.914 | 164.928 | 1618 | 1759 |
| switch2 | ether3 | 134.914 | 164.928 | 40 | 29 |
| switch2 | ether4 | 134.914 | 164.928 | 31 | 52 |
| switch2 | ether5 | 134.914 | 164.928 | 30 | 28 |
| switch2 | bridge | 134.914 | 164.928 | 0 | 2 |
| switch2 | host1 | 134.914 | 164.928 | 40 | 29 |
| switch2 | host2 | 134.914 | 164.928 | 31 | 52 |
| switch2 | host3 | 134.914 | 164.928 | 30 | 28 |
| switch2 | mgmt | 134.914 | 164.928 | 48 | 56 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.757 | test | duplicate-burst started in lab shortdup1 |
| -0.500 | state | lab state before the test, try 1: pass |
| -0.450 | switch1 log | script,info networka duplicate-burst start |
| -0.409 | switch2 log | script,info networka duplicate-burst start |
| -0.402 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | Both switches show MLAG connected. pass |
| -0.130 | state | Both switches run with spanning tree off. pass |
| -0.130 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.129 | state | watching MLAG state on switch1, switch2 |
| -0.129 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | capture | started at host1:bond0 |
| -0.119 | capture | started at host2:eth1 |
| -0.118 | capture | started at host2:eth2 |
| -0.118 | capture | started at host2:shared-mac |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.793 | quiet window | clean |
| 3.794 | step | host2 sends 96 datagrams from host1's MAC |
| 14.917 | step | Only host1 sends from its MAC |
| 43.430 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.214 s, reply absent at source |
| 49.843 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, reply absent at source |
| 52.279 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 58.517 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 62.318 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 63.047 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 63.565 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 71.736 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 76.310 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 77.128 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 78.256 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 88.342 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 89.412 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 91.922 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.238 s, reply absent at source |
| 92.147 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, reply absent at source |
| 94.199 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.217 s, reply absent at source |
| 94.300 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 94.406 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 94.412 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 96.651 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 99.306 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 99.399 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, reply absent at source |
| 103.572 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 106.114 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 106.730 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 108.677 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.202 s, reply absent at source |
| 114.465 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 115.576 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 117.023 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 117.339 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 117.543 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 119.328 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 119.476 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 124.417 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 126.469 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 127.481 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 129.528 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 134.921 | step | Only host1 sends from its MAC, last 30 s |
| 139.296 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 140.439 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 144.217 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 146.372 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.22 s, reply absent at source |
| 147.501 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 150.710 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 151.527 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 152.047 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.219 s, reply absent at source |
| 154.607 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.217 s, reply absent at source |
| 155.636 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, reply absent at source |
| 156.353 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 157.796 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 164.168 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 165.298 | state | MLAG-state sampling stopped |
| 165.300 | steps | last step ended |
| 165.607 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 166.562 | state | check after the steps: pass |
| 166.562 | state | Both switches show MLAG connected. pass |
| 166.562 | state | Both switches run with spanning tree off. pass |
| 166.562 | state | Both cables of every host are eligible in its LACP bond. pass |
| 166.563 | streams | measurement ended; captures wait for final replies |
| 167.082 | stopped | captures and streams stopped |
| 167.164 | switch1 log | script,info networka duplicate-burst end |
| 167.473 | switch2 log | script,info networka duplicate-burst end |
| 167.474 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
