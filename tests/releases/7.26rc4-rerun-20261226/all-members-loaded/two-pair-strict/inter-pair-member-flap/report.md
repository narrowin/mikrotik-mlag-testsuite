# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure the two host streams that cross this member and the one that crosses the other, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.209012 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208009 s | pass |
| Inter-pair member down | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 3 at one ping every 100 ms | 0.104997 to 0.312003 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 3 at one ping every 100 ms | 0.10401 to 0.312056 s | pass |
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
- switch-a1:eth1 · 112 frames (56 from 52:54:00:8c:54:01, 56 from 52:54:00:c5:10:01), most in 10 s: 50, from 2.41391 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 112 frames (56 from 52:54:00:8c:54:01, 56 from 52:54:00:c5:10:01), most in 10 s: 50, from 2.4139 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 116 frames (58 from 52:54:00:b7:47:01, 58 from 52:54:00:f9:ee:01), most in 10 s: 56, from 11.5959 s (Inter-pair member down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 116 frames (58 from 52:54:00:b7:47:01, 58 from 52:54:00:f9:ee:01), most in 10 s: 56, from 11.5959 s (Inter-pair member down), most in 1 s: 12 · pass.

## Bridge host entries

**pass**
- switch-a1 · 54 samples across 3 steps, longest interval 0.350159 s.
- switch-a2 · 54 samples across 3 steps, longest interval 0.350179 s.
- switch-b1 · 54 samples across 3 steps, longest interval 0.350282 s.
- switch-b2 · 54 samples across 3 steps, longest interval 0.350768 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.491855 to 24.3762 s, switch-a2 -0.461599 to 24.4204 s, switch-b1 -0.421342 to 24.4568 s, switch-b2 -0.382338 to 24.4899 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.90084 to 11.9307 s | must ether3 link down | pass | 2026-12-26T12:43:53.440814+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.90084 to 11.9307 s | must ether3 link down | pass | 2026-12-26T12:43:53.531284+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.9307 to 19.947 s | must ether3 link up | pass | 2026-12-26T12:44:01.442428+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.9307 to 19.947 s | must ether3 link up | pass | 2026-12-26T12:44:01.533552+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.075 | test | inter-pair-member-flap started in lab two-pair-strict |
| -0.530 | state | lab state before the test, try 1: pass |
| -0.492 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -0.462 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -0.421 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -0.382 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -0.373 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.117 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host1:via-secondaries |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a1:eth2 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b1:eth2 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.899 | quiet window | clean |
| 3.899 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.901 | step | Inter-pair member down |
| 3.930 | cable | switch-a1:eth2 set down |
| 3.930 | cable | switch-a1:eth2 down at both ends |
| 3.936 | switch-b1 log | interface,info inter-pair link down |
| 3.949 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 3.950 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 3.958 | switch-a1 log | interface,info inter-pair link down |
| 4.373 | switch-a1 log | interface,info ether3 link down |
| 4.463 | switch-b1 log | interface,info ether3 link down |
| 11.931 | step | Inter-pair member back |
| 11.947 | cable | switch-a1:eth2 set up |
| 11.947 | cable | switch-a1:eth2 up at both ends |
| 11.966 | switch-b1 log | interface,info inter-pair link up |
| 11.988 | switch-a1 log | interface,info inter-pair link up |
| 12.061 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 12.061 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 12.374 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.465 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.453 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination |
| 14.453 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 19.947 | step | Flap recovery |
| 22.948 | state | bridge host-entry sampling stopped |
| 22.948 | steps | last step ended |
| 23.833 | state | check after the steps: pass |
| 23.833 | state | All four switches run RouterOS 7.26rc4. pass |
| 23.833 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 23.833 | state | All four switches run with spanning tree off. pass |
| 23.833 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 23.833 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 23.833 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 23.833 | state | Both cables of every host are eligible in its LACP bond. pass |
| 23.833 | streams | measurement ended; captures wait for final replies |
| 24.352 | stopped | captures and streams stopped |
| 24.376 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 24.420 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 24.457 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 24.490 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 24.493 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
