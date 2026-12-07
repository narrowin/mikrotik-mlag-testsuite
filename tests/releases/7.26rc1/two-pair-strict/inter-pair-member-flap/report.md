# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.212644 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207902 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 4 at one ping every 100 ms | 0.208029 to 0.416019 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 4 at one ping every 100 ms | 0.208013 to 0.416042 s | pass |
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
- switch-a1 · 53 samples across 3 steps, longest interval 0.350134 s.
- switch-a2 · 53 samples across 3 steps, longest interval 0.350217 s.
- switch-b1 · 53 samples across 3 steps, longest interval 0.350413 s.
- switch-b2 · 53 samples across 3 steps, longest interval 0.351644 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -1.76532 to 25.5538 s, switch-a2 -1.72005 to 25.5916 s, switch-b1 -1.68144 to 25.622 s, switch-b2 -1.63292 to 25.6524 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.87987 to 11.9218 s | must ether3 link down | pass | 2026-12-07T17:26:32.200366+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.87987 to 11.9218 s | must ether3 link down | pass | 2026-12-07T17:26:33.041759+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.9218 to 19.9534 s | must ether3 link up | pass | 2026-12-07T17:26:41.194061+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.9218 to 19.9534 s | must ether3 link up | pass | 2026-12-07T17:26:41.045747+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.369 | test | inter-pair-member-flap started in lab two-pair-strict |
| -1.800 | state | lab state before the test, try 1: pass |
| -1.765 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -1.720 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -1.681 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -1.633 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -1.628 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth2 |
| -0.059 | capture | started at switch-b1:eth2 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.878 | quiet window | clean |
| 3.878 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.880 | step | Inter-pair member down |
| 3.921 | cable | switch-a1:eth2 set down |
| 3.922 | cable | switch-a1:eth2 down at both ends |
| 3.932 | switch-a1 log | interface,info ether3 link down |
| 3.947 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, request absent at destination |
| 3.954 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 4.001 | switch-b1 log | interface,info inter-pair link down |
| 4.025 | switch-a1 log | interface,info inter-pair link down |
| 4.773 | switch-b1 log | interface,info ether3 link down |
| 11.922 | step | Inter-pair member back |
| 11.953 | cable | switch-a1:eth2 set up |
| 11.953 | cable | switch-a1:eth2 up at both ends |
| 12.031 | switch-b1 log | interface,info inter-pair link up |
| 12.055 | switch-a1 log | interface,info inter-pair link up |
| 12.065 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, request absent at destination |
| 12.126 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.201 s, request absent at destination |
| 12.777 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.925 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.410 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 14.458 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 19.953 | step | Flap recovery |
| 22.954 | state | bridge host-entry sampling stopped |
| 22.955 | steps | last step ended |
| 25.002 | state | check after the steps: pass |
| 25.002 | state | All four switches run RouterOS 7.26rc1. pass |
| 25.002 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 25.002 | state | All four switches run with spanning tree off. pass |
| 25.002 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 25.002 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 25.002 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 25.002 | state | Both cables of every host are eligible in its LACP bond. pass |
| 25.002 | streams | measurement ended; captures wait for final replies |
| 25.520 | stopped | captures and streams stopped |
| 25.554 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 25.592 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 25.622 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 25.652 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 25.656 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
