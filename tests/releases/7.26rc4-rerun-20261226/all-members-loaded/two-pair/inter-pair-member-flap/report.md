# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure the two host streams that cross this member and the one that crosses the other, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member down | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 5 at one ping every 100 ms | 0.311999 to 0.520005 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 5 at one ping every 100 ms | 0.312005 to 0.520011 s | pass |
| Inter-pair member back | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 116 frames (58 from 52:54:00:5e:2c:01, 58 from 52:54:00:d0:78:01), most in 10 s: 52, from 2.85379 s (quiet window), most in 1 s: 10 · pass.
- switch-a2:eth1 · 116 frames (58 from 52:54:00:5e:2c:01, 58 from 52:54:00:d0:78:01), most in 10 s: 52, from 2.85379 s (quiet window), most in 1 s: 10 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 120 frames (60 from 52:54:00:07:75:01, 60 from 52:54:00:38:e3:01), most in 10 s: 50, from -0.02071 s (before the quiet window), most in 1 s: 11 · pass.
- switch-b2:eth1 · 120 frames (60 from 52:54:00:07:75:01, 60 from 52:54:00:38:e3:01), most in 10 s: 50, from -0.020715 s (before the quiet window), most in 1 s: 11 · pass.

## Bridge host entries

**pass**
- switch-a1 · 54 samples across 3 steps, longest interval 0.350101 s.
- switch-a2 · 54 samples across 3 steps, longest interval 0.350525 s.
- switch-b1 · 54 samples across 3 steps, longest interval 0.351824 s.
- switch-b2 · 54 samples across 3 steps, longest interval 0.350586 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.450255 to 24.4269 s, switch-a2 -0.418313 to 24.4644 s, switch-b1 -0.395109 to 24.5112 s, switch-b2 -0.362506 to 24.5483 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.94819 to 11.9745 s | must ether3 link down | pass | 2026-12-26T12:43:00.701869+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.94819 to 11.9745 s | must ether3 link down | pass | 2026-12-26T12:43:00.835251+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.9745 to 19.9923 s | must ether3 link up | pass | 2026-12-26T12:43:08.701601+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.9745 to 19.9923 s | must ether3 link up | pass | 2026-12-26T12:43:08.842490+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.026 | test | inter-pair-member-flap started in lab two-pair |
| -0.492 | state | lab state before the test, try 1: pass |
| -0.450 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -0.418 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -0.395 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -0.363 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -0.360 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:via-secondaries |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at switch-a1:eth1 |
| -0.060 | capture | started at switch-a1:eth2 |
| -0.060 | capture | started at switch-a2:eth1 |
| -0.060 | capture | started at switch-b1:eth1 |
| -0.060 | capture | started at switch-b1:eth2 |
| -0.060 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.947 | quiet window | clean |
| 3.947 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.948 | step | Inter-pair member down |
| 3.974 | cable | switch-a1:eth2 set down |
| 3.974 | cable | switch-a1:eth2 down at both ends |
| 3.980 | switch-a1 log | interface,info inter-pair link down |
| 3.983 | switch-b1 log | interface,info inter-pair link down |
| 4.122 | switch-a1 log | interface,info ether3 link down |
| 4.255 | switch-b1 log | interface,info ether3 link down |
| 11.975 | step | Inter-pair member back |
| 11.992 | cable | switch-a1:eth2 set up |
| 11.992 | cable | switch-a1:eth2 up at both ends |
| 12.010 | switch-a1 log | interface,info inter-pair link up |
| 12.011 | switch-b1 log | interface,info inter-pair link up |
| 12.062 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.062 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.121 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.262 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.350 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 14.350 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 19.992 | step | Flap recovery |
| 22.993 | state | bridge host-entry sampling stopped |
| 22.993 | steps | last step ended |
| 23.876 | state | check after the steps: pass |
| 23.876 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 23.876 | state | All four switches run with spanning tree off. pass |
| 23.876 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 23.876 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 23.876 | state | Both cables of every host are eligible in its LACP bond. pass |
| 23.876 | streams | measurement ended; captures wait for final replies |
| 24.389 | stopped | captures and streams stopped |
| 24.427 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 24.464 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 24.511 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 24.548 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 24.551 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
