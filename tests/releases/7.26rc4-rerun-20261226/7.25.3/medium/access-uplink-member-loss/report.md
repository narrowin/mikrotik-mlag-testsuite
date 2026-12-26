# PASS — access-uplink-member-loss

Disconnect and reconnect the cable between the access switch and the MLAG primary, and measure all four host streams.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Primary access uplink cable disconnected | host1:eth1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208016 s | pass |
| Primary access uplink cable disconnected | host2:bond0 → host1:eth1 | 1 s | 1 at one ping every 100 ms | 0 to 0.20802 s | pass |
| Primary access uplink cable disconnected | host1:via-switch1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208019 s | pass |
| Primary access uplink cable disconnected | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Primary access uplink cable reconnected | host1:eth1 → host2:bond0 | 4 s | 26 at one ping every 100 ms | 2.6 to 2.80802 s | pass |
| Primary access uplink cable reconnected | host2:bond0 → host1:eth1 | 4 s | 25 at one ping every 100 ms | 2.49601 to 2.70399 s | pass |
| Primary access uplink cable reconnected | host1:via-switch1 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49982 to 2.70399 s | pass |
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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 320 frames (160 from 52:54:00:b5:99:01, 160 from 52:54:00:bc:0a:01), most in 10 s: 52, from 17.7681 s (Primary access uplink cable reconnected), most in 1 s: 12 · pass.
- switch2:eth1 · 320 frames (160 from 52:54:00:b5:99:01, 160 from 52:54:00:bc:0a:01), most in 10 s: 52, from 17.7681 s (Primary access uplink cable reconnected), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.993 | test | access-uplink-member-loss started in lab medium-mlag |
| -0.452 | state | lab state before the test, try 1: pass |
| -0.426 | access-switch log | script,info networka access-uplink-member-loss start |
| -0.402 | switch1 log | script,info networka access-uplink-member-loss start |
| -0.362 | switch2 log | script,info networka access-uplink-member-loss start |
| -0.358 | switch log | marker 'networka access-uplink-member-loss start' written on access-switch, switch1, switch2 |
| -0.122 | state | check before the steps: pass |
| -0.122 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.122 | state | All three switches run with spanning tree off. pass |
| -0.122 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.122 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch1:eth2 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.146 | quiet window | clean |
| 4.146 | step | Baseline |
| 8.146 | step | Primary access uplink cable disconnected |
| 8.166 | cable | access-switch:eth1 set down |
| 8.167 | cable | access-switch:eth1 down at both ends |
| 8.190 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.213 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.213 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.227 | switch1 log | interface,info access-switch link down |
| 8.543 | switch1 log | interface,info ether3 link down |
| 9.001 | access-switch log | interface,info ether2 link down |
| 16.213 | state | Primary access uplink cable disconnected pass |
| 16.213 | step | Primary access uplink cable reconnected |
| 16.233 | cable | access-switch:eth1 set up |
| 16.233 | cable | access-switch:eth1 up at both ends |
| 16.257 | switch1 log | interface,info access-switch link up |
| 16.278 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source |
| 16.310 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination |
| 16.314 | host1-via-switch1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.5 to 2.704 s, reply absent at source |
| 16.553 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 17.001 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 66.233 | step | Uplink recovery |
| 69.234 | steps | last step ended |
| 70.119 | state | check after the steps: pass |
| 70.119 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 70.119 | state | All three switches run with spanning tree off. pass |
| 70.119 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 70.119 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 70.119 | streams | measurement ended; captures wait for final replies |
| 70.635 | stopped | captures and streams stopped |
| 70.674 | access-switch log | script,info networka access-uplink-member-loss end |
| 70.710 | switch1 log | script,info networka access-uplink-member-loss end |
| 70.742 | switch2 log | script,info networka access-uplink-member-loss end |
| 70.744 | switch log | marker 'networka access-uplink-member-loss end' written on access-switch, switch1, switch2 |
