# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208025 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.39202 to 2.59999 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39202 to 2.60003 s | pass |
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
- switch1:eth1 · 138 frames (69 from 52:54:00:44:29:01, 69 from 52:54:00:9d:dd:01), most in 10 s: 54, from 6.09023 s (Cable host1 to switch1 down), most in 1 s: 12 · pass.
- switch2:eth1 · 138 frames (69 from 52:54:00:44:29:01, 69 from 52:54:00:9d:dd:01), most in 10 s: 54, from 6.09024 s (Cable host1 to switch1 down), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.569843 to 29.4672 s, switch2 -0.536803 to 29.5102 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.97161 to 8.99578 s | must ether3 link down | pass | 2026-12-26T11:33:08.546015+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.99578 to 16.0112 s | must ether3 link up | pass | 2026-12-26T11:33:13.546867+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0112 to 21.0274 s | must ether3 link down | pass | 2026-12-26T11:33:20.735567+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0274 to 28.0427 s | must ether3 link up | pass | 2026-12-26T11:33:25.732761+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.179 | test | bond-member-loss started in lab small-mlag |
| -0.607 | state | lab state before the test, try 1: pass |
| -0.570 | switch1 log | script,info networka bond-member-loss start |
| -0.537 | switch2 log | script,info networka bond-member-loss start |
| -0.531 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.269 | state | check before the steps: pass |
| -0.269 | state | Both switches show MLAG connected. pass |
| -0.269 | state | Both switches run with spanning tree off. pass |
| -0.269 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch1:eth2 |
| -0.062 | capture | started at switch2:eth1 |
| -0.062 | capture | started at switch2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.972 | quiet window | clean |
| 3.972 | step | Cable host1 to switch1 down |
| 3.993 | cable | host1:eth1 set down |
| 3.996 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.053 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.092 | switch1 log | interface,info host1 link down |
| 4.816 | switch1 log | interface,info ether3 link down |
| 8.996 | step | Cable host1 to switch1 back |
| 9.008 | cable | host1:eth1 set up |
| 9.011 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.042 | switch1 log | interface,info host1 link up |
| 9.045 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 9.817 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.011 | step | Cable host1 to switch2 down |
| 16.025 | cable | host1:eth2 set down |
| 16.027 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.079 | switch2 log | interface,info host1 link down |
| 17.005 | switch2 log | interface,info ether3 link down |
| 21.027 | step | Cable host1 to switch2 back |
| 21.040 | cable | host1:eth2 set up |
| 21.042 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.139 | switch2 log | interface,info host1 link up |
| 21.205 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 22.003 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.043 | steps | last step ended |
| 28.926 | state | check after the steps: pass |
| 28.926 | state | Both switches show MLAG connected. pass |
| 28.926 | state | Both switches run with spanning tree off. pass |
| 28.926 | state | Both cables of every host are eligible in its LACP bond. pass |
| 28.926 | streams | measurement ended; captures wait for final replies |
| 29.440 | stopped | captures and streams stopped |
| 29.467 | switch1 log | script,info networka bond-member-loss end |
| 29.510 | switch2 log | script,info networka bond-member-loss end |
| 29.511 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
