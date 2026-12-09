# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The stream from host2 to host3 crosses neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.20705 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.49601 to 2.70304 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49604 to 2.70403 s | pass |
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
| Whole test | switch1 -1.70869 to 30.722 s, switch2 -1.65901 to 30.7589 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.98143 to 9.00587 s | must ether3 link down | pass | 2026-12-09T18:46:05.989128+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.00587 to 16.0212 s | must ether3 link up | pass | 2026-12-09T18:46:10.990462+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0212 to 21.0368 s | must ether3 link down | pass | 2026-12-09T18:46:18.590520+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0368 to 28.0521 s | must ether3 link up | pass | 2026-12-09T18:46:23.600425+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.631 | test | bond-member-loss started in lab small-mlag-rstp |
| -1.745 | state | lab state before the test, try 1: pass |
| -1.709 | switch1 log | script,info networka bond-member-loss start |
| -1.659 | switch2 log | script,info networka bond-member-loss start |
| -1.658 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.174 | state | check before the steps: pass |
| -0.174 | state | Both switches show MLAG connected. pass |
| -0.174 | state | Both switches run RSTP. pass |
| -0.174 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.174 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.174 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:eth2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host3:bond0 |
| -0.069 | capture | started at switch1:eth2 |
| -0.069 | capture | started at switch2:eth2 |
| -0.016 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.013 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.010 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.981 | quiet window | clean |
| 3.981 | step | Cable host1 to switch1 down |
| 4.003 | cable | host1:eth1 set down |
| 4.006 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.048 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 4.103 | switch1 log | interface,info host1 link down |
| 4.256 | switch1 log | interface,info ether3 link down |
| 9.006 | step | Cable host1 to switch1 back |
| 9.019 | cable | host1:eth1 set up |
| 9.021 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.053 | switch1 log | interface,info host1 link up |
| 9.055 | switch1 log | bridge,stp host1:0  becomes Designated |
| 9.055 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 9.056 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 9.056 | switch1 log | bridge,stp host1:0  learning |
| 9.056 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 9.056 | switch1 log | bridge,stp host1:0  forwarding |
| 9.144 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source |
| 9.257 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.021 | step | Cable host1 to switch2 down |
| 16.034 | cable | host1:eth2 set down |
| 16.037 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.060 | switch2 log | interface,info host1 link down |
| 16.857 | switch2 log | interface,info ether3 link down |
| 21.037 | step | Cable host1 to switch2 back |
| 21.050 | cable | host1:eth2 set up |
| 21.052 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.120 | switch2 log | interface,info host1 link up |
| 21.123 | switch2 log | bridge,stp host1:0  becomes Designated |
| 21.123 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.123 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.123 | switch2 log | bridge,stp host1:0  learning |
| 21.123 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.123 | switch2 log | bridge,stp host1:0  forwarding |
| 21.200 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 21.867 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.052 | steps | last step ended |
| 30.179 | state | check after the steps: pass |
| 30.179 | state | Both switches show MLAG connected. pass |
| 30.179 | state | Both switches run RSTP. pass |
| 30.179 | state | Both MLAG peers are the RSTP root bridge. pass |
| 30.179 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 30.179 | state | Both cables of every host are eligible in its LACP bond. pass |
| 30.179 | streams | measurement ended; captures wait for final replies |
| 30.689 | stopped | captures and streams stopped |
| 30.722 | switch1 log | script,info networka bond-member-loss end |
| 30.759 | switch2 log | script,info networka bond-member-loss end |
| 30.765 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
