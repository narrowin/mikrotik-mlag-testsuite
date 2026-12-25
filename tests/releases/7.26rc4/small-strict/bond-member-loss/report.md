# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208013 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 1 at one ping every 100 ms | 0 to 0.212268 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208044 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 2 at one ping every 100 ms | 0.104008 to 0.312007 s | pass |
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
| Whole test | switch1 -0.562995 to 29.5959 s, switch2 -0.523622 to 29.6412 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 4.00597 to 9.03481 s | must ether3 link down | pass | 2026-12-25T04:30:55.354591+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.03481 to 16.0583 s | must ether3 link up | pass | 2026-12-25T04:31:00.361364+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0583 to 21.0771 s | must ether3 link down | pass | 2026-12-25T04:31:07.831037+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0771 to 28.0954 s | must ether3 link up | pass | 2026-12-25T04:31:12.832841+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.371 | test | bond-member-loss started in lab small-strict |
| -0.588 | state | lab state before the test, try 1: pass |
| -0.563 | switch1 log | script,info networka bond-member-loss start |
| -0.524 | switch2 log | script,info networka bond-member-loss start |
| -0.517 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.171 | state | check before the steps: pass |
| -0.171 | state | Both switches show MLAG connected. pass |
| -0.171 | state | Both switches run with spanning tree off. pass |
| -0.171 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.171 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:eth2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at switch1:eth2 |
| -0.064 | capture | started at switch2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.006 | quiet window | clean |
| 4.006 | step | Cable host1 to switch1 down |
| 4.032 | cable | host1:eth1 set down |
| 4.035 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.054 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.064 | switch1 log | interface,info host1 link down |
| 4.137 | switch1 log | interface,info ether3 link down |
| 9.035 | step | Cable host1 to switch1 back |
| 9.055 | cable | host1:eth1 set up |
| 9.058 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.144 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 11.654 | switch1 log | interface,info host1 link up |
| 11.750 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 16.058 | step | Cable host1 to switch2 down |
| 16.074 | cable | host1:eth2 set down |
| 16.077 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 16.110 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.165 | switch2 log | interface,info host1 link down |
| 16.614 | switch2 log | interface,info ether3 link down |
| 21.077 | step | Cable host1 to switch2 back |
| 21.092 | cable | host1:eth2 set up |
| 21.095 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 3 ms |
| 21.615 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.645 | switch2 log | interface,info host1 link up |
| 23.702 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 28.095 | steps | last step ended |
| 29.043 | state | check after the steps: pass |
| 29.043 | state | Both switches show MLAG connected. pass |
| 29.043 | state | Both switches run with spanning tree off. pass |
| 29.043 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 29.043 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.043 | streams | measurement ended; captures wait for final replies |
| 29.559 | stopped | captures and streams stopped |
| 29.596 | switch1 log | script,info networka bond-member-loss end |
| 29.641 | switch2 log | script,info networka bond-member-loss end |
| 29.646 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
