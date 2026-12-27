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
- switch1:eth1 · 812 frames (406 from 52:54:00:36:a6:01, 406 from 52:54:00:b4:11:01), most in 10 s: 124, from 1.99327 s (quiet window), most in 1 s: 80 · pass.
- switch2:eth1 · 812 frames (406 from 52:54:00:36:a6:01, 406 from 52:54:00:b4:11:01), most in 10 s: 124, from 1.99327 s (quiet window), most in 1 s: 80 · pass.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 33 samples, 0 unreachable, longest interval 5.00014 s.
- switch2 · 33 samples, 0 unreachable, longest interval 5.0001 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.211 | 9.789 | 108 | 76 |
| switch1 | ether2 | -0.211 | 9.789 | 72 | 69 |
| switch1 | ether3 | -0.211 | 9.789 | 114 | 110 |
| switch1 | ether4 | -0.211 | 9.789 | 20 | 107 |
| switch1 | ether5 | -0.211 | 9.789 | 210 | 110 |
| switch1 | bridge | -0.211 | 9.789 | 0 | 3 |
| switch1 | host1 | -0.211 | 9.789 | 114 | 110 |
| switch1 | host2 | -0.211 | 9.789 | 20 | 107 |
| switch1 | host3 | -0.211 | 9.789 | 210 | 110 |
| switch1 | lo | -0.211 | 9.789 | 1 | 1 |
| switch1 | mgmt | -0.211 | 9.789 | 110 | 75 |
| switch2 | ether1 | -0.212 | 9.789 | 123 | 84 |
| switch2 | ether2 | -0.212 | 9.789 | 69 | 73 |
| switch2 | ether3 | -0.212 | 9.789 | 18 | 12 |
| switch2 | ether4 | -0.212 | 9.789 | 17 | 14 |
| switch2 | ether5 | -0.212 | 9.789 | 19 | 12 |
| switch2 | bridge | -0.212 | 9.789 | 0 | 3 |
| switch2 | host1 | -0.212 | 9.789 | 18 | 12 |
| switch2 | host2 | -0.212 | 9.789 | 17 | 14 |
| switch2 | host3 | -0.212 | 9.789 | 19 | 12 |
| switch2 | lo | -0.212 | 9.789 | 1 | 1 |
| switch2 | mgmt | -0.212 | 9.789 | 125 | 83 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 9.789 | 129.791 | 224 | 158 |
| switch1 | ether2 | 9.789 | 129.791 | 289 | 287 |
| switch1 | ether3 | 9.789 | 129.791 | 1294 | 1279 |
| switch1 | ether4 | 9.789 | 129.791 | 135 | 116 |
| switch1 | ether5 | 9.789 | 129.791 | 1293 | 1280 |
| switch1 | bridge | 9.789 | 129.791 | 0 | 12 |
| switch1 | host1 | 9.789 | 129.791 | 1294 | 1279 |
| switch1 | host2 | 9.789 | 129.791 | 135 | 116 |
| switch1 | host3 | 9.789 | 129.791 | 1293 | 1280 |
| switch1 | lo | 9.789 | 129.791 | 4 | 4 |
| switch1 | mgmt | 9.789 | 129.791 | 232 | 164 |
| switch2 | ether1 | 9.789 | 129.791 | 224 | 154 |
| switch2 | ether2 | 9.789 | 129.791 | 287 | 289 |
| switch2 | ether3 | 9.789 | 129.791 | 132 | 116 |
| switch2 | ether4 | 9.789 | 129.791 | 129 | 119 |
| switch2 | ether5 | 9.789 | 129.791 | 132 | 116 |
| switch2 | bridge | 9.789 | 129.791 | 0 | 12 |
| switch2 | host1 | 9.789 | 129.791 | 132 | 116 |
| switch2 | host2 | 9.789 | 129.791 | 129 | 119 |
| switch2 | host3 | 9.789 | 129.791 | 132 | 116 |
| switch2 | lo | 9.789 | 129.791 | 4 | 4 |
| switch2 | mgmt | 9.789 | 129.791 | 232 | 160 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 129.791 | 159.792 | 53 | 38 |
| switch1 | ether2 | 129.791 | 159.792 | 69 | 68 |
| switch1 | ether3 | 129.791 | 159.792 | 323 | 321 |
| switch1 | ether4 | 129.791 | 159.792 | 33 | 29 |
| switch1 | ether5 | 129.791 | 159.792 | 324 | 320 |
| switch1 | bridge | 129.791 | 159.792 | 0 | 3 |
| switch1 | host1 | 129.791 | 159.792 | 323 | 321 |
| switch1 | host2 | 129.791 | 159.792 | 33 | 29 |
| switch1 | host3 | 129.791 | 159.792 | 324 | 320 |
| switch1 | lo | 129.791 | 159.792 | 1 | 1 |
| switch1 | mgmt | 129.791 | 159.792 | 55 | 40 |
| switch2 | ether1 | 129.791 | 159.791 | 54 | 41 |
| switch2 | ether2 | 129.791 | 159.791 | 68 | 69 |
| switch2 | ether3 | 129.791 | 159.791 | 33 | 29 |
| switch2 | ether4 | 129.791 | 159.791 | 33 | 29 |
| switch2 | ether5 | 129.791 | 159.791 | 33 | 29 |
| switch2 | bridge | 129.791 | 159.791 | 0 | 3 |
| switch2 | host1 | 129.791 | 159.791 | 33 | 29 |
| switch2 | host2 | 129.791 | 159.791 | 33 | 29 |
| switch2 | host3 | 129.791 | 159.791 | 33 | 29 |
| switch2 | lo | 129.791 | 159.791 | 1 | 1 |
| switch2 | mgmt | 129.791 | 159.791 | 56 | 43 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.038 | test | duplicate-burst started in lab small-shared-mac |
| -0.524 | state | lab state before the test, try 1: pass |
| -0.495 | switch1 log | script,info networka duplicate-burst start |
| -0.465 | switch2 log | script,info networka duplicate-burst start |
| -0.459 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.212 | state | check before the steps: pass |
| -0.212 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.212 | state | Both switches run with spanning tree off. pass |
| -0.212 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.212 | state | watching MLAG state on switch1, switch2 |
| -0.212 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.211 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.055 | capture | started at host1:bond0 |
| -0.055 | capture | started at host2:eth1 |
| -0.055 | capture | started at host2:eth2 |
| -0.055 | capture | started at host2:shared-mac |
| -0.055 | capture | started at host3:bond0 |
| -0.055 | capture | started at switch1:eth1 |
| -0.055 | capture | started at switch2:eth1 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.771 | quiet window | clean |
| 3.771 | step | host2 sends 96 datagrams from host1's MAC |
| 14.778 | step | Only host1 sends from its MAC |
| 134.779 | step | Only host1 sends from its MAC, last 30 s |
| 164.779 | state | MLAG-state sampling stopped |
| 164.779 | steps | last step ended |
| 165.659 | state | check after the steps: pass |
| 165.659 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 165.659 | state | Both switches run with spanning tree off. pass |
| 165.659 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.659 | streams | measurement ended; captures wait for final replies |
| 166.174 | stopped | captures and streams stopped |
| 166.208 | switch1 log | script,info networka duplicate-burst end |
| 166.248 | switch2 log | script,info networka duplicate-burst end |
| 166.249 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
