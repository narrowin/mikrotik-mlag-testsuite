# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.49579 to 2.70303 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208013 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39204 to 2.60005 s | pass |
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
| Whole test | switch1 -1.28253 to 30.0923 s, switch2 -1.2532 to 30.1134 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.99689 to 9.02325 s | must ether3 link down | pass | 2026-12-09T17:39:00.909316+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.02325 to 16.0391 s | must ether3 link up | pass | 2026-12-09T17:39:05.908213+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0391 to 21.0546 s | must ether3 link down | pass | 2026-12-09T17:39:13.092215+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0546 to 28.0709 s | must ether3 link up | pass | 2026-12-09T17:39:18.097169+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.111 | test | bond-member-loss started in lab small-mlag |
| -6.561 | state | lab state before the test, try 1: fail |
| -1.322 | state | lab state before the test, try 2: pass |
| -1.283 | switch1 log | script,info networka bond-member-loss start |
| -1.253 | switch2 log | script,info networka bond-member-loss start |
| -1.251 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.368 | state | check before the steps: pass |
| -0.368 | state | Both switches show MLAG connected. pass |
| -0.368 | state | Both switches run with spanning tree off. pass |
| -0.368 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:eth1 |
| -0.112 | capture | started at host1:eth2 |
| -0.112 | capture | started at host2:bond0 |
| -0.112 | capture | started at host3:bond0 |
| -0.112 | capture | started at switch1:eth2 |
| -0.112 | capture | started at switch2:eth2 |
| -0.058 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.054 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.052 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.997 | quiet window | clean |
| 3.997 | step | Cable host1 to switch1 down |
| 4.020 | cable | host1:eth1 set down |
| 4.023 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.044 | switch1 log | interface,info host1 link down |
| 4.316 | switch1 log | interface,info ether3 link down |
| 9.023 | step | Cable host1 to switch1 back |
| 9.037 | cable | host1:eth1 set up |
| 9.039 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.104 | switch1 log | interface,info host1 link up |
| 9.149 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source |
| 9.315 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.039 | step | Cable host1 to switch2 down |
| 16.052 | cable | host1:eth2 set down |
| 16.054 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.117 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.144 | switch2 log | interface,info host1 link down |
| 16.499 | switch2 log | interface,info ether3 link down |
| 21.055 | step | Cable host1 to switch2 back |
| 21.068 | cable | host1:eth2 set up |
| 21.071 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.094 | switch2 log | interface,info host1 link up |
| 21.109 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 21.504 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.071 | steps | last step ended |
| 29.557 | state | check after the steps: pass |
| 29.557 | state | Both switches show MLAG connected. pass |
| 29.557 | state | Both switches run with spanning tree off. pass |
| 29.557 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.557 | streams | measurement ended; captures wait for final replies |
| 30.070 | stopped | captures and streams stopped |
| 30.092 | switch1 log | script,info networka bond-member-loss end |
| 30.113 | switch2 log | script,info networka bond-member-loss end |
| 30.116 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
