# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The two streams from host2 to host3 cross neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208024 s | pass |
| Cable host1 to switch1 down | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.60004 to 2.808 s | pass |
| Cable host1 to switch1 back | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207051 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39205 to 2.59902 s | pass |
| Cable host1 to switch2 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 144 frames (72 from 52:54:00:24:49:01, 72 from 52:54:00:ed:a6:01), most in 10 s: 56, from 8.07033 s (Cable host1 to switch1 down), most in 1 s: 14 · pass.
- switch2:eth1 · 144 frames (72 from 52:54:00:24:49:01, 72 from 52:54:00:ed:a6:01), most in 10 s: 56, from 8.07032 s (Cable host1 to switch1 down), most in 1 s: 14 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.510564 to 29.612 s, switch2 -0.476362 to 29.656 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 4.12434 to 9.15013 s | must ether3 link down | pass | 2026-12-26T12:42:51.652814+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.15013 to 16.1661 s | must ether3 link up | pass | 2026-12-26T12:42:56.647838+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.1661 to 21.1821 s | must ether3 link down | pass | 2026-12-26T12:43:04.391944+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.1821 to 28.198 s | must ether3 link up | pass | 2026-12-26T12:43:09.406156+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.119 | test | bond-member-loss started in lab small-mlag |
| -0.551 | state | lab state before the test, try 1: pass |
| -0.511 | switch1 log | script,info networka bond-member-loss start |
| -0.476 | switch2 log | script,info networka bond-member-loss start |
| -0.475 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.224 | state | check before the steps: pass |
| -0.224 | state | Both switches show MLAG connected. pass |
| -0.224 | state | Both switches run with spanning tree off. pass |
| -0.224 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:via-switch1 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch1:eth2 |
| -0.065 | capture | started at switch2:eth1 |
| -0.065 | capture | started at switch2:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.008 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.124 | quiet window | clean |
| 4.124 | step | Cable host1 to switch1 down |
| 4.147 | cable | host1:eth1 set down |
| 4.150 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.156 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.167 | switch1 log | interface,info ether3 link down |
| 4.176 | switch1 log | interface,info host1 link down |
| 9.150 | step | Cable host1 to switch1 back |
| 9.162 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 9.163 | cable | host1:eth1 set up |
| 9.166 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.236 | switch1 log | interface,info host1 link up |
| 9.252 | host1-to-host3 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source |
| 16.166 | step | Cable host1 to switch2 down |
| 16.179 | cable | host1:eth2 set down |
| 16.182 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.213 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 16.257 | switch2 log | interface,info host1 link down |
| 16.907 | switch2 log | interface,info ether3 link down |
| 21.182 | step | Cable host1 to switch2 back |
| 21.195 | cable | host1:eth2 set up |
| 21.198 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.207 | switch2 log | interface,info host1 link up |
| 21.308 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.599 s, reply absent at source |
| 21.921 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.198 | steps | last step ended |
| 29.073 | state | check after the steps: pass |
| 29.073 | state | Both switches show MLAG connected. pass |
| 29.073 | state | Both switches run with spanning tree off. pass |
| 29.073 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.073 | streams | measurement ended; captures wait for final replies |
| 29.585 | stopped | captures and streams stopped |
| 29.612 | switch1 log | script,info networka bond-member-loss end |
| 29.656 | switch2 log | script,info networka bond-member-loss end |
| 29.661 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
