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
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.49915 to 2.70385 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49502 to 2.70403 s | pass |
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
| Whole test | switch1 -1.19395 to 30.0505 s, switch2 -1.15838 to 30.0904 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.97117 to 8.99339 s | must ether3 link down | pass | 2026-12-09T18:46:36.705151+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.99339 to 16.0095 s | must ether3 link up | pass | 2026-12-09T18:46:41.714560+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0095 to 21.0247 s | must ether3 link down | pass | 2026-12-09T18:46:48.667140+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0247 to 28.0397 s | must ether3 link up | pass | 2026-12-09T18:46:53.675881+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.741 | test | bond-member-loss started in lab small-mlag |
| -1.216 | state | lab state before the test, try 1: pass |
| -1.194 | switch1 log | script,info networka bond-member-loss start |
| -1.158 | switch2 log | script,info networka bond-member-loss start |
| -1.150 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.267 | state | check before the steps: pass |
| -0.267 | state | Both switches show MLAG connected. pass |
| -0.267 | state | Both switches run with spanning tree off. pass |
| -0.267 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at switch1:eth2 |
| -0.062 | capture | started at switch2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.971 | quiet window | clean |
| 3.971 | step | Cable host1 to switch1 down |
| 3.991 | cable | host1:eth1 set down |
| 3.993 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.050 | switch1 log | interface,info host1 link down |
| 4.802 | switch1 log | interface,info ether3 link down |
| 8.993 | step | Cable host1 to switch1 back |
| 9.007 | cable | host1:eth1 set up |
| 9.009 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.110 | switch1 log | interface,info host1 link up |
| 9.148 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.499 to 2.704 s, reply absent at source |
| 9.812 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.010 | step | Cable host1 to switch2 down |
| 16.022 | cable | host1:eth2 set down |
| 16.024 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.028 | switch2 log | interface,info host1 link down |
| 16.764 | switch2 log | interface,info ether3 link down |
| 21.025 | step | Cable host1 to switch2 back |
| 21.037 | cable | host1:eth2 set up |
| 21.039 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.088 | switch2 log | interface,info host1 link up |
| 21.112 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, reply absent at source, request absent at destination |
| 21.773 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.040 | steps | last step ended |
| 29.496 | state | check after the steps: pass |
| 29.496 | state | Both switches show MLAG connected. pass |
| 29.496 | state | Both switches run with spanning tree off. pass |
| 29.496 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.496 | streams | measurement ended; captures wait for final replies |
| 30.011 | stopped | captures and streams stopped |
| 30.050 | switch1 log | script,info networka bond-member-loss end |
| 30.090 | switch2 log | script,info networka bond-member-loss end |
| 30.097 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
