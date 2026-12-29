# PASS — duplicate-burst-secondary-short

Keep host1 sending through the MLAG secondary. Send 96 UDP datagrams from the same MAC on host2's MLAG bond through the MLAG secondary in about 1 s and measure the sync frames on the peer link through 160 s after the burst.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG secondary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG secondary | host1:bond0 → host3:bond0 | 5 s | 9 at one ping every 100 ms | 0.835679 to 1.04008 s | pass |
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

## Path check · Baseline with one sender on the MLAG secondary

**pass**
- host1-to-host3 requests at host1:eth1 · 96 of 96 delivered pings.
- host1-to-host3 requests at switch2:eth2 · 96 of 96 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 864 frames (432 from 52:54:00:12:43:01, 432 from 52:54:00:47:f2:01), most in 10 s: 128, from 12.5166 s (Baseline with one sender on the MLAG secondary), most in 1 s: 76 · pass.
- switch2:eth1 · 864 frames (432 from 52:54:00:12:43:01, 432 from 52:54:00:47:f2:01), most in 10 s: 128, from 12.5165 s (Baseline with one sender on the MLAG secondary), most in 1 s: 76 · pass.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 36 samples, 0 unreachable, longest interval 5.0001 s.
- switch2 · 36 samples, 0 unreachable, longest interval 5.00013 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**Baseline with one sender on the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.172 | 9.828 | 127 | 87 |
| switch1 | ether2 | -0.172 | 9.828 | 35 | 34 |
| switch1 | ether3 | -0.172 | 9.828 | 116 | 12 |
| switch1 | ether4 | -0.172 | 9.828 | 17 | 14 |
| switch1 | ether5 | -0.172 | 9.828 | 18 | 111 |
| switch1 | bridge | -0.172 | 9.828 | 0 | 3 |
| switch1 | host1 | -0.172 | 9.828 | 116 | 12 |
| switch1 | host2 | -0.172 | 9.828 | 17 | 14 |
| switch1 | host3 | -0.172 | 9.828 | 18 | 111 |
| switch1 | lo | -0.172 | 9.828 | 1 | 1 |
| switch1 | mgmt | -0.172 | 9.828 | 129 | 85 |
| switch2 | ether1 | -0.172 | 9.828 | 111 | 83 |
| switch2 | ether2 | -0.172 | 9.828 | 34 | 35 |
| switch2 | ether3 | -0.172 | 9.828 | 15 | 111 |
| switch2 | ether4 | -0.172 | 9.828 | 18 | 12 |
| switch2 | ether5 | -0.172 | 9.828 | 114 | 12 |
| switch2 | bridge | -0.172 | 9.828 | 0 | 3 |
| switch2 | host1 | -0.172 | 9.828 | 15 | 111 |
| switch2 | host2 | -0.172 | 9.828 | 18 | 12 |
| switch2 | host3 | -0.172 | 9.828 | 114 | 12 |
| switch2 | lo | -0.172 | 9.828 | 1 | 1 |
| switch2 | mgmt | -0.172 | 9.828 | 113 | 81 |

