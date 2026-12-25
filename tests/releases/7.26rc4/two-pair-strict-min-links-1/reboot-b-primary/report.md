# PASS — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 74 at one ping every 100 ms | 4.57593 to 4.78402 s | pass |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 74 at one ping every 100 ms | 4.57602 to 4.78404 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 212 s. The switch reported 6 s at +9.2822 s.
- Full lab state was pass at +17.2508 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00015 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00021 s.
- switch-b1 · 40 samples, 2 unreachable, longest interval 5.00742 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00332 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.885 s; first unreachable sample: switch-b1 at 8.883 s; traffic back: host1-to-host2 at 22.877 s, host2-to-host1 at 22.877 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.118 | 2.882 | 75 | 62 |
| switch-a1 | ether2 | -0.118 | 2.882 | 8 | 8 |
| switch-a1 | ether3 | -0.118 | 2.882 | 49 | 48 |
| switch-a1 | ether4 | -0.118 | 2.882 | 49 | 49 |
| switch-a1 | host2 | -0.118 | 2.882 | 49 | 49 |
| switch-a1 | inter-pair | -0.118 | 2.882 | 49 | 48 |
| switch-a1 | mgmt | -0.118 | 2.882 | 74 | 61 |
| switch-a2 | ether1 | -0.118 | 2.882 | 60 | 51 |
| switch-a2 | ether2 | -0.118 | 2.882 | 8 | 8 |
| switch-a2 | ether3 | -0.118 | 2.882 | 2 | 3 |
| switch-a2 | ether4 | -0.118 | 2.882 | 2 | 3 |
| switch-a2 | host2 | -0.118 | 2.882 | 2 | 3 |
| switch-a2 | inter-pair | -0.118 | 2.882 | 2 | 3 |
| switch-a2 | mgmt | -0.118 | 2.882 | 60 | 51 |
| switch-b1 | ether1 | -0.118 | 2.883 | 43 | 35 |
| switch-b1 | ether2 | -0.118 | 2.883 | 7 | 7 |
| switch-b1 | ether3 | -0.118 | 2.883 | 55 | 55 |
| switch-b1 | ether4 | -0.118 | 2.883 | 54 | 55 |
| switch-b1 | host1 | -0.118 | 2.883 | 54 | 55 |
| switch-b1 | inter-pair | -0.118 | 2.883 | 55 | 55 |
| switch-b1 | mgmt | -0.118 | 2.883 | 42 | 34 |
| switch-b2 | ether1 | -0.117 | 2.883 | 49 | 41 |
| switch-b2 | ether2 | -0.117 | 2.883 | 7 | 7 |
| switch-b2 | ether3 | -0.117 | 2.883 | 3 | 2 |
| switch-b2 | ether4 | -0.117 | 2.883 | 3 | 3 |
| switch-b2 | host1 | -0.117 | 2.883 | 3 | 3 |
| switch-b2 | inter-pair | -0.117 | 2.883 | 3 | 2 |
| switch-b2 | mgmt | -0.117 | 2.883 | 48 | 40 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.882 | 6.882 | 28 | 28 |
| switch-a1 | ether2 | 2.882 | 6.882 | 10 | 10 |
| switch-a1 | ether3 | 2.882 | 6.882 | 81 | 82 |
| switch-a1 | ether4 | 2.882 | 6.882 | 81 | 82 |
| switch-a1 | host2 | 2.882 | 6.882 | 81 | 82 |
| switch-a1 | inter-pair | 2.882 | 6.882 | 81 | 82 |
| switch-a1 | mgmt | 2.882 | 6.882 | 28 | 28 |
| switch-a2 | ether1 | 2.882 | 6.883 | 28 | 28 |
| switch-a2 | ether2 | 2.882 | 6.883 | 10 | 10 |
| switch-a2 | ether3 | 2.882 | 6.883 | 4 | 4 |
| switch-a2 | ether4 | 2.882 | 6.883 | 4 | 4 |
| switch-a2 | host2 | 2.882 | 6.883 | 4 | 4 |
| switch-a2 | inter-pair | 2.882 | 6.883 | 4 | 4 |
| switch-a2 | mgmt | 2.882 | 6.883 | 28 | 28 |
| switch-b1 | ether1 | 2.883 | 6.883 | 29 | 28 |
| switch-b1 | ether2 | 2.883 | 6.883 | 10 | 10 |
| switch-b1 | ether3 | 2.883 | 6.883 | 81 | 82 |
| switch-b1 | ether4 | 2.883 | 6.883 | 82 | 81 |
| switch-b1 | host1 | 2.883 | 6.883 | 82 | 81 |
| switch-b1 | inter-pair | 2.883 | 6.883 | 81 | 82 |
| switch-b1 | mgmt | 2.883 | 6.883 | 29 | 28 |
| switch-b2 | ether1 | 2.883 | 6.885 | 29 | 28 |
| switch-b2 | ether2 | 2.883 | 6.885 | 10 | 10 |
| switch-b2 | ether3 | 2.883 | 6.885 | 4 | 4 |
| switch-b2 | ether4 | 2.883 | 6.885 | 4 | 4 |
| switch-b2 | host1 | 2.883 | 6.885 | 4 | 4 |
| switch-b2 | inter-pair | 2.883 | 6.885 | 4 | 4 |
| switch-b2 | mgmt | 2.883 | 6.885 | 29 | 28 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.882 | 40.886 | 348 | 293 |
| switch-a1 | ether2 | 6.882 | 40.886 | 234 | 91 |
| switch-a1 | ether3 | 6.882 | 40.886 | 486 | 401 |
| switch-a1 | ether4 | 6.882 | 40.886 | 413 | 618 |
| switch-a1 | host2 | 6.882 | 40.886 | 413 | 618 |
| switch-a1 | inter-pair | 6.882 | 40.886 | 486 | 401 |
| switch-a1 | lo | 6.882 | 40.886 | 2 | 2 |
| switch-a1 | mgmt | 6.882 | 40.886 | 352 | 295 |
| switch-a2 | ether1 | 6.883 | 40.886 | 343 | 296 |
| switch-a2 | ether2 | 6.883 | 40.886 | 91 | 234 |
| switch-a2 | ether3 | 6.883 | 40.886 | 174 | 179 |
| switch-a2 | ether4 | 6.883 | 40.886 | 183 | 32 |
| switch-a2 | host2 | 6.883 | 40.886 | 183 | 32 |
| switch-a2 | inter-pair | 6.883 | 40.886 | 174 | 179 |
| switch-a2 | lo | 6.883 | 40.886 | 1 | 1 |
| switch-a2 | mgmt | 6.883 | 40.886 | 345 | 296 |
| switch-b1 | ether1 | 6.883 | 41.138 | 369 | 308 |
| switch-b1 | ether2 | 6.883 | 41.138 | 66 | 61 |
| switch-b1 | ether3 | 6.883 | 41.138 | 388 | 432 |
| switch-b1 | ether4 | 6.883 | 41.138 | 393 | 431 |
| switch-b1 | bridge | 6.883 | 41.138 | 10 | 0 |
| switch-b1 | host1 | 6.883 | 41.138 | 393 | 431 |
| switch-b1 | inter-pair | 6.883 | 41.138 | 388 | 432 |
| switch-b1 | lo | 6.883 | 41.138 | 1 | 1 |
| switch-b1 | mgmt | 6.883 | 41.138 | 343 | 286 |
| switch-b2 | ether1 | 6.885 | 40.893 | 331 | 292 |
| switch-b2 | ether2 | 6.885 | 40.893 | 66 | 75 |
| switch-b2 | ether3 | 6.885 | 40.893 | 179 | 174 |
| switch-b2 | ether4 | 6.885 | 40.893 | 178 | 175 |
| switch-b2 | bridge | 6.885 | 40.893 | 4 | 0 |
| switch-b2 | host1 | 6.885 | 40.893 | 178 | 175 |
| switch-b2 | inter-pair | 6.885 | 40.893 | 179 | 174 |
| switch-b2 | lo | 6.885 | 40.893 | 1 | 1 |
| switch-b2 | mgmt | 6.885 | 40.893 | 333 | 292 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.886 | 43.886 | 23 | 22 |
| switch-a1 | ether2 | 40.886 | 43.886 | 6 | 6 |
| switch-a1 | ether3 | 40.886 | 43.886 | 61 | 64 |
| switch-a1 | ether4 | 40.886 | 43.886 | 61 | 60 |
| switch-a1 | host2 | 40.886 | 43.886 | 61 | 60 |
| switch-a1 | inter-pair | 40.886 | 43.886 | 61 | 64 |
| switch-a1 | mgmt | 40.886 | 43.886 | 23 | 22 |
| switch-a2 | ether1 | 40.886 | 43.887 | 24 | 24 |
| switch-a2 | ether2 | 40.886 | 43.887 | 6 | 6 |
| switch-a2 | ether3 | 40.886 | 43.887 | 3 | 2 |
| switch-a2 | ether4 | 40.886 | 43.887 | 3 | 3 |
| switch-a2 | host2 | 40.886 | 43.887 | 3 | 3 |
| switch-a2 | inter-pair | 40.886 | 43.887 | 3 | 2 |
| switch-a2 | mgmt | 40.886 | 43.887 | 24 | 24 |
| switch-b1 | ether1 | 41.138 | 44.138 | 26 | 23 |
| switch-b1 | ether2 | 41.138 | 44.138 | 8 | 8 |
| switch-b1 | ether3 | 41.138 | 44.138 | 61 | 58 |
| switch-b1 | ether4 | 41.138 | 44.138 | 59 | 59 |
| switch-b1 | host1 | 41.138 | 44.138 | 59 | 59 |
| switch-b1 | inter-pair | 41.138 | 44.138 | 61 | 58 |
| switch-b1 | mgmt | 41.138 | 44.138 | 26 | 23 |
| switch-b2 | ether1 | 40.893 | 43.893 | 23 | 23 |
| switch-b2 | ether2 | 40.893 | 43.893 | 8 | 8 |
| switch-b2 | ether3 | 40.893 | 43.893 | 2 | 3 |
| switch-b2 | ether4 | 40.893 | 43.893 | 2 | 3 |
| switch-b2 | host1 | 40.893 | 43.893 | 2 | 3 |
| switch-b2 | inter-pair | 40.893 | 43.893 | 2 | 3 |
| switch-b2 | mgmt | 40.893 | 43.893 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00133 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00049 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.117 | 2.883 | 61 | 61 |
| host1 | eth2 | -0.117 | 2.883 | 3 | 3 |
| host2 | eth1 | -0.116 | 2.884 | 61 | 60 |
| host2 | eth2 | -0.116 | 2.884 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.883 | 6.884 | 80 | 79 |
| host1 | eth2 | 2.883 | 6.884 | 4 | 4 |
| host2 | eth1 | 2.884 | 6.884 | 79 | 80 |
| host2 | eth2 | 2.884 | 6.884 | 4 | 3 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.884 | 40.888 | 469 | 406 |
| host1 | eth2 | 6.884 | 40.888 | 175 | 178 |
| host2 | eth1 | 6.884 | 40.888 | 618 | 413 |
| host2 | eth2 | 6.884 | 40.888 | 33 | 183 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.888 | 43.889 | 61 | 61 |
| host1 | eth2 | 40.888 | 43.889 | 3 | 3 |
| host2 | eth1 | 40.888 | 43.888 | 61 | 60 |
| host2 | eth2 | 40.888 | 43.888 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.068 | test | reboot-b-primary started in lab two-pair-strict-min-links-1 |
| -0.513 | state | lab state before the test, try 1: pass |
| -0.480 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.443 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.412 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.386 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.385 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.119 | state | All four switches run with spanning tree off. pass |
| -0.119 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.119 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.119 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | watching host bonds on host1, host2 |
| -0.118 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:37:03 |
| -0.117 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:37:03 |
| -0.116 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:a6:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:a6:03 |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.823 | quiet window | clean |
| 3.823 | step | Baseline |
| 7.823 | step | Reboot switch-b1 |
| 7.896 | reboot | dispatching the reboot to switch-b1 |
| 7.938 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.938 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.939 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.939 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.942 | reboot | switch-b1 command returned: accepted |
| 8.109 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, request absent at destination |
| 8.109 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source, request absent at destination |
| 8.883 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.885 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.885 | host1 eth1 | eligible yes → no; between 9.885 and 10.939 s |
| 11.119 | switch-a1 log | interface,info inter-pair link down |
| 13.886 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:b4:37:03 → 00:00:00:00:00:00; between 12.885 and 13.941 s |
| 14.891 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.727 | switch-b1 log | interface,info lo link up |
| 16.727 | switch-b1 log | interface,info mgmt link up |
| 16.727 | switch-b1 log | interface,info host1 link up |
| 16.886 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:b4:37:03; between 15.885 and 16.952 s |
| 18.269 | switch-a1 log | interface,info inter-pair link up |
| 18.301 | host2-to-host1 | 45 pings lost at one ping every 100 ms, traffic stopped for 4.576 to 4.784 s, request absent at destination |
| 18.302 | host1-to-host2 | 45 pings lost at one ping every 100 ms, traffic stopped for 4.576 to 4.784 s, request absent at destination |
| 18.613 | recovery | full lab state after reboot of switch-b1: fail |
| 21.479 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.946 | switch-b1 log | interface,info inter-pair link up |
| 22.951 | switch-b1 log | interface,info host1 link down |
| 22.952 | switch-b1 log | interface,info host1 link up |
| 23.136 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.887 | host1 eth1 | eligible no → yes; between 22.886 and 23.951 s |
| 23.887 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.147 | recovery | full lab state after reboot of switch-b1: pass |
| 41.147 | step | Reboot recovery |
| 44.148 | state | MLAG-state sampling stopped |
| 44.148 | state | host-bond sampling stopped |
| 44.148 | steps | last step ended |
| 45.014 | state | check after the steps: pass |
| 45.014 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.014 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.014 | state | All four switches run with spanning tree off. pass |
| 45.014 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.014 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 45.014 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.014 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.015 | streams | measurement ended; captures wait for final replies |
| 45.527 | stopped | captures and streams stopped |
| 45.554 | switch-a1 log | script,info networka reboot-b-primary end |
| 45.582 | switch-a2 log | script,info networka reboot-b-primary end |
| 45.627 | switch-b1 log | script,info networka reboot-b-primary end |
| 45.656 | switch-b2 log | script,info networka reboot-b-primary end |
| 45.658 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
