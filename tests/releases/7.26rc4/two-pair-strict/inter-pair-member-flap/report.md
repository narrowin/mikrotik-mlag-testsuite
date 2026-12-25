# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208005 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.206998 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 5 at one ping every 100 ms | 0.31202 to 0.520058 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 4 at one ping every 100 ms | 0.209009 to 0.416019 s | pass |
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
- switch-a1 · 53 samples across 3 steps, longest interval 0.350225 s.
- switch-a2 · 53 samples across 3 steps, longest interval 0.350224 s.
- switch-b1 · 53 samples across 3 steps, longest interval 0.35025 s.
- switch-b2 · 53 samples across 3 steps, longest interval 0.350575 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.457791 to 24.3922 s, switch-a2 -0.433236 to 24.4205 s, switch-b1 -0.407401 to 24.453 s, switch-b2 -0.375771 to 24.4936 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.88538 to 11.9284 s | must ether3 link down | pass | 2026-12-25T04:31:15.500195+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.88538 to 11.9284 s | must ether3 link down | pass | 2026-12-25T04:31:15.434147+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.9284 to 19.9622 s | must ether3 link up | pass | 2026-12-25T04:31:23.500737+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.9284 to 19.9622 s | must ether3 link up | pass | 2026-12-25T04:31:23.433359+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.112 | test | inter-pair-member-flap started in lab two-pair-strict |
| -0.498 | state | lab state before the test, try 1: pass |
| -0.458 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -0.433 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -0.407 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -0.376 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -0.370 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.117 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at switch-a1:eth2 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.883 | quiet window | clean |
| 3.884 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.885 | step | Inter-pair member down |
| 3.928 | cable | switch-a1:eth2 set down |
| 3.928 | cable | switch-a1:eth2 down at both ends |
| 3.946 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 3.954 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 4.009 | switch-a1 log | interface,info inter-pair link down |
| 4.032 | switch-b1 log | interface,info inter-pair link down |
| 4.563 | switch-b1 log | interface,info ether3 link down |
| 4.630 | switch-a1 log | interface,info ether3 link down |
| 11.928 | step | Inter-pair member back |
| 11.962 | cable | switch-a1:eth2 set up |
| 11.962 | cable | switch-a1:eth2 up at both ends |
| 12.039 | switch-a1 log | interface,info inter-pair link up |
| 12.062 | switch-b1 log | interface,info inter-pair link up |
| 12.071 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.131 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, request absent at destination |
| 12.563 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.630 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.362 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 14.418 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination |
| 19.962 | step | Flap recovery |
| 22.963 | state | bridge host-entry sampling stopped |
| 22.963 | steps | last step ended |
| 23.853 | state | check after the steps: pass |
| 23.853 | state | All four switches run RouterOS 7.26rc4. pass |
| 23.853 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 23.853 | state | All four switches run with spanning tree off. pass |
| 23.853 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 23.853 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 23.853 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 23.853 | state | Both cables of every host are eligible in its LACP bond. pass |
| 23.853 | streams | measurement ended; captures wait for final replies |
| 24.366 | stopped | captures and streams stopped |
| 24.392 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 24.420 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 24.453 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 24.494 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 24.498 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
