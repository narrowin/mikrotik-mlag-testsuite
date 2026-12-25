# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208005 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208005 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 4 at one ping every 100 ms | 0.208015 to 0.416023 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 5 at one ping every 100 ms | 0.208011 to 0.416001 s | pass |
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
- switch-a1 · 53 samples across 3 steps, longest interval 0.35012 s.
- switch-a2 · 53 samples across 3 steps, longest interval 0.350204 s.
- switch-b1 · 53 samples across 3 steps, longest interval 0.351672 s.
- switch-b2 · 53 samples across 3 steps, longest interval 0.350326 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.477638 to 24.3873 s, switch-a2 -0.437596 to 24.4214 s, switch-b1 -0.401695 to 24.4599 s, switch-b2 -0.369198 to 24.4929 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.88621 to 11.9305 s | must ether3 link down | pass | 2026-12-25T04:31:35.047528+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.88621 to 11.9305 s | must ether3 link down | pass | 2026-12-25T04:31:35.632583+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.9305 to 19.9626 s | must ether3 link up | pass | 2026-12-25T04:31:43.047095+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.9305 to 19.9626 s | must ether3 link up | pass | 2026-12-25T04:31:43.635154+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.131 | test | inter-pair-member-flap started in lab two-pair |
| -0.508 | state | lab state before the test, try 1: pass |
| -0.478 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -0.438 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -0.402 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -0.369 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -0.366 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at switch-a1:eth2 |
| -0.060 | capture | started at switch-b1:eth2 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.884 | quiet window | clean |
| 3.884 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.886 | step | Inter-pair member down |
| 3.930 | cable | switch-a1:eth2 set down |
| 3.930 | cable | switch-a1:eth2 down at both ends |
| 3.933 | switch-a1 log | interface,info inter-pair link down |
| 3.950 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 3.950 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 3.986 | switch-b1 log | interface,info inter-pair link down |
| 4.095 | switch-a1 log | interface,info ether3 link down |
| 4.680 | switch-b1 log | interface,info ether3 link down |
| 11.931 | step | Inter-pair member back |
| 11.962 | cable | switch-a1:eth2 set up |
| 11.962 | cable | switch-a1:eth2 up at both ends |
| 11.963 | switch-a1 log | interface,info inter-pair link up |
| 12.006 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 12.016 | switch-b1 log | interface,info inter-pair link up |
| 12.054 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.094 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.682 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.294 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 14.342 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 19.963 | step | Flap recovery |
| 22.963 | state | bridge host-entry sampling stopped |
| 22.964 | steps | last step ended |
| 23.842 | state | check after the steps: pass |
| 23.842 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 23.842 | state | All four switches run with spanning tree off. pass |
| 23.842 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 23.842 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 23.842 | state | Both cables of every host are eligible in its LACP bond. pass |
| 23.842 | streams | measurement ended; captures wait for final replies |
| 24.357 | stopped | captures and streams stopped |
| 24.387 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 24.421 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 24.460 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 24.493 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 24.499 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
