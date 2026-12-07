# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 1 at one ping every 100 ms | 0 to 0.207996 s | pass |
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
| Whole test | switch1 -1.67745 to 30.5064 s, switch2 -1.63412 to 30.5375 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.96815 to 8.99705 s | must ether3 link down | pass | 2026-12-07T17:24:30.096595+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.99705 to 16.0133 s | must ether3 link up | pass | 2026-12-07T17:24:35.103840+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0133 to 21.0293 s | must ether3 link down | pass | 2026-12-07T17:24:42.046285+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0293 to 28.0448 s | must ether3 link up | pass | 2026-12-07T17:24:47.051087+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.788 | test | bond-member-loss started in lab small-strict |
| -7.058 | state | lab state before the test, try 1: fail |
| -1.716 | state | lab state before the test, try 2: pass |
| -1.677 | switch1 log | script,info networka bond-member-loss start |
| -1.634 | switch2 log | script,info networka bond-member-loss start |
| -1.630 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.221 | state | check before the steps: pass |
| -0.221 | state | Both switches show MLAG connected. pass |
| -0.221 | state | Both switches run with spanning tree off. pass |
| -0.221 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.221 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:eth2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host3:bond0 |
| -0.066 | capture | started at switch1:eth2 |
| -0.066 | capture | started at switch2:eth2 |
| -0.012 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.009 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.968 | quiet window | clean |
| 3.968 | step | Cable host1 to switch1 down |
| 3.994 | cable | host1:eth1 set down |
| 3.997 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.046 | switch1 log | interface,info host1 link down |
| 4.949 | switch1 log | interface,info ether3 link down |
| 8.997 | step | Cable host1 to switch1 back |
| 9.011 | cable | host1:eth1 set up |
| 9.013 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.957 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 11.526 | switch1 log | interface,info host1 link up |
| 16.013 | step | Cable host1 to switch2 down |
| 16.027 | cable | host1:eth2 set down |
| 16.029 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.033 | switch2 log | interface,info host1 link down |
| 16.899 | switch2 log | interface,info ether3 link down |
| 21.029 | step | Cable host1 to switch2 back |
| 21.042 | cable | host1:eth2 set up |
| 21.045 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.904 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.623 | switch2 log | interface,info host1 link up |
| 23.713 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 28.045 | steps | last step ended |
| 29.959 | state | check after the steps: pass |
| 29.959 | state | Both switches show MLAG connected. pass |
| 29.959 | state | Both switches run with spanning tree off. pass |
| 29.959 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 29.959 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.959 | streams | measurement ended; captures wait for final replies |
| 30.471 | stopped | captures and streams stopped |
| 30.506 | switch1 log | script,info networka bond-member-loss end |
| 30.538 | switch2 log | script,info networka bond-member-loss end |
| 30.542 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