**Host2 sends 96 datagrams through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 9.828 | 24.828 | 26 | 19 |
| switch1 | ether2 | 9.828 | 24.828 | 74 | 73 |
| switch1 | ether3 | 9.828 | 24.828 | 151 | 15 |
| switch1 | ether4 | 9.828 | 24.828 | 25 | 26 |
| switch1 | ether5 | 9.828 | 24.828 | 16 | 158 |
| switch1 | host1 | 9.828 | 24.828 | 151 | 15 |
| switch1 | host2 | 9.828 | 24.828 | 25 | 26 |
| switch1 | host3 | 9.828 | 24.828 | 16 | 158 |
| switch1 | mgmt | 9.828 | 24.828 | 26 | 19 |
| switch2 | ether1 | 9.828 | 24.828 | 27 | 21 |
| switch2 | ether2 | 9.828 | 24.828 | 73 | 74 |
| switch2 | ether3 | 9.828 | 24.828 | 14 | 159 |
| switch2 | ether4 | 9.828 | 24.828 | 15 | 110 |
| switch2 | ether5 | 9.828 | 24.828 | 255 | 14 |
| switch2 | host1 | 9.828 | 24.828 | 14 | 159 |
| switch2 | host2 | 9.828 | 24.828 | 15 | 110 |
| switch2 | host3 | 9.828 | 24.828 | 255 | 14 |
| switch2 | mgmt | 9.828 | 24.828 | 27 | 20 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 24.828 | 144.828 | 228 | 163 |
| switch1 | ether2 | 24.828 | 144.828 | 288 | 285 |
| switch1 | ether3 | 24.828 | 144.828 | 1294 | 115 |
| switch1 | ether4 | 24.828 | 144.828 | 132 | 117 |
| switch1 | ether5 | 24.828 | 144.828 | 131 | 1278 |
| switch1 | bridge | 24.828 | 144.828 | 0 | 12 |
| switch1 | host1 | 24.828 | 144.828 | 1294 | 115 |
| switch1 | host2 | 24.828 | 144.828 | 132 | 117 |
| switch1 | host3 | 24.828 | 144.828 | 131 | 1278 |
| switch1 | lo | 24.828 | 144.828 | 4 | 4 |
| switch1 | mgmt | 24.828 | 144.828 | 236 | 170 |
| switch2 | ether1 | 24.828 | 144.828 | 224 | 160 |
| switch2 | ether2 | 24.828 | 144.828 | 285 | 288 |
| switch2 | ether3 | 24.828 | 144.828 | 129 | 1277 |
| switch2 | ether4 | 24.828 | 144.828 | 131 | 115 |
| switch2 | ether5 | 24.828 | 144.828 | 1291 | 115 |
| switch2 | bridge | 24.828 | 144.828 | 0 | 12 |
| switch2 | host1 | 24.828 | 144.828 | 129 | 1277 |
| switch2 | host2 | 24.828 | 144.828 | 131 | 115 |
| switch2 | host3 | 24.828 | 144.828 | 1291 | 115 |
| switch2 | lo | 24.828 | 144.828 | 4 | 4 |
| switch2 | mgmt | 24.828 | 144.828 | 232 | 167 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 144.828 | 174.828 | 54 | 39 |
| switch1 | ether2 | 144.828 | 174.828 | 72 | 72 |
| switch1 | ether3 | 144.828 | 174.828 | 322 | 29 |
| switch1 | ether4 | 144.828 | 174.828 | 32 | 29 |
| switch1 | ether5 | 144.828 | 174.828 | 32 | 319 |
| switch1 | bridge | 144.828 | 174.828 | 0 | 3 |
| switch1 | host1 | 144.828 | 174.828 | 322 | 29 |
| switch1 | host2 | 144.828 | 174.828 | 32 | 29 |
| switch1 | host3 | 144.828 | 174.828 | 32 | 319 |
| switch1 | lo | 144.828 | 174.828 | 1 | 1 |
| switch1 | mgmt | 144.828 | 174.828 | 56 | 41 |
| switch2 | ether1 | 144.828 | 174.828 | 53 | 40 |
| switch2 | ether2 | 144.828 | 174.828 | 72 | 72 |
| switch2 | ether3 | 144.828 | 174.828 | 32 | 319 |
| switch2 | ether4 | 144.828 | 174.828 | 32 | 29 |
| switch2 | ether5 | 144.828 | 174.828 | 322 | 29 |
| switch2 | bridge | 144.828 | 174.828 | 0 | 3 |
| switch2 | host1 | 144.828 | 174.828 | 32 | 319 |
| switch2 | host2 | 144.828 | 174.828 | 32 | 29 |
| switch2 | host3 | 144.828 | 174.828 | 322 | 29 |
| switch2 | lo | 144.828 | 174.828 | 1 | 1 |
| switch2 | mgmt | 144.828 | 174.828 | 56 | 42 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.094 | test | duplicate-burst-secondary-short started in lab small-shared-mac |
| -0.502 | state | lab state before the test, try 1: pass |
| -0.463 | switch1 log | script,info networka duplicate-burst-secondary-short start |
| -0.426 | switch2 log | script,info networka duplicate-burst-secondary-short start |
| -0.425 | switch log | marker 'networka duplicate-burst-secondary-short start' written on switch1, switch2 |
| -0.173 | state | check before the steps: pass |
| -0.173 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.173 | state | Both switches run with spanning tree off. pass |
| -0.173 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.173 | state | watching MLAG state on switch1, switch2 |
| -0.172 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.172 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host1:eth1 |
| -0.059 | capture | started at host2:shared-mac |
| -0.059 | capture | started at host3:bond0 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch1:eth3 |
| -0.059 | capture | started at switch2:eth1 |
| -0.059 | capture | started at switch2:eth2 |
| -0.059 | capture | started at switch2:eth3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.880 | quiet window | clean |
| 3.880 | step | Baseline with one sender on the MLAG secondary |
| 13.880 | step | Host2 sends 96 datagrams through the MLAG secondary |
| 14.135 | host1-to-host3 | 9 pings lost at one ping every 100 ms, traffic stopped for 0.836 to 1.04 s, reply absent at source; lost requests seen at host1:eth1 9 of 9, switch2:eth2 9 of 9; lost replies seen at host1:eth1 0 of 9, switch2:eth2 0 of 9 |
| 24.916 | step | Only host1 sends from its MAC |
| 144.916 | step | Only host1 sends from its MAC, last 30 s |
| 174.917 | state | MLAG-state sampling stopped |
| 174.917 | steps | last step ended |
| 175.791 | state | check after the steps: pass |
| 175.791 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 175.791 | state | Both switches run with spanning tree off. pass |
| 175.791 | state | Both cables of every host are eligible in its LACP bond. pass |
| 175.791 | streams | measurement ended; captures wait for final replies |
| 176.301 | stopped | captures and streams stopped |
| 176.327 | switch1 log | script,info networka duplicate-burst-secondary-short end |
| 176.365 | switch2 log | script,info networka duplicate-burst-secondary-short end |
| 176.366 | switch log | marker 'networka duplicate-burst-secondary-short end' written on switch1, switch2 |
