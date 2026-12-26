# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 2 at one ping every 100 ms | 0.104032 to 0.31202 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 2 at one ping every 100 ms | 0.105005 to 0.31202 s | pass |
| Flap recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Flap recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 112 frames (56 from 52:54:00:28:ee:01, 56 from 52:54:00:5e:fa:01), most in 10 s: 50, from 0.823982 s (quiet window), most in 1 s: 10 · pass.
- switch-a2:eth1 · 112 frames (56 from 52:54:00:28:ee:01, 56 from 52:54:00:5e:fa:01), most in 10 s: 50, from 0.823987 s (quiet window), most in 1 s: 10 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 112 frames (56 from 52:54:00:0b:75:01, 56 from 52:54:00:31:19:01), most in 10 s: 52, from 3.74191 s (quiet window), most in 1 s: 10 · pass.
- switch-b2:eth1 · 112 frames (56 from 52:54:00:0b:75:01, 56 from 52:54:00:31:19:01), most in 10 s: 52, from 3.74191 s (quiet window), most in 1 s: 10 · pass.

## Bridge host entries

**pass**
- switch-a1 · 53 samples across 3 steps, longest interval 0.351058 s.
- switch-a2 · 53 samples across 3 steps, longest interval 0.35119 s.
- switch-b1 · 53 samples across 3 steps, longest interval 0.350814 s.
- switch-b2 · 53 samples across 3 steps, longest interval 0.350548 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.477886 to 24.3215 s, switch-a2 -0.44802 to 24.3586 s, switch-b1 -0.421301 to 24.3851 s, switch-b2 -0.372704 to 24.414 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.83159 to 11.8658 s | must ether3 link down | pass | 2026-12-26T11:33:54.870518+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.83159 to 11.8658 s | must ether3 link down | pass | 2026-12-26T11:33:54.960897+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.8658 to 19.8897 s | must ether3 link up | pass | 2026-12-26T11:34:02.863289+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.8658 to 19.8897 s | must ether3 link up | pass | 2026-12-26T11:34:02.963526+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.087 | test | inter-pair-member-flap started in lab two-pair |
| -0.510 | state | lab state before the test, try 1: pass |
| -0.478 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -0.448 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -0.421 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -0.373 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -0.363 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.119 | state | All four switches run with spanning tree off. pass |
| -0.119 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.109 | capture | started at host2:bond0 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a1:eth2 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b1:eth2 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.830 | quiet window | clean |
| 3.830 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.832 | step | Inter-pair member down |
| 3.866 | cable | switch-a1:eth2 set down |
| 3.866 | cable | switch-a1:eth2 down at both ends |
| 3.927 | switch-a1 log | interface,info inter-pair link down |
| 3.944 | switch-b1 log | interface,info inter-pair link down |
| 4.715 | switch-a1 log | interface,info ether3 link down |
| 4.805 | switch-b1 log | interface,info ether3 link down |
| 11.866 | step | Inter-pair member back |
| 11.888 | cable | switch-a1:eth2 set up |
| 11.889 | cable | switch-a1:eth2 up at both ends |
| 11.957 | switch-a1 log | interface,info inter-pair link up |
| 11.975 | switch-b1 log | interface,info inter-pair link up |
| 12.707 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 12.808 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.349 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 14.349 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination |
| 19.890 | step | Flap recovery |
| 22.890 | state | bridge host-entry sampling stopped |
| 22.891 | steps | last step ended |
| 23.776 | state | check after the steps: pass |
| 23.776 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 23.776 | state | All four switches run with spanning tree off. pass |
| 23.776 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 23.776 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 23.776 | state | Both cables of every host are eligible in its LACP bond. pass |
| 23.776 | streams | measurement ended; captures wait for final replies |
| 24.287 | stopped | captures and streams stopped |
| 24.321 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 24.359 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 24.385 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 24.414 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 24.419 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
