# PASS — access-uplink-member-loss

Disconnect and reconnect the cable between the access switch and the MLAG primary, and measure all four host streams.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Primary access uplink cable disconnected | host1:eth1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208151 s | pass |
| Primary access uplink cable disconnected | host2:bond0 → host1:eth1 | 1 s | 1 at one ping every 100 ms | 0 to 0.208001 s | pass |
| Primary access uplink cable disconnected | host1:via-switch1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207996 s | pass |
| Primary access uplink cable disconnected | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Primary access uplink cable reconnected | host1:eth1 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49602 to 2.70402 s | pass |
| Primary access uplink cable reconnected | host2:bond0 → host1:eth1 | 4 s | 24 at one ping every 100 ms | 2.39196 to 2.6 s | pass |
| Primary access uplink cable reconnected | host1:via-switch1 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39114 to 2.60002 s | pass |
| Primary access uplink cable reconnected | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Uplink recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Uplink recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Uplink recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Uplink recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Primary access uplink cable disconnected state** · pass
- The access switch can use its surviving bond member. · pass

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.366 | test | access-uplink-member-loss started in lab medium-mlag |
| -0.862 | state | lab state before the test, try 1: pass |
| -0.836 | access-switch log | script,info networka access-uplink-member-loss start |
| -0.792 | switch1 log | script,info networka access-uplink-member-loss start |
| -0.747 | switch2 log | script,info networka access-uplink-member-loss start |
| -0.743 | switch log | marker 'networka access-uplink-member-loss start' written on access-switch, switch1, switch2 |
| -0.216 | state | check before the steps: pass |
| -0.216 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.216 | state | All three switches run with spanning tree off. pass |
| -0.216 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.216 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.062 | capture | started at access-switch:eth1 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:via-switch1 |
| -0.062 | capture | started at host1:via-switch2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at switch1:eth2 |
| -0.009 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.001 | quiet window | clean |
| 4.002 | step | Baseline |
| 8.002 | step | Primary access uplink cable disconnected |
| 8.025 | cable | access-switch:eth1 set down |
| 8.025 | cable | access-switch:eth1 down at both ends |
| 8.100 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.104 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.104 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.115 | switch1 log | interface,info access-switch link down |
| 8.410 | switch1 log | interface,info ether3 link down |
| 8.738 | access-switch log | interface,info ether2 link down |
| 16.049 | state | Primary access uplink cable disconnected pass |
| 16.049 | step | Primary access uplink cable reconnected |
| 16.065 | cable | access-switch:eth1 set up |
| 16.065 | cable | access-switch:eth1 up at both ends |
| 16.145 | switch1 log | interface,info access-switch link up |
| 16.212 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 16.220 | host2-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 16.221 | host1-via-switch1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.391 to 2.6 s, reply absent at source |
| 16.420 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.745 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 66.065 | step | Uplink recovery |
| 69.065 | steps | last step ended |
| 70.185 | state | check after the steps: pass |
| 70.185 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 70.185 | state | All three switches run with spanning tree off. pass |
| 70.185 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 70.185 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 70.185 | streams | measurement ended; captures wait for final replies |
| 70.702 | stopped | captures and streams stopped |
| 70.731 | access-switch log | script,info networka access-uplink-member-loss end |
| 70.760 | switch1 log | script,info networka access-uplink-member-loss end |
| 70.787 | switch2 log | script,info networka access-uplink-member-loss end |
| 70.789 | switch log | marker 'networka access-uplink-member-loss end' written on access-switch, switch1, switch2 |
