# PASS — duplicate-burst

Let host2 send 96 UDP datagrams within about 1 s from host1's MAC through its own MLAG bond and then nothing more from that MAC, and count the MLAG sync frames on the peer link for the 160 s after it.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| host2 sends 96 datagrams from host1's MAC | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 824 frames (412 from 52:54:00:3b:1d:01, 412 from 52:54:00:a6:5d:01), most in 10 s: 128, from 0.109059 s (quiet window), most in 1 s: 84 · pass.
- switch2:eth1 · 824 frames (412 from 52:54:00:3b:1d:01, 412 from 52:54:00:a6:5d:01), most in 10 s: 128, from 0.109062 s (quiet window), most in 1 s: 84 · pass.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.00024 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00017 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.264 | 14.736 | 139 | 96 |
| switch1 | ether2 | -0.264 | 14.736 | 85 | 82 |
| switch1 | ether3 | -0.264 | 14.736 | 165 | 161 |
| switch1 | ether4 | -0.264 | 14.736 | 24 | 111 |
| switch1 | ether5 | -0.264 | 14.736 | 261 | 161 |
| switch1 | bridge | -0.264 | 14.736 | 0 | 3 |
| switch1 | host1 | -0.264 | 14.736 | 165 | 161 |
| switch1 | host2 | -0.264 | 14.736 | 24 | 111 |
| switch1 | host3 | -0.264 | 14.736 | 261 | 161 |
| switch1 | lo | -0.264 | 14.736 | 1 | 1 |
| switch1 | mgmt | -0.264 | 14.736 | 141 | 94 |
| switch2 | ether1 | -0.265 | 14.736 | 143 | 94 |
| switch2 | ether2 | -0.265 | 14.736 | 82 | 85 |
| switch2 | ether3 | -0.265 | 14.736 | 22 | 15 |
| switch2 | ether4 | -0.265 | 14.736 | 20 | 17 |
| switch2 | ether5 | -0.265 | 14.736 | 22 | 15 |
| switch2 | bridge | -0.265 | 14.736 | 0 | 3 |
| switch2 | host1 | -0.265 | 14.736 | 22 | 15 |
| switch2 | host2 | -0.265 | 14.736 | 20 | 17 |
| switch2 | host3 | -0.265 | 14.736 | 22 | 15 |
| switch2 | lo | -0.265 | 14.736 | 1 | 1 |
| switch2 | mgmt | -0.265 | 14.736 | 145 | 93 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.736 | 134.739 | 226 | 166 |
| switch1 | ether2 | 14.736 | 134.739 | 286 | 283 |
| switch1 | ether3 | 14.736 | 134.739 | 1292 | 1278 |
| switch1 | ether4 | 14.736 | 134.739 | 134 | 116 |
| switch1 | ether5 | 14.736 | 134.739 | 1291 | 1279 |
| switch1 | bridge | 14.736 | 134.739 | 0 | 12 |
| switch1 | host1 | 14.736 | 134.739 | 1292 | 1278 |
| switch1 | host2 | 14.736 | 134.739 | 134 | 116 |
| switch1 | host3 | 14.736 | 134.739 | 1291 | 1279 |
| switch1 | lo | 14.736 | 134.739 | 4 | 4 |
| switch1 | mgmt | 14.736 | 134.739 | 234 | 173 |
| switch2 | ether1 | 14.736 | 134.738 | 219 | 163 |
| switch2 | ether2 | 14.736 | 134.738 | 283 | 286 |
| switch2 | ether3 | 14.736 | 134.738 | 131 | 116 |
| switch2 | ether4 | 14.736 | 134.738 | 129 | 118 |
| switch2 | ether5 | 14.736 | 134.738 | 131 | 116 |
| switch2 | bridge | 14.736 | 134.738 | 0 | 12 |
| switch2 | host1 | 14.736 | 134.738 | 131 | 116 |
| switch2 | host2 | 14.736 | 134.738 | 129 | 118 |
| switch2 | host3 | 14.736 | 134.738 | 131 | 116 |
| switch2 | lo | 14.736 | 134.738 | 4 | 4 |
| switch2 | mgmt | 14.736 | 134.738 | 227 | 169 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.739 | 164.739 | 49 | 38 |
| switch1 | ether2 | 134.739 | 164.739 | 74 | 74 |
| switch1 | ether3 | 134.739 | 164.739 | 321 | 318 |
| switch1 | ether4 | 134.739 | 164.739 | 34 | 29 |
| switch1 | ether5 | 134.739 | 164.739 | 322 | 317 |
| switch1 | bridge | 134.739 | 164.739 | 0 | 3 |
| switch1 | host1 | 134.739 | 164.739 | 321 | 318 |
| switch1 | host2 | 134.739 | 164.739 | 34 | 29 |
| switch1 | host3 | 134.739 | 164.739 | 322 | 317 |
| switch1 | lo | 134.739 | 164.739 | 1 | 1 |
| switch1 | mgmt | 134.739 | 164.739 | 51 | 40 |
| switch2 | ether1 | 134.738 | 164.739 | 52 | 41 |
| switch2 | ether2 | 134.738 | 164.739 | 74 | 74 |
| switch2 | ether3 | 134.738 | 164.739 | 34 | 29 |
| switch2 | ether4 | 134.738 | 164.739 | 33 | 30 |
| switch2 | ether5 | 134.738 | 164.739 | 34 | 29 |
| switch2 | bridge | 134.738 | 164.739 | 0 | 3 |
| switch2 | host1 | 134.738 | 164.739 | 34 | 29 |
| switch2 | host2 | 134.738 | 164.739 | 33 | 30 |
| switch2 | host3 | 134.738 | 164.739 | 34 | 29 |
| switch2 | lo | 134.738 | 164.739 | 1 | 1 |
| switch2 | mgmt | 134.738 | 164.739 | 54 | 43 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.099 | test | duplicate-burst started in lab small-shared-mac |
| -0.571 | state | lab state before the test, try 1: pass |
| -0.549 | switch1 log | script,info networka duplicate-burst start |
| -0.518 | switch2 log | script,info networka duplicate-burst start |
| -0.515 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.265 | state | check before the steps: pass |
| -0.265 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.265 | state | Both switches run with spanning tree off. pass |
| -0.265 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.265 | state | watching MLAG state on switch1, switch2 |
| -0.265 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.264 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:eth1 |
| -0.057 | capture | started at host2:eth2 |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch2:eth1 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.810 | quiet window | clean |
| 3.810 | step | host2 sends 96 datagrams from host1's MAC |
| 14.825 | step | Only host1 sends from its MAC |
| 134.825 | step | Only host1 sends from its MAC, last 30 s |
| 164.826 | state | MLAG-state sampling stopped |
| 164.826 | steps | last step ended |
| 165.710 | state | check after the steps: pass |
| 165.710 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 165.710 | state | Both switches run with spanning tree off. pass |
| 165.710 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.710 | streams | measurement ended; captures wait for final replies |
| 166.233 | stopped | captures and streams stopped |
| 166.254 | switch1 log | script,info networka duplicate-burst end |
| 166.282 | switch2 log | script,info networka duplicate-burst end |
| 166.283 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
