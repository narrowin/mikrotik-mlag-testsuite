# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The two streams from host2 to host3 cross neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208013 s | pass |
| Cable host1 to switch1 down | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.49601 to 2.70402 s | pass |
| Cable host1 to switch1 back | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49699 to 2.70402 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 138 frames (69 from 52:54:00:8d:fa:01, 69 from 52:54:00:d2:c2:01), most in 10 s: 54, from 1.81474 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 138 frames (69 from 52:54:00:8d:fa:01, 69 from 52:54:00:d2:c2:01), most in 10 s: 54, from 1.81473 s (quiet window), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.475786 to 29.5072 s, switch2 -0.426296 to 29.5459 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 4.02415 to 9.04601 s | must ether3 link down | pass | 2026-12-29T10:33:05.831378+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.04601 to 16.0612 s | must ether3 link up | pass | 2026-12-29T10:33:10.830582+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0612 to 21.075 s | must ether3 link down | pass | 2026-12-29T10:33:17.502682+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.075 to 28.089 s | must ether3 link up | pass | 2026-12-29T10:33:22.498931+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.027 | test | bond-member-loss started in lab small-mlag |
| -0.509 | state | lab state before the test, try 1: pass |
| -0.476 | switch1 log | script,info networka bond-member-loss start |
| -0.426 | switch2 log | script,info networka bond-member-loss start |
| -0.423 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.173 | state | check before the steps: pass |
| -0.173 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.173 | state | Both switches run with spanning tree off. pass |
| -0.173 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:via-switch1 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch1:eth2 |
| -0.063 | capture | started at switch2:eth1 |
| -0.063 | capture | started at switch2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.024 | quiet window | clean |
| 4.024 | step | Cable host1 to switch1 down |
| 4.043 | cable | host1:eth1 set down |
| 4.046 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.050 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.071 | switch1 log | interface,info host1 link down |
| 5.024 | switch1 log | interface,info ether3 link down |
| 9.046 | step | Cable host1 to switch1 back |
| 9.059 | cable | host1:eth1 set up |
| 9.061 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.131 | switch1 log | interface,info host1 link up |
| 9.146 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 10.023 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.061 | step | Cable host1 to switch2 down |
| 16.073 | cable | host1:eth2 set down |
| 16.075 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.114 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.169 | switch2 log | interface,info host1 link down |
| 16.695 | switch2 log | interface,info ether3 link down |
| 21.075 | step | Cable host1 to switch2 back |
| 21.087 | cable | host1:eth2 set up |
| 21.089 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.119 | switch2 log | interface,info host1 link up |
| 21.210 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, reply absent at source |
| 21.691 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.089 | steps | last step ended |
| 28.971 | state | check after the steps: pass |
| 28.971 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 28.971 | state | Both switches run with spanning tree off. pass |
| 28.971 | state | Both cables of every host are eligible in its LACP bond. pass |
| 28.972 | streams | measurement ended; captures wait for final replies |
| 29.485 | stopped | captures and streams stopped |
| 29.507 | switch1 log | script,info networka bond-member-loss end |
| 29.546 | switch2 log | script,info networka bond-member-loss end |
| 29.553 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
