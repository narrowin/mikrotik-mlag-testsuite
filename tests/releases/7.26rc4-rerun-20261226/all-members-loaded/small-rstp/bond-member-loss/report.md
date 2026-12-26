# PASS — bond-member-loss

Check that host1 stays reachable when each of its two cables goes down and comes back. The two streams from host2 to host3 cross neither cable and must continue throughout.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Cable host1 to switch1 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host1:bond0 → host3:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 down | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch1 back | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.49602 to 2.704 s | pass |
| Cable host1 to switch1 back | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 down | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable host1 to switch2 back | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39202 to 2.59903 s | pass |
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
- switch1:eth1 · 148 frames (74 from 52:54:00:2c:cf:01, 74 from 52:54:00:99:1b:01), most in 10 s: 58, from 11.1928 s (Cable host1 to switch1 back), most in 1 s: 12 · pass.
- switch2:eth1 · 148 frames (74 from 52:54:00:2c:cf:01, 74 from 52:54:00:99:1b:01), most in 10 s: 58, from 11.1928 s (Cable host1 to switch1 back), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.644307 to 29.6874 s, switch2 -0.607724 to 29.7305 s | must\_not heartbeat timeout | pass | not logged |
| Cable host1 to switch1 down | switch1 4.04889 to 9.07311 s | must ether3 link down | pass | 2026-12-26T12:42:52.945344+00:00 switch1 interface,info ether3 link down |
| Cable host1 to switch1 back | switch1 9.07311 to 16.0886 s | must ether3 link up | pass | 2026-12-26T12:42:57.944774+00:00 switch1 interface,info ether3 link up (speed 10G, full duplex) |
| Cable host1 to switch2 down | switch2 16.0886 to 21.1039 s | must ether3 link down | pass | 2026-12-26T12:43:04.978877+00:00 switch2 interface,info ether3 link down |
| Cable host1 to switch2 back | switch2 21.1039 to 28.1193 s | must ether3 link up | pass | 2026-12-26T12:43:09.979610+00:00 switch2 interface,info ether3 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.496 | test | bond-member-loss started in lab small-mlag-rstp |
| -0.677 | state | lab state before the test, try 1: pass |
| -0.644 | switch1 log | script,info networka bond-member-loss start |
| -0.608 | switch2 log | script,info networka bond-member-loss start |
| -0.601 | switch log | marker 'networka bond-member-loss start' written on switch1, switch2 |
| -0.172 | state | check before the steps: pass |
| -0.172 | state | Both switches show MLAG connected. pass |
| -0.172 | state | Both switches run RSTP. pass |
| -0.172 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.172 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.172 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:eth2 |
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
| 4.049 | quiet window | clean |
| 4.049 | step | Cable host1 to switch1 down |
| 4.070 | cable | host1:eth1 set down |
| 4.073 | cable | host1:eth1 down at both ends, seen at host1:eth1 after 2 ms |
| 4.118 | switch1 log | interface,info host1 link down |
| 4.401 | switch1 log | interface,info ether3 link down |
| 9.073 | step | Cable host1 to switch1 back |
| 9.086 | cable | host1:eth1 set up |
| 9.088 | cable | host1:eth1 up at both ends, seen at host1:eth1 after 2 ms |
| 9.179 | switch1 log | interface,info host1 link up |
| 9.180 | switch1 log | bridge,stp host1:0  becomes Designated |
| 9.180 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 9.180 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 9.180 | switch1 log | bridge,stp host1:0  learning |
| 9.180 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 9.180 | switch1 log | bridge,stp host1:0  forwarding |
| 9.252 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 9.400 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.089 | step | Cable host1 to switch2 down |
| 16.101 | cable | host1:eth2 set down |
| 16.104 | cable | host1:eth2 down at both ends, seen at host1:eth2 after 2 ms |
| 16.110 | switch2 log | interface,info host1 link down |
| 16.434 | switch2 log | interface,info ether3 link down |
| 21.104 | step | Cable host1 to switch2 back |
| 21.117 | cable | host1:eth2 set up |
| 21.119 | cable | host1:eth2 up at both ends, seen at host1:eth2 after 2 ms |
| 21.170 | switch2 log | interface,info host1 link up |
| 21.172 | switch2 log | bridge,stp host1:0  becomes Designated |
| 21.172 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.172 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.172 | switch2 log | bridge,stp host1:0  learning |
| 21.172 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.172 | switch2 log | bridge,stp host1:0  forwarding |
| 21.212 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.599 s, reply absent at source |
| 21.435 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.119 | steps | last step ended |
| 29.150 | state | check after the steps: pass |
| 29.150 | state | Both switches show MLAG connected. pass |
| 29.150 | state | Both switches run RSTP. pass |
| 29.150 | state | Both MLAG peers are the RSTP root bridge. pass |
| 29.150 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 29.150 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.150 | streams | measurement ended; captures wait for final replies |
| 29.663 | stopped | captures and streams stopped |
| 29.687 | switch1 log | script,info networka bond-member-loss end |
| 29.731 | switch2 log | script,info networka bond-member-loss end |
| 29.733 | switch log | marker 'networka bond-member-loss end' written on switch1, switch2 |
