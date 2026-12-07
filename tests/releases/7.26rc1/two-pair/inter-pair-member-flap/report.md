# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.209 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208162 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 3 at one ping every 100 ms | 0.104013 to 0.311776 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 3 at one ping every 100 ms | 0.104015 to 0.312011 s | pass |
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
- switch-a1 · 54 samples across 3 steps, longest interval 0.350286 s.
- switch-a2 · 54 samples across 3 steps, longest interval 0.350251 s.
- switch-b1 · 54 samples across 3 steps, longest interval 0.350247 s.
- switch-b2 · 54 samples across 3 steps, longest interval 0.351491 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -1.35601 to 25.12 s, switch-a2 -1.31831 to 25.1489 s, switch-b1 -1.28947 to 25.178 s, switch-b2 -1.25835 to 25.2115 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.80835 to 11.8358 s | must ether3 link down | pass | 2026-12-07T17:25:06.833216+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.80835 to 11.8358 s | must ether3 link down | pass | 2026-12-07T17:25:06.895809+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.8358 to 19.8522 s | must ether3 link up | pass | 2026-12-07T17:25:14.835959+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.8358 to 19.8522 s | must ether3 link up | pass | 2026-12-07T17:25:14.895753+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.929 | test | inter-pair-member-flap started in lab two-pair |
| -1.388 | state | lab state before the test, try 1: pass |
| -1.356 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -1.318 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -1.289 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -1.258 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -1.255 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.057 | capture | started at switch-a1:eth2 |
| -0.057 | capture | started at switch-b1:eth2 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.807 | quiet window | clean |
| 3.807 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.808 | step | Inter-pair member down |
| 3.836 | cable | switch-a1:eth2 set down |
| 3.836 | cable | switch-a1:eth2 down at both ends |
| 3.838 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 3.845 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 3.860 | switch-b1 log | interface,info inter-pair link down |
| 3.874 | switch-a1 log | interface,info inter-pair link down |
| 4.601 | switch-a1 log | interface,info ether3 link down |
| 4.663 | switch-b1 log | interface,info ether3 link down |
| 11.836 | step | Inter-pair member back |
| 11.852 | cable | switch-a1:eth2 set up |
| 11.852 | cable | switch-a1:eth2 up at both ends |
| 11.890 | switch-b1 log | interface,info inter-pair link up |
| 11.904 | switch-a1 log | interface,info inter-pair link up |
| 11.949 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 11.957 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 12.603 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.663 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.237 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 14.246 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 19.852 | step | Flap recovery |
| 22.853 | state | bridge host-entry sampling stopped |
| 22.853 | steps | last step ended |
| 24.576 | state | check after the steps: pass |
| 24.576 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 24.576 | state | All four switches run with spanning tree off. pass |
| 24.576 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 24.576 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 24.576 | state | Both cables of every host are eligible in its LACP bond. pass |
| 24.576 | streams | measurement ended; captures wait for final replies |
| 25.092 | stopped | captures and streams stopped |
| 25.120 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 25.149 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 25.178 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 25.212 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 25.213 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
