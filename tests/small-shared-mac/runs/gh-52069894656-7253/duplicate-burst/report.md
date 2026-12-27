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
- switch1:eth1 · 828 frames (414 from 52:54:00:d3:75:01, 414 from 52:54:00:e2:5e:01), most in 10 s: 120, from 0.751985 s (quiet window), most in 1 s: 80 · pass.
- switch2:eth1 · 828 frames (414 from 52:54:00:d3:75:01, 414 from 52:54:00:e2:5e:01), most in 10 s: 120, from 0.751989 s (quiet window), most in 1 s: 80 · pass.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.00018 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00031 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.212 | 14.788 | 138 | 92 |
| switch1 | ether2 | -0.212 | 14.788 | 83 | 80 |
| switch1 | ether3 | -0.212 | 14.788 | 165 | 164 |
| switch1 | ether4 | -0.212 | 14.788 | 23 | 113 |
| switch1 | ether5 | -0.212 | 14.788 | 261 | 164 |
| switch1 | bridge | -0.212 | 14.788 | 0 | 2 |
| switch1 | host1 | -0.212 | 14.788 | 165 | 164 |
| switch1 | host2 | -0.212 | 14.788 | 23 | 113 |
| switch1 | host3 | -0.212 | 14.788 | 261 | 164 |
| switch1 | mgmt | -0.212 | 14.788 | 139 | 90 |
| switch2 | ether1 | -0.212 | 14.789 | 137 | 91 |
| switch2 | ether2 | -0.212 | 14.789 | 82 | 85 |
| switch2 | ether3 | -0.212 | 14.789 | 20 | 17 |
| switch2 | ether4 | -0.212 | 14.789 | 18 | 19 |
| switch2 | ether5 | -0.212 | 14.789 | 20 | 17 |
| switch2 | bridge | -0.212 | 14.789 | 0 | 2 |
| switch2 | host1 | -0.212 | 14.789 | 20 | 17 |
| switch2 | host2 | -0.212 | 14.789 | 18 | 19 |
| switch2 | host3 | -0.212 | 14.789 | 20 | 17 |
| switch2 | mgmt | -0.212 | 14.789 | 138 | 90 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.788 | 134.791 | 228 | 170 |
| switch1 | ether2 | 14.788 | 134.791 | 287 | 284 |
| switch1 | ether3 | 14.788 | 134.791 | 1286 | 1280 |
| switch1 | ether4 | 14.788 | 134.791 | 127 | 115 |
| switch1 | ether5 | 14.788 | 134.791 | 1286 | 1280 |
| switch1 | bridge | 14.788 | 134.791 | 0 | 8 |
| switch1 | host1 | 14.788 | 134.791 | 1286 | 1280 |
| switch1 | host2 | 14.788 | 134.791 | 127 | 115 |
| switch1 | host3 | 14.788 | 134.791 | 1286 | 1280 |
| switch1 | mgmt | 14.788 | 134.791 | 232 | 177 |
| switch2 | ether1 | 14.789 | 134.791 | 221 | 165 |
| switch2 | ether2 | 14.789 | 134.791 | 284 | 287 |
| switch2 | ether3 | 14.789 | 134.791 | 124 | 115 |
| switch2 | ether4 | 14.789 | 134.791 | 121 | 118 |
| switch2 | ether5 | 14.789 | 134.791 | 124 | 115 |
| switch2 | bridge | 14.789 | 134.791 | 0 | 8 |
| switch2 | host1 | 14.789 | 134.791 | 124 | 115 |
| switch2 | host2 | 14.789 | 134.791 | 121 | 118 |
| switch2 | host3 | 14.789 | 134.791 | 124 | 115 |
| switch2 | mgmt | 14.789 | 134.791 | 225 | 171 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.791 | 164.792 | 54 | 41 |
| switch1 | ether2 | 134.791 | 164.792 | 75 | 75 |
| switch1 | ether3 | 134.791 | 164.792 | 321 | 319 |
| switch1 | ether4 | 134.791 | 164.792 | 31 | 29 |
| switch1 | ether5 | 134.791 | 164.792 | 321 | 319 |
| switch1 | bridge | 134.791 | 164.792 | 0 | 2 |
| switch1 | host1 | 134.791 | 164.792 | 321 | 319 |
| switch1 | host2 | 134.791 | 164.792 | 31 | 29 |
| switch1 | host3 | 134.791 | 164.792 | 321 | 319 |
| switch1 | mgmt | 134.791 | 164.792 | 55 | 43 |
| switch2 | ether1 | 134.791 | 164.792 | 53 | 43 |
| switch2 | ether2 | 134.791 | 164.792 | 75 | 75 |
| switch2 | ether3 | 134.791 | 164.792 | 31 | 29 |
| switch2 | ether4 | 134.791 | 164.792 | 31 | 29 |
| switch2 | ether5 | 134.791 | 164.792 | 31 | 29 |
| switch2 | bridge | 134.791 | 164.792 | 0 | 2 |
| switch2 | host1 | 134.791 | 164.792 | 31 | 29 |
| switch2 | host2 | 134.791 | 164.792 | 31 | 29 |
| switch2 | host3 | 134.791 | 164.792 | 31 | 29 |
| switch2 | mgmt | 134.791 | 164.792 | 54 | 45 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.072 | test | duplicate-burst started in lab small-shared-mac |
| -0.548 | state | lab state before the test, try 1: pass |
| -0.521 | switch1 log | script,info networka duplicate-burst start |
| -0.483 | switch2 log | script,info networka duplicate-burst start |
| -0.473 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.212 | state | check before the steps: pass |
| -0.212 | state | Both switches show MLAG connected. pass |
| -0.212 | state | Both switches run with spanning tree off. pass |
| -0.212 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.212 | state | watching MLAG state on switch1, switch2 |
| -0.212 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.212 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.055 | capture | started at host1:bond0 |
| -0.055 | capture | started at host2:eth1 |
| -0.055 | capture | started at host2:eth2 |
| -0.055 | capture | started at host2:shared-mac |
| -0.055 | capture | started at host3:bond0 |
| -0.055 | capture | started at switch1:eth1 |
| -0.055 | capture | started at switch2:eth1 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.788 | quiet window | clean |
| 3.788 | step | host2 sends 96 datagrams from host1's MAC |
| 14.802 | step | Only host1 sends from its MAC |
| 134.802 | step | Only host1 sends from its MAC, last 30 s |
| 164.803 | state | MLAG-state sampling stopped |
| 164.803 | steps | last step ended |
| 165.686 | state | check after the steps: pass |
| 165.686 | state | Both switches show MLAG connected. pass |
| 165.686 | state | Both switches run with spanning tree off. pass |
| 165.686 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.686 | streams | measurement ended; captures wait for final replies |
| 166.203 | stopped | captures and streams stopped |
| 166.243 | switch1 log | script,info networka duplicate-burst end |
| 166.280 | switch2 log | script,info networka duplicate-burst end |
| 166.289 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
