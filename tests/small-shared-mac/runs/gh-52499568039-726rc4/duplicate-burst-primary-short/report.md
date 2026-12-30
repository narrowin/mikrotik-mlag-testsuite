# FAIL — duplicate-burst-primary-short

Keep host1 sending through the MLAG primary. Send 96 UDP datagrams from the same MAC on host2's MLAG bond through the MLAG primary in about 1 s and measure the sync frames on the peer link through 160 s after the burst.

- Step Only host1 sends from its MAC is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 19114 frames in 10 s, above the limit of 300, switch2:eth1: 19181 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG primary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 4 at one ping every 100 ms | 0 to 0.20902 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Host2 sends 96 datagrams through the MLAG primary

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 12 flows, 96 packets, 1056 UDP payload bytes, 100%.
- switch2:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.

## Path check · Baseline with one sender on the MLAG primary

**pass**
- host1-to-host3 requests at host1:eth1 · 96 of 96 delivered pings.
- host1-to-host3 requests at switch1:eth2 · 96 of 96 delivered pings.

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 140992 frames (68212 from 52:54:00:07:30:01, 72780 from 52:54:00:ce:65:01), most in 10 s: 19114, from 13.8226 s (Host2 sends 96 datagrams through the MLAG primary), most in 1 s: 5912 · fail: 19114 frames in 10 s, above the limit of 300.
- switch2:eth1 · 141059 frames (68240 from 52:54:00:07:30:01, 72819 from 52:54:00:ce:65:01), most in 10 s: 19181, from 13.8226 s (Host2 sends 96 datagrams through the MLAG primary), most in 1 s: 5979 · fail: 19181 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 36 samples, 0 unreachable, longest interval 5.0001 s.
- switch2 · 36 samples, 0 unreachable, longest interval 5.00008 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.215 | 9.785 | 122 | 85 |
| switch1 | ether2 | -0.215 | 9.785 | 35 | 32 |
| switch1 | ether3 | -0.215 | 9.785 | 114 | 110 |
| switch1 | ether4 | -0.215 | 9.785 | 20 | 11 |
| switch1 | ether5 | -0.215 | 9.785 | 114 | 110 |
| switch1 | bridge | -0.215 | 9.785 | 0 | 3 |
| switch1 | host1 | -0.215 | 9.785 | 114 | 110 |
| switch1 | host2 | -0.215 | 9.785 | 20 | 11 |
| switch1 | host3 | -0.215 | 9.785 | 114 | 110 |
| switch1 | lo | -0.215 | 9.785 | 1 | 1 |
| switch1 | mgmt | -0.215 | 9.785 | 124 | 84 |
| switch2 | ether1 | -0.215 | 9.785 | 50 | 38 |
| switch2 | ether2 | -0.215 | 9.785 | 32 | 34 |
| switch2 | ether3 | -0.215 | 9.785 | 17 | 10 |
| switch2 | ether4 | -0.215 | 9.785 | 15 | 12 |
| switch2 | ether5 | -0.215 | 9.785 | 17 | 10 |
| switch2 | bridge | -0.215 | 9.785 | 0 | 3 |
| switch2 | host1 | -0.215 | 9.785 | 17 | 10 |
| switch2 | host2 | -0.215 | 9.785 | 15 | 12 |
| switch2 | host3 | -0.215 | 9.785 | 17 | 10 |
| switch2 | lo | -0.215 | 9.785 | 1 | 1 |
| switch2 | mgmt | -0.215 | 9.785 | 53 | 39 |

