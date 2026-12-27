# FAIL — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- Step Only host1 sends from its MAC is fail.
- Step Only host1 sends from its MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 13059 frames in 10 s, above the limit of 300, switch2:eth1: 13059 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207999 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 13 at one ping every 100 ms | 0 to 0.209011 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 2 at one ping every 100 ms | 0 to 0.208031 s | fail |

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
- switch1:eth1 · 115374 frames (57601 from 52:54:00:1c:9d:01, 57773 from 52:54:00:7f:b5:01), most in 10 s: 13059, from 4.26346 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 3864 · fail: 13059 frames in 10 s, above the limit of 300.
- switch2:eth1 · 115374 frames (57601 from 52:54:00:1c:9d:01, 57773 from 52:54:00:7f:b5:01), most in 10 s: 13059, from 4.26347 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 3864 · fail: 13059 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.00014 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00025 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.269 | 14.732 | 132 | 90 |
| switch1 | ether2 | -0.269 | 14.732 | 7141 | 5995 |
| switch1 | ether3 | -0.269 | 14.732 | 162 | 162 |
| switch1 | ether4 | -0.269 | 14.732 | 30 | 119 |
| switch1 | ether5 | -0.269 | 14.732 | 260 | 163 |
| switch1 | bridge | -0.269 | 14.732 | 0 | 2 |
| switch1 | host1 | -0.269 | 14.732 | 162 | 162 |
| switch1 | host2 | -0.269 | 14.732 | 30 | 119 |
| switch1 | host3 | -0.269 | 14.732 | 260 | 163 |
| switch1 | mgmt | -0.269 | 14.732 | 132 | 91 |
| switch2 | ether1 | -0.268 | 14.732 | 40 | 35 |
| switch2 | ether2 | -0.268 | 14.732 | 6216 | 7407 |
| switch2 | ether3 | -0.268 | 14.732 | 29 | 24 |
| switch2 | ether4 | -0.268 | 14.732 | 26 | 28 |
| switch2 | ether5 | -0.268 | 14.732 | 27 | 23 |
| switch2 | bridge | -0.268 | 14.732 | 0 | 2 |
| switch2 | host1 | -0.268 | 14.732 | 29 | 24 |
| switch2 | host2 | -0.268 | 14.732 | 26 | 28 |
| switch2 | host3 | -0.268 | 14.732 | 27 | 23 |
| switch2 | mgmt | -0.268 | 14.732 | 40 | 36 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.732 | 134.734 | 193 | 167 |
| switch1 | ether2 | 14.732 | 134.734 | 41624 | 41174 |
| switch1 | ether3 | 14.732 | 134.734 | 1258 | 1279 |
| switch1 | ether4 | 14.732 | 134.734 | 153 | 116 |
| switch1 | ether5 | 14.732 | 134.734 | 1284 | 1282 |
| switch1 | bridge | 14.732 | 134.734 | 0 | 8 |
| switch1 | host1 | 14.732 | 134.734 | 1258 | 1279 |
| switch1 | host2 | 14.732 | 134.734 | 153 | 116 |
| switch1 | host3 | 14.732 | 134.734 | 1284 | 1282 |
| switch1 | mgmt | 14.732 | 134.734 | 197 | 174 |
| switch2 | ether1 | 14.732 | 134.734 | 202 | 172 |
| switch2 | ether2 | 14.732 | 134.734 | 41113 | 41491 |
| switch2 | ether3 | 14.732 | 134.734 | 137 | 117 |
| switch2 | ether4 | 14.732 | 134.734 | 122 | 146 |
| switch2 | ether5 | 14.732 | 134.734 | 122 | 115 |
| switch2 | bridge | 14.732 | 134.734 | 0 | 7 |
| switch2 | host1 | 14.732 | 134.734 | 137 | 117 |
| switch2 | host2 | 14.732 | 134.734 | 122 | 146 |
| switch2 | host3 | 14.732 | 134.734 | 122 | 115 |
| switch2 | mgmt | 14.732 | 134.734 | 206 | 179 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.734 | 164.735 | 45 | 42 |
| switch1 | ether2 | 134.734 | 164.735 | 8319 | 9977 |
| switch1 | ether3 | 134.734 | 164.735 | 317 | 319 |
| switch1 | ether4 | 134.734 | 164.735 | 35 | 28 |
| switch1 | ether5 | 134.734 | 164.735 | 321 | 320 |
| switch1 | bridge | 134.734 | 164.735 | 0 | 2 |
| switch1 | host1 | 134.734 | 164.735 | 317 | 319 |
| switch1 | host2 | 134.734 | 164.735 | 35 | 28 |
| switch1 | host3 | 134.734 | 164.735 | 321 | 320 |
| switch1 | mgmt | 134.734 | 164.735 | 46 | 44 |
| switch2 | ether1 | 134.734 | 164.735 | 47 | 43 |
| switch2 | ether2 | 134.734 | 164.735 | 9978 | 8321 |
| switch2 | ether3 | 134.734 | 164.735 | 32 | 29 |
| switch2 | ether4 | 134.734 | 164.735 | 31 | 33 |
| switch2 | ether5 | 134.734 | 164.735 | 31 | 29 |
| switch2 | bridge | 134.734 | 164.735 | 0 | 2 |
| switch2 | host1 | 134.734 | 164.735 | 32 | 29 |
| switch2 | host2 | 134.734 | 164.735 | 31 | 33 |
| switch2 | host3 | 134.734 | 164.735 | 31 | 29 |
| switch2 | mgmt | 134.734 | 164.735 | 48 | 45 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -36.134 | test | duplicate-burst started in lab small-shared-mac |
| -0.619 | state | lab state before the test, try 1: pass |
| -0.589 | switch1 log | script,info networka duplicate-burst start |
| -0.547 | switch2 log | script,info networka duplicate-burst start |
| -0.543 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.269 | state | check before the steps: pass |
| -0.269 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.269 | state | Both switches run with spanning tree off. pass |
| -0.269 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.269 | state | watching MLAG state on switch1, switch2 |
| -0.269 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.268 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:eth1 |
| -0.058 | capture | started at host2:eth2 |
| -0.058 | capture | started at host2:shared-mac |
| -0.058 | capture | started at host3:bond0 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch2:eth1 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.871 | quiet window | clean |
| 3.871 | step | host2 sends 96 datagrams from host1's MAC |
| 4.468 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 14.901 | step | Only host1 sends from its MAC |
| 16.220 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 19.863 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 32.551 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 35.151 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 37.231 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 43.991 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 53.871 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 83.303 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 86.943 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 88.503 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 124.999 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 128.952 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 130.303 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 134.902 | step | Only host1 sends from its MAC, last 30 s |
| 136.855 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 149.648 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 164.902 | state | MLAG-state sampling stopped |
| 164.903 | steps | last step ended |
| 165.789 | state | check after the steps: pass |
| 165.789 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 165.789 | state | Both switches run with spanning tree off. pass |
| 165.789 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.789 | streams | measurement ended; captures wait for final replies |
| 166.304 | stopped | captures and streams stopped |
| 166.344 | switch1 log | script,info networka duplicate-burst end |
| 166.375 | switch2 log | script,info networka duplicate-burst end |
| 166.380 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
