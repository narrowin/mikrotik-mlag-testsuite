# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20845 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208034 s | pass |
| switch-b1 power lost | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 81 at one ping every 100 ms | 8.31999 to 8.5315 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 81 at one ping every 100 ms | 8.32002 to 8.52701 s | fail |
| switch-b1 power restored | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.038 s.
- The new boot was detected at +9.763 s, with all lab checks passing at +11.511 s after power-on dispatch, against a 180 s recovery deadline.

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
- host1-to-host2 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 280 frames (140 from 52:54:00:5e:2c:01, 140 from 52:54:00:d0:78:01), most in 10 s: 56, from 19.817 s (switch-b1 power lost), most in 1 s: 12 · pass.
- switch-a2:eth1 · 280 frames (140 from 52:54:00:5e:2c:01, 140 from 52:54:00:d0:78:01), most in 10 s: 56, from 19.817 s (switch-b1 power lost), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · the test stops its switch, so it is not captured.
- switch-b2:eth1 · 190 frames (93 from 52:54:00:07:75:01, 97 from 52:54:00:38:e3:01), most in 10 s: 77, from 35.4271 s (switch-b1 power restored), most in 1 s: 36 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.477266 to 60.5065 s, switch-a2 -0.44403 to 60.5507 s, switch-b1 -0.406275 to 60.5907 s, switch-b2 -0.375765 to 60.6292 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.060 | test | power-loss-b-primary started in lab two-pair |
| -0.519 | state | lab state before the test, try 1: pass |
| -0.477 | switch-a1 log | script,info networka power-loss-b-primary start |
| -0.444 | switch-a2 log | script,info networka power-loss-b-primary start |
| -0.406 | switch-b1 log | script,info networka power-loss-b-primary start |
| -0.376 | switch-b2 log | script,info networka power-loss-b-primary start |
| -0.374 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.126 | state | All four switches run with spanning tree off. pass |
| -0.126 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.126 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host1:via-secondaries |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a1:eth2 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.898 | quiet window | clean |
| 3.898 | step | Baseline |
| 7.898 | step | switch-b1 power lost |
| 8.178 | power | cutting power to switch-b1 |
| 8.214 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-a1:eth2 1 of 1, switch-a2:eth2 0 of 1 |
| 8.214 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 0 of 1 |
| 8.243 | switch-a1 log | interface,info ether3 link down |
| 8.273 | switch-a1 log | interface,info inter-pair link down |
| 8.353 | switch-b2 log | interface,info ether2 link down |
| 8.356 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.548 | power | switch-b1 off and all data cables down |
| 28.548 | step | switch-b1 power restored |
| 28.586 | power | restoring power to switch-b1 |
| 28.840 | switch-a1 log | interface,info inter-pair link up |
| 28.901 | host1-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.32 to 8.531 s, reply absent at source; lost requests seen at host1:eth1 0 of 81, host1:eth2 81 of 81, host2:eth1 0 of 81, host2:eth2 81 of 81, switch-a1:eth2 0 of 81, switch-a2:eth2 81 of 81; lost replies seen at host1:eth1 24 of 81, host1:eth2 0 of 81, host2:eth1 81 of 81, host2:eth2 0 of 81, switch-a1:eth2 81 of 81, switch-a2:eth2 0 of 81 |
| 28.909 | host2-to-host1 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.32 to 8.527 s, request absent at destination; lost requests seen at host1:eth1 24 of 81, host1:eth2 0 of 81, host2:eth1 81 of 81, host2:eth2 0 of 81, switch-a1:eth2 81 of 81, switch-a2:eth2 0 of 81 |
| 29.255 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.314 | power | switch-b1 running and all data cables up |
| 29.352 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.360 | switch-b2 log | bridge,warning "bridge" peer link down |
| 38.544 | switch-b1 log | system,error,critical router was rebooted without proper shutdown |
| 38.544 | switch-b1 log | interface,info lo link up |
| 38.544 | switch-b1 log | interface,info mgmt link up |
| 38.544 | switch-b1 log | interface,info inter-pair link up |
| 38.544 | switch-b1 log | interface,info host1 link up |
| 38.544 | switch-b1 log | interface,info inter-pair link down |
| 38.544 | switch-b1 log | interface,info inter-pair link up |
| 38.544 | switch-b1 log | interface,info host1 link down |
| 38.544 | switch-b1 log | interface,info host1 link up |
| 38.544 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe07:7500 via rest-api |
| 40.097 | recovery | full lab state after the power loss of switch-b1: pass |
| 56.098 | step | Power recovery |
| 59.098 | steps | last step ended |
| 59.961 | state | check after the steps: pass |
| 59.961 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 59.961 | state | All four switches run with spanning tree off. pass |
| 59.961 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 59.961 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 59.961 | state | Both cables of every host are eligible in its LACP bond. pass |
| 59.961 | streams | measurement ended; captures wait for final replies |
| 60.472 | stopped | captures and streams stopped |
| 60.507 | switch-a1 log | script,info networka power-loss-b-primary end |
| 60.551 | switch-a2 log | script,info networka power-loss-b-primary end |
| 60.591 | switch-b1 log | script,info networka power-loss-b-primary end |
| 60.629 | switch-b2 log | script,info networka power-loss-b-primary end |
| 60.634 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
