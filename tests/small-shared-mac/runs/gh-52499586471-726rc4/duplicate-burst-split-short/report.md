# PASS — duplicate-burst-split-short

Keep host1 sending through the MLAG primary. Send 96 UDP datagrams from the same MAC on host2's MLAG bond through the MLAG secondary in about 1 s and measure the sync frames on the peer link through 160 s after the burst.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG primary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG secondary | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Host2 sends 96 datagrams through the MLAG secondary

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.
- switch2:eth3 · 12 flows, 96 packets, 1056 UDP payload bytes, 100%.

## Path check · Baseline with one sender on the MLAG primary

**pass**
- host1-to-host3 requests at host1:eth1 · 97 of 97 delivered pings.
- host1-to-host3 requests at switch1:eth2 · 97 of 97 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 854 frames (427 from 52:54:00:07:dd:01, 427 from 52:54:00:c4:9f:01), most in 10 s: 120, from 5.3951 s (Baseline with one sender on the MLAG primary), most in 1 s: 80 · pass.
- switch2:eth1 · 854 frames (427 from 52:54:00:07:dd:01, 427 from 52:54:00:c4:9f:01), most in 10 s: 120, from 5.39509 s (Baseline with one sender on the MLAG primary), most in 1 s: 80 · pass.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 35 samples, 0 unreachable, longest interval 5.00011 s.
- switch2 · 35 samples, 0 unreachable, longest interval 5.0001 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.119 | 9.881 | 111 | 67 |
| switch1 | ether2 | -0.119 | 9.881 | 36 | 29 |
| switch1 | ether3 | -0.119 | 9.881 | 117 | 110 |
| switch1 | ether4 | -0.119 | 9.881 | 20 | 12 |
| switch1 | ether5 | -0.119 | 9.881 | 117 | 110 |
| switch1 | bridge | -0.119 | 9.881 | 0 | 3 |
| switch1 | host1 | -0.119 | 9.881 | 117 | 110 |
| switch1 | host2 | -0.119 | 9.881 | 20 | 12 |
| switch1 | host3 | -0.119 | 9.881 | 117 | 110 |
| switch1 | lo | -0.119 | 9.881 | 1 | 1 |
| switch1 | mgmt | -0.119 | 9.881 | 113 | 69 |
| switch2 | ether1 | -0.119 | 9.881 | 101 | 66 |
| switch2 | ether2 | -0.119 | 9.881 | 27 | 33 |
| switch2 | ether3 | -0.119 | 9.881 | 14 | 9 |
| switch2 | ether4 | -0.119 | 9.881 | 14 | 9 |
| switch2 | ether5 | -0.119 | 9.881 | 14 | 9 |
| switch2 | bridge | -0.119 | 9.881 | 0 | 3 |
| switch2 | host1 | -0.119 | 9.881 | 14 | 9 |
| switch2 | host2 | -0.119 | 9.881 | 14 | 9 |
| switch2 | host3 | -0.119 | 9.881 | 14 | 9 |
| switch2 | lo | -0.119 | 9.881 | 1 | 1 |
| switch2 | mgmt | -0.119 | 9.881 | 103 | 67 |

