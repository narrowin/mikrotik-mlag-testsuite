# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 83 at one ping every 100 ms | 5.92802 to 6.137 s | fail. 8 duplicated pings |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 83 at one ping every 100 ms | 5.92802 to 6.13601 s | fail. 8 duplicated pings |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 86 at one ping every 100 ms | 6.03202 to 6.241 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 54 s. The switch reported 4 s at +7.33872 s.
- Full lab state was pass at +19.0581 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 192 frames (99 from 52:54:00:4a:60:01, 93 from 52:54:00:f8:cd:01), most in 10 s: 66, from 23.2059 s (Reboot switch1), most in 1 s: 29 · pass.
- switch2:eth1 · 192 frames (99 from 52:54:00:4a:60:01, 93 from 52:54:00:f8:cd:01), most in 10 s: 66, from 23.2059 s (Reboot switch1), most in 1 s: 29 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 42 samples, 2 unreachable, longest interval 5.99999 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00012 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.862 s; first unreachable sample: switch1 at 8.862 s; traffic back: host1-to-host2 at 22.355 s, host2-to-host1 at 22.355 s, host1-via-switch1-to-host2 at 22.355 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.138 | 3.862 | 53 | 44 |
| switch1 | ether2 | -0.138 | 3.862 | 10 | 10 |
| switch1 | ether3 | -0.138 | 3.862 | 108 | 38 |
| switch1 | ether4 | -0.138 | 3.862 | 38 | 109 |
| switch1 | access-switch | -0.138 | 3.862 | 108 | 38 |
| switch1 | host2 | -0.138 | 3.862 | 38 | 109 |
| switch1 | mgmt | -0.138 | 3.862 | 53 | 43 |
| switch2 | ether1 | -0.138 | 3.862 | 100 | 75 |
| switch2 | ether2 | -0.138 | 3.862 | 10 | 10 |
| switch2 | ether3 | -0.138 | 3.862 | 34 | 93 |
| switch2 | ether4 | -0.138 | 3.862 | 94 | 33 |
| switch2 | access-switch | -0.138 | 3.862 | 34 | 93 |
| switch2 | host2 | -0.138 | 3.862 | 94 | 33 |
| switch2 | mgmt | -0.138 | 3.862 | 98 | 73 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.862 | 7.862 | 31 | 28 |
| switch1 | ether2 | 3.862 | 7.862 | 9 | 9 |
| switch1 | ether3 | 3.862 | 7.862 | 119 | 43 |
| switch1 | ether4 | 3.862 | 7.862 | 43 | 119 |
| switch1 | access-switch | 3.862 | 7.862 | 119 | 43 |
| switch1 | host2 | 3.862 | 7.862 | 43 | 119 |
| switch1 | mgmt | 3.862 | 7.862 | 31 | 28 |
| switch2 | ether1 | 3.862 | 7.862 | 31 | 28 |
| switch2 | ether2 | 3.862 | 7.862 | 9 | 9 |
| switch2 | ether3 | 3.862 | 7.862 | 41 | 118 |
| switch2 | ether4 | 3.862 | 7.862 | 117 | 42 |
| switch2 | access-switch | 3.862 | 7.862 | 41 | 118 |
| switch2 | host2 | 3.862 | 7.862 | 117 | 42 |
| switch2 | mgmt | 3.862 | 7.862 | 31 | 28 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.862 | 42.862 | 381 | 304 |
| switch1 | ether2 | 7.862 | 42.862 | 85 | 88 |
| switch1 | ether3 | 7.862 | 42.862 | 624 | 288 |
| switch1 | ether4 | 7.862 | 42.862 | 259 | 732 |
| switch1 | access-switch | 7.862 | 42.862 | 624 | 288 |
| switch1 | bridge | 7.862 | 42.862 | 10 | 0 |
| switch1 | host2 | 7.862 | 42.862 | 259 | 732 |
| switch1 | lo | 7.862 | 42.862 | 1 | 1 |
| switch1 | mgmt | 7.862 | 42.862 | 355 | 285 |
| switch2 | ether1 | 7.862 | 42.862 | 325 | 288 |
| switch2 | ether2 | 7.862 | 42.862 | 95 | 94 |
| switch2 | ether3 | 7.862 | 42.862 | 548 | 1029 |
| switch2 | ether4 | 7.862 | 42.862 | 1008 | 528 |
| switch2 | access-switch | 7.862 | 42.862 | 548 | 1029 |
| switch2 | bridge | 7.862 | 42.862 | 4 | 0 |
| switch2 | host2 | 7.862 | 42.862 | 1008 | 528 |
| switch2 | lo | 7.862 | 42.862 | 1 | 1 |
| switch2 | mgmt | 7.862 | 42.862 | 327 | 288 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.862 | 45.862 | 24 | 23 |
| switch1 | ether2 | 42.862 | 45.862 | 16 | 13 |
| switch1 | ether3 | 42.862 | 45.862 | 95 | 32 |
| switch1 | ether4 | 42.862 | 45.862 | 37 | 90 |
| switch1 | access-switch | 42.862 | 45.862 | 95 | 32 |
| switch1 | host2 | 42.862 | 45.862 | 37 | 90 |
| switch1 | lo | 42.862 | 45.862 | 1 | 1 |
| switch1 | mgmt | 42.862 | 45.862 | 26 | 25 |
| switch2 | ether1 | 42.862 | 45.862 | 24 | 22 |
| switch2 | ether2 | 42.862 | 45.862 | 13 | 15 |
| switch2 | ether3 | 42.862 | 45.862 | 37 | 90 |
| switch2 | ether4 | 42.862 | 45.862 | 95 | 32 |
| switch2 | access-switch | 42.862 | 45.862 | 37 | 90 |
| switch2 | host2 | 42.862 | 45.862 | 95 | 32 |
| switch2 | lo | 42.862 | 45.862 | 1 | 1 |
| switch2 | mgmt | 42.862 | 45.862 | 26 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00093 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00106 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.137 | 3.863 | 118 | 42 |
| host2 | eth2 | -0.137 | 3.863 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.863 | 7.864 | 121 | 43 |
| host2 | eth2 | 3.863 | 7.864 | 42 | 120 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.864 | 42.869 | 807 | 271 |
| host2 | eth2 | 7.864 | 42.869 | 528 | 1010 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 42.869 | 45.869 | 90 | 37 |
| host2 | eth2 | 42.869 | 45.869 | 32 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.476432 to 47.6186 s, switch1 -0.443861 to 47.6613 s, switch2 -0.40112 to 47.7002 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.476432 to 47.6186 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.476432 to 47.6186 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.40112 to 47.7002 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.026 | test | primary-reboot started in lab medium-mlag |
| -0.511 | state | lab state before the test, try 1: pass |
| -0.476 | access-switch log | script,info networka primary-reboot start |
| -0.444 | switch1 log | script,info networka primary-reboot start |
| -0.401 | switch2 log | script,info networka primary-reboot start |
| -0.398 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.139 | state | check before the steps: pass |
| -0.139 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.139 | state | All three switches run with spanning tree off. pass |
| -0.139 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.139 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.138 | state | watching MLAG state on switch1, switch2 |
| -0.138 | state | watching host bonds on host1, host2 |
| -0.138 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.138 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.137 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.137 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:60:03 |
| -0.137 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:60:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.114 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.075 | quiet window | clean |
| 4.075 | step | Baseline |
| 8.075 | step | Reboot switch1 |
| 8.163 | reboot | dispatching the reboot to switch1 |
| 8.204 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.204 | switch2 log | bridge,warning "bridge" peer link down |
| 8.205 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.205 | switch1 log | bridge,warning "bridge" peer link down |
| 8.206 | reboot | switch1 command returned: accepted |
| 8.419 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25 |
| 8.419 | host1-via-switch1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at access-switch:eth1 27 of 27, access-switch:eth2 0 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.419 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 25 of 25; lost replies seen at access-switch:eth1 0 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25 |
| 8.862 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.862 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.866 | host2 eth1 | eligible yes → no; between 10.864 and 11.930 s |
| 14.758 | switch1 log | interface,info lo link up |
| 14.758 | switch1 log | interface,info mgmt link up |
| 14.758 | switch1 log | interface,info access-switch link up |
| 14.758 | switch1 log | interface,info host2 link up |
| 15.862 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.111 | recovery | full lab state after reboot of switch1: fail |
| 16.323 | host1-via-switch1-to-host2 | 59 pings lost at one ping every 100 ms, traffic stopped for 6.032 to 6.241 s, request absent at destination; lost requests seen at access-switch:eth1 59 of 59, access-switch:eth2 0 of 59, host2:eth1 0 of 59, host2:eth2 0 of 59 |
| 16.427 | host1-to-host2 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.137 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 58, access-switch:eth2 58 of 58, host2:eth1 0 of 58, host2:eth2 58 of 58; lost replies seen at access-switch:eth1 0 of 58, access-switch:eth2 0 of 58, host2:eth1 58 of 58, host2:eth2 0 of 58 |
| 16.427 | host2-to-host1 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 58, access-switch:eth2 0 of 58, host2:eth1 58 of 58, host2:eth2 0 of 58 |
| 19.456 | switch1 log | bridge,warning "bridge" peer link down |
| 21.666 | recovery | full lab state after reboot of switch1: fail |
| 22.868 | host2 eth1 | eligible no → yes; between 21.867 and 22.913 s |
| 23.211 | switch1 log | interface,info access-switch link down |
| 23.211 | switch1 log | interface,info access-switch link up |
| 23.214 | switch1 log | interface,info host2 link down |
| 23.215 | switch1 log | interface,info host2 link up |
| 23.862 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.862 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 27.221 | recovery | full lab state after reboot of switch1: pass |
| 43.222 | step | Reboot recovery |
| 46.222 | state | MLAG-state sampling stopped |
| 46.222 | state | host-bond sampling stopped |
| 46.223 | steps | last step ended |
| 47.072 | state | check after the steps: pass |
| 47.072 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.072 | state | All three switches run with spanning tree off. pass |
| 47.072 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.072 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.073 | streams | measurement ended; captures wait for final replies |
| 47.588 | stopped | captures and streams stopped |
| 47.619 | access-switch log | script,info networka primary-reboot end |
| 47.661 | switch1 log | script,info networka primary-reboot end |
| 47.700 | switch2 log | script,info networka primary-reboot end |
| 47.706 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
