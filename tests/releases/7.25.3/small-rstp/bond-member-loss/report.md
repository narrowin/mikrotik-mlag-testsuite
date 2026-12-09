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
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.496 to 2.70404 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208012 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39203 to 2.60003 s | pass |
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
| Whole test | switch1 -1.84233 to 30.6682 s, switch2 -1.81404 to 30.6996 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.94984 to 8.97368 s | must ether3 link down | pass | 2026-12-09T18:57:41.936724+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.97368 to 15.9886 s | must ether3 link up | pass | 2026-12-09T18:57:46.937358+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.9886 to 21.0042 s | must ether3 link down | pass | 2026-12-09T18:57:53.769280+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0042 to 28.0201 s | must ether3 link up | pass | 2026-12-09T18:57:58.779302+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.673 | test | bond-member-loss started in lab small-mlag-rstp |
| -1.870 | state | lab state before the test, try 1: pass |
| -1.842 | switch1 log | script,info networka bond-member-loss start |
| -1.814 | switch2 log | script,info networka bond-member-loss start |
| -1.810 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.346 | state | check before the steps: pass |
| -0.346 | state | Both switches show MLAG connected. pass |
| -0.346 | state | Both switches run RSTP. pass |
| -0.346 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.346 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.346 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.091 | capture | started at host1:bond0 |
| -0.091 | capture | started at host1:eth1 |
| -0.091 | capture | started at host1:eth2 |
| -0.091 | capture | started at host2:bond0 |
| -0.091 | capture | started at host3:bond0 |
| -0.091 | capture | started at switch1:eth2 |
| -0.090 | capture | started at switch2:eth2 |
| -0.037 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.034 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.031 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.950 | quiet window | clean |
| 3.950 | step | Cable host1 to switch1 down |
| 3.971 | cable | host1:eth1 set down |
| 3.973 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.041 | switch1 log | interface,info host1 link down |
| 4.536 | switch1 log | interface,info ether3 link down |
| 8.974 | step | Cable host1 to switch1 back |
| 8.986 | cable | host1:eth1 set up |
| 8.988 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 8.991 | switch1 log | interface,info host1 link up |
| 8.993 | switch1 log | bridge,stp host1:0  becomes Designated |
| 8.993 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 8.993 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 8.993 | switch1 log | bridge,stp host1:0  learning |
| 8.993 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 8.994 | switch1 log | bridge,stp host1:0  forwarding |
| 9.048 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 9.537 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.989 | step | Cable host1 to switch2 down |
| 16.002 | cable | host1:eth2 set down |
| 16.004 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.008 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.023 | switch2 log | interface,info host1 link down |
| 16.369 | switch2 log | interface,info ether3 link down |
| 21.004 | step | Cable host1 to switch2 back |
| 21.017 | cable | host1:eth2 set up |
| 21.020 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.083 | switch2 log | interface,info host1 link up |
| 21.086 | switch2 log | bridge,stp host1:0  becomes Designated |
| 21.086 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.086 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.086 | switch2 log | bridge,stp host1:0  learning |
| 21.086 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.086 | switch2 log | bridge,stp host1:0  forwarding |
| 21.104 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source, request absent at destination |
| 21.379 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.020 | steps | last step ended |
| 30.131 | state | check after the steps: pass |
| 30.131 | state | Both switches show MLAG connected. pass |
| 30.131 | state | Both switches run RSTP. pass |
| 30.131 | state | Both MLAG peers are the RSTP root bridge. pass |
| 30.131 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 30.131 | state | Both cables of every host are eligible in its LACP bond. pass |
| 30.131 | streams | measurement ended; captures wait for final replies |
| 30.645 | stopped | captures and streams stopped |
| 30.668 | switch1 log | script,info networka bond-member-loss end |
| 30.700 | switch2 log | script,info networka bond-member-loss end |
| 30.705 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
