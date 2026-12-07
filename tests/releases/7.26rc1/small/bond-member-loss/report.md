# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207978 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.392 to 2.60004 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -1.29089 to 30.0421 s, switch2 -1.25978 to 30.0727 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.96272 to 8.98732 s | must ether3 link down | pass | 2026-12-07T21:15:21.353106+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.98732 to 16.0028 s | must ether3 link up | pass | 2026-12-07T21:15:26.350448+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0028 to 21.018 s | must ether3 link down | pass | 2026-12-07T21:15:33.217327+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.018 to 28.0329 s | must ether3 link up | pass | 2026-12-07T21:15:39.220873+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.123 | test | bond-member-loss started in lab small-mlag |
| -6.568 | state | lab state before the test, try 1: fail |
| -1.328 | state | lab state before the test, try 2: pass |
| -1.291 | switch1 log | script,info networka bond-member-loss start |
| -1.260 | switch2 log | script,info networka bond-member-loss start |
| -1.253 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.356 | state | check before the steps: pass |
| -0.356 | state | Both switches show MLAG connected. pass |
| -0.356 | state | Both switches run with spanning tree off. pass |
| -0.356 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.097 | capture | started at host1:bond0 |
| -0.097 | capture | started at host1:eth1 |
| -0.097 | capture | started at host1:eth2 |
| -0.097 | capture | started at host2:bond0 |
| -0.097 | capture | started at host3:bond0 |
| -0.097 | capture | started at switch1:eth2 |
| -0.096 | capture | started at switch2:eth2 |
| -0.042 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.040 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.963 | quiet window | clean |
| 3.963 | step | Cable host1 to switch1 down |
| 3.985 | cable | host1:eth1 set down |
| 3.987 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.077 | switch1 log | interface,info host1 link down |
| 4.160 | switch1 log | interface,info ether3 link down |
| 8.987 | step | Cable host1 to switch1 back |
| 9.000 | cable | host1:eth1 set up |
| 9.003 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.027 | switch1 log | interface,info host1 link up |
| 9.157 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.003 | step | Cable host1 to switch2 down |
| 16.015 | cable | host1:eth2 set down |
| 16.017 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.018 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.024 | switch2 log | interface,info ether3 link down |
| 16.065 | switch2 log | interface,info host1 link down |
| 21.018 | step | Cable host1 to switch2 back |
| 21.030 | cable | host1:eth2 set up |
| 21.033 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.125 | switch2 log | interface,info host1 link up |
| 21.217 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 22.028 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.033 | steps | last step ended |
| 29.503 | state | check after the steps: pass |
| 29.503 | state | Both switches show MLAG connected. pass |
| 29.503 | state | Both switches run with spanning tree off. pass |
| 29.503 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.503 | streams | measurement ended; captures wait for final replies |
| 30.014 | stopped | captures and streams stopped |
| 30.042 | switch1 log | script,info networka bond-member-loss end |
| 30.073 | switch2 log | script,info networka bond-member-loss end |
| 30.074 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
