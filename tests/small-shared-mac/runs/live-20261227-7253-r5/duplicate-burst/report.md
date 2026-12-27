# FAIL — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- Step Only host1 sends from its MAC is fail.
- Step Only host1 sends from its MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 4160 frames in 10 s, above the limit of 300, switch2:eth1: 4160 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 6 at one ping every 100 ms | 0.10271 to 0.307524 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 29 at one ping every 100 ms | 0.102467 to 0.314208 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 2 at one ping every 100 ms | 0 to 0.208051 s | fail |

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
- switch1:eth1 · 56044 frames (27305 from 52:54:00:f5:05:01, 28739 from 52:54:00:f5:06:01), most in 10 s: 4160, from 86.7888 s (Only host1 sends from its MAC), most in 1 s: 643 · fail: 4160 frames in 10 s, above the limit of 300.
- switch2:eth1 · 56045 frames (27306 from 52:54:00:f5:05:01, 28739 from 52:54:00:f5:06:01), most in 10 s: 4160, from 86.7888 s (Only host1 sends from its MAC), most in 1 s: 643 · fail: 4160 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.00389 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00555 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.210 | 14.793 | 46 | 43 |
| switch1 | ether2 | -0.210 | 14.793 | 1811 | 1885 |
| switch1 | ether3 | -0.210 | 14.793 | 149 | 165 |
| switch1 | ether4 | -0.210 | 14.793 | 42 | 111 |
| switch1 | ether5 | -0.210 | 14.793 | 263 | 168 |
| switch1 | bridge | -0.210 | 14.793 | 0 | 2 |
| switch1 | host1 | -0.210 | 14.793 | 149 | 165 |
| switch1 | host2 | -0.210 | 14.793 | 42 | 111 |
| switch1 | host3 | -0.210 | 14.793 | 263 | 168 |
| switch1 | mgmt | -0.210 | 14.793 | 47 | 42 |
| switch2 | ether1 | -0.207 | 14.796 | 86 | 81 |
| switch2 | ether2 | -0.207 | 14.796 | 1887 | 1815 |
| switch2 | ether3 | -0.207 | 14.796 | 32 | 17 |
| switch2 | ether4 | -0.207 | 14.796 | 18 | 36 |
| switch2 | ether5 | -0.207 | 14.796 | 20 | 16 |
| switch2 | bridge | -0.207 | 14.796 | 0 | 2 |
| switch2 | host1 | -0.207 | 14.796 | 32 | 17 |
| switch2 | host2 | -0.207 | 14.796 | 18 | 36 |
| switch2 | host3 | -0.207 | 14.796 | 20 | 16 |
| switch2 | mgmt | -0.207 | 14.796 | 87 | 79 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.793 | 134.824 | 210 | 200 |
| switch1 | ether2 | 14.793 | 134.824 | 20653 | 21737 |
| switch1 | ether3 | 14.793 | 134.824 | 1246 | 1289 |
| switch1 | ether4 | 14.793 | 134.824 | 178 | 115 |
| switch1 | ether5 | 14.793 | 134.824 | 1295 | 1291 |
| switch1 | bridge | 14.793 | 134.824 | 0 | 8 |
| switch1 | host1 | 14.793 | 134.824 | 1246 | 1289 |
| switch1 | host2 | 14.793 | 134.824 | 178 | 115 |
| switch1 | host3 | 14.793 | 134.824 | 1295 | 1291 |
| switch1 | mgmt | 14.793 | 134.824 | 214 | 197 |
| switch2 | ether1 | 14.796 | 134.823 | 206 | 199 |
| switch2 | ether2 | 14.796 | 134.823 | 21568 | 20491 |
| switch2 | ether3 | 14.796 | 134.823 | 146 | 118 |
| switch2 | ether4 | 14.796 | 134.823 | 124 | 176 |
| switch2 | ether5 | 14.796 | 134.823 | 122 | 114 |
| switch2 | bridge | 14.796 | 134.823 | 0 | 8 |
| switch2 | host1 | 14.796 | 134.823 | 146 | 118 |
| switch2 | host2 | 14.796 | 134.823 | 124 | 176 |
| switch2 | host3 | 14.796 | 134.823 | 122 | 114 |
| switch2 | mgmt | 14.796 | 134.823 | 210 | 197 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.824 | 164.829 | 54 | 46 |
| switch1 | ether2 | 134.824 | 164.829 | 4640 | 4898 |
| switch1 | ether3 | 134.824 | 164.829 | 318 | 320 |
| switch1 | ether4 | 134.824 | 164.829 | 33 | 29 |
| switch1 | ether5 | 134.824 | 164.829 | 321 | 320 |
| switch1 | bridge | 134.824 | 164.829 | 0 | 2 |
| switch1 | host1 | 134.824 | 164.829 | 318 | 320 |
| switch1 | host2 | 134.824 | 164.829 | 33 | 29 |
| switch1 | host3 | 134.824 | 164.829 | 321 | 320 |
| switch1 | mgmt | 134.824 | 164.829 | 55 | 46 |
| switch2 | ether1 | 134.823 | 164.830 | 49 | 39 |
| switch2 | ether2 | 134.823 | 164.830 | 4908 | 4649 |
| switch2 | ether3 | 134.823 | 164.830 | 33 | 30 |
| switch2 | ether4 | 134.823 | 164.830 | 31 | 34 |
| switch2 | ether5 | 134.823 | 164.830 | 30 | 29 |
| switch2 | bridge | 134.823 | 164.830 | 0 | 2 |
| switch2 | host1 | 134.823 | 164.830 | 34 | 31 |
| switch2 | host2 | 134.823 | 164.830 | 32 | 35 |
| switch2 | host3 | 134.823 | 164.830 | 31 | 30 |
| switch2 | mgmt | 134.823 | 164.830 | 56 | 44 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.190 | test | duplicate-burst started in lab shortdup1 |
| -0.749 | state | lab state before the test, try 1: pass |
| -0.703 | switch1 log | script,info networka duplicate-burst start |
| -0.629 | switch2 log | script,info networka duplicate-burst start |
| -0.617 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.212 | state | check before the steps: pass |
| -0.212 | state | Both switches show MLAG connected. pass |
| -0.212 | state | Both switches run with spanning tree off. pass |
| -0.212 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.211 | state | watching MLAG state on switch1, switch2 |
| -0.210 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.207 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.142 | capture | started at host1:bond0 |
| -0.141 | capture | started at host2:eth1 |
| -0.141 | capture | started at host2:eth2 |
| -0.140 | capture | started at host2:shared-mac |
| -0.139 | capture | started at host3:bond0 |
| -0.139 | capture | started at switch1:eth1 |
| -0.137 | capture | started at switch2:eth1 |
| -0.025 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.906 | quiet window | clean |
| 3.906 | step | host2 sends 96 datagrams from host1's MAC |
| 4.488 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.308 s, reply absent at source |
| 6.840 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, reply absent at source |
| 7.042 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 7.861 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 8.170 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source |
| 15.076 | step | Only host1 sends from its MAC |
| 16.401 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 16.610 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 20.793 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.214 s, reply absent at source |
| 23.672 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.202 s, reply absent at source |
| 24.175 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.102 to 0.314 s, reply absent at source |
| 26.749 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 28.891 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.214 s, reply absent at source |
| 29.301 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 32.852 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 38.444 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 38.652 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 48.261 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 49.789 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 52.341 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 53.465 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 54.293 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 54.501 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 58.771 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 59.693 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 61.732 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 62.045 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 64.708 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 70.629 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 80.819 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 95.031 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 100.302 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 101.425 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 111.550 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 135.085 | step | Only host1 sends from its MAC, last 30 s |
| 135.949 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 148.896 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, reply absent at source |
| 165.089 | state | MLAG-state sampling stopped |
| 165.090 | steps | last step ended |
| 165.988 | state | check after the steps: pass |
| 165.988 | state | Both switches show MLAG connected. pass |
| 165.988 | state | Both switches run with spanning tree off. pass |
| 165.988 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.988 | streams | measurement ended; captures wait for final replies |
| 166.496 | stopped | captures and streams stopped |
| 166.529 | switch1 log | script,info networka duplicate-burst end |
| 166.565 | switch2 log | script,info networka duplicate-burst end |
| 166.574 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
