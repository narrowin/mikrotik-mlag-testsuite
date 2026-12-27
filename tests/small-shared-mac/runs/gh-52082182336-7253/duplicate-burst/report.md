# FAIL — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

- Step Only host1 sends from its MAC is fail.
- Step Only host1 sends from its MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 13809 frames in 10 s, above the limit of 300, switch2:eth1: 13809 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208017 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 12 at one ping every 100 ms | 0.104 to 0.312033 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 3 at one ping every 100 ms | 0 to 0.208988 s | fail |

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
- switch1:eth1 · 149761 frames (74210 from 52:54:00:4d:4b:01, 75551 from 52:54:00:51:a6:01), most in 10 s: 13809, from 4.36527 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 4247 · fail: 13809 frames in 10 s, above the limit of 300.
- switch2:eth1 · 149761 frames (74210 from 52:54:00:4d:4b:01, 75551 from 52:54:00:51:a6:01), most in 10 s: 13809, from 4.36528 s (host2 sends 96 datagrams from host1's MAC), most in 1 s: 4247 · fail: 13809 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.00023 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00021 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.365 | 14.635 | 133 | 98 |
| switch1 | ether2 | -0.365 | 14.635 | 7384 | 6795 |
| switch1 | ether3 | -0.365 | 14.635 | 171 | 168 |
| switch1 | ether4 | -0.365 | 14.635 | 34 | 120 |
| switch1 | ether5 | -0.365 | 14.635 | 269 | 168 |
| switch1 | bridge | -0.365 | 14.635 | 0 | 2 |
| switch1 | host1 | -0.365 | 14.635 | 171 | 168 |
| switch1 | host2 | -0.365 | 14.635 | 34 | 120 |
| switch1 | host3 | -0.365 | 14.635 | 269 | 168 |
| switch1 | mgmt | -0.365 | 14.635 | 134 | 90 |
| switch2 | ether1 | -0.366 | 14.635 | 133 | 95 |
| switch2 | ether2 | -0.366 | 14.635 | 6795 | 7383 |
| switch2 | ether3 | -0.366 | 14.635 | 25 | 21 |
| switch2 | ether4 | -0.366 | 14.635 | 22 | 25 |
| switch2 | ether5 | -0.366 | 14.635 | 24 | 20 |
| switch2 | bridge | -0.366 | 14.635 | 0 | 2 |
| switch2 | host1 | -0.366 | 14.635 | 25 | 21 |
| switch2 | host2 | -0.366 | 14.635 | 22 | 25 |
| switch2 | host3 | -0.366 | 14.635 | 24 | 20 |
| switch2 | mgmt | -0.366 | 14.635 | 134 | 90 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.635 | 134.638 | 201 | 162 |
| switch1 | ether2 | 14.635 | 134.638 | 55768 | 56911 |
| switch1 | ether3 | 14.635 | 134.638 | 1262 | 1280 |
| switch1 | ether4 | 14.635 | 134.638 | 155 | 116 |
| switch1 | ether5 | 14.635 | 134.638 | 1285 | 1285 |
| switch1 | bridge | 14.635 | 134.638 | 0 | 8 |
| switch1 | host1 | 14.635 | 134.638 | 1262 | 1280 |
| switch1 | host2 | 14.635 | 134.638 | 155 | 116 |
| switch1 | host3 | 14.635 | 134.638 | 1285 | 1285 |
| switch1 | mgmt | 14.635 | 134.638 | 205 | 169 |
| switch2 | ether1 | 14.635 | 134.637 | 186 | 161 |
| switch2 | ether2 | 14.635 | 134.637 | 56908 | 55768 |
| switch2 | ether3 | 14.635 | 134.637 | 138 | 118 |
| switch2 | ether4 | 14.635 | 134.637 | 123 | 145 |
| switch2 | ether5 | 14.635 | 134.637 | 124 | 116 |
| switch2 | bridge | 14.635 | 134.637 | 0 | 8 |
| switch2 | host1 | 14.635 | 134.637 | 138 | 118 |
| switch2 | host2 | 14.635 | 134.637 | 123 | 145 |
| switch2 | host3 | 14.635 | 134.637 | 124 | 116 |
| switch2 | mgmt | 14.635 | 134.637 | 190 | 168 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.638 | 164.638 | 50 | 42 |
| switch1 | ether2 | 134.638 | 164.638 | 10567 | 11343 |
| switch1 | ether3 | 134.638 | 164.638 | 319 | 321 |
| switch1 | ether4 | 134.638 | 164.638 | 36 | 28 |
| switch1 | ether5 | 134.638 | 164.638 | 323 | 322 |
| switch1 | bridge | 134.638 | 164.638 | 0 | 2 |
| switch1 | host1 | 134.638 | 164.638 | 319 | 321 |
| switch1 | host2 | 134.638 | 164.638 | 36 | 28 |
| switch1 | host3 | 134.638 | 164.638 | 323 | 322 |
| switch1 | mgmt | 134.638 | 164.638 | 51 | 44 |
| switch2 | ether1 | 134.637 | 164.638 | 48 | 43 |
| switch2 | ether2 | 134.637 | 164.638 | 11346 | 10567 |
| switch2 | ether3 | 134.637 | 164.638 | 30 | 28 |
| switch2 | ether4 | 134.637 | 164.638 | 30 | 31 |
| switch2 | ether5 | 134.637 | 164.638 | 30 | 28 |
| switch2 | bridge | 134.637 | 164.638 | 0 | 2 |
| switch2 | host1 | 134.637 | 164.638 | 30 | 28 |
| switch2 | host2 | 134.637 | 164.638 | 30 | 31 |
| switch2 | host3 | 134.637 | 164.638 | 30 | 28 |
| switch2 | mgmt | 134.637 | 164.638 | 49 | 45 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.256 | test | duplicate-burst started in lab small-shared-mac |
| -0.675 | state | lab state before the test, try 1: pass |
| -0.644 | switch1 log | script,info networka duplicate-burst start |
| -0.615 | switch2 log | script,info networka duplicate-burst start |
| -0.610 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.366 | state | check before the steps: pass |
| -0.366 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.366 | state | Both switches run with spanning tree off. pass |
| -0.366 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.366 | state | watching MLAG state on switch1, switch2 |
| -0.366 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.365 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:eth1 |
| -0.057 | capture | started at host2:eth2 |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch2:eth1 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.835 | quiet window | clean |
| 3.836 | step | host2 sends 96 datagrams from host1's MAC |
| 8.421 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 14.862 | step | Only host1 sends from its MAC |
| 25.581 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 41.389 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 56.365 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 74.461 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 82.366 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 84.653 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 87.253 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 107.325 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 120.845 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 128.125 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 131.765 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 134.862 | step | Only host1 sends from its MAC, last 30 s |
| 138.317 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 140.085 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 159.222 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 164.863 | state | MLAG-state sampling stopped |
| 164.863 | steps | last step ended |
| 165.751 | state | check after the steps: pass |
| 165.751 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 165.751 | state | Both switches run with spanning tree off. pass |
| 165.751 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.751 | streams | measurement ended; captures wait for final replies |
| 166.260 | stopped | captures and streams stopped |
| 166.301 | switch1 log | script,info networka duplicate-burst end |
| 166.334 | switch2 log | script,info networka duplicate-burst end |
| 166.336 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