**Host2 sends 96 datagrams through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 9.881 | 19.881 | 21 | 17 |
| switch1 | ether2 | 9.881 | 19.881 | 59 | 59 |
| switch1 | ether3 | 9.881 | 19.881 | 105 | 106 |
| switch1 | ether4 | 9.881 | 19.881 | 9 | 10 |
| switch1 | ether5 | 9.881 | 19.881 | 105 | 106 |
| switch1 | host1 | 9.881 | 19.881 | 105 | 106 |
| switch1 | host2 | 9.881 | 19.881 | 9 | 10 |
| switch1 | host3 | 9.881 | 19.881 | 105 | 106 |
| switch1 | mgmt | 9.881 | 19.881 | 21 | 16 |
| switch2 | ether1 | 9.881 | 19.881 | 18 | 13 |
| switch2 | ether2 | 9.881 | 19.881 | 59 | 60 |
| switch2 | ether3 | 9.881 | 19.881 | 9 | 10 |
| switch2 | ether4 | 9.881 | 19.881 | 9 | 106 |
| switch2 | ether5 | 9.881 | 19.881 | 105 | 10 |
| switch2 | host1 | 9.881 | 19.881 | 9 | 10 |
| switch2 | host2 | 9.881 | 19.881 | 9 | 106 |
| switch2 | host3 | 9.881 | 19.881 | 105 | 10 |
| switch2 | mgmt | 9.881 | 19.881 | 18 | 13 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 19.881 | 139.881 | 220 | 150 |
| switch1 | ether2 | 19.881 | 139.881 | 291 | 282 |
| switch1 | ether3 | 19.881 | 139.881 | 1293 | 1276 |
| switch1 | ether4 | 19.881 | 139.881 | 135 | 118 |
| switch1 | ether5 | 19.881 | 139.881 | 1293 | 1276 |
| switch1 | bridge | 19.881 | 139.881 | 0 | 12 |
| switch1 | host1 | 19.881 | 139.881 | 1293 | 1276 |
| switch1 | host2 | 19.881 | 139.881 | 135 | 118 |
| switch1 | host3 | 19.881 | 139.881 | 1293 | 1276 |
| switch1 | lo | 19.881 | 139.881 | 4 | 4 |
| switch1 | mgmt | 19.881 | 139.881 | 228 | 157 |
| switch2 | ether1 | 19.881 | 139.881 | 222 | 157 |
| switch2 | ether2 | 19.881 | 139.881 | 282 | 291 |
| switch2 | ether3 | 19.881 | 139.881 | 129 | 115 |
| switch2 | ether4 | 19.881 | 139.881 | 129 | 115 |
| switch2 | ether5 | 19.881 | 139.881 | 129 | 115 |
| switch2 | bridge | 19.881 | 139.881 | 0 | 12 |
| switch2 | host1 | 19.881 | 139.881 | 129 | 115 |
| switch2 | host2 | 19.881 | 139.881 | 129 | 115 |
| switch2 | host3 | 19.881 | 139.881 | 129 | 115 |
| switch2 | lo | 19.881 | 139.881 | 4 | 4 |
| switch2 | mgmt | 19.881 | 139.881 | 230 | 164 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 139.881 | 169.881 | 52 | 38 |
| switch1 | ether2 | 139.881 | 169.881 | 70 | 70 |
| switch1 | ether3 | 139.881 | 169.881 | 322 | 319 |
| switch1 | ether4 | 139.881 | 169.881 | 32 | 29 |
| switch1 | ether5 | 139.881 | 169.881 | 322 | 319 |
| switch1 | bridge | 139.881 | 169.881 | 0 | 3 |
| switch1 | host1 | 139.881 | 169.881 | 322 | 319 |
| switch1 | host2 | 139.881 | 169.881 | 32 | 29 |
| switch1 | host3 | 139.881 | 169.881 | 322 | 319 |
| switch1 | lo | 139.881 | 169.881 | 1 | 1 |
| switch1 | mgmt | 139.881 | 169.881 | 54 | 40 |
| switch2 | ether1 | 139.881 | 169.881 | 54 | 40 |
| switch2 | ether2 | 139.881 | 169.881 | 70 | 70 |
| switch2 | ether3 | 139.881 | 169.881 | 33 | 29 |
| switch2 | ether4 | 139.881 | 169.881 | 33 | 29 |
| switch2 | ether5 | 139.881 | 169.881 | 33 | 29 |
| switch2 | bridge | 139.881 | 169.881 | 0 | 3 |
| switch2 | host1 | 139.881 | 169.881 | 33 | 29 |
| switch2 | host2 | 139.881 | 169.881 | 33 | 29 |
| switch2 | host3 | 139.881 | 169.881 | 33 | 29 |
| switch2 | lo | 139.881 | 169.881 | 1 | 1 |
| switch2 | mgmt | 139.881 | 169.881 | 56 | 42 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.969 | test | duplicate-burst-split-short started in lab small-shared-mac |
| -0.426 | state | lab state before the test, try 1: pass |
| -0.405 | switch1 log | script,info networka duplicate-burst-split-short start |
| -0.373 | switch2 log | script,info networka duplicate-burst-split-short start |
| -0.370 | switch log | marker 'networka duplicate-burst-split-short start' written on switch1, switch2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.120 | state | Both switches run with spanning tree off. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch1, switch2 |
| -0.119 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host1:eth1 |
| -0.058 | capture | started at host2:shared-mac |
| -0.058 | capture | started at host3:bond0 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch1:eth2 |
| -0.058 | capture | started at switch1:eth3 |
| -0.058 | capture | started at switch2:eth1 |
| -0.058 | capture | started at switch2:eth3 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.846 | quiet window | clean |
| 3.846 | step | Baseline with one sender on the MLAG primary |
| 13.846 | step | Host2 sends 96 datagrams through the MLAG secondary |
| 24.866 | step | Only host1 sends from its MAC |
| 144.866 | step | Only host1 sends from its MAC, last 30 s |
| 174.867 | state | MLAG-state sampling stopped |
| 174.867 | steps | last step ended |
| 175.750 | state | check after the steps: pass |
| 175.750 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 175.750 | state | Both switches run with spanning tree off. pass |
| 175.750 | state | Both cables of every host are eligible in its LACP bond. pass |
| 175.750 | streams | measurement ended; captures wait for final replies |
| 176.264 | stopped | captures and streams stopped |
| 176.296 | switch1 log | script,info networka duplicate-burst-split-short end |
| 176.341 | switch2 log | script,info networka duplicate-burst-split-short end |
| 176.350 | switch log | marker 'networka duplicate-burst-split-short end' written on switch1, switch2 |
