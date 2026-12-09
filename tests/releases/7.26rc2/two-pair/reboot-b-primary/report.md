# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 131 at one ping every 100 ms | 7.47201 to 7.67901 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 130 at one ping every 100 ms | 7.48799 to 7.695 s | fail |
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

- Uptime before dispatch was 226 s. The switch reported 5 s at +8.38677 s.
- Full lab state was pass at +21.8571 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.0004 s.
- switch-a2 · 49 samples, 0 unreachable, longest interval 1.00069 s.
- switch-b1 · 44 samples, 2 unreachable, longest interval 5.00688 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00143 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.880 s; first unreachable sample: switch-b1 at 8.880 s; traffic back: host1-to-host2 at 15.692 s, host2-to-host1 at 15.708 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-b2 connected, switch-a2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 2.879 | 21 | 21 |
| switch-a1 | ether2 | -0.122 | 2.879 | 7 | 10 |
| switch-a1 | ether3 | -0.122 | 2.879 | 53 | 52 |
| switch-a1 | ether4 | -0.122 | 2.879 | 53 | 53 |
| switch-a1 | host2 | -0.122 | 2.879 | 53 | 53 |
| switch-a1 | inter-pair | -0.122 | 2.879 | 53 | 52 |
| switch-a1 | mgmt | -0.122 | 2.879 | 20 | 20 |
| switch-a2 | ether1 | -0.120 | 2.880 | 22 | 18 |
| switch-a2 | ether2 | -0.120 | 2.880 | 9 | 6 |
| switch-a2 | ether3 | -0.120 | 2.880 | 3 | 3 |
| switch-a2 | ether4 | -0.120 | 2.880 | 3 | 3 |
| switch-a2 | host2 | -0.120 | 2.880 | 3 | 3 |
| switch-a2 | inter-pair | -0.120 | 2.880 | 3 | 3 |
| switch-a2 | mgmt | -0.120 | 2.880 | 22 | 18 |
| switch-b1 | ether1 | -0.121 | 2.879 | 21 | 21 |
| switch-b1 | ether2 | -0.121 | 2.879 | 6 | 6 |
| switch-b1 | ether3 | -0.121 | 2.879 | 52 | 53 |
| switch-b1 | ether4 | -0.121 | 2.879 | 53 | 53 |
| switch-b1 | host1 | -0.121 | 2.879 | 53 | 53 |
| switch-b1 | inter-pair | -0.121 | 2.879 | 52 | 53 |
| switch-b1 | mgmt | -0.121 | 2.879 | 20 | 20 |
| switch-b2 | ether1 | -0.121 | 2.880 | 23 | 22 |
| switch-b2 | ether2 | -0.121 | 2.880 | 6 | 6 |
| switch-b2 | ether3 | -0.121 | 2.880 | 3 | 2 |
| switch-b2 | ether4 | -0.121 | 2.880 | 3 | 3 |
| switch-b2 | host1 | -0.121 | 2.880 | 3 | 3 |
| switch-b2 | inter-pair | -0.121 | 2.880 | 3 | 2 |
| switch-b2 | mgmt | -0.121 | 2.880 | 22 | 21 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.879 | 6.879 | 32 | 29 |
| switch-a1 | ether2 | 2.879 | 6.879 | 8 | 8 |
| switch-a1 | ether3 | 2.879 | 6.879 | 80 | 80 |
| switch-a1 | ether4 | 2.879 | 6.879 | 80 | 79 |
| switch-a1 | host2 | 2.879 | 6.879 | 80 | 79 |
| switch-a1 | inter-pair | 2.879 | 6.879 | 80 | 80 |
| switch-a1 | mgmt | 2.879 | 6.879 | 32 | 29 |
| switch-a2 | ether1 | 2.880 | 6.881 | 31 | 28 |
| switch-a2 | ether2 | 2.880 | 6.881 | 10 | 9 |
| switch-a2 | ether3 | 2.880 | 6.881 | 4 | 3 |
| switch-a2 | ether4 | 2.880 | 6.881 | 4 | 4 |
| switch-a2 | host2 | 2.880 | 6.881 | 4 | 4 |
| switch-a2 | inter-pair | 2.880 | 6.881 | 4 | 3 |
| switch-a2 | mgmt | 2.880 | 6.881 | 31 | 28 |
| switch-b1 | ether1 | 2.879 | 6.880 | 32 | 30 |
| switch-b1 | ether2 | 2.879 | 6.880 | 10 | 10 |
| switch-b1 | ether3 | 2.879 | 6.880 | 80 | 80 |
| switch-b1 | ether4 | 2.879 | 6.880 | 79 | 80 |
| switch-b1 | host1 | 2.879 | 6.880 | 79 | 80 |
| switch-b1 | inter-pair | 2.879 | 6.880 | 80 | 80 |
| switch-b1 | mgmt | 2.879 | 6.880 | 32 | 30 |
| switch-b2 | ether1 | 2.880 | 6.880 | 30 | 28 |
| switch-b2 | ether2 | 2.880 | 6.880 | 10 | 10 |
| switch-b2 | ether3 | 2.880 | 6.880 | 4 | 4 |
| switch-b2 | ether4 | 2.880 | 6.880 | 3 | 4 |
| switch-b2 | host1 | 2.880 | 6.880 | 3 | 4 |
| switch-b2 | inter-pair | 2.880 | 6.880 | 4 | 4 |
| switch-b2 | mgmt | 2.880 | 6.880 | 30 | 28 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.879 | 44.883 | 383 | 338 |
| switch-a1 | ether2 | 6.879 | 44.883 | 105 | 105 |
| switch-a1 | ether3 | 6.879 | 44.883 | 625 | 515 |
| switch-a1 | ether4 | 6.879 | 44.883 | 518 | 656 |
| switch-a1 | host2 | 6.879 | 44.883 | 518 | 656 |
| switch-a1 | inter-pair | 6.879 | 44.883 | 625 | 515 |
| switch-a1 | lo | 6.879 | 44.883 | 1 | 1 |
| switch-a1 | mgmt | 6.879 | 44.883 | 385 | 337 |
| switch-a2 | ether1 | 6.881 | 44.886 | 378 | 343 |
| switch-a2 | ether2 | 6.881 | 44.886 | 105 | 105 |
| switch-a2 | ether3 | 6.881 | 44.886 | 39 | 65 |
| switch-a2 | ether4 | 6.881 | 44.886 | 65 | 36 |
| switch-a2 | host2 | 6.881 | 44.886 | 65 | 36 |
| switch-a2 | inter-pair | 6.881 | 44.886 | 39 | 65 |
| switch-a2 | lo | 6.881 | 44.886 | 1 | 1 |
| switch-a2 | mgmt | 6.881 | 44.886 | 380 | 342 |
| switch-b1 | ether1 | 6.880 | 44.965 | 431 | 358 |
| switch-b1 | ether2 | 6.880 | 44.965 | 115 | 159 |
| switch-b1 | ether3 | 6.880 | 44.965 | 511 | 574 |
| switch-b1 | ether4 | 6.880 | 44.965 | 527 | 469 |
| switch-b1 | bridge | 6.880 | 44.965 | 11 | 0 |
| switch-b1 | host1 | 6.880 | 44.965 | 527 | 469 |
| switch-b1 | inter-pair | 6.880 | 44.965 | 511 | 574 |
| switch-b1 | lo | 6.880 | 44.965 | 2 | 2 |
| switch-b1 | mgmt | 6.880 | 44.965 | 406 | 337 |
| switch-b2 | ether1 | 6.880 | 44.885 | 386 | 341 |
| switch-b2 | ether2 | 6.880 | 44.885 | 169 | 119 |
| switch-b2 | ether3 | 6.880 | 44.885 | 64 | 39 |
| switch-b2 | ether4 | 6.880 | 44.885 | 80 | 142 |
| switch-b2 | bridge | 6.880 | 44.885 | 4 | 0 |
| switch-b2 | host1 | 6.880 | 44.885 | 80 | 142 |
| switch-b2 | inter-pair | 6.880 | 44.885 | 64 | 39 |
| switch-b2 | lo | 6.880 | 44.885 | 2 | 2 |
| switch-b2 | mgmt | 6.880 | 44.885 | 390 | 342 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.883 | 47.883 | 25 | 23 |
| switch-a1 | ether2 | 44.883 | 47.883 | 13 | 8 |
| switch-a1 | ether3 | 44.883 | 47.883 | 62 | 66 |
| switch-a1 | ether4 | 44.883 | 47.883 | 65 | 62 |
| switch-a1 | host2 | 44.883 | 47.883 | 65 | 62 |
| switch-a1 | inter-pair | 44.883 | 47.883 | 62 | 66 |
| switch-a1 | mgmt | 44.883 | 47.883 | 25 | 23 |
| switch-a2 | ether1 | 44.886 | 47.886 | 24 | 24 |
| switch-a2 | ether2 | 44.886 | 47.886 | 6 | 11 |
| switch-a2 | ether3 | 44.886 | 47.886 | 3 | 3 |
| switch-a2 | ether4 | 44.886 | 47.886 | 3 | 3 |
| switch-a2 | host2 | 44.886 | 47.886 | 3 | 3 |
| switch-a2 | inter-pair | 44.886 | 47.886 | 3 | 3 |
| switch-a2 | mgmt | 44.886 | 47.886 | 24 | 24 |
| switch-b1 | ether1 | 44.965 | 47.965 | 24 | 24 |
| switch-b1 | ether2 | 44.965 | 47.965 | 7 | 6 |
| switch-b1 | ether3 | 44.965 | 47.965 | 60 | 62 |
| switch-b1 | ether4 | 44.965 | 47.965 | 61 | 61 |
| switch-b1 | host1 | 44.965 | 47.965 | 61 | 61 |
| switch-b1 | inter-pair | 44.965 | 47.965 | 60 | 62 |
| switch-b1 | mgmt | 44.965 | 47.965 | 24 | 24 |
| switch-b2 | ether1 | 44.885 | 47.885 | 23 | 20 |
| switch-b2 | ether2 | 44.885 | 47.885 | 6 | 12 |
| switch-b2 | ether3 | 44.885 | 47.885 | 3 | 3 |
| switch-b2 | ether4 | 44.885 | 47.885 | 3 | 3 |
| switch-b2 | host1 | 44.885 | 47.885 | 3 | 3 |
| switch-b2 | inter-pair | 44.885 | 47.885 | 3 | 3 |
| switch-b2 | mgmt | 44.885 | 47.885 | 23 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00106 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00121 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.119 | 2.882 | 61 | 61 |
| host1 | eth2 | -0.119 | 2.882 | 3 | 3 |
| host2 | eth1 | -0.119 | 2.882 | 61 | 60 |
| host2 | eth2 | -0.119 | 2.882 | 2 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.882 | 6.882 | 80 | 80 |
| host1 | eth2 | 2.882 | 6.882 | 4 | 4 |
| host2 | eth1 | 2.882 | 6.883 | 80 | 80 |
| host2 | eth2 | 2.882 | 6.883 | 4 | 3 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.882 | 44.891 | 507 | 536 |
| host1 | eth2 | 6.882 | 44.891 | 141 | 80 |
| host2 | eth1 | 6.883 | 44.888 | 655 | 522 |
| host2 | eth2 | 6.883 | 44.888 | 37 | 66 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.891 | 47.891 | 61 | 61 |
| host1 | eth2 | 44.891 | 47.891 | 3 | 2 |
| host2 | eth1 | 44.888 | 47.889 | 62 | 61 |
| host2 | eth2 | 44.888 | 47.889 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.044 | test | reboot-b-primary started in lab two-pair |
| -1.449 | state | lab state before the test, try 1: pass |
| -1.416 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.375 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.344 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.312 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.308 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | check before the steps: pass |
| -0.122 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.122 | state | All four switches run with spanning tree off. pass |
| -0.122 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.122 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.122 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:04:03 |
| -0.119 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c4:04:03 |
| -0.119 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:03:dd:03 |
| -0.119 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:03:dd:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.862 | quiet window | clean |
| 3.862 | step | Baseline |
| 7.863 | step | Reboot switch-b1 |
| 7.975 | reboot | dispatching the reboot to switch-b1 |
| 8.012 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.015 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.016 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.018 | reboot | switch-b1 command returned: accepted |
| 8.019 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.220 | host1-to-host2 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.472 to 7.679 s, reply absent at source, request absent at destination |
| 8.220 | host2-to-host1 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.695 s, request absent at destination |
| 8.880 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.880 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.882 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:c4:04:03 → 52:54:00:3e:56:03; between 7.882 and 8.948 s |
| 11.883 | host1 eth1 | eligible yes → no; between 10.882 and 11.938 s |
| 14.884 | host1 eth1 | partner system 52:54:00:c4:04:03 → 00:00:00:00:00:00; between 13.882 and 14.949 s |
| 14.884 | host1 eth2 | eligible no → yes; between 13.882 and 14.949 s |
| 14.887 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.884 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:c4:04:03; between 14.883 and 15.933 s |
| 15.988 | switch-b1 log | interface,info lo link up |
| 15.988 | switch-b1 log | interface,info mgmt link up |
| 15.988 | switch-b1 log | interface,info inter-pair link up |
| 15.988 | switch-b1 log | interface,info host1 link up |
| 17.356 | host1-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.825 to 6.033 s, reply absent at source, request absent at destination |
| 17.372 | host2-to-host1 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.824 to 6.032 s, request absent at destination |
| 17.515 | recovery | full lab state after reboot of switch-b1: fail |
| 20.718 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.026 | switch-b1 log | interface,info inter-pair link down |
| 23.026 | switch-b1 log | interface,info inter-pair link up |
| 23.031 | switch-b1 log | interface,info host1 link down |
| 23.032 | switch-b1 log | interface,info host1 link up |
| 23.667 | recovery | full lab state after reboot of switch-b1: fail |
| 23.883 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.885 | host1 eth1 | eligible no → yes; between 22.884 and 23.939 s |
| 23.885 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:3e:56:03 → 52:54:00:c4:04:03; between 22.884 and 23.939 s |
| 23.963 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.832 | recovery | full lab state after reboot of switch-b1: pass |
| 45.832 | step | Reboot recovery |
| 48.833 | state | MLAG-state sampling stopped |
| 48.833 | state | host-bond sampling stopped |
| 48.833 | steps | last step ended |
| 50.629 | state | check after the steps: pass |
| 50.629 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.629 | state | All four switches run with spanning tree off. pass |
| 50.629 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.629 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.629 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.629 | streams | measurement ended; captures wait for final replies |
| 51.138 | stopped | captures and streams stopped |
| 51.160 | switch-a1 log | script,info networka reboot-b-primary end |
| 51.186 | switch-a2 log | script,info networka reboot-b-primary end |
| 51.233 | switch-b1 log | script,info networka reboot-b-primary end |
| 51.263 | switch-b2 log | script,info networka reboot-b-primary end |
| 51.266 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
