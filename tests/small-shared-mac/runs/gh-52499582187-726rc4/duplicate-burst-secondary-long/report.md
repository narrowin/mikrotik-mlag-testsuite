# FAIL — duplicate-burst-secondary-long

Keep host1 sending through the MLAG secondary. Send 1400 UDP datagrams from the same MAC on host2's MLAG bond through the MLAG secondary in about 14 s and measure the sync frames on the peer link through 160 s after the burst.

- After the steps, host1-to-host3: 4 pings lost in total at one ping every 100 ms, longest measured outage at least 0 s, 0 duplicated.
- Step Only host1 sends from its MAC is fail.
- Step Only host1 sends from its MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 15317 frames in 10 s, above the limit of 300, switch2:eth1: 15324 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG secondary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG secondary | host1:bond0 → host3:bond0 | 5 s | 129 at one ping every 100 ms | 3.43201 to 3.64101 s | pass |
| Only host1 sends from its MAC | host1:bond0 → host3:bond0 | 0 s | 554 at one ping every 100 ms | 1.45702 to 1.66399 s | fail |
| Only host1 sends from its MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 141 at one ping every 100 ms | 0.312026 to 0.52098 s | fail |

**quiet window** · pass

- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · fail

- host1:bond0 → host3:bond0 · 4 pings lost in total at one ping every 100 ms, longest measured outage at least 0 s · 0 duplicates

## Host2 sends 1400 datagrams through the MLAG secondary

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.
- switch2:eth3 · 175 flows, 1400 packets, 15400 UDP payload bytes, 100%.

## Path check · Baseline with one sender on the MLAG secondary

**pass**
- host1-to-host3 requests at host1:eth1 · 97 of 97 delivered pings.
- host1-to-host3 requests at switch2:eth2 · 97 of 97 delivered pings.

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 182937 frames (88434 from 52:54:00:0f:6f:01, 94503 from 52:54:00:11:51:01), most in 10 s: 15317, from 15.704 s (Host2 sends 1400 datagrams through the MLAG secondary), most in 1 s: 4772 · fail: 15317 frames in 10 s, above the limit of 300.
- switch2:eth1 · 182948 frames (88437 from 52:54:00:0f:6f:01, 94511 from 52:54:00:11:51:01), most in 10 s: 15324, from 15.704 s (Host2 sends 1400 datagrams through the MLAG secondary), most in 1 s: 4774 · fail: 15324 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 0 unreachable, longest interval 5.00012 s.
- switch2 · 38 samples, 0 unreachable, longest interval 5.00012 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | no sample in this window | — | — | — | — |
| switch2 | no sample in this window | — | — | — | — |

**Baseline with one sender on the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.117 | 9.883 | 116 | 82 |
| switch1 | ether2 | -0.117 | 9.883 | 32 | 30 |
| switch1 | ether3 | -0.117 | 9.883 | 106 | 10 |
| switch1 | ether4 | -0.117 | 9.883 | 16 | 12 |
| switch1 | ether5 | -0.117 | 9.883 | 16 | 100 |
| switch1 | bridge | -0.117 | 9.883 | 0 | 3 |
| switch1 | host1 | -0.117 | 9.883 | 117 | 11 |
| switch1 | host2 | -0.117 | 9.883 | 17 | 13 |
| switch1 | host3 | -0.117 | 9.883 | 17 | 111 |
| switch1 | lo | -0.117 | 9.883 | 1 | 1 |
| switch1 | mgmt | -0.117 | 9.883 | 124 | 85 |
| switch2 | ether1 | -0.118 | 9.883 | 121 | 84 |
| switch2 | ether2 | -0.118 | 9.883 | 33 | 34 |
| switch2 | ether3 | -0.118 | 9.883 | 15 | 111 |
| switch2 | ether4 | -0.118 | 9.883 | 18 | 11 |
| switch2 | ether5 | -0.118 | 9.883 | 115 | 11 |
| switch2 | bridge | -0.118 | 9.883 | 0 | 3 |
| switch2 | host1 | -0.118 | 9.883 | 15 | 111 |
| switch2 | host2 | -0.118 | 9.883 | 18 | 11 |
| switch2 | host3 | -0.118 | 9.883 | 115 | 11 |
| switch2 | lo | -0.118 | 9.883 | 1 | 1 |
| switch2 | mgmt | -0.118 | 9.883 | 123 | 82 |

