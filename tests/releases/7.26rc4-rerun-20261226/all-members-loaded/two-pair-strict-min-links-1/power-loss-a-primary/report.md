# PASS — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208024 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208138 s | pass |
| switch-a1 power lost | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20803 s | pass |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.202953 s | pass |
| switch-a1 power restored | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.055 s.
- The new boot was detected at +16.024 s, with all lab checks passing at +18.123 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · the test stops its switch, so it is not captured.
- switch-a2:eth1 · 200 frames (97 from 52:54:00:70:25:01, 103 from 52:54:00:b7:af:01), most in 10 s: 68, from 36.8525 s (switch-a1 power restored), most in 1 s: 30 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 302 frames (151 from 52:54:00:5b:77:01, 151 from 52:54:00:6b:3b:01), most in 10 s: 52, from 5.63597 s (Baseline), most in 1 s: 8 · pass.
- switch-b2:eth1 · 302 frames (151 from 52:54:00:5b:77:01, 151 from 52:54:00:6b:3b:01), most in 10 s: 52, from 5.63595 s (Baseline), most in 1 s: 8 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.604639 to 67.3025 s, switch-a2 -0.570408 to 67.3317 s, switch-b1 -0.536378 to 67.3547 s, switch-b2 -0.49241 to 67.3772 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.344 | test | power-loss-a-primary started in lab two-pair-strict-min-links-1 |
| -0.630 | state | lab state before the test, try 1: pass |
| -0.605 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.570 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.536 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.492 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.483 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.223 | state | check before the steps: pass |
| -0.223 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.223 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.223 | state | All four switches run with spanning tree off. pass |
| -0.223 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.223 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.223 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.223 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host1:via-secondaries |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.062 | capture | started at switch-b2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.981 | quiet window | clean |
| 3.981 | step | Baseline |
| 7.982 | step | switch-a1 power lost |
| 8.282 | power | cutting power to switch-a1 |
| 8.298 | switch-b1 log | interface,info inter-pair link down |
| 8.311 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 8.319 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 8.323 | switch-b1 log | interface,info ether3 link down |
| 8.692 | power | switch-a1 off and all data cables down |
| 8.836 | switch-a2 log | interface,info ether2 link down |
| 8.838 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.692 | step | switch-a1 power restored |
| 28.747 | power | restoring power to switch-a1 |
| 29.322 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.544 | power | switch-a1 running and all data cables up |
| 29.848 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.857 | switch-a2 log | bridge,warning "bridge" peer link down |
| 39.428 | switch-b1 log | interface,info inter-pair link up |
| 39.464 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 1 of 1; lost replies seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 39.507 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 40.717 | switch-a1 log | system,error,critical router was rebooted without proper shutdown |
| 40.717 | switch-a1 log | interface,info lo link up |
| 40.717 | switch-a1 log | interface,info mgmt link up |
| 40.717 | switch-a1 log | interface,info host2 link up |
| 40.717 | switch-a1 log | interface,info host2 link down |
| 40.717 | switch-a1 log | interface,info host2 link up |
| 40.717 | switch-a1 log | interface,info inter-pair link up |
| 40.717 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe70:2500 via rest-api |
| 46.870 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.870 | step | Power recovery |
| 65.871 | steps | last step ended |
| 66.761 | state | check after the steps: pass |
| 66.761 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.761 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.761 | state | All four switches run with spanning tree off. pass |
| 66.761 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.761 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 66.761 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.761 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.761 | streams | measurement ended; captures wait for final replies |
| 67.274 | stopped | captures and streams stopped |
| 67.302 | switch-a1 log | script,info networka power-loss-a-primary end |
| 67.332 | switch-a2 log | script,info networka power-loss-a-primary end |
| 67.355 | switch-b1 log | script,info networka power-loss-a-primary end |
| 67.377 | switch-b2 log | script,info networka power-loss-a-primary end |
| 67.379 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
