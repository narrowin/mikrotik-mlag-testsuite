# PASS — access-uplink-member-loss

Disconnect and reconnect the cable between the access switch and the MLAG primary, and measure both host streams.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Primary access uplink cable disconnected | host1:eth1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.211769 s | pass |
| Primary access uplink cable disconnected | host2:bond0 → host1:eth1 | 1 s | 1 at one ping every 100 ms | 0 to 0.207989 s | pass |
| Primary access uplink cable reconnected | host1:eth1 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49608 to 2.70403 s | pass |
| Primary access uplink cable reconnected | host2:bond0 → host1:eth1 | 4 s | 24 at one ping every 100 ms | 2.39201 to 2.60003 s | pass |
| Uplink recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Uplink recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Primary access uplink cable disconnected state** · pass
- The access switch can use its surviving bond member. · pass

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.552 | test | access-uplink-member-loss started in lab medium-mlag |
| -6.041 | state | lab state before the test, try 1: fail |
| -0.810 | state | lab state before the test, try 2: pass |
| -0.782 | access-switch log | script,info networka access-uplink-member-loss start |
| -0.739 | switch1 log | script,info networka access-uplink-member-loss start |
| -0.703 | switch2 log | script,info networka access-uplink-member-loss start |
| -0.701 | switch log | marker 'networka access-uplink-member-loss start' written on access-switch, switch1, switch2 |
| -0.161 | state | check before the steps: pass |
| -0.161 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.161 | state | All three switches run with spanning tree off. pass |
| -0.161 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.161 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.058 | capture | started at access-switch:eth1 |
| -0.058 | capture | started at host1:eth1 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch1:eth2 |
| -0.004 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.826 | quiet window | clean |
| 3.827 | step | Baseline |
| 7.827 | step | Primary access uplink cable disconnected |
| 7.851 | cable | access-switch:eth1 set down |
| 7.851 | cable | access-switch:eth1 down at both ends |
| 7.881 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source |
| 7.897 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 7.937 | switch1 log | interface,info access-switch link down |
| 8.262 | access-switch log | interface,info ether2 link down |
| 8.821 | switch1 log | interface,info ether3 link down |
| 15.875 | state | Primary access uplink cable disconnected pass |
| 15.875 | step | Primary access uplink cable reconnected |
| 15.891 | cable | access-switch:eth1 set up |
| 15.891 | cable | access-switch:eth1 up at both ends |
| 15.967 | switch1 log | interface,info access-switch link up |
| 15.985 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 16.009 | host2-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 16.262 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.831 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 65.891 | step | Uplink recovery |
| 68.891 | steps | last step ended |
| 70.012 | state | check after the steps: pass |
| 70.012 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 70.012 | state | All three switches run with spanning tree off. pass |
| 70.012 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 70.012 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 70.012 | streams | measurement ended; captures wait for final replies |
| 70.529 | stopped | captures and streams stopped |
| 70.565 | access-switch log | script,info networka access-uplink-member-loss end |
| 70.599 | switch1 log | script,info networka access-uplink-member-loss end |
| 70.628 | switch2 log | script,info networka access-uplink-member-loss end |
| 70.629 | switch log | marker 'networka access-uplink-member-loss end' written on access-switch, switch1, switch2 |
