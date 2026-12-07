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
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.392 to 2.60002 s | pass |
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
| Whole test | switch1 -1.85545 to 30.6779 s, switch2 -1.8149 to 30.7019 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.93717 to 8.96037 s | must ether3 link down | pass | 2026-12-07T21:06:00.765567+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 8.96037 to 15.9755 s | must ether3 link up | pass | 2026-12-07T21:06:05.767612+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 15.9755 to 20.9909 s | must ether3 link down | pass | 2026-12-07T21:06:12.727432+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 20.9909 to 28.0078 s | must ether3 link up | pass | 2026-12-07T21:06:17.749278+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -8.095 | test | bond-member-loss started in lab small-mlag-rstp |
| -7.326 | state | lab state before the test, try 1: fail |
| -1.887 | state | lab state before the test, try 2: pass |
| -1.855 | switch1 log | script,info networka bond-member-loss start |
| -1.815 | switch2 log | script,info networka bond-member-loss start |
| -1.812 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.268 | state | check before the steps: pass |
| -0.268 | state | Both switches show MLAG connected. pass |
| -0.268 | state | Both switches run RSTP. pass |
| -0.268 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.268 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.268 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.113 | capture | started at host2:bond0 |
| -0.113 | capture | started at host3:bond0 |
| -0.113 | capture | started at switch1:eth2 |
| -0.113 | capture | started at switch2:eth2 |
| -0.062 | capture | started at host1:bond0 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.937 | quiet window | clean |
| 3.937 | step | Cable host1 to switch1 down |
| 3.958 | cable | host1:eth1 set down |
| 3.960 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.009 | switch1 log | interface,info host1 link down |
| 4.161 | switch1 log | interface,info ether3 link down |
| 8.960 | step | Cable host1 to switch1 back |
| 8.973 | cable | host1:eth1 set up |
| 8.975 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.069 | switch1 log | interface,info host1 link up |
| 9.072 | switch1 log | bridge,stp host1:0  becomes Designated |
| 9.072 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 9.072 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 9.072 | switch1 log | bridge,stp host1:0  learning |
| 9.072 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 9.072 | switch1 log | bridge,stp host1:0  forwarding |
| 9.163 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.975 | step | Cable host1 to switch2 down |
| 15.988 | cable | host1:eth2 set down |
| 15.991 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.001 | switch2 log | interface,info host1 link down |
| 16.122 | switch2 log | interface,info ether3 link down |
| 20.991 | step | Cable host1 to switch2 back |
| 21.005 | cable | host1:eth2 set up |
| 21.008 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 3 ms |
| 21.062 | switch2 log | interface,info host1 link up |
| 21.064 | switch2 log | bridge,stp host1:0  becomes Designated |
| 21.064 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.064 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.064 | switch2 log | bridge,stp host1:0  learning |
| 21.064 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.064 | switch2 log | bridge,stp host1:0  forwarding |
| 21.113 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 21.144 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.008 | steps | last step ended |
| 30.125 | state | check after the steps: pass |
| 30.125 | state | Both switches show MLAG connected. pass |
| 30.125 | state | Both switches run RSTP. pass |
| 30.125 | state | Both MLAG peers are the RSTP root bridge. pass |
| 30.125 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 30.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| 30.125 | streams | measurement ended; captures wait for final replies |
| 30.637 | stopped | captures and streams stopped |
| 30.678 | switch1 log | script,info networka bond-member-loss end |
| 30.702 | switch2 log | script,info networka bond-member-loss end |
| 30.702 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
