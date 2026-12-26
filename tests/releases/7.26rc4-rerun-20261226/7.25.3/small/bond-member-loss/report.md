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
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.39199 to 2.59997 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39205 to 2.6 s | pass |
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
- switch1:eth1 · 144 frames (72 from 52:54:00:60:32:01, 72 from 52:54:00:a5:0e:01), most in 10 s: 58, from 10.5944 s (Cable host1 to switch1 back), most in 1 s: 16 · pass.
- switch2:eth1 · 144 frames (72 from 52:54:00:60:32:01, 72 from 52:54:00:a5:0e:01), most in 10 s: 58, from 10.5944 s (Cable host1 to switch1 back), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.489916 to 29.3524 s, switch2 -0.468077 to 29.3874 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.8713 to 8.89026 s | must ether3 link down | pass | 2026-12-26T12:28:44.620700+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.89026 to 15.9018 s | must ether3 link up | pass | 2026-12-26T12:28:49.619660+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.9018 to 20.9139 s | must ether3 link down | pass | 2026-12-26T12:28:56.943218+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 20.9139 to 27.9252 s | must ether3 link up | pass | 2026-12-26T12:29:01.942485+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.057 | test | bond-member-loss started in lab small-mlag |
| -0.511 | state | lab state before the test, try 1: pass |
| -0.490 | switch1 log | script,info networka bond-member-loss start |
| -0.468 | switch2 log | script,info networka bond-member-loss start |
| -0.465 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.215 | state | check before the steps: pass |
| -0.215 | state | Both switches show MLAG connected. pass |
| -0.215 | state | Both switches run with spanning tree off. pass |
| -0.215 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:eth1 |
| -0.059 | capture | started at host1:eth2 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host3:bond0 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch1:eth2 |
| -0.059 | capture | started at switch2:eth1 |
| -0.059 | capture | started at switch2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.871 | quiet window | clean |
| 3.871 | step | Cable host1 to switch1 down |
| 3.888 | cable | host1:eth1 set down |
| 3.890 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 3.931 | switch1 log | interface,info host1 link down |
| 4.303 | switch1 log | interface,info ether3 link down |
| 8.890 | step | Cable host1 to switch1 back |
| 8.900 | cable | host1:eth1 set up |
| 8.902 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 8.990 | switch1 log | interface,info host1 link up |
| 9.044 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 9.302 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.902 | step | Cable host1 to switch2 down |
| 15.912 | cable | host1:eth2 set down |
| 15.914 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 15.940 | switch2 log | interface,info host1 link down |
| 16.625 | switch2 log | interface,info ether3 link down |
| 20.914 | step | Cable host1 to switch2 back |
| 20.923 | cable | host1:eth2 set up |
| 20.925 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.000 | switch2 log | interface,info host1 link up |
| 21.100 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 21.624 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.925 | steps | last step ended |
| 28.808 | state | check after the steps: pass |
| 28.808 | state | Both switches show MLAG connected. pass |
| 28.808 | state | Both switches run with spanning tree off. pass |
| 28.808 | state | Both cables of every host are eligible in its LACP bond. pass |
| 28.808 | streams | measurement ended; captures wait for final replies |
| 29.322 | stopped | captures and streams stopped |
| 29.352 | switch1 log | script,info networka bond-member-loss end |
| 29.387 | switch2 log | script,info networka bond-member-loss end |
| 29.398 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
