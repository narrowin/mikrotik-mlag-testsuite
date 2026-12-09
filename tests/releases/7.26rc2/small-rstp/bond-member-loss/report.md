# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208012 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.39199 to 2.59898 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208049 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49602 to 2.70303 s | pass |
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
| Whole test | switch1 -1.85688 to 30.6439 s, switch2 -1.8218 to 30.6772 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.90646 to 8.92838 s | must ether3 link down | pass | 2026-12-09T17:38:54.489167+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.92838 to 15.9451 s | must ether3 link up | pass | 2026-12-09T17:38:59.491776+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.9451 to 20.9604 s | must ether3 link down | pass | 2026-12-09T17:39:06.597928+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 20.9604 to 27.976 s | must ether3 link up | pass | 2026-12-09T17:39:11.606896+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -8.097 | test | bond-member-loss started in lab small-mlag-rstp |
| -7.309 | state | lab state before the test, try 1: fail |
| -1.893 | state | lab state before the test, try 2: pass |
| -1.857 | switch1 log | script,info networka bond-member-loss start |
| -1.822 | switch2 log | script,info networka bond-member-loss start |
| -1.818 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.266 | state | check before the steps: pass |
| -0.266 | state | Both switches show MLAG connected. pass |
| -0.266 | state | Both switches run RSTP. pass |
| -0.266 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.266 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.266 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at switch1:eth2 |
| -0.061 | capture | started at switch2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.906 | quiet window | clean |
| 3.906 | step | Cable host1 to switch1 down |
| 3.926 | cable | host1:eth1 set down |
| 3.928 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 3.953 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.017 | switch1 log | interface,info host1 link down |
| 4.128 | switch1 log | interface,info ether3 link down |
| 8.928 | step | Cable host1 to switch1 back |
| 8.942 | cable | host1:eth1 set up |
| 8.945 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 3 ms |
| 8.967 | switch1 log | interface,info host1 link up |
| 8.969 | switch1 log | bridge,stp host1:0  becomes Designated |
| 8.969 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 8.969 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 8.969 | switch1 log | bridge,stp host1:0  learning |
| 8.969 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 8.970 | switch1 log | bridge,stp host1:0  forwarding |
| 9.049 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.599 s, reply absent at source |
| 9.131 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.945 | step | Cable host1 to switch2 down |
| 15.958 | cable | host1:eth2 set down |
| 15.960 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 15.993 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 16.012 | switch2 log | interface,info host1 link down |
| 16.237 | switch2 log | interface,info ether3 link down |
| 20.960 | step | Cable host1 to switch2 back |
| 20.973 | cable | host1:eth2 set up |
| 20.976 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.072 | switch2 log | interface,info host1 link up |
| 21.074 | switch2 log | bridge,stp host1:0  becomes Designated |
| 21.074 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.075 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.075 | switch2 log | bridge,stp host1:0  learning |
| 21.075 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.075 | switch2 log | bridge,stp host1:0  forwarding |
| 21.089 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source |
| 21.246 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.976 | steps | last step ended |
| 30.101 | state | check after the steps: pass |
| 30.101 | state | Both switches show MLAG connected. pass |
| 30.101 | state | Both switches run RSTP. pass |
| 30.101 | state | Both MLAG peers are the RSTP root bridge. pass |
| 30.101 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 30.101 | state | Both cables of every host are eligible in its LACP bond. pass |
| 30.101 | streams | measurement ended; captures wait for final replies |
| 30.614 | stopped | captures and streams stopped |
| 30.644 | switch1 log | script,info networka bond-member-loss end |
| 30.677 | switch2 log | script,info networka bond-member-loss end |
| 30.679 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
