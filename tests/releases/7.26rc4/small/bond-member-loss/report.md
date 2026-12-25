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
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.392 to 2.60002 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.59903 to 2.80803 s | pass |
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
| Whole test | switch1 -0.509832 to 29.5146 s, switch2 -0.483148 to 29.5589 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 4.0073 to 9.0365 s | must ether3 link down | pass | 2026-12-25T04:30:53.585823+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.0365 to 16.0559 s | must ether3 link up | pass | 2026-12-25T04:30:58.595834+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0559 to 21.075 s | must ether3 link down | pass | 2026-12-25T04:31:05.540465+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.075 to 28.0938 s | must ether3 link up | pass | 2026-12-25T04:31:11.539653+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.142 | test | bond-member-loss started in lab small-mlag |
| -0.551 | state | lab state before the test, try 1: pass |
| -0.510 | switch1 log | script,info networka bond-member-loss start |
| -0.483 | switch2 log | script,info networka bond-member-loss start |
| -0.482 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.221 | state | check before the steps: pass |
| -0.221 | state | Both switches show MLAG connected. pass |
| -0.221 | state | Both switches run with spanning tree off. pass |
| -0.221 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at switch1:eth2 |
| -0.064 | capture | started at switch2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.007 | quiet window | clean |
| 4.007 | step | Cable host1 to switch1 down |
| 4.033 | cable | host1:eth1 set down |
| 4.036 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.043 | switch1 log | interface,info host1 link down |
| 4.126 | switch1 log | interface,info ether3 link down |
| 9.036 | step | Cable host1 to switch1 back |
| 9.053 | cable | host1:eth1 set up |
| 9.056 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.103 | switch1 log | interface,info host1 link up |
| 9.136 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 9.148 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 16.056 | step | Cable host1 to switch2 down |
| 16.072 | cable | host1:eth2 set down |
| 16.075 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 16.080 | switch2 log | interface,info ether3 link down |
| 16.116 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.148 | switch2 log | interface,info host1 link down |
| 21.075 | step | Cable host1 to switch2 back |
| 21.091 | cable | host1:eth2 set up |
| 21.093 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 3 ms |
| 21.099 | switch2 log | interface,info host1 link up |
| 21.109 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.599 to 2.808 s, reply absent at source, request absent at destination |
| 22.079 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.094 | steps | last step ended |
| 28.969 | state | check after the steps: pass |
| 28.969 | state | Both switches show MLAG connected. pass |
| 28.969 | state | Both switches run with spanning tree off. pass |
| 28.969 | state | Both cables of every host are eligible in its LACP bond. pass |
| 28.969 | streams | measurement ended; captures wait for final replies |
| 29.486 | stopped | captures and streams stopped |
| 29.515 | switch1 log | script,info networka bond-member-loss end |
| 29.559 | switch2 log | script,info networka bond-member-loss end |
| 29.562 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
