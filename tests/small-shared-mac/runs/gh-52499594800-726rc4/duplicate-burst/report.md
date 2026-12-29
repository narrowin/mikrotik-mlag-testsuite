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
- switch1:eth1 · 818 frames (409 from 52:54:00:1e:58:01, 409 from 52:54:00:60:43:01), most in 10 s: 118, from 2.05023 s (quiet window), most in 1 s: 76 · pass.
- switch2:eth1 · 818 frames (409 from 52:54:00:1e:58:01, 409 from 52:54:00:60:43:01), most in 10 s: 118, from 2.05023 s (quiet window), most in 1 s: 76 · pass.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.00011 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00015 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.266 | 14.734 | 136 | 94 |
| switch1 | ether2 | -0.266 | 14.734 | 77 | 74 |
| switch1 | ether3 | -0.266 | 14.734 | 155 | 152 |
| switch1 | ether4 | -0.266 | 14.734 | 23 | 111 |
| switch1 | ether5 | -0.266 | 14.734 | 251 | 152 |
| switch1 | bridge | -0.266 | 14.734 | 0 | 3 |
| switch1 | host1 | -0.266 | 14.734 | 155 | 152 |
| switch1 | host2 | -0.266 | 14.734 | 23 | 111 |
| switch1 | host3 | -0.266 | 14.734 | 251 | 152 |
| switch1 | lo | -0.266 | 14.734 | 1 | 1 |
| switch1 | mgmt | -0.266 | 14.734 | 138 | 93 |
| switch2 | ether1 | -0.266 | 14.734 | 137 | 93 |
| switch2 | ether2 | -0.266 | 14.734 | 76 | 79 |
| switch2 | ether3 | -0.266 | 14.734 | 21 | 16 |
| switch2 | ether4 | -0.266 | 14.734 | 19 | 18 |
| switch2 | ether5 | -0.266 | 14.734 | 21 | 16 |
| switch2 | bridge | -0.266 | 14.734 | 0 | 3 |
| switch2 | host1 | -0.266 | 14.734 | 21 | 16 |
| switch2 | host2 | -0.266 | 14.734 | 19 | 18 |
| switch2 | host3 | -0.266 | 14.734 | 21 | 16 |
| switch2 | lo | -0.266 | 14.734 | 1 | 1 |
| switch2 | mgmt | -0.266 | 14.734 | 139 | 91 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.734 | 134.734 | 178 | 134 |
| switch1 | ether2 | 14.734 | 134.734 | 286 | 283 |
| switch1 | ether3 | 14.734 | 134.734 | 1296 | 1281 |
| switch1 | ether4 | 14.734 | 134.734 | 134 | 115 |
| switch1 | ether5 | 14.734 | 134.734 | 1295 | 1282 |
| switch1 | bridge | 14.734 | 134.734 | 0 | 12 |
| switch1 | host1 | 14.734 | 134.734 | 1296 | 1281 |
| switch1 | host2 | 14.734 | 134.734 | 134 | 115 |
| switch1 | host3 | 14.734 | 134.734 | 1295 | 1282 |
| switch1 | lo | 14.734 | 134.734 | 4 | 4 |
| switch1 | mgmt | 14.734 | 134.734 | 186 | 140 |
| switch2 | ether1 | 14.734 | 134.734 | 220 | 161 |
| switch2 | ether2 | 14.734 | 134.734 | 283 | 286 |
| switch2 | ether3 | 14.734 | 134.734 | 131 | 115 |
| switch2 | ether4 | 14.734 | 134.734 | 129 | 117 |
| switch2 | ether5 | 14.734 | 134.734 | 131 | 115 |
| switch2 | bridge | 14.734 | 134.734 | 0 | 12 |
| switch2 | host1 | 14.734 | 134.734 | 131 | 115 |
| switch2 | host2 | 14.734 | 134.734 | 129 | 117 |
| switch2 | host3 | 14.734 | 134.734 | 131 | 115 |
| switch2 | lo | 14.734 | 134.734 | 4 | 4 |
| switch2 | mgmt | 14.734 | 134.734 | 228 | 168 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.734 | 164.734 | 41 | 32 |
| switch1 | ether2 | 134.734 | 164.734 | 77 | 77 |
| switch1 | ether3 | 134.734 | 164.734 | 324 | 321 |
| switch1 | ether4 | 134.734 | 164.734 | 34 | 29 |
| switch1 | ether5 | 134.734 | 164.734 | 325 | 320 |
| switch1 | bridge | 134.734 | 164.734 | 0 | 3 |
| switch1 | host1 | 134.734 | 164.734 | 324 | 321 |
| switch1 | host2 | 134.734 | 164.734 | 34 | 29 |
| switch1 | host3 | 134.734 | 164.734 | 325 | 320 |
| switch1 | lo | 134.734 | 164.734 | 1 | 1 |
| switch1 | mgmt | 134.734 | 164.734 | 43 | 34 |
| switch2 | ether1 | 134.734 | 164.734 | 50 | 37 |
| switch2 | ether2 | 134.734 | 164.734 | 77 | 77 |
| switch2 | ether3 | 134.734 | 164.734 | 34 | 29 |
| switch2 | ether4 | 134.734 | 164.734 | 33 | 30 |
| switch2 | ether5 | 134.734 | 164.734 | 34 | 29 |
| switch2 | bridge | 134.734 | 164.734 | 0 | 3 |
| switch2 | host1 | 134.734 | 164.734 | 34 | 29 |
| switch2 | host2 | 134.734 | 164.734 | 33 | 30 |
| switch2 | host3 | 134.734 | 164.734 | 34 | 29 |
| switch2 | lo | 134.734 | 164.734 | 1 | 1 |
| switch2 | mgmt | 134.734 | 164.734 | 53 | 39 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.087 | test | duplicate-burst started in lab small-shared-mac |
| -0.565 | state | lab state before the test, try 1: pass |
| -0.538 | switch1 log | script,info networka duplicate-burst start |
| -0.503 | switch2 log | script,info networka duplicate-burst start |
| -0.500 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.267 | state | check before the steps: pass |
| -0.267 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.267 | state | Both switches run with spanning tree off. pass |
| -0.267 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.267 | state | watching MLAG state on switch1, switch2 |
| -0.266 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.266 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:eth1 |
| -0.058 | capture | started at host2:eth2 |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch2:eth1 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.826 | quiet window | clean |
| 3.826 | step | host2 sends 96 datagrams from host1's MAC |
| 14.847 | step | Only host1 sends from its MAC |
| 134.847 | step | Only host1 sends from its MAC, last 30 s |
| 164.848 | state | MLAG-state sampling stopped |
| 164.848 | steps | last step ended |
| 165.731 | state | check after the steps: pass |
| 165.731 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 165.731 | state | Both switches run with spanning tree off. pass |
| 165.731 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.731 | streams | measurement ended; captures wait for final replies |
| 166.249 | stopped | captures and streams stopped |
| 166.269 | switch1 log | script,info networka duplicate-burst end |
| 166.309 | switch2 log | script,info networka duplicate-burst end |
| 166.315 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
