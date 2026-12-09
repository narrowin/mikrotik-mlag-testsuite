# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.207993 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208017 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 2 at one ping every 100 ms | 0.104 to 0.311129 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 2 at one ping every 100 ms | 0.103023 to 0.311993 s | pass |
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
- switch-a1 · 54 samples across 3 steps, longest interval 0.350248 s.
- switch-a2 · 54 samples across 3 steps, longest interval 0.350667 s.
- switch-b1 · 54 samples across 3 steps, longest interval 0.351672 s.
- switch-b2 · 54 samples across 3 steps, longest interval 0.350343 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -1.68404 to 25.4177 s, switch-a2 -1.64631 to 25.4419 s, switch-b1 -1.60224 to 25.478 s, switch-b2 -1.56737 to 25.513 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.81293 to 11.844 s | must ether3 link down | pass | 2026-12-09T17:39:33.752665+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.81293 to 11.844 s | must ether3 link down | pass | 2026-12-09T17:39:33.734686+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.844 to 19.8611 s | must ether3 link up | pass | 2026-12-09T17:39:41.755248+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.844 to 19.8611 s | must ether3 link up | pass | 2026-12-09T17:39:41.738177+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.269 | test | inter-pair-member-flap started in lab two-pair-strict |
| -1.722 | state | lab state before the test, try 1: pass |
| -1.684 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -1.646 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -1.602 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -1.567 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -1.560 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.112 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.057 | capture | started at switch-a1:eth2 |
| -0.057 | capture | started at switch-b1:eth2 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.811 | quiet window | clean |
| 3.812 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.813 | step | Inter-pair member down |
| 3.844 | cable | switch-a1:eth2 set down |
| 3.844 | cable | switch-a1:eth2 down at both ends |
| 3.848 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 3.849 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 3.939 | switch-b1 log | interface,info inter-pair link down |
| 3.945 | switch-a1 log | interface,info inter-pair link down |
| 4.477 | switch-b1 log | interface,info ether3 link down |
| 4.495 | switch-a1 log | interface,info ether3 link down |
| 11.844 | step | Inter-pair member back |
| 11.859 | switch-b1 log | interface,info inter-pair link up |
| 11.861 | cable | switch-a1:eth2 set up |
| 11.861 | cable | switch-a1:eth2 up at both ends |
| 11.865 | switch-a1 log | interface,info inter-pair link up |
| 12.481 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.498 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.232 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination |
| 14.241 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination |
| 19.861 | step | Flap recovery |
| 22.862 | state | bridge host-entry sampling stopped |
| 22.862 | steps | last step ended |
| 24.882 | state | check after the steps: pass |
| 24.882 | state | All four switches run RouterOS 7.26rc2. pass |
| 24.882 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 24.882 | state | All four switches run with spanning tree off. pass |
| 24.882 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 24.882 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 24.882 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 24.882 | state | Both cables of every host are eligible in its LACP bond. pass |
| 24.882 | streams | measurement ended; captures wait for final replies |
| 25.397 | stopped | captures and streams stopped |
| 25.418 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 25.442 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 25.478 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 25.513 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 25.514 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
