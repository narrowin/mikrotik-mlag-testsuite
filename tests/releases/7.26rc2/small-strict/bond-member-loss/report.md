# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207992 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 1 at one ping every 100 ms | 0 to 0.208011 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207979 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 1 at one ping every 100 ms | 0 to 0.208017 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -1.78368 to 30.63 s, switch2 -1.75466 to 30.6518 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 4.01312 to 9.04137 s | must ether3 link down | pass | 2026-12-09T17:38:49.449892+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.04137 to 16.0602 s | must ether3 link up | pass | 2026-12-09T17:38:54.447414+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0602 to 21.0793 s | must ether3 link down | pass | 2026-12-09T17:39:01.695818+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0793 to 28.0973 s | must ether3 link up | pass | 2026-12-09T17:39:06.690132+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.946 | test | bond-member-loss started in lab small-strict |
| -7.179 | state | lab state before the test, try 1: fail |
| -1.822 | state | lab state before the test, try 2: pass |
| -1.784 | switch1 log | script,info networka bond-member-loss start |
| -1.755 | switch2 log | script,info networka bond-member-loss start |
| -1.752 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.356 | state | check before the steps: pass |
| -0.356 | state | Both switches show MLAG connected. pass |
| -0.356 | state | Both switches run with spanning tree off. pass |
| -0.356 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.356 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.100 | capture | started at host1:bond0 |
| -0.100 | capture | started at host1:eth1 |
| -0.100 | capture | started at host1:eth2 |
| -0.099 | capture | started at host2:bond0 |
| -0.099 | capture | started at host3:bond0 |
| -0.099 | capture | started at switch1:eth2 |
| -0.099 | capture | started at switch2:eth2 |
| -0.045 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.042 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.039 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.013 | quiet window | clean |
| 4.013 | step | Cable host1 to switch1 down |
| 4.038 | cable | host1:eth1 set down |
| 4.041 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.051 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.131 | switch1 log | interface,info host1 link down |
| 4.364 | switch1 log | interface,info ether3 link down |
| 9.041 | step | Cable host1 to switch1 back |
| 9.057 | cable | host1:eth1 set up |
| 9.060 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.361 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 11.721 | switch1 log | interface,info host1 link up |
| 11.747 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.060 | step | Cable host1 to switch2 down |
| 16.076 | cable | host1:eth2 set down |
| 16.079 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 16.115 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.143 | switch2 log | interface,info host1 link down |
| 16.610 | switch2 log | interface,info ether3 link down |
| 21.079 | step | Cable host1 to switch2 back |
| 21.094 | cable | host1:eth2 set up |
| 21.097 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 3 ms |
| 21.604 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.733 | switch2 log | interface,info host1 link up |
| 23.811 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 28.097 | steps | last step ended |
| 30.075 | state | check after the steps: pass |
| 30.075 | state | Both switches show MLAG connected. pass |
| 30.075 | state | Both switches run with spanning tree off. pass |
| 30.075 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 30.075 | state | Both cables of every host are eligible in its LACP bond. pass |
| 30.076 | streams | measurement ended; captures wait for final replies |
| 30.588 | stopped | captures and streams stopped |
| 30.630 | switch1 log | script,info networka bond-member-loss end |
| 30.652 | switch2 log | script,info networka bond-member-loss end |
| 30.654 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
