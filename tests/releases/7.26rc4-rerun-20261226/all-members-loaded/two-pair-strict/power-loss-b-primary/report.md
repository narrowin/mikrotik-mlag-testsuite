# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 117 at one ping every 100 ms | 12.063 to 12.272 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 117 at one ping every 100 ms | 12.0642 to 12.2705 s | fail |
| switch-b1 power restored | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.044 s.
- The new boot was detected at +15.951 s, with all lab checks passing at +18.005 s after power-on dispatch, against a 180 s recovery deadline.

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
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 316 frames (158 from 52:54:00:8c:54:01, 158 from 52:54:00:c5:10:01), most in 10 s: 52, from 35.7635 s (switch-b1 power restored), most in 1 s: 10 · pass.
- switch-a2:eth1 · 316 frames (158 from 52:54:00:8c:54:01, 158 from 52:54:00:c5:10:01), most in 10 s: 52, from 35.7635 s (switch-b1 power restored), most in 1 s: 10 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · the test stops its switch, so it is not captured.
- switch-b2:eth1 · 198 frames (95 from 52:54:00:b7:47:01, 103 from 52:54:00:f9:ee:01), most in 10 s: 64, from 37.8176 s (switch-b1 power restored), most in 1 s: 28 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.488777 to 67.0401 s, switch-a2 -0.460689 to 67.0783 s, switch-b1 -0.432968 to 67.1034 s, switch-b2 -0.397255 to 67.1357 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.051 | test | power-loss-b-primary started in lab two-pair-strict |
| -0.511 | state | lab state before the test, try 1: pass |
| -0.489 | switch-a1 log | script,info networka power-loss-b-primary start |
| -0.461 | switch-a2 log | script,info networka power-loss-b-primary start |
| -0.433 | switch-b1 log | script,info networka power-loss-b-primary start |
| -0.397 | switch-b2 log | script,info networka power-loss-b-primary start |
| -0.389 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.123 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.111 | capture | started at host1:bond0 |
| -0.111 | capture | started at host1:eth1 |
| -0.111 | capture | started at host1:eth2 |
| -0.110 | capture | started at host2:bond0 |
| -0.060 | capture | started at host1:via-secondaries |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at switch-a1:eth1 |
| -0.060 | capture | started at switch-a1:eth2 |
| -0.060 | capture | started at switch-a2:eth1 |
| -0.060 | capture | started at switch-a2:eth2 |
| -0.060 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.935 | quiet window | clean |
| 3.935 | step | Baseline |
| 7.935 | step | switch-b1 power lost |
| 8.217 | power | cutting power to switch-b1 |
| 8.251 | switch-a1 log | interface,info ether3 link down |
| 8.272 | switch-a1 log | interface,info inter-pair link down |
| 8.563 | power | switch-b1 off and all data cables down |
| 8.786 | switch-b2 log | interface,info ether2 link down |
| 8.788 | switch-b2 log | bridge,warning "bridge" peer link down |
| 28.563 | step | switch-b1 power restored |
| 28.607 | power | restoring power to switch-b1 |
| 28.809 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 28.842 | switch-a1 log | interface,info inter-pair link up |
| 28.905 | host2-to-host1 | 117 pings lost at one ping every 100 ms, traffic stopped for 12.064 to 12.271 s, request absent at destination; lost requests seen at host1:eth1 24 of 117, host1:eth2 0 of 117, host2:eth1 117 of 117, host2:eth2 0 of 117, switch-a1:eth2 116 of 117, switch-a2:eth2 0 of 117 |
| 28.938 | host1-to-host2 | 117 pings lost at one ping every 100 ms, traffic stopped for 12.063 to 12.272 s, reply absent at source; lost requests seen at host1:eth1 0 of 117, host1:eth2 117 of 117, host2:eth1 0 of 117, host2:eth2 117 of 117, switch-a1:eth2 0 of 117, switch-a2:eth2 117 of 117; lost replies seen at host1:eth1 24 of 117, host1:eth2 0 of 117, host2:eth1 117 of 117, host2:eth2 0 of 117, switch-a1:eth2 116 of 117, switch-a2:eth2 0 of 117 |
| 29.276 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.344 | power | switch-b1 running and all data cables up |
| 33.809 | switch-b2 log | bridge,warning "bridge" peer link down |
| 43.006 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feb7:4700 via rest-api |
| 46.612 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.612 | step | Power recovery |
| 65.613 | steps | last step ended |
| 66.489 | state | check after the steps: pass |
| 66.489 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.489 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.489 | state | All four switches run with spanning tree off. pass |
| 66.489 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.489 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 66.489 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.489 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.489 | streams | measurement ended; captures wait for final replies |
| 67.005 | stopped | captures and streams stopped |
| 67.040 | switch-a1 log | script,info networka power-loss-b-primary end |
| 67.078 | switch-a2 log | script,info networka power-loss-b-primary end |
| 67.103 | switch-b1 log | script,info networka power-loss-b-primary end |
| 67.136 | switch-b2 log | script,info networka power-loss-b-primary end |
| 67.138 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
