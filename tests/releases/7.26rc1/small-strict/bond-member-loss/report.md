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
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 2 at one ping every 100 ms | 0.104001 to 0.312023 s | pass |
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
| Whole test | switch1 -1.61074 to 30.4095 s, switch2 -1.58105 to 30.4354 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.88709 to 8.90672 s | must ether3 link down | pass | 2026-12-07T21:06:28.391077+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.90672 to 15.9202 s | must ether3 link up | pass | 2026-12-07T21:06:33.399077+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.9202 to 20.9334 s | must ether3 link down | pass | 2026-12-07T21:06:40.843343+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 20.9334 to 27.9461 s | must ether3 link up | pass | 2026-12-07T21:06:45.859701+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.695 | test | bond-member-loss started in lab small-strict |
| -6.989 | state | lab state before the test, try 1: fail |
| -1.647 | state | lab state before the test, try 2: pass |
| -1.611 | switch1 log | script,info networka bond-member-loss start |
| -1.581 | switch2 log | script,info networka bond-member-loss start |
| -1.576 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.212 | state | check before the steps: pass |
| -0.212 | state | Both switches show MLAG connected. pass |
| -0.212 | state | Both switches run with spanning tree off. pass |
| -0.212 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.212 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host1:eth1 |
| -0.057 | capture | started at host1:eth2 |
| -0.057 | capture | started at host2:bond0 |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at switch1:eth2 |
| -0.057 | capture | started at switch2:eth2 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.002 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.887 | quiet window | clean |
| 3.887 | step | Cable host1 to switch1 down |
| 3.905 | cable | host1:eth1 set down |
| 3.907 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 3.982 | switch1 log | interface,info host1 link down |
| 4.185 | switch1 log | interface,info ether3 link down |
| 8.907 | step | Cable host1 to switch1 back |
| 8.918 | cable | host1:eth1 set up |
| 8.920 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.193 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 11.462 | switch1 log | interface,info host1 link up |
| 15.920 | step | Cable host1 to switch2 down |
| 15.931 | cable | host1:eth2 set down |
| 15.933 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 15.972 | switch2 log | interface,info host1 link down |
| 16.637 | switch2 log | interface,info ether3 link down |
| 20.933 | step | Cable host1 to switch2 back |
| 20.944 | cable | host1:eth2 set up |
| 20.946 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.653 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.563 | switch2 log | interface,info host1 link up |
| 23.610 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 27.946 | steps | last step ended |
| 29.872 | state | check after the steps: pass |
| 29.872 | state | Both switches show MLAG connected. pass |
| 29.872 | state | Both switches run with spanning tree off. pass |
| 29.872 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 29.872 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.872 | streams | measurement ended; captures wait for final replies |
| 30.389 | stopped | captures and streams stopped |
| 30.410 | switch1 log | script,info networka bond-member-loss end |
| 30.435 | switch2 log | script,info networka bond-member-loss end |
| 30.440 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
