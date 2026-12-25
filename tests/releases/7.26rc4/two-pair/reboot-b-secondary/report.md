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

- Uptime before dispatch was 199 s. The switch reported 6 s at +9.19317 s.
- Full lab state was pass at +16.558 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 44 samples, 0 unreachable, longest interval 1.00012 s.
- switch-b1 · 44 samples, 0 unreachable, longest interval 1.00119 s.
- switch-b2 · 39 samples, 2 unreachable, longest interval 5.00893 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.884 s; first unreachable sample: switch-b2 at 8.883 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.120 | 2.880 | 49 | 47 |
| switch-a1 | ether2 | -0.120 | 2.880 | 9 | 9 |
| switch-a1 | ether3 | -0.120 | 2.880 | 49 | 48 |
| switch-a1 | ether4 | -0.120 | 2.880 | 49 | 49 |
| switch-a1 | host2 | -0.120 | 2.880 | 49 | 49 |
| switch-a1 | inter-pair | -0.120 | 2.880 | 49 | 48 |
| switch-a1 | mgmt | -0.120 | 2.880 | 48 | 46 |
| switch-a2 | ether1 | -0.120 | 2.881 | 23 | 22 |
| switch-a2 | ether2 | -0.120 | 2.881 | 6 | 6 |
| switch-a2 | ether3 | -0.120 | 2.881 | 3 | 2 |
| switch-a2 | ether4 | -0.120 | 2.881 | 3 | 3 |
| switch-a2 | host2 | -0.120 | 2.881 | 3 | 3 |
| switch-a2 | inter-pair | -0.120 | 2.881 | 3 | 2 |
| switch-a2 | mgmt | -0.120 | 2.881 | 22 | 21 |
| switch-b1 | ether1 | -0.119 | 2.882 | 98 | 73 |
| switch-b1 | ether2 | -0.119 | 2.882 | 6 | 6 |
| switch-b1 | ether3 | -0.119 | 2.882 | 45 | 45 |
| switch-b1 | ether4 | -0.119 | 2.882 | 45 | 45 |
| switch-b1 | host1 | -0.119 | 2.882 | 45 | 45 |
| switch-b1 | inter-pair | -0.119 | 2.882 | 45 | 45 |
| switch-b1 | mgmt | -0.119 | 2.882 | 98 | 73 |
| switch-b2 | ether1 | -0.119 | 2.881 | 73 | 58 |
| switch-b2 | ether2 | -0.119 | 2.881 | 6 | 6 |
| switch-b2 | ether3 | -0.119 | 2.881 | 3 | 3 |
| switch-b2 | ether4 | -0.119 | 2.881 | 3 | 3 |
| switch-b2 | host1 | -0.119 | 2.881 | 3 | 3 |
| switch-b2 | inter-pair | -0.119 | 2.881 | 3 | 3 |
| switch-b2 | mgmt | -0.119 | 2.881 | 72 | 57 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.880 | 6.881 | 29 | 29 |
| switch-a1 | ether2 | 2.880 | 6.881 | 8 | 8 |
| switch-a1 | ether3 | 2.880 | 6.881 | 80 | 80 |
| switch-a1 | ether4 | 2.880 | 6.881 | 79 | 80 |
| switch-a1 | host2 | 2.880 | 6.881 | 79 | 80 |
| switch-a1 | inter-pair | 2.880 | 6.881 | 80 | 80 |
| switch-a1 | mgmt | 2.880 | 6.881 | 29 | 29 |
| switch-a2 | ether1 | 2.881 | 6.881 | 28 | 28 |
| switch-a2 | ether2 | 2.881 | 6.881 | 13 | 8 |
| switch-a2 | ether3 | 2.881 | 6.881 | 8 | 4 |
| switch-a2 | ether4 | 2.881 | 6.881 | 8 | 4 |
| switch-a2 | host2 | 2.881 | 6.881 | 8 | 4 |
| switch-a2 | inter-pair | 2.881 | 6.881 | 8 | 4 |
| switch-a2 | lo | 2.881 | 6.881 | 1 | 1 |
| switch-a2 | mgmt | 2.881 | 6.881 | 30 | 30 |
| switch-b1 | ether1 | 2.882 | 6.883 | 31 | 30 |
| switch-b1 | ether2 | 2.882 | 6.883 | 10 | 10 |
| switch-b1 | ether3 | 2.882 | 6.883 | 80 | 80 |
| switch-b1 | ether4 | 2.882 | 6.883 | 80 | 80 |
| switch-b1 | host1 | 2.882 | 6.883 | 80 | 80 |
| switch-b1 | inter-pair | 2.882 | 6.883 | 80 | 80 |
| switch-b1 | mgmt | 2.882 | 6.883 | 31 | 30 |
| switch-b2 | ether1 | 2.881 | 6.882 | 30 | 30 |
| switch-b2 | ether2 | 2.881 | 6.882 | 10 | 10 |
| switch-b2 | ether3 | 2.881 | 6.882 | 3 | 4 |
| switch-b2 | ether4 | 2.881 | 6.882 | 4 | 3 |
| switch-b2 | host1 | 2.881 | 6.882 | 4 | 3 |
| switch-b2 | inter-pair | 2.881 | 6.882 | 3 | 4 |
| switch-b2 | mgmt | 2.881 | 6.882 | 30 | 30 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.881 | 39.884 | 322 | 284 |
| switch-a1 | ether2 | 6.881 | 39.884 | 85 | 94 |
| switch-a1 | ether3 | 6.881 | 39.884 | 669 | 670 |
| switch-a1 | ether4 | 6.881 | 39.884 | 673 | 665 |
| switch-a1 | host2 | 6.881 | 39.884 | 673 | 665 |
| switch-a1 | inter-pair | 6.881 | 39.884 | 669 | 670 |
| switch-a1 | lo | 6.881 | 39.884 | 1 | 1 |
| switch-a1 | mgmt | 6.881 | 39.884 | 324 | 284 |
| switch-a2 | ether1 | 6.881 | 39.884 | 324 | 289 |
| switch-a2 | ether2 | 6.881 | 39.884 | 91 | 87 |
| switch-a2 | ether3 | 6.881 | 39.884 | 36 | 38 |
| switch-a2 | ether4 | 6.881 | 39.884 | 43 | 31 |
| switch-a2 | host2 | 6.881 | 39.884 | 43 | 31 |
| switch-a2 | inter-pair | 6.881 | 39.884 | 36 | 38 |
| switch-a2 | lo | 6.881 | 39.884 | 1 | 1 |
| switch-a2 | mgmt | 6.881 | 39.884 | 326 | 289 |
| switch-b1 | ether1 | 6.883 | 39.889 | 320 | 292 |
| switch-b1 | ether2 | 6.883 | 39.889 | 70 | 84 |
| switch-b1 | ether3 | 6.883 | 39.889 | 672 | 671 |
| switch-b1 | ether4 | 6.883 | 39.889 | 676 | 667 |
| switch-b1 | bridge | 6.883 | 39.889 | 4 | 0 |
| switch-b1 | host1 | 6.883 | 39.889 | 676 | 667 |
| switch-b1 | inter-pair | 6.883 | 39.889 | 672 | 671 |
| switch-b1 | lo | 6.883 | 39.889 | 1 | 1 |
| switch-b1 | mgmt | 6.883 | 39.889 | 322 | 292 |
| switch-b2 | ether1 | 6.882 | 40.124 | 370 | 309 |
| switch-b2 | ether2 | 6.882 | 40.124 | 77 | 63 |
| switch-b2 | ether3 | 6.882 | 40.124 | 33 | 34 |
| switch-b2 | ether4 | 6.882 | 40.124 | 38 | 26 |
| switch-b2 | bridge | 6.882 | 40.124 | 9 | 0 |
| switch-b2 | host1 | 6.882 | 40.124 | 38 | 26 |
| switch-b2 | inter-pair | 6.882 | 40.124 | 33 | 34 |
| switch-b2 | lo | 6.882 | 40.124 | 1 | 1 |
| switch-b2 | mgmt | 6.882 | 40.124 | 342 | 285 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 39.884 | 42.884 | 24 | 23 |
| switch-a1 | ether2 | 39.884 | 42.884 | 13 | 8 |
| switch-a1 | ether3 | 39.884 | 42.884 | 65 | 61 |
| switch-a1 | ether4 | 39.884 | 42.884 | 66 | 61 |
| switch-a1 | host2 | 39.884 | 42.884 | 66 | 61 |
| switch-a1 | inter-pair | 39.884 | 42.884 | 65 | 61 |
| switch-a1 | lo | 39.884 | 42.884 | 1 | 1 |
| switch-a1 | mgmt | 39.884 | 42.884 | 26 | 25 |
| switch-a2 | ether1 | 39.884 | 42.884 | 24 | 23 |
| switch-a2 | ether2 | 39.884 | 42.884 | 6 | 11 |
| switch-a2 | ether3 | 39.884 | 42.884 | 2 | 4 |
| switch-a2 | ether4 | 39.884 | 42.884 | 3 | 3 |
| switch-a2 | host2 | 39.884 | 42.884 | 3 | 3 |
| switch-a2 | inter-pair | 39.884 | 42.884 | 2 | 4 |
| switch-a2 | mgmt | 39.884 | 42.884 | 24 | 23 |
| switch-b1 | ether1 | 39.889 | 42.890 | 23 | 22 |
| switch-b1 | ether2 | 39.889 | 42.890 | 6 | 6 |
| switch-b1 | ether3 | 39.889 | 42.890 | 58 | 58 |
| switch-b1 | ether4 | 39.889 | 42.890 | 58 | 59 |
| switch-b1 | host1 | 39.889 | 42.890 | 58 | 59 |
| switch-b1 | inter-pair | 39.889 | 42.890 | 58 | 58 |
| switch-b1 | mgmt | 39.889 | 42.890 | 23 | 22 |
| switch-b2 | ether1 | 40.124 | 43.125 | 28 | 23 |
| switch-b2 | ether2 | 40.124 | 43.125 | 8 | 12 |
| switch-b2 | ether3 | 40.124 | 43.125 | 4 | 3 |
| switch-b2 | ether4 | 40.124 | 43.125 | 3 | 3 |
| switch-b2 | host1 | 40.124 | 43.125 | 3 | 3 |
| switch-b2 | inter-pair | 40.124 | 43.125 | 4 | 3 |
| switch-b2 | mgmt | 40.124 | 43.125 | 28 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00169 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00158 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.118 | 2.882 | 61 | 61 |
| host1 | eth2 | -0.118 | 2.882 | 3 | 3 |
| host2 | eth1 | -0.117 | 2.885 | 60 | 60 |
| host2 | eth2 | -0.117 | 2.885 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.882 | 6.884 | 79 | 80 |
| host1 | eth2 | 2.882 | 6.884 | 4 | 7 |
| host2 | eth1 | 2.885 | 6.886 | 80 | 80 |
| host2 | eth2 | 2.885 | 6.886 | 4 | 8 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.884 | 39.891 | 668 | 676 |
| host1 | eth2 | 6.884 | 39.891 | 33 | 40 |
| host2 | eth1 | 6.886 | 39.892 | 668 | 675 |
| host2 | eth2 | 6.886 | 39.892 | 32 | 43 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.891 | 42.892 | 59 | 62 |
| host1 | eth2 | 39.891 | 42.892 | 3 | 3 |
| host2 | eth1 | 39.892 | 42.892 | 59 | 64 |
| host2 | eth2 | 39.892 | 42.892 | 2 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.177 | test | reboot-b-secondary started in lab two-pair |
| -0.540 | state | lab state before the test, try 1: pass |
| -0.504 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.462 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.430 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.393 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.387 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.121 | state | All four switches run with spanning tree off. pass |
| -0.121 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.121 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.121 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | watching host bonds on host1, host2 |
| -0.120 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f9:b3:03 |
| -0.118 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f9:b3:03 |
| -0.117 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:06:03 |
| -0.117 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:06:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.877 | quiet window | clean |
| 3.878 | step | Baseline |
| 7.878 | step | Reboot switch-b2 |
| 7.972 | reboot | dispatching the reboot to switch-b2 |
| 8.012 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.012 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.014 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.014 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.015 | reboot | switch-b2 command returned: accepted |
| 8.883 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 8.884 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 10.886 | host1 eth2 | eligible yes → no; between 9.885 and 10.939 s |
| 13.886 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:f9:b3:03 → 00:00:00:00:00:00; between 12.886 and 13.941 s |
| 14.892 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.887 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:48:e0:03; between 14.886 and 15.952 s |
| 16.156 | switch-b2 log | interface,info lo link up |
| 16.156 | switch-b2 log | interface,info mgmt link up |
| 16.156 | switch-b2 log | interface,info inter-pair link up |
| 16.156 | switch-b2 log | interface,info host1 link up |
| 18.382 | recovery | full lab state after reboot of switch-b2: fail |
| 20.877 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.019 | switch-b2 log | interface,info inter-pair link down |
| 23.021 | switch-b2 log | interface,info inter-pair link up |
| 23.027 | switch-b2 log | interface,info host1 link down |
| 23.030 | switch-b2 log | interface,info host1 link up |
| 23.123 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.887 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.889 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:48:e0:03 → 52:54:00:f9:b3:03; between 22.888 and 23.954 s |
| 24.530 | recovery | full lab state after reboot of switch-b2: pass |
| 40.530 | step | Reboot recovery |
| 43.531 | state | MLAG-state sampling stopped |
| 43.531 | state | host-bond sampling stopped |
| 43.532 | steps | last step ended |
| 44.391 | state | check after the steps: pass |
| 44.391 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.391 | state | All four switches run with spanning tree off. pass |
| 44.391 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.391 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.391 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.391 | streams | measurement ended; captures wait for final replies |
| 44.904 | stopped | captures and streams stopped |
| 44.945 | switch-a1 log | script,info networka reboot-b-secondary end |
| 44.968 | switch-a2 log | script,info networka reboot-b-secondary end |
| 44.999 | switch-b1 log | script,info networka reboot-b-secondary end |
| 45.035 | switch-b2 log | script,info networka reboot-b-secondary end |
| 45.036 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
