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
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.39201 to 2.60001 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207991 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49601 to 2.70399 s | pass |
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
- switch1:eth1 · 142 frames (71 from 52:54:00:e4:6e:01, 71 from 52:54:00:fc:a5:01), most in 10 s: 54, from 7.44977 s (Cable host1 to switch1 down), most in 1 s: 14 · pass.
- switch2:eth1 · 142 frames (71 from 52:54:00:e4:6e:01, 71 from 52:54:00:fc:a5:01), most in 10 s: 54, from 7.44976 s (Cable host1 to switch1 down), most in 1 s: 14 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.600235 to 29.6125 s, switch2 -0.560265 to 29.6362 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.98577 to 9.01409 s | must ether3 link down | pass | 2026-12-26T11:33:13.706959+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.01409 to 16.0329 s | must ether3 link up | pass | 2026-12-26T11:33:18.704469+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0329 to 21.0515 s | must ether3 link down | pass | 2026-12-26T11:33:26.260044+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0515 to 28.0705 s | must ether3 link up | pass | 2026-12-26T11:33:31.265571+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.504 | test | bond-member-loss started in lab small-mlag-rstp |
| -0.633 | state | lab state before the test, try 1: pass |
| -0.600 | switch1 log | script,info networka bond-member-loss start |
| -0.560 | switch2 log | script,info networka bond-member-loss start |
| -0.557 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | Both switches show MLAG connected. pass |
| -0.120 | state | Both switches run RSTP. pass |
| -0.120 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.120 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch1:eth2 |
| -0.063 | capture | started at switch2:eth1 |
| -0.063 | capture | started at switch2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.986 | quiet window | clean |
| 3.986 | step | Cable host1 to switch1 down |
| 4.011 | cable | host1:eth1 set down |
| 4.014 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.041 | switch1 log | interface,info ether3 link down |
| 4.043 | switch1 log | interface,info host1 link down |
| 9.014 | step | Cable host1 to switch1 back |
| 9.030 | cable | host1:eth1 set up |
| 9.033 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 9.039 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 9.103 | switch1 log | interface,info host1 link up |
| 9.105 | switch1 log | bridge,stp host1:0  becomes Designated |
| 9.105 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 9.105 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 9.105 | switch1 log | bridge,stp host1:0  learning |
| 9.105 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 9.106 | switch1 log | bridge,stp host1:0  forwarding |
| 9.148 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 16.033 | step | Cable host1 to switch2 down |
| 16.049 | cable | host1:eth2 set down |
| 16.051 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 3 ms |
| 16.117 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.147 | switch2 log | interface,info host1 link down |
| 16.594 | switch2 log | interface,info ether3 link down |
| 21.052 | step | Cable host1 to switch2 back |
| 21.068 | cable | host1:eth2 set up |
| 21.070 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 3 ms |
| 21.097 | switch2 log | interface,info host1 link up |
| 21.099 | switch2 log | bridge,stp host1:0  becomes Designated |
| 21.099 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.099 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.099 | switch2 log | bridge,stp host1:0  learning |
| 21.099 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.100 | switch2 log | bridge,stp host1:0  forwarding |
| 21.108 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source, request absent at destination |
| 21.600 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.071 | steps | last step ended |
| 29.075 | state | check after the steps: pass |
| 29.075 | state | Both switches show MLAG connected. pass |
| 29.075 | state | Both switches run RSTP. pass |
| 29.075 | state | Both MLAG peers are the RSTP root bridge. pass |
| 29.075 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 29.075 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.075 | streams | measurement ended; captures wait for final replies |
| 29.588 | stopped | captures and streams stopped |
| 29.612 | switch1 log | script,info networka bond-member-loss end |
| 29.636 | switch2 log | script,info networka bond-member-loss end |
| 29.639 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
