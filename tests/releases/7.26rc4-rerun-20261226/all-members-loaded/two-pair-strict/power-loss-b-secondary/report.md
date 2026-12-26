# FAIL — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step switch-b2 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:via-secondaries → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209005 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host1:via-secondaries → host2:bond0 | 5 s | 201 at one ping every 100 ms | 18.512 to 18.7201 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.041 s.
- The new boot was detected at +24.012 s, with all lab checks passing at +26.024 s after power-on dispatch, against a 180 s recovery deadline.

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
- switch-a1:eth1 · 350 frames (175 from 52:54:00:8c:54:01, 175 from 52:54:00:c5:10:01), most in 10 s: 60, from 8.08433 s (switch-b2 power lost), most in 1 s: 16 · pass.
- switch-a2:eth1 · 350 frames (175 from 52:54:00:8c:54:01, 175 from 52:54:00:c5:10:01), most in 10 s: 60, from 8.08432 s (switch-b2 power lost), most in 1 s: 16 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 211 frames (113 from 52:54:00:b7:47:01, 98 from 52:54:00:f9:ee:01), most in 10 s: 72, from 47.2916 s (switch-b2 power restored), most in 1 s: 36 · pass.
- switch-b2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.50957 to 75.0784 s, switch-a2 -0.46857 to 75.1176 s, switch-b1 -0.434633 to 75.1456 s, switch-b2 -0.398044 to 75.1745 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.098 | test | power-loss-b-secondary started in lab two-pair-strict |
| -0.545 | state | lab state before the test, try 1: pass |
| -0.510 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -0.469 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -0.435 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -0.398 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -0.387 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.124 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.124 | state | All four switches run with spanning tree off. pass |
| -0.124 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.124 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.124 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.111 | capture | started at host1:bond0 |
| -0.110 | capture | started at host1:eth1 |
| -0.110 | capture | started at host1:eth2 |
| -0.110 | capture | started at host1:via-secondaries |
| -0.110 | capture | started at host2:bond0 |
| -0.110 | capture | started at host2:eth1 |
| -0.110 | capture | started at host2:eth2 |
| -0.060 | capture | started at switch-a1:eth1 |
| -0.060 | capture | started at switch-a1:eth2 |
| -0.060 | capture | started at switch-a2:eth1 |
| -0.060 | capture | started at switch-a2:eth2 |
| -0.060 | capture | started at switch-b1:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.935 | quiet window | clean |
| 3.935 | step | Baseline |
| 7.936 | step | switch-b2 power lost |
| 8.221 | power | cutting power to switch-b2 |
| 8.321 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-a1:eth2 1 of 1, switch-a2:eth2 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 0 of 1 |
| 8.328 | switch-a2 log | interface,info inter-pair link down |
| 8.575 | power | switch-b2 off and all data cables down |
| 8.673 | switch-b1 log | interface,info ether2 link down |
| 8.674 | switch-b1 log | bridge,warning "bridge" peer link down |
| 9.079 | switch-a2 log | interface,info ether3 link down |
| 28.576 | step | switch-b2 power restored |
| 28.616 | power | restoring power to switch-b2 |
| 28.788 | switch-a2 log | interface,info inter-pair link up |
| 28.793 | host1-via-secondaries-to-host2 | 179 pings lost at one ping every 100 ms, traffic stopped for 18.512 to 18.72 s, reply absent at source; lost requests seen at host1:eth1 179 of 179, host1:eth2 0 of 179, host2:eth1 179 of 179, host2:eth2 0 of 179, switch-a1:eth2 179 of 179, switch-a2:eth2 0 of 179; lost replies seen at host1:eth1 0 of 179, host1:eth2 0 of 179, host2:eth1 0 of 179, host2:eth2 179 of 179, switch-a1:eth2 0 of 179, switch-a2:eth2 179 of 179 |
| 29.093 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.350 | power | switch-b2 running and all data cables up |
| 29.670 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.678 | switch-b1 log | bridge,warning "bridge" peer link down |
| 40.679 | switch-b1 log | bridge,warning "bridge" peer link down |
| 46.688 | switch-b1 log | bridge,warning "bridge" peer link down |
| 47.722 | host1-via-secondaries-to-host2 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.183 to 2.396 s, reply absent at source; lost requests seen at host1:eth1 22 of 22, host1:eth2 0 of 22, host2:eth1 22 of 22, host2:eth2 0 of 22, switch-a1:eth2 22 of 22, switch-a2:eth2 0 of 22; lost replies seen at host1:eth1 0 of 22, host1:eth2 21 of 22, host2:eth1 0 of 22, host2:eth2 22 of 22, switch-a1:eth2 0 of 22, switch-a2:eth2 22 of 22 |
| 52.521 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fef9:ee00 via rest-api |
| 54.640 | recovery | full lab state after the power loss of switch-b2: pass |
| 70.640 | step | Power recovery |
| 73.640 | steps | last step ended |
| 74.528 | state | check after the steps: pass |
| 74.528 | state | All four switches run RouterOS 7.26rc4. pass |
| 74.528 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.528 | state | All four switches run with spanning tree off. pass |
| 74.528 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 74.528 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 74.528 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.528 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.528 | streams | measurement ended; captures wait for final replies |
| 75.045 | stopped | captures and streams stopped |
| 75.078 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 75.118 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 75.146 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 75.175 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 75.182 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
