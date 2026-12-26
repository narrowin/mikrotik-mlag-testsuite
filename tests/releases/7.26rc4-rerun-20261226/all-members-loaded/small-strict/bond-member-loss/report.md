# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The two streams from host2 to host3 cross neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.20799 s | pass |
| Cable host1 to switch1 down | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.103992 to 0.311008 s | pass |
| Cable host1 to switch1 back | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 1 at one ping every 100 ms | 0 to 0.208008 s | pass |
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
- switch1:eth1 · 146 frames (73 from 52:54:00:09:e8:01, 73 from 52:54:00:e7:5d:01), most in 10 s: 56, from 11.3204 s (Cable host1 to switch1 back), most in 1 s: 16 · pass.
- switch2:eth1 · 146 frames (73 from 52:54:00:09:e8:01, 73 from 52:54:00:e7:5d:01), most in 10 s: 56, from 11.3204 s (Cable host1 to switch1 back), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.759146 to 29.5947 s, switch2 -0.718635 to 29.6223 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 4.03395 to 9.05708 s | must ether3 link down | pass | 2026-12-26T12:42:37.799368+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.05708 to 16.0723 s | must ether3 link up | pass | 2026-12-26T12:42:42.806921+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0723 to 21.0878 s | must ether3 link down | pass | 2026-12-26T12:42:49.875622+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0878 to 28.103 s | must ether3 link up | pass | 2026-12-26T12:42:54.881479+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.513 | test | bond-member-loss started in lab small-strict |
| -0.788 | state | lab state before the test, try 1: pass |
| -0.759 | switch1 log | script,info networka bond-member-loss start |
| -0.719 | switch2 log | script,info networka bond-member-loss start |
| -0.712 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.371 | state | check before the steps: pass |
| -0.371 | state | Both switches show MLAG connected. pass |
| -0.371 | state | Both switches run with spanning tree off. pass |
| -0.371 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.371 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:eth2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:via-switch1 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch1:eth2 |
| -0.064 | capture | started at switch2:eth1 |
| -0.064 | capture | started at switch2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.034 | quiet window | clean |
| 4.034 | step | Cable host1 to switch1 down |
| 4.051 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.055 | cable | host1:eth1 set down |
| 4.057 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.085 | switch1 log | interface,info host1 link down |
| 4.538 | switch1 log | interface,info ether3 link down |
| 9.057 | step | Cable host1 to switch1 back |
| 9.070 | cable | host1:eth1 set up |
| 9.072 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.545 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 11.675 | switch1 log | interface,info host1 link up |
| 11.747 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source |
| 16.072 | step | Cable host1 to switch2 down |
| 16.085 | cable | host1:eth2 set down |
| 16.088 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.089 | switch2 log | interface,info host1 link down |
| 16.614 | switch2 log | interface,info ether3 link down |
| 21.088 | step | Cable host1 to switch2 back |
| 21.101 | cable | host1:eth2 set up |
| 21.103 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.620 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.679 | switch2 log | interface,info host1 link up |
| 23.707 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 28.103 | steps | last step ended |
| 29.044 | state | check after the steps: pass |
| 29.044 | state | Both switches show MLAG connected. pass |
| 29.044 | state | Both switches run with spanning tree off. pass |
| 29.044 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 29.044 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.045 | streams | measurement ended; captures wait for final replies |
| 29.557 | stopped | captures and streams stopped |
| 29.595 | switch1 log | script,info networka bond-member-loss end |
| 29.622 | switch2 log | script,info networka bond-member-loss end |
| 29.623 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
