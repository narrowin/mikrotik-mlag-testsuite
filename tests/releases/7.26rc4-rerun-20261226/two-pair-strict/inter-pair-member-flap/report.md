# PASS — inter-pair-member-flap

Take the inter-pair bond member between switch-a1 and switch-b1 down and back. Measure both host streams, which cross the inter-pair bond, and sample the host entries of both hosts on all four switches.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Inter-pair member down | host1:bond0 → host2:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.209566 s | pass |
| Inter-pair member down | host2:bond0 → host1:bond0 | 3 s | 1 at one ping every 100 ms | 0 to 0.208455 s | pass |
| Inter-pair member back | host1:bond0 → host2:bond0 | 3 s | 5 at one ping every 100 ms | 0.207999 to 0.41603 s | pass |
| Inter-pair member back | host2:bond0 → host1:bond0 | 3 s | 4 at one ping every 100 ms | 0.207017 to 0.414987 s | pass |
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
- switch-a1:eth1 · 118 frames (59 from 52:54:00:38:a0:01, 59 from 52:54:00:9c:9e:01), most in 10 s: 50, from 2.0893 s (quiet window), most in 1 s: 10 · pass.
- switch-a2:eth1 · 118 frames (59 from 52:54:00:38:a0:01, 59 from 52:54:00:9c:9e:01), most in 10 s: 50, from 2.08931 s (quiet window), most in 1 s: 10 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 114 frames (57 from 52:54:00:51:9d:01, 57 from 52:54:00:e1:7d:01), most in 10 s: 50, from 10.7979 s (Inter-pair member down), most in 1 s: 10 · pass.
- switch-b2:eth1 · 114 frames (57 from 52:54:00:51:9d:01, 57 from 52:54:00:e1:7d:01), most in 10 s: 50, from 10.7979 s (Inter-pair member down), most in 1 s: 10 · pass.

## Bridge host entries

**pass**
- switch-a1 · 54 samples across 3 steps, longest interval 0.350132 s.
- switch-a2 · 54 samples across 3 steps, longest interval 0.350207 s.
- switch-b1 · 54 samples across 3 steps, longest interval 0.350341 s.
- switch-b2 · 54 samples across 3 steps, longest interval 0.351253 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.493853 to 24.2825 s, switch-a2 -0.453211 to 24.3178 s, switch-b1 -0.40621 to 24.3558 s, switch-b2 -0.375489 to 24.3864 s | must\_not heartbeat timeout | pass | not logged |
| Inter-pair member down | switch-a1 3.82666 to 11.8576 s | must ether3 link down | pass | 2026-12-26T11:34:12.143541+00:00 switch-a1 interface,info ether3 link down |
| Inter-pair member down | switch-b1 3.82666 to 11.8576 s | must ether3 link down | pass | 2026-12-26T11:34:11.651937+00:00 switch-b1 interface,info ether3 link down |
| Inter-pair member back | switch-a1 11.8576 to 19.8753 s | must ether3 link up | pass | 2026-12-26T11:34:20.145800+00:00 switch-a1 interface,info ether3 link up (speed 10G, full duplex) |
| Inter-pair member back | switch-b1 11.8576 to 19.8753 s | must ether3 link up | pass | 2026-12-26T11:34:19.661781+00:00 switch-b1 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.097 | test | inter-pair-member-flap started in lab two-pair-strict |
| -0.519 | state | lab state before the test, try 1: pass |
| -0.494 | switch-a1 log | script,info networka inter-pair-member-flap start |
| -0.453 | switch-a2 log | script,info networka inter-pair-member-flap start |
| -0.406 | switch-b1 log | script,info networka inter-pair-member-flap start |
| -0.375 | switch-b2 log | script,info networka inter-pair-member-flap start |
| -0.373 | switch log | marker 'networka inter-pair-member-flap start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.117 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a1:eth2 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b1:eth2 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.825 | quiet window | clean |
| 3.825 | state | watching bridge host entries on switch-a1, switch-a2, switch-b1, switch-b2 |
| 3.827 | step | Inter-pair member down |
| 3.845 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 3.846 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, request absent at destination |
| 3.857 | cable | switch-a1:eth2 set down |
| 3.857 | cable | switch-a1:eth2 down at both ends |
| 3.881 | switch-a1 log | interface,info inter-pair link down |
| 3.888 | switch-b1 log | interface,info ether3 link down |
| 3.899 | switch-b1 log | interface,info inter-pair link down |
| 4.379 | switch-a1 log | interface,info ether3 link down |
| 11.858 | step | Inter-pair member back |
| 11.875 | cable | switch-a1:eth2 set up |
| 11.875 | cable | switch-a1:eth2 up at both ends |
| 11.897 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 11.910 | switch-a1 log | interface,info inter-pair link up |
| 11.922 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.313 s, reply absent at source, request absent at destination |
| 11.929 | switch-b1 log | interface,info inter-pair link up |
| 11.971 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 12.381 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.262 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.415 s, request absent at destination |
| 14.317 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 19.875 | step | Flap recovery |
| 22.876 | state | bridge host-entry sampling stopped |
| 22.876 | steps | last step ended |
| 23.742 | state | check after the steps: pass |
| 23.742 | state | All four switches run RouterOS 7.26rc4. pass |
| 23.742 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 23.742 | state | All four switches run with spanning tree off. pass |
| 23.742 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 23.742 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 23.742 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 23.742 | state | Both cables of every host are eligible in its LACP bond. pass |
| 23.742 | streams | measurement ended; captures wait for final replies |
| 24.255 | stopped | captures and streams stopped |
| 24.282 | switch-a1 log | script,info networka inter-pair-member-flap end |
| 24.318 | switch-a2 log | script,info networka inter-pair-member-flap end |
| 24.356 | switch-b1 log | script,info networka inter-pair-member-flap end |
| 24.386 | switch-b2 log | script,info networka inter-pair-member-flap end |
| 24.390 | switch log | marker 'networka inter-pair-member-flap end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