**Host2 sends 96 datagrams through the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 9.785 | 24.785 | 27 | 23 |
| switch1 | ether2 | 9.785 | 24.785 | 9860 | 9373 |
| switch1 | ether3 | 9.785 | 24.785 | 157 | 159 |
| switch1 | ether4 | 9.785 | 24.785 | 14 | 110 |
| switch1 | ether5 | 9.785 | 24.785 | 254 | 158 |
| switch1 | host1 | 9.785 | 24.785 | 157 | 159 |
| switch1 | host2 | 9.785 | 24.785 | 14 | 110 |
| switch1 | host3 | 9.785 | 24.785 | 254 | 158 |
| switch1 | mgmt | 9.785 | 24.785 | 27 | 22 |
| switch2 | ether1 | 9.785 | 24.785 | 26 | 23 |
| switch2 | ether2 | 9.785 | 24.785 | 9371 | 9859 |
| switch2 | ether3 | 9.785 | 24.785 | 14 | 14 |
| switch2 | ether4 | 9.785 | 24.785 | 13 | 15 |
| switch2 | ether5 | 9.785 | 24.785 | 14 | 14 |
| switch2 | host1 | 9.785 | 24.785 | 14 | 14 |
| switch2 | host2 | 9.785 | 24.785 | 13 | 15 |
| switch2 | host3 | 9.785 | 24.785 | 14 | 14 |
| switch2 | mgmt | 9.785 | 24.785 | 25 | 23 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 24.785 | 144.785 | 197 | 166 |
| switch1 | ether2 | 24.785 | 144.785 | 62899 | 58811 |
| switch1 | ether3 | 24.785 | 144.785 | 1289 | 1280 |
| switch1 | ether4 | 24.785 | 144.785 | 146 | 116 |
| switch1 | ether5 | 24.785 | 144.785 | 1295 | 1284 |
| switch1 | bridge | 24.785 | 144.785 | 4 | 16 |
| switch1 | host1 | 24.785 | 144.785 | 1289 | 1280 |
| switch1 | host2 | 24.785 | 144.785 | 146 | 116 |
| switch1 | host3 | 24.785 | 144.785 | 1295 | 1284 |
| switch1 | lo | 24.785 | 144.785 | 4 | 4 |
| switch1 | mgmt | 24.785 | 144.785 | 204 | 172 |
| switch2 | ether1 | 24.785 | 144.785 | 192 | 156 |
| switch2 | ether2 | 24.785 | 144.785 | 58811 | 62899 |
| switch2 | ether3 | 24.785 | 144.785 | 138 | 118 |
| switch2 | ether4 | 24.785 | 144.785 | 133 | 128 |
| switch2 | ether5 | 24.785 | 144.785 | 134 | 116 |
| switch2 | bridge | 24.785 | 144.785 | 4 | 16 |
| switch2 | host1 | 24.785 | 144.785 | 138 | 118 |
| switch2 | host2 | 24.785 | 144.785 | 133 | 128 |
| switch2 | host3 | 24.785 | 144.785 | 134 | 116 |
| switch2 | lo | 24.785 | 144.785 | 4 | 4 |
| switch2 | mgmt | 24.785 | 144.785 | 199 | 162 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 144.785 | 174.785 | 49 | 42 |
| switch1 | ether2 | 144.785 | 174.785 | 75 | 75 |
| switch1 | ether3 | 144.785 | 174.785 | 321 | 318 |
| switch1 | ether4 | 144.785 | 174.785 | 32 | 29 |
| switch1 | ether5 | 144.785 | 174.785 | 321 | 318 |
| switch1 | bridge | 144.785 | 174.785 | 0 | 3 |
| switch1 | host1 | 144.785 | 174.785 | 321 | 318 |
| switch1 | host2 | 144.785 | 174.785 | 32 | 29 |
| switch1 | host3 | 144.785 | 174.785 | 321 | 318 |
| switch1 | lo | 144.785 | 174.785 | 1 | 1 |
| switch1 | mgmt | 144.785 | 174.785 | 51 | 44 |
| switch2 | ether1 | 144.785 | 174.785 | 45 | 35 |
| switch2 | ether2 | 144.785 | 174.785 | 75 | 75 |
| switch2 | ether3 | 144.785 | 174.785 | 32 | 29 |
| switch2 | ether4 | 144.785 | 174.785 | 32 | 29 |
| switch2 | ether5 | 144.785 | 174.785 | 32 | 29 |
| switch2 | bridge | 144.785 | 174.785 | 0 | 3 |
| switch2 | host1 | 144.785 | 174.785 | 32 | 29 |
| switch2 | host2 | 144.785 | 174.785 | 32 | 29 |
| switch2 | host3 | 144.785 | 174.785 | 32 | 29 |
| switch2 | lo | 144.785 | 174.785 | 1 | 1 |
| switch2 | mgmt | 144.785 | 174.785 | 47 | 37 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.048 | test | duplicate-burst-primary-short started in lab small-shared-mac |
| -0.522 | state | lab state before the test, try 1: pass |
| -0.500 | switch1 log | script,info networka duplicate-burst-primary-short start |
| -0.469 | switch2 log | script,info networka duplicate-burst-primary-short start |
| -0.466 | switch log | marker 'networka duplicate-burst-primary-short start' written on switch1, switch2 |
| -0.216 | state | check before the steps: pass |
| -0.216 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.216 | state | Both switches run with spanning tree off. pass |
| -0.216 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.215 | state | watching MLAG state on switch1, switch2 |
| -0.215 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.215 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.056 | capture | started at host1:bond0 |
| -0.056 | capture | started at host1:eth1 |
| -0.056 | capture | started at host2:shared-mac |
| -0.056 | capture | started at host3:bond0 |
| -0.056 | capture | started at switch1:eth1 |
| -0.056 | capture | started at switch1:eth2 |
| -0.056 | capture | started at switch1:eth3 |
| -0.056 | capture | started at switch2:eth1 |
| -0.056 | capture | started at switch2:eth3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.786 | quiet window | clean |
| 3.787 | step | Baseline with one sender on the MLAG primary |
| 13.787 | step | Host2 sends 96 datagrams through the MLAG primary |
| 24.805 | step | Only host1 sends from its MAC |
| 36.398 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch1:eth2 0 of 1 |
| 80.071 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch1:eth2 0 of 1 |
| 85.687 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch1:eth2 0 of 1 |
| 86.935 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch1:eth2 0 of 1 |
| 107.786 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 107.786 | switch2 log | bridge,warning "bridge" peer link down |
| 107.805 | switch1 log | bridge,warning "bridge" peer disconnected |
| 107.805 | switch1 log | bridge,warning "bridge" peer link down |
| 144.805 | step | Only host1 sends from its MAC, last 30 s |
| 174.805 | state | MLAG-state sampling stopped |
| 174.806 | steps | last step ended |
| 175.678 | state | check after the steps: pass |
| 175.678 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 175.678 | state | Both switches run with spanning tree off. pass |
| 175.678 | state | Both cables of every host are eligible in its LACP bond. pass |
| 175.678 | streams | measurement ended; captures wait for final replies |
| 176.194 | stopped | captures and streams stopped |
| 176.230 | switch1 log | script,info networka duplicate-burst-primary-short end |
| 176.277 | switch2 log | script,info networka duplicate-burst-primary-short end |
| 176.280 | switch log | marker 'networka duplicate-burst-primary-short end' written on switch1, switch2 |
