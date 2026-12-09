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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 63 at one ping every 100 ms | 6.44703 to 6.65703 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 64 at one ping every 100 ms | 6.43303 to 6.64005 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 63 at one ping every 100 ms | 6.44795 to 6.657 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 62 at one ping every 100 ms | 6.34499 to 6.55103 s | fail |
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

- Uptime before dispatch was 54 s. The switch reported 6 s at +9.22379 s.
- Full lab state was pass at +20.8897 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 44 samples, 2 unreachable, longest interval 5.00809 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.00028 s.
- access-switch · 49 samples, 0 unreachable, longest interval 1.0004 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.862 s; first unreachable sample: switch1 at 8.861 s; traffic back: host1-to-host2 at 14.963 s, host2-to-host1 at 14.956 s, host1-via-switch1-to-host2 at 14.972 s, host1-via-switch2-to-host2 at 14.980 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.139 | 3.861 | 32 | 30 |
| switch1 | ether2 | -0.139 | 3.861 | 12 | 11 |
| switch1 | ether3 | -0.139 | 3.861 | 106 | 43 |
| switch1 | ether4 | -0.139 | 3.861 | 42 | 106 |
| switch1 | access-switch | -0.139 | 3.861 | 106 | 43 |
| switch1 | host2 | -0.139 | 3.861 | 42 | 106 |
| switch1 | mgmt | -0.139 | 3.861 | 32 | 30 |
| switch2 | ether1 | -0.139 | 3.861 | 49 | 44 |
| switch2 | ether2 | -0.139 | 3.861 | 11 | 12 |
| switch2 | ether3 | -0.139 | 3.861 | 36 | 106 |
| switch2 | ether4 | -0.139 | 3.861 | 105 | 36 |
| switch2 | access-switch | -0.139 | 3.861 | 36 | 106 |
| switch2 | host2 | -0.139 | 3.861 | 105 | 36 |
| switch2 | mgmt | -0.139 | 3.861 | 49 | 44 |
| access-switch | ether1 | -0.139 | 3.862 | 46 | 39 |
| access-switch | ether2 | -0.139 | 3.862 | 41 | 103 |
| access-switch | ether3 | -0.139 | 3.862 | 106 | 36 |
| access-switch | ether4 | -0.139 | 3.862 | 137 | 132 |
| access-switch | lo | -0.139 | 3.862 | 1 | 1 |
| access-switch | mgmt | -0.139 | 3.862 | 48 | 41 |
| access-switch | uplink | -0.139 | 3.862 | 147 | 139 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.861 | 7.861 | 31 | 29 |
| switch1 | ether2 | 3.861 | 7.861 | 8 | 13 |
| switch1 | ether3 | 3.861 | 7.861 | 120 | 42 |
| switch1 | ether4 | 3.861 | 7.861 | 43 | 120 |
| switch1 | access-switch | 3.861 | 7.861 | 120 | 42 |
| switch1 | host2 | 3.861 | 7.861 | 43 | 120 |
| switch1 | mgmt | 3.861 | 7.861 | 31 | 29 |
| switch2 | ether1 | 3.861 | 7.862 | 31 | 29 |
| switch2 | ether2 | 3.861 | 7.862 | 13 | 8 |
| switch2 | ether3 | 3.861 | 7.862 | 47 | 119 |
| switch2 | ether4 | 3.861 | 7.862 | 124 | 43 |
| switch2 | access-switch | 3.861 | 7.862 | 47 | 119 |
| switch2 | host2 | 3.861 | 7.862 | 124 | 43 |
| switch2 | lo | 3.861 | 7.862 | 1 | 1 |
| switch2 | mgmt | 3.861 | 7.862 | 33 | 31 |
| access-switch | ether1 | 3.862 | 7.862 | 32 | 30 |
| access-switch | ether2 | 3.862 | 7.862 | 43 | 118 |
| access-switch | ether3 | 3.862 | 7.862 | 119 | 47 |
| access-switch | ether4 | 3.862 | 7.862 | 157 | 154 |
| access-switch | mgmt | 3.862 | 7.862 | 32 | 30 |
| access-switch | uplink | 3.862 | 7.862 | 162 | 165 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.861 | 45.155 | 394 | 323 |
| switch1 | ether2 | 7.861 | 45.155 | 78 | 71 |
| switch1 | ether3 | 7.861 | 45.155 | 635 | 232 |
| switch1 | ether4 | 7.861 | 45.155 | 237 | 626 |
| switch1 | access-switch | 7.861 | 45.155 | 635 | 232 |
| switch1 | bridge | 7.861 | 45.155 | 9 | 0 |
| switch1 | host2 | 7.861 | 45.155 | 237 | 626 |
| switch1 | lo | 7.861 | 45.155 | 1 | 1 |
| switch1 | mgmt | 7.861 | 45.155 | 366 | 301 |
| switch2 | ether1 | 7.862 | 44.865 | 354 | 312 |
| switch2 | ether2 | 7.862 | 44.865 | 78 | 89 |
| switch2 | ether3 | 7.862 | 44.865 | 582 | 1007 |
| switch2 | ether4 | 7.862 | 44.865 | 1009 | 584 |
| switch2 | access-switch | 7.862 | 44.865 | 582 | 1007 |
| switch2 | bridge | 7.862 | 44.865 | 4 | 0 |
| switch2 | host2 | 7.862 | 44.865 | 1009 | 584 |
| switch2 | lo | 7.862 | 44.865 | 1 | 1 |
| switch2 | mgmt | 7.862 | 44.865 | 356 | 310 |
| access-switch | ether1 | 7.862 | 44.866 | 332 | 293 |
| access-switch | ether2 | 7.862 | 44.866 | 342 | 678 |
| access-switch | ether3 | 7.862 | 44.866 | 1007 | 582 |
| access-switch | ether4 | 7.862 | 44.866 | 1188 | 1364 |
| access-switch | lo | 7.862 | 44.866 | 1 | 1 |
| access-switch | mgmt | 7.862 | 44.866 | 334 | 291 |
| access-switch | uplink | 7.862 | 44.866 | 1349 | 1260 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.155 | 48.155 | 24 | 23 |
| switch1 | ether2 | 45.155 | 48.155 | 11 | 6 |
| switch1 | ether3 | 45.155 | 48.155 | 95 | 31 |
| switch1 | ether4 | 45.155 | 48.155 | 37 | 90 |
| switch1 | access-switch | 45.155 | 48.155 | 95 | 31 |
| switch1 | host2 | 45.155 | 48.155 | 37 | 90 |
| switch1 | lo | 45.155 | 48.155 | 1 | 1 |
| switch1 | mgmt | 45.155 | 48.155 | 26 | 25 |
| switch2 | ether1 | 44.865 | 47.866 | 24 | 24 |
| switch2 | ether2 | 44.865 | 47.866 | 6 | 11 |
| switch2 | ether3 | 44.865 | 47.866 | 31 | 90 |
| switch2 | ether4 | 44.865 | 47.866 | 89 | 32 |
| switch2 | access-switch | 44.865 | 47.866 | 31 | 90 |
| switch2 | host2 | 44.865 | 47.866 | 89 | 32 |
| switch2 | mgmt | 44.865 | 47.866 | 24 | 24 |
| access-switch | ether1 | 44.866 | 47.866 | 27 | 23 |
| access-switch | ether2 | 44.866 | 47.866 | 32 | 95 |
| access-switch | ether3 | 44.866 | 47.866 | 90 | 31 |
| access-switch | ether4 | 44.866 | 47.866 | 120 | 116 |
| access-switch | mgmt | 44.866 | 47.866 | 27 | 23 |
| access-switch | uplink | 44.866 | 47.866 | 122 | 126 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00106 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00211 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.137 | 3.864 | 118 | 45 |
| host2 | eth2 | -0.137 | 3.864 | 42 | 121 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.864 | 7.865 | 122 | 44 |
| host2 | eth2 | 3.864 | 7.865 | 44 | 127 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.865 | 44.869 | 699 | 255 |
| host2 | eth2 | 7.865 | 44.869 | 582 | 1007 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 44.869 | 47.872 | 90 | 36 |
| host2 | eth2 | 44.869 | 47.872 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.362 | test | primary-reboot started in lab medium-mlag |
| -0.804 | state | lab state before the test, try 1: pass |
| -0.764 | access-switch log | script,info networka primary-reboot start |
| -0.722 | switch1 log | script,info networka primary-reboot start |
| -0.681 | switch2 log | script,info networka primary-reboot start |
| -0.675 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.140 | state | All three switches run with spanning tree off. pass |
| -0.140 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.140 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.140 | state | watching host bonds on host1, host2 |
| -0.139 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.139 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.138 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.137 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e3:2f:03 |
| -0.137 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e3:2f:03 |
| -0.117 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.192 | quiet window | clean |
| 4.192 | step | Baseline |
| 8.192 | step | Reboot switch1 |
| 8.288 | reboot | dispatching the reboot to switch1 |
| 8.326 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.328 | switch2 log | bridge,warning "bridge" peer link down |
| 8.329 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.330 | switch1 log | bridge,warning "bridge" peer link down |
| 8.331 | reboot | switch1 command returned: accepted |
| 8.516 | host1-to-host2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.447 to 6.657 s, reply absent at source, request absent at destination |
| 8.523 | host2-to-host1 | 64 pings lost at one ping every 100 ms, traffic stopped for 6.433 to 6.64 s, request absent at destination |
| 8.524 | host1-via-switch1-to-host2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.448 to 6.657 s, request absent at destination |
| 8.635 | host1-via-switch2-to-host2 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.345 to 6.551 s, request absent at destination |
| 8.861 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.862 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.865 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:e3:2f:03 → 52:54:00:59:23:03 |
| 11.866 | host2 eth1 | eligible yes → no |
| 14.866 | host2 eth1 | partner system 52:54:00:e3:2f:03 → 00:00:00:00:00:00 |
| 14.866 | host2 eth2 | eligible no → yes |
| 14.870 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.866 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:e3:2f:03 |
| 18.111 | recovery | full lab state after reboot of switch1: fail |
| 21.257 | switch1 log | bridge,warning "bridge" peer link down |
| 23.336 | switch1 log | interface,info access-switch link down |
| 23.336 | switch1 log | interface,info access-switch link up |
| 23.341 | switch1 log | interface,info host2 link down |
| 23.342 | switch1 log | interface,info host2 link up |
| 23.642 | recovery | full lab state after reboot of switch1: fail |
| 23.863 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.867 | host2 eth1 | eligible no → yes |
| 23.867 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:59:23:03 → 52:54:00:e3:2f:03 |
| 24.153 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.178 | recovery | full lab state after reboot of switch1: pass |
| 45.178 | step | Reboot recovery |
| 48.178 | state | MLAG-state sampling stopped |
| 48.179 | state | host-bond sampling stopped |
| 48.179 | steps | last step ended |
| 49.308 | state | check after the steps: pass |
| 49.308 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.308 | state | All three switches run with spanning tree off. pass |
| 49.308 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.308 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.308 | streams | measurement ended; captures wait for final replies |
| 49.822 | stopped | captures and streams stopped |
| 49.858 | access-switch log | script,info networka primary-reboot end |
| 49.901 | switch1 log | script,info networka primary-reboot end |
| 49.941 | switch2 log | script,info networka primary-reboot end |
| 49.951 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
