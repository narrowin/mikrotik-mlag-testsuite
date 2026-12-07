# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208015 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208001 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 6 at one ping every 100 ms | 0.312026 to 0.520029 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 4 at one ping every 100 ms | 0.20697 to 0.416022 s | pass |
| Flap recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Bridge host entries

**pass**
- switch-a1 · 53 samples across 3 steps, longest interval 0.350117 s.
- switch-a2 · 53 samples across 3 steps, longest interval 0.350166 s.
- switch-b1 · 53 samples across 3 steps, longest interval 0.350239 s.
- switch-b2 · 53 samples across 3 steps, longest interval 0.350737 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -1.3588 to 25.1833 s, switch-a2 -1.32392 to 25.2242 s, switch-b1 -1.3007 to 25.2536 s, switch-b2 -1.27772 to 25.2929 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.85184 to 11.8869 s | must ether3 link down | pass | 2026-12-07T21:07:45.478191+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.85184 to 11.8869 s | must ether3 link down | pass | 2026-12-07T21:07:44.851349+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.8869 to 19.9129 s | must ether3 link up | pass | 2026-12-07T21:07:53.480606+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.8869 to 19.9129 s | must ether3 link up | pass | 2026-12-07T21:07:52.852618+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.960 | test | inter-pair-member-flap started in lab two-pair |
| -1.399 | state | lab state before the test, try 1: pass |
| -1.359 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -1.324 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -1.301 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -1.278 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -1.277 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch-a1:eth2 |
| -0.058 | capture | started at switch-b1:eth2 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.850 | quiet window | clean |
| 3.850 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.852 | step | Inter-pair member down |
| 3.887 | cable | switch-a1:eth2 set down |
| 3.887 | cable | switch-a1:eth2 down at both ends |
| 3.924 | switch-a1 log | interface,info inter-pair link down |
| 3.946 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 3.954 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 3.967 | switch-b1 log | interface,info ether3 link down |
| 3.996 | switch-b1 log | interface,info inter-pair link down |
| 4.594 | switch-a1 log | interface,info ether3 link down |
| 11.887 | step | Inter-pair member back |
| 11.913 | cable | switch-a1:eth2 set up |
| 11.913 | cable | switch-a1:eth2 up at both ends |
| 11.916 | switch-b1 log | interface,info inter-pair link up |
| 11.954 | switch-a1 log | interface,info inter-pair link up |
| 11.954 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 11.962 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 11.968 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.596 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.346 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 14.355 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination |
| 19.913 | step | Flap recovery |
| 22.913 | state | bridge host-entry sampling stopped |
| 22.914 | steps | last step ended |
| 24.634 | state | check after the steps: pass |
| 24.634 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 24.634 | state | All four switches run with spanning tree off. pass |
| 24.634 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 24.634 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 24.634 | state | Both cables of every host are eligible in its LACP bond. pass |
| 24.634 | streams | measurement ended; captures wait for final replies |
| 25.147 | stopped | captures and streams stopped |
| 25.183 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 25.224 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 25.254 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 25.293 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 25.298 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
