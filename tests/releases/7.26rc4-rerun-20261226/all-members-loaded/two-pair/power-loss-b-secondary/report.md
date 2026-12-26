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
| switch-b2 power lost | host1:via-secondaries → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host1:via-secondaries → host2:bond0 | 5 s | 93 at one ping every 100 ms | 9.56901 to 9.77601 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.041 s.
- The new boot was detected at +9.802 s, with all lab checks passing at +11.478 s after power-on dispatch, against a 180 s recovery deadline.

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
- switch-a1:eth1 · 280 frames (140 from 52:54:00:5e:2c:01, 140 from 52:54:00:d0:78:01), most in 10 s: 58, from 3.56141 s (quiet window), most in 1 s: 14 · pass.
- switch-a2:eth1 · 280 frames (140 from 52:54:00:5e:2c:01, 140 from 52:54:00:d0:78:01), most in 10 s: 58, from 3.56141 s (quiet window), most in 1 s: 14 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 177 frames (91 from 52:54:00:07:75:01, 86 from 52:54:00:38:e3:01), most in 10 s: 64, from 35.3708 s (switch-b2 power restored), most in 1 s: 28 · pass.
- switch-b2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.491582 to 60.5426 s, switch-a2 -0.459962 to 60.5848 s, switch-b1 -0.433053 to 60.6255 s, switch-b2 -0.396062 to 60.6584 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.089 | test | power-loss-b-secondary started in lab two-pair |
| -0.528 | state | lab state before the test, try 1: pass |
| -0.492 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -0.460 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -0.433 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -0.396 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -0.387 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.125 | state | All four switches run with spanning tree off. pass |
| -0.125 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.125 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.113 | capture | started at host1:bond0 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.113 | capture | started at host1:via-secondaries |
| -0.063 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch-a1:eth1 |
| -0.062 | capture | started at switch-a1:eth2 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-a2:eth2 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.941 | quiet window | clean |
| 3.941 | step | Baseline |
| 7.942 | step | switch-b2 power lost |
| 8.233 | power | cutting power to switch-b2 |
| 8.267 | switch-a2 log | interface,info inter-pair link down |
| 8.348 | switch-b1 log | interface,info ether2 link down |
| 8.350 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.605 | power | switch-b2 off and all data cables down |
| 8.673 | switch-a2 log | interface,info ether3 link down |
| 28.605 | step | switch-b2 power restored |
| 28.646 | power | restoring power to switch-b2 |
| 28.836 | switch-a2 log | interface,info inter-pair link up |
| 28.915 | host1-via-secondaries-to-host2 | 93 pings lost at one ping every 100 ms, traffic stopped for 9.569 to 9.776 s, reply absent at source; lost requests seen at host1:eth1 93 of 93, host1:eth2 0 of 93, host2:eth1 93 of 93, host2:eth2 0 of 93, switch-a1:eth2 93 of 93, switch-a2:eth2 0 of 93; lost replies seen at host1:eth1 0 of 93, host1:eth2 24 of 93, host2:eth1 0 of 93, host2:eth2 93 of 93, switch-a1:eth2 0 of 93, switch-a2:eth2 92 of 93 |
| 29.370 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.407 | power | switch-b2 running and all data cables up |
| 29.693 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.368 | switch-b1 log | bridge,warning "bridge" peer link down |
| 38.993 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe38:e300 via rest-api |
| 40.124 | recovery | full lab state after the power loss of switch-b2: pass |
| 56.125 | step | Power recovery |
| 59.125 | steps | last step ended |
| 60.010 | state | check after the steps: pass |
| 60.010 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 60.010 | state | All four switches run with spanning tree off. pass |
| 60.010 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 60.010 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 60.010 | state | Both cables of every host are eligible in its LACP bond. pass |
| 60.010 | streams | measurement ended; captures wait for final replies |
| 60.521 | stopped | captures and streams stopped |
| 60.543 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 60.585 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 60.625 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 60.658 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 60.659 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