**Host2 sends 1400 datagrams through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 9.883 | 34.883 | 37 | 33 |
| switch1 | ether2 | 9.883 | 34.883 | 11588 | 12518 |
| switch1 | ether3 | 9.883 | 34.883 | 158 | 25 |
| switch1 | ether4 | 9.883 | 34.883 | 144 | 140 |
| switch1 | ether5 | 9.883 | 34.883 | 30 | 265 |
| switch1 | bridge | 9.883 | 34.883 | 0 | 3 |
| switch1 | host1 | 9.883 | 34.883 | 154 | 25 |
| switch1 | host2 | 9.883 | 34.883 | 148 | 144 |
| switch1 | host3 | 9.883 | 34.883 | 30 | 265 |
| switch1 | lo | 9.883 | 34.883 | 1 | 1 |
| switch1 | mgmt | 9.883 | 34.883 | 38 | 35 |
| switch2 | ether1 | 9.883 | 34.883 | 32 | 27 |
| switch2 | ether2 | 9.883 | 34.883 | 13254 | 12259 |
| switch2 | ether3 | 9.883 | 34.883 | 28 | 265 |
| switch2 | ether4 | 9.883 | 34.883 | 29 | 1424 |
| switch2 | ether5 | 9.883 | 34.883 | 1669 | 24 |
| switch2 | bridge | 9.883 | 34.883 | 0 | 3 |
| switch2 | host1 | 9.883 | 34.883 | 28 | 265 |
| switch2 | host2 | 9.883 | 34.883 | 29 | 1424 |
| switch2 | host3 | 9.883 | 34.883 | 1669 | 24 |
| switch2 | lo | 9.883 | 34.883 | 1 | 1 |
| switch2 | mgmt | 9.883 | 34.883 | 34 | 29 |

**Only host1 sends from its MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 34.883 | 154.883 | 193 | 173 |
| switch1 | ether2 | 34.883 | 154.883 | 62108 | 67249 |
| switch1 | ether3 | 34.883 | 154.883 | 752 | 120 |
| switch1 | ether4 | 34.883 | 154.883 | 715 | 703 |
| switch1 | ether5 | 34.883 | 154.883 | 132 | 1292 |
| switch1 | bridge | 34.883 | 154.883 | 0 | 9 |
| switch1 | host1 | 34.883 | 154.883 | 745 | 119 |
| switch1 | host2 | 34.883 | 154.883 | 710 | 698 |
| switch1 | host3 | 34.883 | 154.883 | 131 | 1281 |
| switch1 | lo | 34.883 | 154.883 | 4 | 4 |
| switch1 | mgmt | 34.883 | 154.883 | 196 | 175 |
| switch2 | ether1 | 34.883 | 154.882 | 192 | 163 |
| switch2 | ether2 | 34.883 | 154.882 | 66510 | 61435 |
| switch2 | ether3 | 34.883 | 154.882 | 129 | 1280 |
| switch2 | ether4 | 34.883 | 154.882 | 131 | 116 |
| switch2 | ether5 | 34.883 | 154.882 | 1293 | 116 |
| switch2 | bridge | 34.883 | 154.882 | 0 | 12 |
| switch2 | host1 | 34.883 | 154.882 | 129 | 1280 |
| switch2 | host2 | 34.883 | 154.882 | 131 | 116 |
| switch2 | host3 | 34.883 | 154.882 | 1293 | 116 |
| switch2 | lo | 34.883 | 154.882 | 4 | 4 |
| switch2 | mgmt | 34.883 | 154.882 | 200 | 170 |

