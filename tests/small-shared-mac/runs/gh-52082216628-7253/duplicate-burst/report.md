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
- switch1:eth1 · 850 frames (425 from 52:54:00:8f:a8:01, 425 from 52:54:00:ef:56:01), most in 10 s: 122, from 1.04095 s (quiet window), most in 1 s: 80 · pass.
- switch2:eth1 · 850 frames (425 from 52:54:00:8f:a8:01, 425 from 52:54:00:ef:56:01), most in 10 s: 122, from 1.04068 s (quiet window), most in 1 s: 80 · pass.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 34 samples, 0 unreachable, longest interval 5.00014 s.
- switch2 · 34 samples, 0 unreachable, longest interval 5.00016 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**host2 sends 96 datagrams from host1's MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.216 | 14.784 | 133 | 91 |
| switch1 | ether2 | -0.216 | 14.784 | 88 | 83 |
| switch1 | ether3 | -0.216 | 14.784 | 167 | 167 |
| switch1 | ether4 | -0.216 | 14.784 | 26 | 115 |
| switch1 | ether5 | -0.216 | 14.784 | 263 | 167 |
| switch1 | bridge | -0.216 | 14.784 | 0 | 2 |
| switch1 | host1 | -0.216 | 14.784 | 167 | 167 |
| switch1 | host2 | -0.216 | 14.784 | 26 | 115 |
| switch1 | host3 | -0.216 | 14.784 | 263 | 167 |
| switch1 | mgmt | -0.216 | 14.784 | 134 | 89 |
| switch2 | ether1 | -0.216 | 14.785 | 123 | 87 |
| switch2 | ether2 | -0.216 | 14.785 | 81 | 84 |
| switch2 | ether3 | -0.216 | 14.785 | 20 | 17 |
| switch2 | ether4 | -0.216 | 14.785 | 18 | 19 |
| switch2 | ether5 | -0.216 | 14.785 | 20 | 17 |
| switch2 | bridge | -0.216 | 14.785 | 0 | 2 |
| switch2 | host1 | -0.216 | 14.785 | 20 | 17 |
| switch2 | host2 | -0.216 | 14.785 | 18 | 19 |
| switch2 | host3 | -0.216 | 14.785 | 20 | 17 |
| switch2 | mgmt | -0.216 | 14.785 | 124 | 85 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.784 | 134.787 | 226 | 160 |
| switch1 | ether2 | 14.784 | 134.787 | 301 | 298 |
| switch1 | ether3 | 14.784 | 134.787 | 1289 | 1282 |
| switch1 | ether4 | 14.784 | 134.787 | 128 | 115 |
| switch1 | ether5 | 14.784 | 134.787 | 1289 | 1282 |
| switch1 | bridge | 14.784 | 134.787 | 0 | 8 |
| switch1 | host1 | 14.784 | 134.787 | 1289 | 1282 |
| switch1 | host2 | 14.784 | 134.787 | 128 | 115 |
| switch1 | host3 | 14.784 | 134.787 | 1289 | 1282 |
| switch1 | mgmt | 14.784 | 134.787 | 230 | 167 |
| switch2 | ether1 | 14.785 | 134.787 | 225 | 163 |
| switch2 | ether2 | 14.785 | 134.787 | 298 | 301 |
| switch2 | ether3 | 14.785 | 134.787 | 125 | 115 |
| switch2 | ether4 | 14.785 | 134.787 | 122 | 118 |
| switch2 | ether5 | 14.785 | 134.787 | 125 | 115 |
| switch2 | bridge | 14.785 | 134.787 | 0 | 8 |
| switch2 | host1 | 14.785 | 134.787 | 125 | 115 |
| switch2 | host2 | 14.785 | 134.787 | 122 | 118 |
| switch2 | host3 | 14.785 | 134.787 | 125 | 115 |
| switch2 | mgmt | 14.785 | 134.787 | 229 | 170 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 134.787 | 164.788 | 54 | 39 |
| switch1 | ether2 | 134.787 | 164.788 | 69 | 69 |
| switch1 | ether3 | 134.787 | 164.788 | 321 | 320 |
| switch1 | ether4 | 134.787 | 164.788 | 30 | 29 |
| switch1 | ether5 | 134.787 | 164.788 | 321 | 320 |
| switch1 | bridge | 134.787 | 164.788 | 0 | 2 |
| switch1 | host1 | 134.787 | 164.788 | 321 | 320 |
| switch1 | host2 | 134.787 | 164.788 | 30 | 29 |
| switch1 | host3 | 134.787 | 164.788 | 321 | 320 |
| switch1 | mgmt | 134.787 | 164.788 | 55 | 41 |
| switch2 | ether1 | 134.787 | 164.788 | 53 | 37 |
| switch2 | ether2 | 134.787 | 164.788 | 69 | 69 |
| switch2 | ether3 | 134.787 | 164.788 | 30 | 29 |
| switch2 | ether4 | 134.787 | 164.788 | 30 | 29 |
| switch2 | ether5 | 134.787 | 164.788 | 30 | 29 |
| switch2 | bridge | 134.787 | 164.788 | 0 | 2 |
| switch2 | host1 | 134.787 | 164.788 | 30 | 29 |
| switch2 | host2 | 134.787 | 164.788 | 30 | 29 |
| switch2 | host3 | 134.787 | 164.788 | 30 | 29 |
| switch2 | mgmt | 134.787 | 164.788 | 54 | 39 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.091 | test | duplicate-burst started in lab small-shared-mac |
| -0.534 | state | lab state before the test, try 1: pass |
| -0.506 | switch1 log | script,info networka duplicate-burst start |
| -0.467 | switch2 log | script,info networka duplicate-burst start |
| -0.458 | switch log | marker 'networka duplicate-burst start' written on switch1, switch2 |
| -0.217 | state | check before the steps: pass |
| -0.217 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.217 | state | Both switches run with spanning tree off. pass |
| -0.217 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.216 | state | watching MLAG state on switch1, switch2 |
| -0.216 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.216 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:eth1 |
| -0.057 | capture | started at host2:eth2 |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch2:eth1 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.853 | quiet window | clean |
| 3.853 | step | host2 sends 96 datagrams from host1's MAC |
| 14.882 | step | Only host1 sends from its MAC |
| 134.882 | step | Only host1 sends from its MAC, last 30 s |
| 164.883 | state | MLAG-state sampling stopped |
| 164.883 | steps | last step ended |
| 165.757 | state | check after the steps: pass |
| 165.757 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 165.757 | state | Both switches run with spanning tree off. pass |
| 165.757 | state | Both cables of every host are eligible in its LACP bond. pass |
| 165.757 | streams | measurement ended; captures wait for final replies |
| 166.269 | stopped | captures and streams stopped |
| 166.303 | switch1 log | script,info networka duplicate-burst end |
| 166.347 | switch2 log | script,info networka duplicate-burst end |
| 166.355 | switch log | marker 'networka duplicate-burst end' written on switch1, switch2 |
