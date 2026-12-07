# PASS — access-uplink-member-loss

Disconnect and reconnect the cable between the access switch and the MLAG primary, and measure both host streams.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Primary access uplink cable disconnected | host1:eth1 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Primary access uplink cable disconnected | host2:bond0 → host1:eth1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Primary access uplink cable reconnected | host1:eth1 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.6 to 2.80701 s | pass |
| Primary access uplink cable reconnected | host2:bond0 → host1:eth1 | 4 s | 27 at one ping every 100 ms | 2.70402 to 2.91201 s | pass |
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
| -6.507 | test | access-uplink-member-loss started in lab medium-mlag |
| -5.988 | state | lab state before the test, try 1: fail |
| -0.758 | state | lab state before the test, try 2: pass |
| -0.733 | access-switch log | script,info networka access-uplink-member-loss start |
| -0.677 | switch1 log | script,info networka access-uplink-member-loss start |
| -0.647 | switch2 log | script,info networka access-uplink-member-loss start |
| -0.643 | switch log | marker 'networka access-uplink-member-loss start' written on access-switch, switch1, switch2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.117 | state | All three switches run with spanning tree off. pass |
| -0.117 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.117 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host2:bond0 |
| -0.064 | capture | started at switch1:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.835 | quiet window | clean |
| 3.835 | step | Baseline |
| 7.835 | step | Primary access uplink cable disconnected |
| 7.862 | cable | access-switch:eth1 set down |
| 7.862 | cable | access-switch:eth1 down at both ends |
| 7.878 | switch1 log | interface,info access-switch link down |
| 8.029 | switch1 log | interface,info ether3 link down |
| 8.682 | access-switch log | interface,info ether2 link down |
| 15.886 | state | Primary access uplink cable disconnected pass |
| 15.886 | step | Primary access uplink cable reconnected |
| 15.904 | cable | access-switch:eth1 set up |
| 15.904 | cable | access-switch:eth1 up at both ends |
| 15.908 | switch1 log | interface,info access-switch link up |
| 15.915 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination |
| 16.011 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, reply absent at source |
| 16.038 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.682 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 65.904 | step | Uplink recovery |
| 68.904 | steps | last step ended |
| 70.016 | state | check after the steps: pass |
| 70.016 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 70.016 | state | All three switches run with spanning tree off. pass |
| 70.016 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 70.016 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 70.016 | streams | measurement ended; captures wait for final replies |
| 70.529 | stopped | captures and streams stopped |
| 70.560 | access-switch log | script,info networka access-uplink-member-loss end |
| 70.591 | switch1 log | script,info networka access-uplink-member-loss end |
| 70.618 | switch2 log | script,info networka access-uplink-member-loss end |
| 70.622 | switch log | marker 'networka access-uplink-member-loss end' written on access-switch, switch1, switch2 |
