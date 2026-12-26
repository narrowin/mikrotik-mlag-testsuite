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
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.59997 to 2.80704 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208015 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49511 to 2.70404 s | pass |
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
- switch1:eth1 · 144 frames (72 from 52:54:00:22:84:01, 72 from 52:54:00:c8:f3:01), most in 10 s: 58, from 15.7888 s (Cable host1 to switch1 back), most in 1 s: 16 · pass.
- switch2:eth1 · 144 frames (72 from 52:54:00:22:84:01, 72 from 52:54:00:c8:f3:01), most in 10 s: 58, from 15.7888 s (Cable host1 to switch1 back), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.677924 to 29.5478 s, switch2 -0.634907 to 29.596 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.89425 to 8.91424 s | must ether3 link down | pass | 2026-12-26T12:28:32.925681+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.91424 to 15.9277 s | must ether3 link up | pass | 2026-12-26T12:28:37.929088+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.9277 to 20.9413 s | must ether3 link down | pass | 2026-12-26T12:28:45.518355+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 20.9413 to 27.9545 s | must ether3 link up | pass | 2026-12-26T12:28:50.518200+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.490 | test | bond-member-loss started in lab small-mlag-rstp |
| -0.708 | state | lab state before the test, try 1: pass |
| -0.678 | switch1 log | script,info networka bond-member-loss start |
| -0.635 | switch2 log | script,info networka bond-member-loss start |
| -0.632 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.215 | state | check before the steps: pass |
| -0.215 | state | Both switches show MLAG connected. pass |
| -0.215 | state | Both switches run RSTP. pass |
| -0.215 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.215 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.215 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host1:eth1 |
| -0.059 | capture | started at host1:eth2 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host3:bond0 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch1:eth2 |
| -0.059 | capture | started at switch2:eth1 |
| -0.059 | capture | started at switch2:eth2 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.894 | quiet window | clean |
| 3.894 | step | Cable host1 to switch1 down |
| 3.912 | cable | host1:eth1 set down |
| 3.914 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 3.916 | switch1 log | interface,info host1 link down |
| 4.017 | switch1 log | interface,info ether3 link down |
| 8.914 | step | Cable host1 to switch1 back |
| 8.926 | cable | host1:eth1 set up |
| 8.927 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 8.976 | switch1 log | interface,info host1 link up |
| 8.978 | switch1 log | bridge,stp host1:0  becomes Designated |
| 8.978 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 8.978 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 8.978 | switch1 log | bridge,stp host1:0  learning |
| 8.978 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 8.978 | switch1 log | bridge,stp host1:0  forwarding |
| 9.021 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 9.044 | host1-to-host3 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, reply absent at source |
| 15.928 | step | Cable host1 to switch2 down |
| 15.939 | cable | host1:eth2 set down |
| 15.941 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.013 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.014 | switch2 log | interface,info host1 link down |
| 16.610 | switch2 log | interface,info ether3 link down |
| 20.941 | step | Cable host1 to switch2 back |
| 20.952 | cable | host1:eth2 set up |
| 20.954 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 20.964 | switch2 log | interface,info host1 link up |
| 20.966 | switch2 log | bridge,stp host1:0  becomes Designated |
| 20.966 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 20.966 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 20.966 | switch2 log | bridge,stp host1:0  learning |
| 20.966 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 20.966 | switch2 log | bridge,stp host1:0  forwarding |
| 21.005 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, reply absent at source, request absent at destination |
| 21.610 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.954 | steps | last step ended |
| 28.995 | state | check after the steps: pass |
| 28.995 | state | Both switches show MLAG connected. pass |
| 28.995 | state | Both switches run RSTP. pass |
| 28.995 | state | Both MLAG peers are the RSTP root bridge. pass |
| 28.995 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 28.995 | state | Both cables of every host are eligible in its LACP bond. pass |
| 28.995 | streams | measurement ended; captures wait for final replies |
| 29.514 | stopped | captures and streams stopped |
| 29.548 | switch1 log | script,info networka bond-member-loss end |
| 29.596 | switch2 log | script,info networka bond-member-loss end |
| 29.600 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
