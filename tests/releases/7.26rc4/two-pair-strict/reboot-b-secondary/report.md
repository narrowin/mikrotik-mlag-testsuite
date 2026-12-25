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

- Uptime before dispatch was 207 s. The switch reported 14 s at +17.1685 s.
- Full lab state was pass at +25.1564 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 53 samples, 0 unreachable, longest interval 1.00327 s.
- switch-a2 · 53 samples, 0 unreachable, longest interval 1.00062 s.
- switch-b1 · 53 samples, 0 unreachable, longest interval 1.00011 s.
- switch-b2 · 41 samples, 4 unreachable, longest interval 5.00863 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.882 s; first unreachable sample: switch-b2 at 8.885 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-b1 connected, switch-a2 connected, switch-b2 connected, switch-a1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.118 | 2.885 | 39 | 31 |
| switch-a1 | ether2 | -0.118 | 2.885 | 8 | 8 |
| switch-a1 | ether3 | -0.118 | 2.885 | 57 | 57 |
| switch-a1 | ether4 | -0.118 | 2.885 | 57 | 57 |
| switch-a1 | host2 | -0.118 | 2.885 | 57 | 57 |
| switch-a1 | inter-pair | -0.118 | 2.885 | 57 | 57 |
| switch-a1 | mgmt | -0.118 | 2.885 | 38 | 30 |
| switch-a2 | ether1 | -0.119 | 2.882 | 109 | 88 |
| switch-a2 | ether2 | -0.119 | 2.882 | 6 | 6 |
| switch-a2 | ether3 | -0.119 | 2.882 | 3 | 3 |
| switch-a2 | ether4 | -0.119 | 2.882 | 3 | 2 |
| switch-a2 | host2 | -0.119 | 2.882 | 3 | 2 |
| switch-a2 | inter-pair | -0.119 | 2.882 | 3 | 3 |
| switch-a2 | mgmt | -0.119 | 2.882 | 108 | 87 |
| switch-b1 | ether1 | -0.119 | 2.881 | 51 | 42 |
| switch-b1 | ether2 | -0.119 | 2.881 | 8 | 8 |
| switch-b1 | ether3 | -0.119 | 2.881 | 54 | 55 |
| switch-b1 | ether4 | -0.119 | 2.881 | 54 | 55 |
| switch-b1 | host1 | -0.119 | 2.881 | 54 | 55 |
| switch-b1 | inter-pair | -0.119 | 2.881 | 54 | 55 |
| switch-b1 | mgmt | -0.119 | 2.881 | 50 | 41 |
| switch-b2 | ether1 | -0.117 | 2.884 | 65 | 52 |
| switch-b2 | ether2 | -0.117 | 2.884 | 6 | 6 |
| switch-b2 | ether3 | -0.117 | 2.884 | 2 | 3 |
| switch-b2 | ether4 | -0.117 | 2.884 | 3 | 3 |
| switch-b2 | host1 | -0.117 | 2.884 | 3 | 3 |
| switch-b2 | inter-pair | -0.117 | 2.884 | 2 | 3 |
| switch-b2 | mgmt | -0.117 | 2.884 | 64 | 51 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.885 | 31 | 31 |
| switch-a1 | ether2 | 2.885 | 6.885 | 13 | 8 |
| switch-a1 | ether3 | 2.885 | 6.885 | 85 | 79 |
| switch-a1 | ether4 | 2.885 | 6.885 | 84 | 79 |
| switch-a1 | host2 | 2.885 | 6.885 | 84 | 79 |
| switch-a1 | inter-pair | 2.885 | 6.885 | 85 | 79 |
| switch-a1 | lo | 2.885 | 6.885 | 1 | 1 |
| switch-a1 | mgmt | 2.885 | 6.885 | 33 | 33 |
| switch-a2 | ether1 | 2.882 | 6.882 | 30 | 27 |
| switch-a2 | ether2 | 2.882 | 6.882 | 10 | 15 |
| switch-a2 | ether3 | 2.882 | 6.882 | 3 | 4 |
| switch-a2 | ether4 | 2.882 | 6.882 | 3 | 4 |
| switch-a2 | host2 | 2.882 | 6.882 | 3 | 4 |
| switch-a2 | inter-pair | 2.882 | 6.882 | 3 | 4 |
| switch-a2 | mgmt | 2.882 | 6.882 | 30 | 27 |
| switch-b1 | ether1 | 2.881 | 6.882 | 30 | 28 |
| switch-b1 | ether2 | 2.881 | 6.882 | 12 | 8 |
| switch-b1 | ether3 | 2.881 | 6.882 | 80 | 85 |
| switch-b1 | ether4 | 2.881 | 6.882 | 84 | 79 |
| switch-b1 | host1 | 2.881 | 6.882 | 84 | 79 |
| switch-b1 | inter-pair | 2.881 | 6.882 | 80 | 85 |
| switch-b1 | mgmt | 2.881 | 6.882 | 30 | 28 |
| switch-b2 | ether1 | 2.884 | 6.884 | 28 | 28 |
| switch-b2 | ether2 | 2.884 | 6.884 | 10 | 14 |
| switch-b2 | ether3 | 2.884 | 6.884 | 4 | 3 |
| switch-b2 | ether4 | 2.884 | 6.884 | 4 | 4 |
| switch-b2 | host1 | 2.884 | 6.884 | 4 | 4 |
| switch-b2 | inter-pair | 2.884 | 6.884 | 4 | 3 |
| switch-b2 | mgmt | 2.884 | 6.884 | 28 | 28 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 48.897 | 415 | 375 |
| switch-a1 | ether2 | 6.885 | 48.897 | 108 | 116 |
| switch-a1 | ether3 | 6.885 | 48.897 | 851 | 852 |
| switch-a1 | ether4 | 6.885 | 48.897 | 856 | 849 |
| switch-a1 | host2 | 6.885 | 48.897 | 856 | 849 |
| switch-a1 | inter-pair | 6.885 | 48.897 | 851 | 852 |
| switch-a1 | lo | 6.885 | 48.897 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 48.897 | 417 | 376 |
| switch-a2 | ether1 | 6.882 | 48.887 | 410 | 366 |
| switch-a2 | ether2 | 6.882 | 48.887 | 116 | 108 |
| switch-a2 | ether3 | 6.882 | 48.887 | 36 | 39 |
| switch-a2 | ether4 | 6.882 | 48.887 | 55 | 41 |
| switch-a2 | host2 | 6.882 | 48.887 | 55 | 41 |
| switch-a2 | inter-pair | 6.882 | 48.887 | 36 | 39 |
| switch-a2 | lo | 6.882 | 48.887 | 1 | 1 |
| switch-a2 | mgmt | 6.882 | 48.887 | 412 | 367 |
| switch-b1 | ether1 | 6.882 | 48.885 | 406 | 353 |
| switch-b1 | ether2 | 6.882 | 48.885 | 80 | 88 |
| switch-b1 | ether3 | 6.882 | 48.885 | 852 | 851 |
| switch-b1 | ether4 | 6.882 | 48.885 | 856 | 849 |
| switch-b1 | bridge | 6.882 | 48.885 | 4 | 0 |
| switch-b1 | host1 | 6.882 | 48.885 | 856 | 849 |
| switch-b1 | inter-pair | 6.882 | 48.885 | 852 | 851 |
| switch-b1 | lo | 6.882 | 48.885 | 1 | 1 |
| switch-b1 | mgmt | 6.882 | 48.885 | 408 | 354 |
| switch-b2 | ether1 | 6.884 | 48.905 | 375 | 318 |
| switch-b2 | ether2 | 6.884 | 48.905 | 79 | 73 |
| switch-b2 | ether3 | 6.884 | 48.905 | 33 | 23 |
| switch-b2 | ether4 | 6.884 | 48.905 | 33 | 25 |
| switch-b2 | bridge | 6.884 | 48.905 | 2 | 0 |
| switch-b2 | host1 | 6.884 | 48.905 | 33 | 25 |
| switch-b2 | inter-pair | 6.884 | 48.905 | 33 | 23 |
| switch-b2 | lo | 6.884 | 48.905 | 2 | 2 |
| switch-b2 | mgmt | 6.884 | 48.905 | 353 | 302 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 48.897 | 51.897 | 27 | 24 |
| switch-a1 | ether2 | 48.897 | 51.897 | 10 | 6 |
| switch-a1 | ether3 | 48.897 | 51.897 | 61 | 66 |
| switch-a1 | ether4 | 48.897 | 51.897 | 65 | 61 |
| switch-a1 | host2 | 48.897 | 51.897 | 65 | 61 |
| switch-a1 | inter-pair | 48.897 | 51.897 | 61 | 66 |
| switch-a1 | mgmt | 48.897 | 51.897 | 27 | 24 |
| switch-a2 | ether1 | 48.887 | 51.887 | 27 | 21 |
| switch-a2 | ether2 | 48.887 | 51.887 | 6 | 10 |
| switch-a2 | ether3 | 48.887 | 51.887 | 2 | 2 |
| switch-a2 | ether4 | 48.887 | 51.887 | 3 | 3 |
| switch-a2 | host2 | 48.887 | 51.887 | 3 | 3 |
| switch-a2 | inter-pair | 48.887 | 51.887 | 2 | 2 |
| switch-a2 | mgmt | 48.887 | 51.887 | 27 | 21 |
| switch-b1 | ether1 | 48.885 | 51.886 | 23 | 23 |
| switch-b1 | ether2 | 48.885 | 51.886 | 13 | 10 |
| switch-b1 | ether3 | 48.885 | 51.886 | 66 | 61 |
| switch-b1 | ether4 | 48.885 | 51.886 | 66 | 61 |
| switch-b1 | host1 | 48.885 | 51.886 | 66 | 61 |
| switch-b1 | inter-pair | 48.885 | 51.886 | 66 | 61 |
| switch-b1 | lo | 48.885 | 51.886 | 1 | 1 |
| switch-b1 | mgmt | 48.885 | 51.886 | 25 | 25 |
| switch-b2 | ether1 | 48.905 | 51.905 | 26 | 23 |
| switch-b2 | ether2 | 48.905 | 51.905 | 10 | 13 |
| switch-b2 | ether3 | 48.905 | 51.905 | 3 | 3 |
| switch-b2 | ether4 | 48.905 | 51.905 | 3 | 3 |
| switch-b2 | host1 | 48.905 | 51.905 | 3 | 3 |
| switch-b2 | inter-pair | 48.905 | 51.905 | 3 | 3 |
| switch-b2 | mgmt | 48.905 | 51.905 | 26 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 53 samples, 0 unreachable, longest interval 1.00068 s.
- host2 · 53 samples, 0 unreachable, longest interval 1.00097 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.118 | 2.882 | 61 | 61 |
| host1 | eth2 | -0.118 | 2.882 | 3 | 2 |
| host2 | eth1 | -0.116 | 2.884 | 61 | 61 |
| host2 | eth2 | -0.116 | 2.884 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.882 | 6.883 | 80 | 83 |
| host1 | eth2 | 2.882 | 6.883 | 4 | 4 |
| host2 | eth1 | 2.884 | 6.885 | 80 | 85 |
| host2 | eth2 | 2.884 | 6.885 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.883 | 48.887 | 848 | 857 |
| host1 | eth2 | 6.883 | 48.887 | 32 | 38 |
| host2 | eth1 | 6.885 | 48.889 | 848 | 855 |
| host2 | eth2 | 6.885 | 48.889 | 40 | 55 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 48.887 | 51.887 | 61 | 65 |
| host1 | eth2 | 48.887 | 51.887 | 2 | 3 |
| host2 | eth1 | 48.889 | 51.890 | 61 | 65 |
| host2 | eth2 | 48.889 | 51.890 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.118 | test | reboot-b-secondary started in lab two-pair-strict |
| -0.511 | state | lab state before the test, try 1: pass |
| -0.485 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.442 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.420 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.392 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.390 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.120 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.120 | state | All four switches run with spanning tree off. pass |
| -0.120 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.120 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.120 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | watching host bonds on host1, host2 |
| -0.119 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5f:e2:03 |
| -0.118 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5f:e2:03 |
| -0.118 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:0d:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:0d:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.873 | quiet window | clean |
| 3.873 | step | Baseline |
| 7.873 | step | Reboot switch-b2 |
| 7.980 | reboot | dispatching the reboot to switch-b2 |
| 8.019 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.019 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.021 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.021 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.024 | reboot | switch-b2 command returned: accepted |
| 8.882 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.885 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.884 | host1 eth2 | eligible yes → no; between 9.883 and 10.939 s |
| 13.884 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:5f:e2:03 → 00:00:00:00:00:00; between 12.883 and 13.935 s |
| 24.883 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.885 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:5f:e2:03; between 23.884 and 24.942 s |
| 24.903 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.885 | host1 eth2 | aggregator 2 → 1; between 24.884 and 25.950 s |
| 26.593 | recovery | full lab state after reboot of switch-b2: fail |
| 27.885 | host1 eth2 | eligible no → yes; between 26.885 and 27.950 s |
| 33.137 | recovery | full lab state after reboot of switch-b2: pass |
| 49.137 | step | Reboot recovery |
| 52.138 | state | MLAG-state sampling stopped |
| 52.138 | state | host-bond sampling stopped |
| 52.138 | steps | last step ended |
| 52.998 | state | check after the steps: pass |
| 52.998 | state | All four switches run RouterOS 7.26rc4. pass |
| 52.998 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.998 | state | All four switches run with spanning tree off. pass |
| 52.998 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 52.998 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 52.998 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.998 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.998 | streams | measurement ended; captures wait for final replies |
| 53.509 | stopped | captures and streams stopped |
| 53.546 | switch-a1 log | script,info networka reboot-b-secondary end |
| 53.589 | switch-a2 log | script,info networka reboot-b-secondary end |
| 53.619 | switch-b1 log | script,info networka reboot-b-secondary end |
| 53.655 | switch-b2 log | script,info networka reboot-b-secondary end |
| 53.664 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
