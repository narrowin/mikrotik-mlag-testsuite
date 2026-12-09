# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 219 s. The switch reported 6 s at +9.21279 s.
- Full lab state was pass at +17.1538 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00016 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00087 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00045 s.
- switch-b2 · 40 samples, 2 unreachable, longest interval 5.00727 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.879 s; first unreachable sample: switch-b2 at 8.881 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 3.878 | 32 | 29 |
| switch-a1 | ether2 | -0.122 | 3.878 | 14 | 13 |
| switch-a1 | ether3 | -0.122 | 3.878 | 82 | 78 |
| switch-a1 | ether4 | -0.122 | 3.878 | 83 | 77 |
| switch-a1 | host2 | -0.122 | 3.878 | 83 | 77 |
| switch-a1 | inter-pair | -0.122 | 3.878 | 82 | 78 |
| switch-a1 | lo | -0.122 | 3.878 | 1 | 1 |
| switch-a1 | mgmt | -0.122 | 3.878 | 33 | 30 |
| switch-a2 | ether1 | -0.122 | 3.878 | 30 | 28 |
| switch-a2 | ether2 | -0.122 | 3.878 | 13 | 14 |
| switch-a2 | ether3 | -0.122 | 3.878 | 4 | 8 |
| switch-a2 | ether4 | -0.122 | 3.878 | 8 | 3 |
| switch-a2 | host2 | -0.122 | 3.878 | 8 | 3 |
| switch-a2 | inter-pair | -0.122 | 3.878 | 4 | 8 |
| switch-a2 | mgmt | -0.122 | 3.878 | 29 | 27 |
| switch-b1 | ether1 | -0.122 | 3.879 | 32 | 31 |
| switch-b1 | ether2 | -0.122 | 3.879 | 14 | 15 |
| switch-b1 | ether3 | -0.122 | 3.879 | 67 | 73 |
| switch-b1 | ether4 | -0.122 | 3.879 | 71 | 67 |
| switch-b1 | host1 | -0.122 | 3.879 | 71 | 67 |
| switch-b1 | inter-pair | -0.122 | 3.879 | 67 | 73 |
| switch-b1 | mgmt | -0.122 | 3.879 | 31 | 30 |
| switch-b2 | ether1 | -0.121 | 3.881 | 30 | 28 |
| switch-b2 | ether2 | -0.121 | 3.881 | 15 | 14 |
| switch-b2 | ether3 | -0.121 | 3.881 | 9 | 4 |
| switch-b2 | ether4 | -0.121 | 3.881 | 8 | 4 |
| switch-b2 | host1 | -0.121 | 3.881 | 8 | 4 |
| switch-b2 | inter-pair | -0.121 | 3.881 | 9 | 4 |
| switch-b2 | lo | -0.121 | 3.881 | 1 | 1 |
| switch-b2 | mgmt | -0.121 | 3.881 | 31 | 29 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.878 | 7.878 | 29 | 27 |
| switch-a1 | ether2 | 3.878 | 7.878 | 8 | 8 |
| switch-a1 | ether3 | 3.878 | 7.878 | 82 | 81 |
| switch-a1 | ether4 | 3.878 | 7.878 | 81 | 82 |
| switch-a1 | host2 | 3.878 | 7.878 | 81 | 82 |
| switch-a1 | inter-pair | 3.878 | 7.878 | 82 | 81 |
| switch-a1 | mgmt | 3.878 | 7.878 | 29 | 26 |
| switch-a2 | ether1 | 3.878 | 7.879 | 31 | 28 |
| switch-a2 | ether2 | 3.878 | 7.879 | 8 | 8 |
| switch-a2 | ether3 | 3.878 | 7.879 | 3 | 4 |
| switch-a2 | ether4 | 3.878 | 7.879 | 3 | 4 |
| switch-a2 | host2 | 3.878 | 7.879 | 3 | 4 |
| switch-a2 | inter-pair | 3.878 | 7.879 | 3 | 4 |
| switch-a2 | mgmt | 3.878 | 7.879 | 31 | 28 |
| switch-b1 | ether1 | 3.879 | 7.879 | 29 | 25 |
| switch-b1 | ether2 | 3.879 | 7.879 | 9 | 9 |
| switch-b1 | ether3 | 3.879 | 7.879 | 80 | 80 |
| switch-b1 | ether4 | 3.879 | 7.879 | 80 | 80 |
| switch-b1 | host1 | 3.879 | 7.879 | 80 | 80 |
| switch-b1 | inter-pair | 3.879 | 7.879 | 80 | 80 |
| switch-b1 | mgmt | 3.879 | 7.879 | 29 | 25 |
| switch-b2 | ether1 | 3.881 | 7.881 | 30 | 29 |
| switch-b2 | ether2 | 3.881 | 7.881 | 9 | 9 |
| switch-b2 | ether3 | 3.881 | 7.881 | 3 | 4 |
| switch-b2 | ether4 | 3.881 | 7.881 | 4 | 4 |
| switch-b2 | host1 | 3.881 | 7.881 | 4 | 4 |
| switch-b2 | inter-pair | 3.881 | 7.881 | 3 | 4 |
| switch-b2 | mgmt | 3.881 | 7.881 | 30 | 29 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.878 | 40.882 | 338 | 285 |
| switch-a1 | ether2 | 7.878 | 40.882 | 93 | 91 |
| switch-a1 | ether3 | 7.878 | 40.882 | 670 | 672 |
| switch-a1 | ether4 | 7.878 | 40.882 | 674 | 667 |
| switch-a1 | host2 | 7.878 | 40.882 | 674 | 667 |
| switch-a1 | inter-pair | 7.878 | 40.882 | 670 | 672 |
| switch-a1 | lo | 7.878 | 40.882 | 1 | 1 |
| switch-a1 | mgmt | 7.878 | 40.882 | 340 | 284 |
| switch-a2 | ether1 | 7.879 | 40.884 | 334 | 290 |
| switch-a2 | ether2 | 7.879 | 40.884 | 91 | 93 |
| switch-a2 | ether3 | 7.879 | 40.884 | 37 | 35 |
| switch-a2 | ether4 | 7.879 | 40.884 | 39 | 32 |
| switch-a2 | host2 | 7.879 | 40.884 | 39 | 32 |
| switch-a2 | inter-pair | 7.879 | 40.884 | 37 | 35 |
| switch-a2 | lo | 7.879 | 40.884 | 1 | 1 |
| switch-a2 | mgmt | 7.879 | 40.884 | 336 | 289 |
| switch-b1 | ether1 | 7.879 | 40.883 | 336 | 288 |
| switch-b1 | ether2 | 7.879 | 40.883 | 63 | 72 |
| switch-b1 | ether3 | 7.879 | 40.883 | 674 | 672 |
| switch-b1 | ether4 | 7.879 | 40.883 | 678 | 669 |
| switch-b1 | bridge | 7.879 | 40.883 | 4 | 0 |
| switch-b1 | host1 | 7.879 | 40.883 | 678 | 669 |
| switch-b1 | inter-pair | 7.879 | 40.883 | 674 | 672 |
| switch-b1 | lo | 7.879 | 40.883 | 1 | 1 |
| switch-b1 | mgmt | 7.879 | 40.883 | 338 | 287 |
| switch-b2 | ether1 | 7.881 | 41.165 | 383 | 314 |
| switch-b2 | ether2 | 7.881 | 41.165 | 63 | 57 |
| switch-b2 | ether3 | 7.881 | 41.165 | 29 | 29 |
| switch-b2 | ether4 | 7.881 | 41.165 | 33 | 25 |
| switch-b2 | bridge | 7.881 | 41.165 | 11 | 0 |
| switch-b2 | host1 | 7.881 | 41.165 | 33 | 25 |
| switch-b2 | inter-pair | 7.881 | 41.165 | 29 | 29 |
| switch-b2 | lo | 7.881 | 41.165 | 1 | 1 |
| switch-b2 | mgmt | 7.881 | 41.165 | 355 | 293 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.882 | 43.882 | 24 | 21 |
| switch-a1 | ether2 | 40.882 | 43.882 | 8 | 8 |
| switch-a1 | ether3 | 40.882 | 43.882 | 61 | 61 |
| switch-a1 | ether4 | 40.882 | 43.882 | 61 | 61 |
| switch-a1 | host2 | 40.882 | 43.882 | 61 | 61 |
| switch-a1 | inter-pair | 40.882 | 43.882 | 61 | 61 |
| switch-a1 | mgmt | 40.882 | 43.882 | 24 | 21 |
| switch-a2 | ether1 | 40.884 | 43.885 | 23 | 22 |
| switch-a2 | ether2 | 40.884 | 43.885 | 8 | 8 |
| switch-a2 | ether3 | 40.884 | 43.885 | 2 | 3 |
| switch-a2 | ether4 | 40.884 | 43.885 | 3 | 3 |
| switch-a2 | host2 | 40.884 | 43.885 | 3 | 3 |
| switch-a2 | inter-pair | 40.884 | 43.885 | 2 | 3 |
| switch-a2 | mgmt | 40.884 | 43.885 | 23 | 22 |
| switch-b1 | ether1 | 40.883 | 43.883 | 23 | 21 |
| switch-b1 | ether2 | 40.883 | 43.883 | 8 | 8 |
| switch-b1 | ether3 | 40.883 | 43.883 | 60 | 60 |
| switch-b1 | ether4 | 40.883 | 43.883 | 60 | 61 |
| switch-b1 | host1 | 40.883 | 43.883 | 60 | 61 |
| switch-b1 | inter-pair | 40.883 | 43.883 | 60 | 60 |
| switch-b1 | mgmt | 40.883 | 43.883 | 23 | 21 |
| switch-b2 | ether1 | 41.165 | 44.165 | 24 | 22 |
| switch-b2 | ether2 | 41.165 | 44.165 | 8 | 8 |
| switch-b2 | ether3 | 41.165 | 44.165 | 3 | 3 |
| switch-b2 | ether4 | 41.165 | 44.165 | 3 | 3 |
| switch-b2 | host1 | 41.165 | 44.165 | 3 | 3 |
| switch-b2 | inter-pair | 41.165 | 44.165 | 3 | 3 |
| switch-b2 | mgmt | 41.165 | 44.165 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00205 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.0068 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.120 | 3.881 | 80 | 84 |
| host1 | eth2 | -0.120 | 3.881 | 4 | 9 |
| host2 | eth1 | -0.119 | 3.893 | 80 | 85 |
| host2 | eth2 | -0.119 | 3.893 | 4 | 7 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.881 | 7.882 | 82 | 81 |
| host1 | eth2 | 3.881 | 7.882 | 4 | 3 |
| host2 | eth1 | 3.893 | 7.893 | 81 | 81 |
| host2 | eth2 | 3.893 | 7.893 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.882 | 40.889 | 668 | 677 |
| host1 | eth2 | 7.882 | 40.889 | 33 | 40 |
| host2 | eth1 | 7.893 | 40.896 | 668 | 675 |
| host2 | eth2 | 7.893 | 40.896 | 32 | 39 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.889 | 43.890 | 60 | 60 |
| host1 | eth2 | 40.889 | 43.890 | 3 | 3 |
| host2 | eth1 | 40.896 | 43.896 | 61 | 61 |
| host2 | eth2 | 40.896 | 43.896 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.394 | test | reboot-b-secondary started in lab two-pair-strict-min-links-1 |
| -1.769 | state | lab state before the test, try 1: pass |
| -1.738 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.708 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.667 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.625 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.617 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.123 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.123 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.122 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:e0:03 |
| -0.120 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:e0:03 |
| -0.119 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:3e:03 |
| -0.119 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:3e:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.933 | quiet window | clean |
| 3.933 | step | Baseline |
| 7.934 | step | Reboot switch-b2 |
| 8.040 | reboot | dispatching the reboot to switch-b2 |
| 8.075 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.076 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.077 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.079 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.084 | reboot | switch-b2 command returned: accepted |
| 8.879 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.881 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.942 | switch-a2 log | interface,info inter-pair link down |
| 11.885 | host1 eth2 | eligible yes → no; between 10.884 and 11.950 s |
| 14.885 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:4e:e0:03 → 00:00:00:00:00:00; between 13.885 and 14.952 s |
| 14.889 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.885 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:32:ce:03; between 14.885 and 15.950 s |
| 16.301 | switch-b2 log | interface,info lo link up |
| 16.301 | switch-b2 log | interface,info mgmt link up |
| 16.301 | switch-b2 log | interface,info host1 link up |
| 17.872 | switch-a2 log | interface,info inter-pair link up |
| 18.703 | recovery | full lab state after reboot of switch-b2: fail |
| 20.978 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.084 | switch-b2 log | interface,info inter-pair link up |
| 23.092 | switch-b2 log | interface,info host1 link down |
| 23.093 | switch-b2 log | interface,info host1 link up |
| 23.163 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.881 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.887 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:32:ce:03 → 52:54:00:4e:e0:03; between 22.886 and 23.941 s |
| 25.194 | recovery | full lab state after reboot of switch-b2: pass |
| 41.194 | step | Reboot recovery |
| 44.195 | state | MLAG-state sampling stopped |
| 44.195 | state | host-bond sampling stopped |
| 44.196 | steps | last step ended |
| 46.239 | state | check after the steps: pass |
| 46.239 | state | All four switches run RouterOS 7.26rc2. pass |
| 46.239 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.239 | state | All four switches run with spanning tree off. pass |
| 46.239 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.239 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 46.239 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.239 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.239 | streams | measurement ended; captures wait for final replies |
| 46.749 | stopped | captures and streams stopped |
| 46.777 | switch-a1 log | script,info networka reboot-b-secondary end |
| 46.823 | switch-a2 log | script,info networka reboot-b-secondary end |
| 46.858 | switch-b1 log | script,info networka reboot-b-secondary end |
| 46.900 | switch-b2 log | script,info networka reboot-b-secondary end |
| 46.902 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