**Only host1 sends from its MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 154.883 | 184.883 | 44 | 38 |
| switch1 | ether2 | 154.883 | 184.883 | 12815 | 12810 |
| switch1 | ether3 | 154.883 | 184.883 | 180 | 30 |
| switch1 | ether4 | 154.883 | 184.883 | 179 | 178 |
| switch1 | ether5 | 154.883 | 184.883 | 32 | 318 |
| switch1 | bridge | 154.883 | 184.883 | 0 | 3 |
| switch1 | host1 | 154.883 | 184.883 | 180 | 30 |
| switch1 | host2 | 154.883 | 184.883 | 179 | 178 |
| switch1 | host3 | 154.883 | 184.883 | 32 | 318 |
| switch1 | lo | 154.883 | 184.883 | 1 | 1 |
| switch1 | mgmt | 154.883 | 184.883 | 46 | 40 |
| switch2 | ether1 | 154.882 | 184.883 | 47 | 38 |
| switch2 | ether2 | 154.882 | 184.883 | 12810 | 12815 |
| switch2 | ether3 | 154.882 | 184.883 | 32 | 318 |
| switch2 | ether4 | 154.882 | 184.883 | 32 | 29 |
| switch2 | ether5 | 154.882 | 184.883 | 321 | 29 |
| switch2 | bridge | 154.882 | 184.883 | 0 | 3 |
| switch2 | host1 | 154.882 | 184.883 | 32 | 318 |
| switch2 | host2 | 154.882 | 184.883 | 32 | 29 |
| switch2 | host3 | 154.882 | 184.883 | 321 | 29 |
| switch2 | lo | 154.882 | 184.883 | 1 | 1 |
| switch2 | mgmt | 154.882 | 184.883 | 49 | 40 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.981 | test | duplicate-burst-secondary-long started in lab small-shared-mac |
| -0.416 | state | lab state before the test, try 1: pass |
| -0.394 | switch1 log | script,info networka duplicate-burst-secondary-long start |
| -0.360 | switch2 log | script,info networka duplicate-burst-secondary-long start |
| -0.360 | switch log | marker 'networka duplicate-burst-secondary-long start' written on switch1, switch2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.118 | state | Both switches run with spanning tree off. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.118 | state | watching MLAG state on switch1, switch2 |
| -0.118 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host1:eth1 |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch1:eth3 |
| -0.057 | capture | started at switch2:eth1 |
| -0.057 | capture | started at switch2:eth2 |
| -0.057 | capture | started at switch2:eth3 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.842 | quiet window | clean |
| 3.843 | step | Baseline with one sender on the MLAG secondary |
| 13.843 | step | Host2 sends 1400 datagrams through the MLAG secondary |
| 14.040 | host1-to-host3 | 34 pings lost at one ping every 100 ms, traffic stopped for 3.432 to 3.641 s, reply absent at source; lost requests seen at host1:eth1 34 of 34, switch2:eth2 34 of 34; lost replies seen at host1:eth1 0 of 34, switch2:eth2 0 of 34 |
| 18.720 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 20.904 | host1-to-host3 | 12 pings lost at one ping every 100 ms, traffic stopped for 1.144 to 1.352 s, reply absent at source; lost requests seen at host1:eth1 12 of 12, switch2:eth2 12 of 12; lost replies seen at host1:eth1 0 of 12, switch2:eth2 0 of 12 |
| 23.193 | host1-to-host3 | 12 pings lost at one ping every 100 ms, traffic stopped for 1.143 to 1.353 s, reply absent at source; lost requests seen at host1:eth1 12 of 12, switch2:eth2 12 of 12; lost replies seen at host1:eth1 0 of 12, switch2:eth2 0 of 12 |
| 24.544 | host1-to-host3 | 11 pings lost at one ping every 100 ms, traffic stopped for 1.04 to 1.248 s, reply absent at source; lost requests seen at host1:eth1 11 of 11, switch2:eth2 11 of 11; lost replies seen at host1:eth1 0 of 11, switch2:eth2 0 of 11 |
| 28.080 | host1-to-host3 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.145 s, reply absent at source; lost requests seen at host1:eth1 10 of 10, switch2:eth2 10 of 10; lost replies seen at host1:eth1 0 of 10, switch2:eth2 0 of 10 |
| 29.224 | host1-to-host3 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.392 s, reply absent at source; lost requests seen at host1:eth1 22 of 22, switch2:eth2 22 of 22; lost replies seen at host1:eth1 0 of 22, switch2:eth2 0 of 22 |
| 31.618 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 31.824 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 32.864 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 33.073 | host1-to-host3 | 12 pings lost at one ping every 100 ms, traffic stopped for 1.143 to 1.352 s, reply absent at source; lost requests seen at host1:eth1 12 of 12, switch2:eth2 12 of 12; lost replies seen at host1:eth1 0 of 12, switch2:eth2 0 of 12 |
| 35.464 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 36.608 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 36.920 | host1-to-host3 | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.04 s, reply absent at source; lost requests seen at host1:eth1 9 of 9, switch2:eth2 9 of 9; lost replies seen at host1:eth1 0 of 9, switch2:eth2 0 of 9 |
| 38.055 | step | Only host1 sends from its MAC |
| 38.064 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 39.312 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 40.352 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 40.664 | host1-to-host3 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.144 s, reply absent at source; lost requests seen at host1:eth1 10 of 10, switch2:eth2 10 of 10; lost replies seen at host1:eth1 0 of 10, switch2:eth2 0 of 10 |
| 41.809 | host1-to-host3 | 11 pings lost at one ping every 100 ms, traffic stopped for 1.039 to 1.249 s, reply absent at source; lost requests seen at host1:eth1 11 of 11, switch2:eth2 11 of 11; lost replies seen at host1:eth1 0 of 11, switch2:eth2 0 of 11 |
| 43.161 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 44.200 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 44.409 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 47.009 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 48.256 | host1-to-host3 | 15 pings lost at one ping every 100 ms, traffic stopped for 1.457 to 1.664 s, reply absent at source; lost requests seen at host1:eth1 15 of 15, switch2:eth2 15 of 15; lost replies seen at host1:eth1 0 of 15, switch2:eth2 0 of 15 |
| 51.064 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 51.376 | host1-to-host3 | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.04 s, reply absent at source; lost requests seen at host1:eth1 9 of 9, switch2:eth2 9 of 9; lost replies seen at host1:eth1 0 of 9, switch2:eth2 0 of 9 |
| 52.625 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 53.768 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 55.121 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 55.429 | host1-to-host3 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.938 to 1.144 s, reply absent at source; lost requests seen at host1:eth1 10 of 10, switch2:eth2 10 of 10; lost replies seen at host1:eth1 0 of 10, switch2:eth2 0 of 10 |
| 56.577 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 56.992 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 58.448 | host1-to-host3 | 12 pings lost at one ping every 100 ms, traffic stopped for 1.145 to 1.352 s, reply absent at source; lost requests seen at host1:eth1 12 of 12, switch2:eth2 12 of 12; lost replies seen at host1:eth1 0 of 12, switch2:eth2 0 of 12 |
| 60.008 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 61.152 | host1-to-host3 | 13 pings lost at one ping every 100 ms, traffic stopped for 1.248 to 1.455 s, reply absent at source; lost requests seen at host1:eth1 13 of 13, switch2:eth2 13 of 13; lost replies seen at host1:eth1 0 of 13, switch2:eth2 0 of 13 |
| 62.609 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 63.025 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 63.232 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 63.544 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 63.856 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 64.270 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 64.792 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 65.001 | host1-to-host3 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.935 to 1.145 s, reply absent at source; lost requests seen at host1:eth1 10 of 10, switch2:eth2 10 of 10; lost replies seen at host1:eth1 0 of 10, switch2:eth2 0 of 10 |
| 66.145 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 66.560 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 66.872 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 67.080 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 67.392 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 67.704 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 67.912 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 68.536 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 68.848 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 69.368 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 69.680 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 69.889 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 70.304 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 70.512 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 70.824 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 71.345 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 71.864 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 72.177 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 72.489 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 72.800 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 73.320 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 73.736 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 74.256 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 74.464 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 74.880 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 75.296 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 75.712 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 75.920 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 76.336 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 76.545 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 76.856 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 77.064 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 77.480 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 77.688 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 78.000 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 78.312 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 78.624 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 79.144 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 79.457 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 79.664 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 80.080 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 80.288 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 80.496 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 80.912 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 81.120 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 81.433 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 81.744 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 81.952 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 82.576 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 82.889 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 83.096 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 83.720 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 83.928 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 84.240 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 84.553 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 84.864 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 85.176 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 85.488 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 86.008 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 86.320 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 86.632 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 87.152 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 87.464 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 87.776 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 88.296 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 88.608 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 88.920 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 89.232 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 89.544 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 89.752 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 90.272 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 90.584 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 91.105 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 91.520 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 91.728 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 92.040 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 92.352 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 92.664 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 92.976 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 93.184 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 93.496 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 93.704 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 94.120 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 94.640 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 94.953 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 95.264 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 95.472 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 95.785 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 96.096 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 96.720 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 96.929 | host1-to-host3 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.415 to 0.625 s, reply absent at source; lost requests seen at host1:eth1 5 of 5, switch2:eth2 5 of 5; lost replies seen at host1:eth1 0 of 5, switch2:eth2 0 of 5 |
| 97.552 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 97.760 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 98.073 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 98.384 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 98.696 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 98.904 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 99.216 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 99.528 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 99.840 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 100.153 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 100.361 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 100.672 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 101.192 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 101.504 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 101.816 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 102.129 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 102.336 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 102.648 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 102.960 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 103.273 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 103.585 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 103.896 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 104.104 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 104.417 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 104.728 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 104.936 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 105.353 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 105.561 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 105.873 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.521 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 106.496 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 106.704 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 107.016 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 107.328 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 107.536 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 107.948 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 108.160 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 108.368 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 108.784 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 108.992 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 109.304 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 109.617 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 109.824 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 110.448 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 110.760 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.521 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 111.384 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 111.593 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 111.904 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 112.216 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 112.424 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 112.736 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.316 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 113.049 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 113.256 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 113.569 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 113.880 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 114.193 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.417 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 114.713 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 115.025 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 115.648 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 115.960 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 116.168 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 116.480 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 116.792 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 117.104 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 117.625 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 117.937 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 118.456 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 119.081 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 119.392 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 119.600 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 119.908 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 120.225 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 120.432 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 120.848 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 121.056 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 121.369 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 122.824 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 123.241 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 123.449 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.519 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 123.969 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 124.280 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 124.593 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 124.905 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 125.216 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 125.424 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 125.841 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 126.049 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 126.257 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 126.672 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 126.881 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 127.088 | host1-to-host3 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.623 s, reply absent at source; lost requests seen at host1:eth1 5 of 5, switch2:eth2 5 of 5; lost replies seen at host1:eth1 0 of 5, switch2:eth2 0 of 5 |
| 127.816 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 128.024 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 128.233 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 128.544 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 129.064 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 129.377 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 129.688 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 129.896 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 130.209 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 130.417 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 130.728 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 131.040 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 131.249 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 131.457 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 131.768 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 132.081 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 132.288 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 132.705 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 133.120 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 133.432 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 133.745 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 133.953 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 134.161 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 134.472 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 134.680 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 134.992 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 135.200 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 135.512 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 135.721 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 135.929 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 136.240 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 136.760 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 137.072 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 137.280 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 137.592 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 137.800 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 138.008 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 138.320 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 138.528 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 138.840 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 139.049 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 139.257 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 139.568 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 139.880 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 140.088 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 140.400 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 140.609 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 140.920 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 141.128 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 141.336 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 141.648 | host1-to-host3 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.727 s, reply absent at source; lost requests seen at host1:eth1 6 of 6, switch2:eth2 6 of 6; lost replies seen at host1:eth1 0 of 6, switch2:eth2 0 of 6 |
| 142.688 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 143.208 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 143.728 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 144.040 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 144.248 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 144.560 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 144.768 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 144.977 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 145.288 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 145.497 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 145.809 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 146.016 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 146.537 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 146.848 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 147.056 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 147.368 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 147.577 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 147.785 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 148.096 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 148.304 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 148.616 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 148.824 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 149.136 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 149.344 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 149.656 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 149.865 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 150.177 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 150.384 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 150.696 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 150.905 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 151.217 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 151.632 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 151.945 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 152.256 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 152.777 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 153.088 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 153.504 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 153.920 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 154.232 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 154.440 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 154.648 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 154.961 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 155.168 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 155.480 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 155.688 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 155.896 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 156.104 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 156.417 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 156.624 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 156.936 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 157.145 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 157.352 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 157.664 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 157.873 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 158.056 | step | Only host1 sends from its MAC, last 30 s |
| 158.080 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 158.392 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 158.600 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 158.808 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 159.120 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 159.328 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 159.537 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.521 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 160.056 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 160.472 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 160.784 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 161.097 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 161.301 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 161.513 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 161.824 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 162.032 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 162.240 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 162.552 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 162.760 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 162.968 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 163.281 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 163.488 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 163.697 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 164.216 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 164.528 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 164.945 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 165.153 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 165.465 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 165.672 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 166.192 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 166.401 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 166.920 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 167.232 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 167.648 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 167.857 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 168.064 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 168.376 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 168.584 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 168.793 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 169.105 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 169.312 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 169.624 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 169.832 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 170.040 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 170.560 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 171.081 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 171.288 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 171.808 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 172.225 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 172.536 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 172.744 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 172.953 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 173.265 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 173.473 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 173.680 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 173.992 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 174.200 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 174.408 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 174.720 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 174.928 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 175.240 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 175.449 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 175.656 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 175.969 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 176.176 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 176.385 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 176.696 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 177.112 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 177.424 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 177.632 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 177.841 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 178.360 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 178.568 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 178.776 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 179.088 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 179.297 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 179.608 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 179.816 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 180.128 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 180.337 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 180.545 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 180.753 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 181.065 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 181.272 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 181.585 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 181.792 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, switch2:eth2 0 of 4 |
| 182.312 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 182.521 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 182.833 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 183.040 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 183.248 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 183.457 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 183.665 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 183.976 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 184.289 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 184.496 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 184.704 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 185.224 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 185.432 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 185.640 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 185.952 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 186.160 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, switch2:eth2 0 of 3 |
| 186.680 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 187.200 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 187.408 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 187.616 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 187.824 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, switch2:eth2 0 of 2 |
| 188.056 | state | MLAG-state sampling stopped |
| 188.057 | steps | last step ended |
| 188.137 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 188.449 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 188.656 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 188.865 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for at least 0 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, switch2:eth2 0 of 1 |
| 188.944 | state | check after the steps: pass |
| 188.944 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 188.944 | state | Both switches run with spanning tree off. pass |
| 188.944 | state | Both cables of every host are eligible in its LACP bond. pass |
| 188.944 | streams | measurement ended; captures wait for final replies |
| 189.456 | stopped | captures and streams stopped |
| 189.481 | switch1 log | script,info networka duplicate-burst-secondary-long end |
| 189.520 | switch2 log | script,info networka duplicate-burst-secondary-long end |
| 189.522 | switch log | marker 'networka duplicate-burst-secondary-long end' written on switch1, switch2 |
