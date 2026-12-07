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
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39201 to 2.60002 s | pass |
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
| Whole test | switch1 -1.84942 to 30.6856 s, switch2 -1.80712 to 30.7128 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 3.99056 to 9.01525 s | must ether3 link down | pass | 2026-12-07T17:26:06.287262+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.01525 to 16.0304 s | must ether3 link up | pass | 2026-12-07T17:26:11.298963+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0304 to 21.0463 s | must ether3 link down | pass | 2026-12-07T17:26:18.365018+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.0463 to 28.0622 s | must ether3 link up | pass | 2026-12-07T17:26:23.363981+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -8.142 | test | bond-member-loss started in lab small-mlag-rstp |
| -7.307 | state | lab state before the test, try 1: fail |
| -1.880 | state | lab state before the test, try 2: pass |
| -1.849 | switch1 log | script,info networka bond-member-loss start |
| -1.807 | switch2 log | script,info networka bond-member-loss start |
| -1.804 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.233 | state | check before the steps: pass |
| -0.233 | state | Both switches show MLAG connected. pass |
| -0.233 | state | Both switches run RSTP. pass |
| -0.233 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.233 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.233 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.078 | capture | started at host1:bond0 |
| -0.078 | capture | started at host1:eth1 |
| -0.078 | capture | started at host1:eth2 |
| -0.078 | capture | started at host2:bond0 |
| -0.078 | capture | started at host3:bond0 |
| -0.078 | capture | started at switch1:eth2 |
| -0.077 | capture | started at switch2:eth2 |
| -0.024 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.021 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.990 | quiet window | clean |
| 3.991 | step | Cable host1 to switch1 down |
| 4.013 | cable | host1:eth1 set down |
| 4.015 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 3 ms |
| 4.055 | switch1 log | interface,info host1 link down |
| 4.726 | switch1 log | interface,info ether3 link down |
| 9.015 | step | Cable host1 to switch1 back |
| 9.028 | cable | host1:eth1 set up |
| 9.030 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.115 | switch1 log | interface,info host1 link up |
| 9.118 | switch1 log | bridge,stp host1:0  becomes Designated |
| 9.118 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 9.118 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 9.118 | switch1 log | bridge,stp host1:0  learning |
| 9.118 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 9.118 | switch1 log | bridge,stp host1:0  forwarding |
| 9.737 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.030 | step | Cable host1 to switch2 down |
| 16.044 | cable | host1:eth2 set down |
| 16.046 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.055 | switch2 log | interface,info host1 link down |
| 16.059 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 16.803 | switch2 log | interface,info ether3 link down |
| 21.046 | step | Cable host1 to switch2 back |
| 21.060 | cable | host1:eth2 set up |
| 21.062 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.115 | switch2 log | interface,info host1 link up |
| 21.118 | switch2 log | bridge,stp host1:0  becomes Designated |
| 21.118 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.118 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.118 | switch2 log | bridge,stp host1:0  learning |
| 21.118 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.118 | switch2 log | bridge,stp host1:0  forwarding |
| 21.215 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source |
| 21.802 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.062 | steps | last step ended |
| 30.150 | state | check after the steps: pass |
| 30.150 | state | Both switches show MLAG connected. pass |
| 30.150 | state | Both switches run RSTP. pass |
| 30.150 | state | Both MLAG peers are the RSTP root bridge. pass |
| 30.150 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 30.150 | state | Both cables of every host are eligible in its LACP bond. pass |
| 30.150 | streams | measurement ended; captures wait for final replies |
| 30.663 | stopped | captures and streams stopped |
| 30.686 | switch1 log | script,info networka bond-member-loss end |
| 30.713 | switch2 log | script,info networka bond-member-loss end |
| 30.716 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
