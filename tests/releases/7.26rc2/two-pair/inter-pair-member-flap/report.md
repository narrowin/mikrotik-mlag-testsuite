# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207979 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207013 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 2 at one ping every 100 ms | 0.103983 to 0.311978 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 3 at one ping every 100 ms | 0.208003 to 0.416003 s | pass |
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
- switch-a1 · 53 samples across 3 steps, longest interval 0.350113 s.
- switch-a2 · 53 samples across 3 steps, longest interval 0.350149 s.
- switch-b1 · 53 samples across 3 steps, longest interval 0.350516 s.
- switch-b2 · 53 samples across 3 steps, longest interval 0.351085 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -1.37338 to 25.2457 s, switch-a2 -1.33553 to 25.2777 s, switch-b1 -1.30043 to 25.3064 s, switch-b2 -1.26789 to 25.3352 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.86558 to 11.9102 s | must ether3 link down | pass | 2026-12-09T17:39:07.315568+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.86558 to 11.9102 s | must ether3 link down | pass | 2026-12-09T17:39:07.423327+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.9102 to 19.9407 s | must ether3 link up | pass | 2026-12-09T17:39:15.313823+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.9102 to 19.9407 s | must ether3 link up | pass | 2026-12-09T17:39:15.426382+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.013 | test | inter-pair-member-flap started in lab two-pair |
| -1.410 | state | lab state before the test, try 1: pass |
| -1.373 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -1.336 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -1.300 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -1.268 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -1.267 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth2 |
| -0.059 | capture | started at switch-b1:eth2 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.863 | quiet window | clean |
| 3.864 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.866 | step | Inter-pair member down |
| 3.910 | cable | switch-a1:eth2 set down |
| 3.910 | cable | switch-a1:eth2 down at both ends |
| 3.947 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 3.956 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 4.010 | switch-a1 log | interface,info inter-pair link down |
| 4.010 | switch-b1 log | interface,info inter-pair link down |
| 4.551 | switch-a1 log | interface,info ether3 link down |
| 4.659 | switch-b1 log | interface,info ether3 link down |
| 11.910 | step | Inter-pair member back |
| 11.940 | cable | switch-a1:eth2 set up |
| 11.941 | cable | switch-a1:eth2 up at both ends |
| 12.040 | switch-a1 log | interface,info inter-pair link up |
| 12.040 | switch-b1 log | interface,info inter-pair link up |
| 12.549 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.662 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.355 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 14.451 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 19.941 | step | Flap recovery |
| 22.941 | state | bridge host-entry sampling stopped |
| 22.942 | steps | last step ended |
| 24.706 | state | check after the steps: pass |
| 24.706 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 24.706 | state | All four switches run with spanning tree off. pass |
| 24.706 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 24.706 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 24.706 | state | Both cables of every host are eligible in its LACP bond. pass |
| 24.706 | streams | measurement ended; captures wait for final replies |
| 25.219 | stopped | captures and streams stopped |
| 25.246 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 25.278 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 25.306 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 25.335 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 25.340 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
