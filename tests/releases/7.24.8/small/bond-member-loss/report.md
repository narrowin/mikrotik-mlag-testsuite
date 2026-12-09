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
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.6 to 2.80902 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.60001 to 2.808 s | pass |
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
| Whole test | switch1 -1.21373 to 30.0651 s, switch2 -1.18038 to 30.0906 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.97638 to 9.00095 s | must ether3 link down | pass | 2026-12-09T18:46:05.444063+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.00095 to 16.0161 s | must ether3 link up | pass | 2026-12-09T18:46:10.452939+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0161 to 21.0322 s | must ether3 link down | pass | 2026-12-09T18:46:16.597290+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0322 to 28.0472 s | must ether3 link up | pass | 2026-12-09T18:46:21.600465+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.788 | test | bond-member-loss started in lab small-mlag |
| -1.249 | state | lab state before the test, try 1: pass |
| -1.214 | switch1 log | script,info networka bond-member-loss start |
| -1.180 | switch2 log | script,info networka bond-member-loss start |
| -1.178 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.271 | state | check before the steps: pass |
| -0.271 | state | Both switches show MLAG connected. pass |
| -0.271 | state | Both switches run with spanning tree off. pass |
| -0.271 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:eth2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host3:bond0 |
| -0.066 | capture | started at switch1:eth2 |
| -0.066 | capture | started at switch2:eth2 |
| -0.012 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.010 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.007 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.976 | quiet window | clean |
| 3.976 | step | Cable host1 to switch1 down |
| 3.998 | cable | host1:eth1 set down |
| 4.001 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.024 | switch1 log | interface,info host1 link down |
| 4.907 | switch1 log | interface,info ether3 link down |
| 9.001 | step | Cable host1 to switch1 back |
| 9.014 | cable | host1:eth1 set up |
| 9.016 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.084 | switch1 log | interface,info host1 link up |
| 9.147 | host1-to-host3 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.809 s, reply absent at source |
| 9.916 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.016 | step | Cable host1 to switch2 down |
| 16.030 | cable | host1:eth2 set down |
| 16.032 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.061 | switch2 log | interface,info ether3 link down |
| 16.089 | switch2 log | interface,info host1 link down |
| 21.032 | step | Cable host1 to switch2 back |
| 21.045 | cable | host1:eth2 set up |
| 21.047 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.064 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 21.149 | switch2 log | interface,info host1 link up |
| 21.219 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source |
| 28.047 | steps | last step ended |
| 29.515 | state | check after the steps: pass |
| 29.515 | state | Both switches show MLAG connected. pass |
| 29.515 | state | Both switches run with spanning tree off. pass |
| 29.515 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.515 | streams | measurement ended; captures wait for final replies |
| 30.028 | stopped | captures and streams stopped |
| 30.065 | switch1 log | script,info networka bond-member-loss end |
| 30.091 | switch2 log | script,info networka bond-member-loss end |
| 30.093 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
