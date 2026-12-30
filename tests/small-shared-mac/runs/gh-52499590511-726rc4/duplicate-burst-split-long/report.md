# FAIL — duplicate-burst-split-long

Keep host1 sending through the MLAG primary. Send 1400 UDP datagrams from the same MAC on host2's MLAG bond through the MLAG secondary in about 14 s and measure the sync frames on the peer link through 160 s after the burst.

- Frame-rate check peer-link-sync: switch1:eth1: 792 frames in 10 s, above the limit of 300, switch2:eth1: 792 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG primary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG secondary | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Host2 sends 1400 datagrams through the MLAG secondary

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.
- switch2:eth3 · 175 flows, 1400 packets, 15400 UDP payload bytes, 100%.

## Path check · Baseline with one sender on the MLAG primary

**pass**
- host1-to-host3 requests at host1:eth1 · 96 of 96 delivered pings.
- host1-to-host3 requests at switch1:eth2 · 96 of 96 delivered pings.

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 1902 frames (951 from 52:54:00:2f:de:01, 951 from 52:54:00:fe:a6:01), most in 10 s: 792, from 13.935 s (Host2 sends 1400 datagrams through the MLAG secondary), most in 1 s: 92 · fail: 792 frames in 10 s, above the limit of 300.
- switch2:eth1 · 1902 frames (951 from 52:54:00:2f:de:01, 951 from 52:54:00:fe:a6:01), most in 10 s: 792, from 13.935 s (Host2 sends 1400 datagrams through the MLAG secondary), most in 1 s: 92 · fail: 792 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 0 unreachable, longest interval 5.00019 s.
- switch2 · 38 samples, 0 unreachable, longest interval 5.00029 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.216 | 9.784 | 123 | 81 |
| switch1 | ether2 | -0.216 | 9.784 | 36 | 29 |
| switch1 | ether3 | -0.216 | 9.784 | 116 | 110 |
| switch1 | ether4 | -0.216 | 9.784 | 20 | 13 |
| switch1 | ether5 | -0.216 | 9.784 | 116 | 110 |
| switch1 | bridge | -0.216 | 9.784 | 0 | 3 |
| switch1 | host1 | -0.216 | 9.784 | 116 | 110 |
| switch1 | host2 | -0.216 | 9.784 | 20 | 13 |
| switch1 | host3 | -0.216 | 9.784 | 116 | 110 |
| switch1 | lo | -0.216 | 9.784 | 1 | 1 |
| switch1 | mgmt | -0.216 | 9.784 | 125 | 80 |
| switch2 | ether1 | -0.216 | 9.784 | 127 | 87 |
| switch2 | ether2 | -0.216 | 9.784 | 27 | 34 |
| switch2 | ether3 | -0.216 | 9.784 | 14 | 10 |
| switch2 | ether4 | -0.216 | 9.784 | 14 | 10 |
| switch2 | ether5 | -0.216 | 9.784 | 14 | 10 |
| switch2 | bridge | -0.216 | 9.784 | 0 | 3 |
| switch2 | host1 | -0.216 | 9.784 | 14 | 10 |
| switch2 | host2 | -0.216 | 9.784 | 14 | 10 |
| switch2 | host3 | -0.216 | 9.784 | 14 | 10 |
| switch2 | lo | -0.216 | 9.784 | 1 | 1 |
| switch2 | mgmt | -0.216 | 9.784 | 129 | 86 |

