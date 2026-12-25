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
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.49602 to 2.70403 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.60001 to 2.809 s | pass |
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
| Whole test | switch1 -0.632334 to 29.5261 s, switch2 -0.595934 to 29.554 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.89683 to 8.91909 s | must ether3 link down | pass | 2026-12-25T04:31:03.416447+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.91909 to 15.934 s | must ether3 link up | pass | 2026-12-25T04:31:08.425134+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.934 to 20.9485 s | must ether3 link down | pass | 2026-12-25T04:31:15.245207+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 20.9485 to 27.9629 s | must ether3 link up | pass | 2026-12-25T04:31:20.241256+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.472 | test | bond-member-loss started in lab small-mlag-rstp |
| -0.666 | state | lab state before the test, try 1: pass |
| -0.632 | switch1 log | script,info networka bond-member-loss start |
| -0.596 | switch2 log | script,info networka bond-member-loss start |
| -0.591 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.165 | state | check before the steps: pass |
| -0.165 | state | Both switches show MLAG connected. pass |
| -0.165 | state | Both switches run RSTP. pass |
| -0.165 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.165 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.165 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at switch1:eth2 |
| -0.061 | capture | started at switch2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.897 | quiet window | clean |
| 3.897 | step | Cable host1 to switch1 down |
| 3.916 | cable | host1:eth1 set down |
| 3.919 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 3.922 | switch1 log | interface,info host1 link down |
| 3.925 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.925 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 3.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 4.605 | switch1 log | interface,info ether3 link down |
| 8.919 | step | Cable host1 to switch1 back |
| 8.931 | cable | host1:eth1 set up |
| 8.934 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 8.982 | switch1 log | interface,info host1 link up |
| 8.984 | switch1 log | bridge,stp host1:0  becomes Designated |
| 8.984 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 8.984 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 8.984 | switch1 log | bridge,stp host1:0  learning |
| 8.984 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 8.984 | switch1 log | bridge,stp host1:0  forwarding |
| 9.045 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 9.614 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.934 | step | Cable host1 to switch2 down |
| 15.946 | cable | host1:eth2 set down |
| 15.948 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.009 | switch2 log | interface,info host1 link down |
| 16.434 | switch2 log | interface,info ether3 link down |
| 20.949 | step | Cable host1 to switch2 back |
| 20.960 | cable | host1:eth2 set up |
| 20.963 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.069 | switch2 log | interface,info host1 link up |
| 21.071 | switch2 log | bridge,stp host1:0  becomes Designated |
| 21.071 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.071 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.071 | switch2 log | bridge,stp host1:0  learning |
| 21.071 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.071 | switch2 log | bridge,stp host1:0  forwarding |
| 21.109 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.809 s, reply absent at source |
| 21.430 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.963 | steps | last step ended |
| 28.980 | state | check after the steps: pass |
| 28.980 | state | Both switches show MLAG connected. pass |
| 28.980 | state | Both switches run RSTP. pass |
| 28.980 | state | Both MLAG peers are the RSTP root bridge. pass |
| 28.980 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 28.980 | state | Both cables of every host are eligible in its LACP bond. pass |
| 28.980 | streams | measurement ended; captures wait for final replies |
| 29.489 | stopped | captures and streams stopped |
| 29.526 | switch1 log | script,info networka bond-member-loss end |
| 29.554 | switch2 log | script,info networka bond-member-loss end |
| 29.554 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
