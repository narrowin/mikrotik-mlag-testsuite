# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207993 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 3 at one ping every 100 ms | 0.207999 to 0.416002 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 2 at one ping every 100 ms | 0.104014 to 0.312038 s | pass |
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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 140 frames (70 from 52:54:00:37:ac:01, 70 from 52:54:00:71:6e:01), most in 10 s: 56, from 6.01942 s (Cable host1 to switch1 down), most in 1 s: 16 · pass.
- switch2:eth1 · 140 frames (70 from 52:54:00:37:ac:01, 70 from 52:54:00:71:6e:01), most in 10 s: 56, from 6.01941 s (Cable host1 to switch1 down), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.600812 to 29.5092 s, switch2 -0.570521 to 29.5403 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.93303 to 8.95665 s | must ether3 link down | pass | 2026-12-26T11:33:03.872992+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.95665 to 15.9716 s | must ether3 link up | pass | 2026-12-26T11:33:08.872399+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.9716 to 20.9871 s | must ether3 link down | pass | 2026-12-26T11:33:16.673318+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 20.9871 to 28.0025 s | must ether3 link up | pass | 2026-12-26T11:33:21.669470+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.352 | test | bond-member-loss started in lab small-strict |
| -0.624 | state | lab state before the test, try 1: pass |
| -0.601 | switch1 log | script,info networka bond-member-loss start |
| -0.571 | switch2 log | script,info networka bond-member-loss start |
| -0.567 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.217 | state | check before the steps: pass |
| -0.217 | state | Both switches show MLAG connected. pass |
| -0.217 | state | Both switches run with spanning tree off. pass |
| -0.217 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.217 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch1:eth2 |
| -0.061 | capture | started at switch2:eth1 |
| -0.061 | capture | started at switch2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.933 | quiet window | clean |
| 3.933 | step | Cable host1 to switch1 down |
| 3.953 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 3.954 | cable | host1:eth1 set down |
| 3.956 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.015 | switch1 log | interface,info host1 link down |
| 4.166 | switch1 log | interface,info ether3 link down |
| 8.957 | step | Cable host1 to switch1 back |
| 8.969 | cable | host1:eth1 set up |
| 8.971 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.166 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 11.496 | switch1 log | interface,info host1 link up |
| 11.545 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 15.972 | step | Cable host1 to switch2 down |
| 15.985 | cable | host1:eth2 set down |
| 15.987 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.002 | switch2 log | interface,info host1 link down |
| 16.967 | switch2 log | interface,info ether3 link down |
| 20.987 | step | Cable host1 to switch2 back |
| 21.000 | cable | host1:eth2 set up |
| 21.002 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.963 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.592 | switch2 log | interface,info host1 link up |
| 23.601 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 28.002 | steps | last step ended |
| 28.956 | state | check after the steps: pass |
| 28.956 | state | Both switches show MLAG connected. pass |
| 28.956 | state | Both switches run with spanning tree off. pass |
| 28.956 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 28.956 | state | Both cables of every host are eligible in its LACP bond. pass |
| 28.956 | streams | measurement ended; captures wait for final replies |
| 29.471 | stopped | captures and streams stopped |
| 29.509 | switch1 log | script,info networka bond-member-loss end |
| 29.540 | switch2 log | script,info networka bond-member-loss end |
| 29.547 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
