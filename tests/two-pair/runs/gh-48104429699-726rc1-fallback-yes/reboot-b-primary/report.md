# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 133 at one ping every 100 ms | 13.448 to 13.6594 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 131 at one ping every 100 ms | 13.5201 to 13.7281 s | fail |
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

- Uptime before dispatch was 165 s. The switch reported 5 s at +7.28807 s.
- Full lab state was pass at +20.7271 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00017 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00023 s.
- switch-b1 · 44 samples, 2 unreachable, longest interval 5.00662 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00094 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.889 s; first unreachable sample: switch-b1 at 7.887 s; traffic back: host1-to-host2 at 21.554 s, host2-to-host1 at 21.634 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.114 | 2.886 | 22 | 21 |
| switch-a1 | ether2 | -0.114 | 2.886 | 7 | 6 |
| switch-a1 | ether3 | -0.114 | 2.886 | 52 | 51 |
| switch-a1 | ether4 | -0.114 | 2.886 | 51 | 52 |
| switch-a1 | host2 | -0.114 | 2.886 | 51 | 52 |
| switch-a1 | inter-pair | -0.114 | 2.886 | 52 | 51 |
| switch-a1 | mgmt | -0.114 | 2.886 | 21 | 20 |
| switch-a2 | ether1 | -0.114 | 2.886 | 25 | 24 |
| switch-a2 | ether2 | -0.114 | 2.886 | 7 | 8 |
| switch-a2 | ether3 | -0.114 | 2.886 | 2 | 3 |
| switch-a2 | ether4 | -0.114 | 2.886 | 2 | 3 |
| switch-a2 | host2 | -0.114 | 2.886 | 2 | 3 |
| switch-a2 | inter-pair | -0.114 | 2.886 | 2 | 3 |
| switch-a2 | mgmt | -0.114 | 2.886 | 24 | 23 |
| switch-b1 | ether1 | -0.114 | 2.887 | 23 | 21 |
| switch-b1 | ether2 | -0.114 | 2.887 | 9 | 8 |
| switch-b1 | ether3 | -0.114 | 2.887 | 53 | 54 |
| switch-b1 | ether4 | -0.114 | 2.887 | 54 | 53 |
| switch-b1 | host1 | -0.114 | 2.887 | 54 | 53 |
| switch-b1 | inter-pair | -0.114 | 2.887 | 53 | 54 |
| switch-b1 | mgmt | -0.114 | 2.887 | 22 | 20 |
| switch-b2 | ether1 | -0.113 | 2.887 | 23 | 20 |
| switch-b2 | ether2 | -0.113 | 2.887 | 8 | 9 |
| switch-b2 | ether3 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | ether4 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | host1 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | inter-pair | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | mgmt | -0.113 | 2.887 | 22 | 19 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.886 | 6.886 | 28 | 25 |
| switch-a1 | ether2 | 2.886 | 6.886 | 10 | 10 |
| switch-a1 | ether3 | 2.886 | 6.886 | 82 | 82 |
| switch-a1 | ether4 | 2.886 | 6.886 | 82 | 82 |
| switch-a1 | host2 | 2.886 | 6.886 | 82 | 82 |
| switch-a1 | inter-pair | 2.886 | 6.886 | 82 | 82 |
| switch-a1 | mgmt | 2.886 | 6.886 | 28 | 25 |
| switch-a2 | ether1 | 2.886 | 6.887 | 30 | 29 |
| switch-a2 | ether2 | 2.886 | 6.887 | 10 | 10 |
| switch-a2 | ether3 | 2.886 | 6.887 | 4 | 3 |
| switch-a2 | ether4 | 2.886 | 6.887 | 4 | 3 |
| switch-a2 | host2 | 2.886 | 6.887 | 4 | 3 |
| switch-a2 | inter-pair | 2.886 | 6.887 | 4 | 3 |
| switch-a2 | mgmt | 2.886 | 6.887 | 30 | 29 |
| switch-b1 | ether1 | 2.887 | 6.887 | 31 | 29 |
| switch-b1 | ether2 | 2.887 | 6.887 | 10 | 10 |
| switch-b1 | ether3 | 2.887 | 6.887 | 80 | 80 |
| switch-b1 | ether4 | 2.887 | 6.887 | 80 | 80 |
| switch-b1 | host1 | 2.887 | 6.887 | 80 | 80 |
| switch-b1 | inter-pair | 2.887 | 6.887 | 80 | 80 |
| switch-b1 | mgmt | 2.887 | 6.887 | 31 | 29 |
| switch-b2 | ether1 | 2.887 | 6.888 | 31 | 29 |
| switch-b2 | ether2 | 2.887 | 6.888 | 10 | 10 |
| switch-b2 | ether3 | 2.887 | 6.888 | 3 | 3 |
| switch-b2 | ether4 | 2.887 | 6.888 | 4 | 4 |
| switch-b2 | host1 | 2.887 | 6.888 | 4 | 4 |
| switch-b2 | inter-pair | 2.887 | 6.888 | 3 | 3 |
| switch-b2 | mgmt | 2.887 | 6.888 | 31 | 29 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.886 | 43.890 | 375 | 314 |
| switch-a1 | ether2 | 6.886 | 43.890 | 100 | 100 |
| switch-a1 | ether3 | 6.886 | 43.890 | 576 | 496 |
| switch-a1 | ether4 | 6.886 | 43.890 | 495 | 615 |
| switch-a1 | host2 | 6.886 | 43.890 | 495 | 615 |
| switch-a1 | inter-pair | 6.886 | 43.890 | 576 | 496 |
| switch-a1 | lo | 6.886 | 43.890 | 1 | 1 |
| switch-a1 | mgmt | 6.886 | 43.890 | 377 | 313 |
| switch-a2 | ether1 | 6.887 | 43.890 | 372 | 329 |
| switch-a2 | ether2 | 6.887 | 43.890 | 100 | 100 |
| switch-a2 | ether3 | 6.887 | 43.890 | 39 | 47 |
| switch-a2 | ether4 | 6.887 | 43.890 | 48 | 36 |
| switch-a2 | host2 | 6.887 | 43.890 | 48 | 36 |
| switch-a2 | inter-pair | 6.887 | 43.890 | 39 | 47 |
| switch-a2 | lo | 6.887 | 43.890 | 1 | 1 |
| switch-a2 | mgmt | 6.887 | 43.890 | 374 | 328 |
| switch-b1 | ether1 | 6.887 | 44.112 | 426 | 354 |
| switch-b1 | ether2 | 6.887 | 44.112 | 82 | 71 |
| switch-b1 | ether3 | 6.887 | 44.112 | 470 | 522 |
| switch-b1 | ether4 | 6.887 | 44.112 | 471 | 519 |
| switch-b1 | bridge | 6.887 | 44.112 | 11 | 0 |
| switch-b1 | host1 | 6.887 | 44.112 | 471 | 519 |
| switch-b1 | inter-pair | 6.887 | 44.112 | 470 | 522 |
| switch-b1 | lo | 6.887 | 44.112 | 2 | 2 |
| switch-b1 | mgmt | 6.887 | 44.112 | 402 | 336 |
| switch-b2 | ether1 | 6.888 | 43.892 | 365 | 315 |
| switch-b2 | ether2 | 6.888 | 43.892 | 78 | 92 |
| switch-b2 | ether3 | 6.888 | 43.892 | 47 | 39 |
| switch-b2 | ether4 | 6.888 | 43.892 | 42 | 37 |
| switch-b2 | bridge | 6.888 | 43.892 | 4 | 0 |
| switch-b2 | host1 | 6.888 | 43.892 | 42 | 37 |
| switch-b2 | inter-pair | 6.888 | 43.892 | 47 | 39 |
| switch-b2 | lo | 6.888 | 43.892 | 2 | 2 |
| switch-b2 | mgmt | 6.888 | 43.892 | 369 | 316 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.890 | 46.890 | 24 | 20 |
| switch-a1 | ether2 | 43.890 | 46.890 | 8 | 8 |
| switch-a1 | ether3 | 43.890 | 46.890 | 60 | 61 |
| switch-a1 | ether4 | 43.890 | 46.890 | 60 | 61 |
| switch-a1 | host2 | 43.890 | 46.890 | 60 | 61 |
| switch-a1 | inter-pair | 43.890 | 46.890 | 60 | 61 |
| switch-a1 | mgmt | 43.890 | 46.890 | 24 | 20 |
| switch-a2 | ether1 | 43.890 | 46.890 | 24 | 21 |
| switch-a2 | ether2 | 43.890 | 46.890 | 8 | 8 |
| switch-a2 | ether3 | 43.890 | 46.890 | 2 | 2 |
| switch-a2 | ether4 | 43.890 | 46.890 | 2 | 3 |
| switch-a2 | host2 | 43.890 | 46.890 | 2 | 3 |
| switch-a2 | inter-pair | 43.890 | 46.890 | 2 | 2 |
| switch-a2 | mgmt | 43.890 | 46.890 | 24 | 21 |
| switch-b1 | ether1 | 44.112 | 47.112 | 23 | 23 |
| switch-b1 | ether2 | 44.112 | 47.112 | 7 | 6 |
| switch-b1 | ether3 | 44.112 | 47.112 | 59 | 60 |
| switch-b1 | ether4 | 44.112 | 47.112 | 59 | 59 |
| switch-b1 | host1 | 44.112 | 47.112 | 59 | 59 |
| switch-b1 | inter-pair | 44.112 | 47.112 | 59 | 60 |
| switch-b1 | mgmt | 44.112 | 47.112 | 23 | 23 |
| switch-b2 | ether1 | 43.892 | 46.892 | 24 | 22 |
| switch-b2 | ether2 | 43.892 | 46.892 | 6 | 8 |
| switch-b2 | ether3 | 43.892 | 46.892 | 3 | 3 |
| switch-b2 | ether4 | 43.892 | 46.892 | 2 | 3 |
| switch-b2 | host1 | 43.892 | 46.892 | 2 | 3 |
| switch-b2 | inter-pair | 43.892 | 46.892 | 3 | 3 |
| switch-b2 | mgmt | 43.892 | 46.892 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00062 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00211 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.111 | 2.889 | 61 | 61 |
| host1 | eth2 | -0.111 | 2.889 | 3 | 3 |
| host2 | eth1 | -0.113 | 2.888 | 62 | 61 |
| host2 | eth2 | -0.113 | 2.888 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.889 | 6.890 | 80 | 80 |
| host1 | eth2 | 2.889 | 6.890 | 4 | 3 |
| host2 | eth1 | 2.888 | 6.888 | 80 | 79 |
| host2 | eth2 | 2.888 | 6.888 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.890 | 43.893 | 578 | 501 |
| host1 | eth2 | 6.890 | 43.893 | 38 | 42 |
| host2 | eth1 | 6.888 | 43.894 | 618 | 497 |
| host2 | eth2 | 6.888 | 43.894 | 36 | 47 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.893 | 46.894 | 61 | 60 |
| host1 | eth2 | 43.893 | 46.894 | 3 | 3 |
| host2 | eth1 | 43.894 | 46.894 | 61 | 61 |
| host2 | eth2 | 43.894 | 46.894 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.916 | test | reboot-b-primary started in lab two-pair |
| -1.400 | state | lab state before the test, try 1: pass |
| -1.367 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.324 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.284 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.247 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.240 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.115 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | watching host bonds on host1, host2 |
| -0.114 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.113 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:84:4e:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:84:4e:03 |
| -0.111 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.111 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:df:97:03 |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.794 | quiet window | clean |
| 3.794 | step | Baseline |
| 7.794 | step | Reboot switch-b1 |
| 7.864 | reboot | dispatching the reboot to switch-b1 |
| 7.887 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 7.901 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.902 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.903 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.904 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.907 | reboot | switch-b1 command returned: accepted |
| 8.106 | host1-to-host2 | 132 pings lost at one ping every 100 ms, traffic stopped for 13.448 to 13.659 s, request absent at destination |
| 8.114 | host2-to-host1 | 131 pings lost at one ping every 100 ms, traffic stopped for 13.52 to 13.728 s, request absent at destination |
| 8.889 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.890 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:df:97:03 → 52:54:00:e3:57:03 |
| 11.890 | host1 eth1 | eligible yes → no |
| 13.894 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.331 | recovery | full lab state after reboot of switch-b1: fail |
| 18.783 | switch-b1 log | bridge,warning "bridge" peer link down |
| 21.891 | host1 eth1 | eligible no → yes |
| 22.469 | recovery | full lab state after reboot of switch-b1: fail |
| 22.906 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 22.908 | switch-b1 log | interface,info inter-pair link down |
| 22.908 | switch-b1 log | interface,info inter-pair link up |
| 22.912 | switch-b1 log | interface,info host1 link down |
| 22.913 | switch-b1 log | interface,info host1 link up |
| 23.110 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.890 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.891 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:e3:57:03 → 52:54:00:df:97:03 |
| 28.591 | recovery | full lab state after reboot of switch-b1: pass |
| 44.591 | step | Reboot recovery |
| 47.592 | state | MLAG-state sampling stopped |
| 47.592 | state | host-bond sampling stopped |
| 47.592 | steps | last step ended |
| 49.361 | state | check after the steps: pass |
| 49.361 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.361 | state | All four switches run with spanning tree off. pass |
| 49.361 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.361 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.361 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.361 | streams | measurement ended; captures wait for final replies |
| 49.868 | stopped | captures and streams stopped |
| 49.892 | switch-a1 log | script,info networka reboot-b-primary end |
| 49.934 | switch-a2 log | script,info networka reboot-b-primary end |
| 49.963 | switch-b1 log | script,info networka reboot-b-primary end |
| 50.006 | switch-b2 log | script,info networka reboot-b-primary end |
| 50.010 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
