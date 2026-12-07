# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208037 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.496 to 2.70402 s | pass |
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
| Whole test | switch1 -1.14549 to 30.0973 s, switch2 -1.1166 to 30.1221 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.9908 to 9.01982 s | must ether3 link down | pass | 2026-12-07T17:24:22.878135+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.01982 to 16.039 s | must ether3 link up | pass | 2026-12-07T17:24:27.875947+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.039 to 21.0584 s | must ether3 link down | pass | 2026-12-07T17:24:34.516425+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0584 to 28.0778 s | must ether3 link up | pass | 2026-12-07T17:24:40.518971+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.985 | test | bond-member-loss started in lab small-mlag |
| -6.414 | state | lab state before the test, try 1: fail |
| -1.171 | state | lab state before the test, try 2: pass |
| -1.145 | switch1 log | script,info networka bond-member-loss start |
| -1.117 | switch2 log | script,info networka bond-member-loss start |
| -1.115 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.220 | state | check before the steps: pass |
| -0.220 | state | Both switches show MLAG connected. pass |
| -0.220 | state | Both switches run with spanning tree off. pass |
| -0.220 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:eth2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at switch1:eth2 |
| -0.064 | capture | started at switch2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.991 | quiet window | clean |
| 3.991 | step | Cable host1 to switch1 down |
| 4.017 | cable | host1:eth1 set down |
| 4.020 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.070 | switch1 log | interface,info host1 link down |
| 4.415 | switch1 log | interface,info ether3 link down |
| 9.020 | step | Cable host1 to switch1 back |
| 9.036 | cable | host1:eth1 set up |
| 9.039 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.130 | switch1 log | interface,info host1 link up |
| 9.413 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.039 | step | Cable host1 to switch2 down |
| 16.054 | switch2 log | interface,info ether3 link down |
| 16.055 | cable | host1:eth2 set down |
| 16.058 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 16.114 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.153 | switch2 log | interface,info host1 link down |
| 21.058 | step | Cable host1 to switch2 back |
| 21.075 | cable | host1:eth2 set up |
| 21.078 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 3 ms |
| 21.103 | switch2 log | interface,info host1 link up |
| 21.106 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source, request absent at destination |
| 22.056 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.078 | steps | last step ended |
| 29.554 | state | check after the steps: pass |
| 29.554 | state | Both switches show MLAG connected. pass |
| 29.554 | state | Both switches run with spanning tree off. pass |
| 29.554 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.554 | streams | measurement ended; captures wait for final replies |
| 30.067 | stopped | captures and streams stopped |
| 30.097 | switch1 log | script,info networka bond-member-loss end |
| 30.122 | switch2 log | script,info networka bond-member-loss end |
| 30.123 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