**Host2 sends 1400 datagrams through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 9.784 | 34.784 | 37 | 33 |
| switch1 | ether2 | 9.784 | 34.784 | 588 | 585 |
| switch1 | ether3 | 9.784 | 34.784 | 272 | 267 |
| switch1 | ether4 | 9.784 | 34.784 | 30 | 25 |
| switch1 | ether5 | 9.784 | 34.784 | 272 | 267 |
| switch1 | bridge | 9.784 | 34.784 | 0 | 3 |
| switch1 | host1 | 9.784 | 34.784 | 272 | 267 |
| switch1 | host2 | 9.784 | 34.784 | 30 | 25 |
| switch1 | host3 | 9.784 | 34.784 | 272 | 267 |
| switch1 | lo | 9.784 | 34.784 | 1 | 1 |
| switch1 | mgmt | 9.784 | 34.784 | 39 | 34 |
| switch2 | ether1 | 9.784 | 34.784 | 37 | 33 |
| switch2 | ether2 | 9.784 | 34.784 | 585 | 588 |
| switch2 | ether3 | 9.784 | 34.784 | 28 | 24 |
| switch2 | ether4 | 9.784 | 34.784 | 28 | 1424 |
| switch2 | ether5 | 9.784 | 34.784 | 1428 | 24 |
| switch2 | bridge | 9.784 | 34.784 | 0 | 3 |
| switch2 | host1 | 9.784 | 34.784 | 28 | 24 |
| switch2 | host2 | 9.784 | 34.784 | 28 | 1424 |
| switch2 | host3 | 9.784 | 34.784 | 1428 | 24 |
| switch2 | lo | 9.784 | 34.784 | 1 | 1 |
| switch2 | mgmt | 9.784 | 34.784 | 39 | 34 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.784 | 154.784 | 227 | 165 |
| switch1 | ether2 | 34.784 | 154.784 | 291 | 285 |
| switch1 | ether3 | 34.784 | 154.784 | 1295 | 1280 |
| switch1 | ether4 | 34.784 | 154.784 | 132 | 117 |
| switch1 | ether5 | 34.784 | 154.784 | 1295 | 1280 |
| switch1 | bridge | 34.784 | 154.784 | 0 | 12 |
| switch1 | host1 | 34.784 | 154.784 | 1295 | 1280 |
| switch1 | host2 | 34.784 | 154.784 | 132 | 117 |
| switch1 | host3 | 34.784 | 154.784 | 1295 | 1280 |
| switch1 | lo | 34.784 | 154.784 | 4 | 4 |
| switch1 | mgmt | 34.784 | 154.784 | 235 | 172 |
| switch2 | ether1 | 34.784 | 154.785 | 174 | 132 |
| switch2 | ether2 | 34.784 | 154.785 | 285 | 291 |
| switch2 | ether3 | 34.784 | 154.785 | 129 | 115 |
| switch2 | ether4 | 34.784 | 154.785 | 129 | 115 |
| switch2 | ether5 | 34.784 | 154.785 | 129 | 115 |
| switch2 | bridge | 34.784 | 154.785 | 0 | 12 |
| switch2 | host1 | 34.784 | 154.785 | 129 | 115 |
| switch2 | host2 | 34.784 | 154.785 | 129 | 115 |
| switch2 | host3 | 34.784 | 154.785 | 129 | 115 |
| switch2 | lo | 34.784 | 154.785 | 4 | 4 |
| switch2 | mgmt | 34.784 | 154.785 | 182 | 139 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 154.784 | 184.784 | 58 | 42 |
| switch1 | ether2 | 154.784 | 184.784 | 71 | 71 |
| switch1 | ether3 | 154.784 | 184.784 | 323 | 319 |
| switch1 | ether4 | 154.784 | 184.784 | 33 | 29 |
| switch1 | ether5 | 154.784 | 184.784 | 323 | 319 |
| switch1 | bridge | 154.784 | 184.784 | 0 | 3 |
| switch1 | host1 | 154.784 | 184.784 | 323 | 319 |
| switch1 | host2 | 154.784 | 184.784 | 33 | 29 |
| switch1 | host3 | 154.784 | 184.784 | 323 | 319 |
| switch1 | lo | 154.784 | 184.784 | 1 | 1 |
| switch1 | mgmt | 154.784 | 184.784 | 60 | 44 |
| switch2 | ether1 | 154.785 | 184.784 | 44 | 32 |
| switch2 | ether2 | 154.785 | 184.784 | 71 | 71 |
| switch2 | ether3 | 154.785 | 184.784 | 32 | 29 |
| switch2 | ether4 | 154.785 | 184.784 | 32 | 29 |
| switch2 | ether5 | 154.785 | 184.784 | 32 | 29 |
| switch2 | bridge | 154.785 | 184.784 | 0 | 3 |
| switch2 | host1 | 154.785 | 184.784 | 32 | 29 |
| switch2 | host2 | 154.785 | 184.784 | 32 | 29 |
| switch2 | host3 | 154.785 | 184.784 | 32 | 29 |
| switch2 | lo | 154.785 | 184.784 | 1 | 1 |
| switch2 | mgmt | 154.785 | 184.784 | 46 | 34 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.069 | test | duplicate-burst-split-long started in lab small-shared-mac |
| -0.554 | state | lab state before the test, try 1: pass |
| -0.516 | switch1 log | script,info networka duplicate-burst-split-long start |
| -0.482 | switch2 log | script,info networka duplicate-burst-split-long start |
| -0.477 | switch log | marker 'networka duplicate-burst-split-long start' written on switch1, switch2 |
| -0.217 | state | check before the steps: pass |
| -0.217 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.217 | state | Both switches run with spanning tree off. pass |
| -0.217 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.216 | state | watching MLAG state on switch1, switch2 |
| -0.216 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.216 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.058 | capture | started at host1:bond0 |
| -0.057 | capture | started at host1:eth1 |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch1:eth2 |
| -0.057 | capture | started at switch1:eth3 |
| -0.057 | capture | started at switch2:eth1 |
| -0.057 | capture | started at switch2:eth3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.818 | quiet window | clean |
| 3.818 | step | Baseline with one sender on the MLAG primary |
| 13.818 | step | Host2 sends 1400 datagrams through the MLAG secondary |
| 38.052 | step | Only host1 sends from its MAC |
| 158.052 | step | Only host1 sends from its MAC, last 30 s |
| 188.053 | state | MLAG-state sampling stopped |
| 188.053 | steps | last step ended |
| 188.936 | state | check after the steps: pass |
| 188.936 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 188.936 | state | Both switches run with spanning tree off. pass |
| 188.936 | state | Both cables of every host are eligible in its LACP bond. pass |
| 188.936 | streams | measurement ended; captures wait for final replies |
| 189.450 | stopped | captures and streams stopped |
| 189.484 | switch1 log | script,info networka duplicate-burst-split-long end |
| 189.517 | switch2 log | script,info networka duplicate-burst-split-long end |
| 189.518 | switch log | marker 'networka duplicate-burst-split-long end' written on switch1, switch2 |
