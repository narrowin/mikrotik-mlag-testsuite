# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207998 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.392 to 2.60002 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39202 to 2.60004 s | pass |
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
| Whole test | switch1 -1.08435 to 30.0075 s, switch2 -1.0495 to 30.0456 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.92136 to 8.94324 s | must ether3 link down | pass | 2026-12-09T05:35:52.964949+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.94324 to 15.9575 s | must ether3 link up | pass | 2026-12-09T05:35:57.972911+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.9575 to 20.972 s | must ether3 link down | pass | 2026-12-09T05:36:05.037531+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 20.972 to 27.9871 s | must ether3 link up | pass | 2026-12-09T05:36:10.045372+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.890 | test | bond-member-loss started in lab small-mlag |
| -6.364 | state | lab state before the test, try 1: fail |
| -1.124 | state | lab state before the test, try 2: pass |
| -1.084 | switch1 log | script,info networka bond-member-loss start |
| -1.050 | switch2 log | script,info networka bond-member-loss start |
| -1.048 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.170 | state | check before the steps: pass |
| -0.170 | state | Both switches show MLAG connected. pass |
| -0.170 | state | Both switches run with spanning tree off. pass |
| -0.170 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at switch1:eth2 |
| -0.064 | capture | started at switch2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.921 | quiet window | clean |
| 3.921 | step | Cable host1 to switch1 down |
| 3.941 | cable | host1:eth1 set down |
| 3.943 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 3.952 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.013 | switch1 log | interface,info host1 link down |
| 4.377 | switch1 log | interface,info ether3 link down |
| 8.943 | step | Cable host1 to switch1 back |
| 8.955 | cable | host1:eth1 set up |
| 8.957 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 8.963 | switch1 log | interface,info host1 link up |
| 9.048 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 9.385 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.958 | step | Cable host1 to switch2 down |
| 15.970 | cable | host1:eth2 set down |
| 15.972 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.005 | switch2 log | interface,info host1 link down |
| 16.450 | switch2 log | interface,info ether3 link down |
| 20.972 | step | Cable host1 to switch2 back |
| 20.985 | cable | host1:eth2 set up |
| 20.987 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.065 | switch2 log | interface,info host1 link up |
| 21.104 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 21.458 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.987 | steps | last step ended |
| 29.451 | state | check after the steps: pass |
| 29.451 | state | Both switches show MLAG connected. pass |
| 29.451 | state | Both switches run with spanning tree off. pass |
| 29.451 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.452 | streams | measurement ended; captures wait for final replies |
| 29.967 | stopped | captures and streams stopped |
| 30.008 | switch1 log | script,info networka bond-member-loss end |
| 30.046 | switch2 log | script,info networka bond-member-loss end |
| 30.053 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
