# PASS — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 239 s. The switch reported 5 s at +8.17143 s.
- Full lab state was pass at +22.5528 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.0003 s.
- switch-a2 · 46 samples, 2 unreachable, longest interval 5.00774 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00046 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00086 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.883 s; first unreachable sample: switch-a2 at 8.883 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.118 | 3.882 | 71 | 58 |
| switch-a1 | ether2 | -0.118 | 3.882 | 10 | 10 |
| switch-a1 | ether3 | -0.118 | 3.882 | 70 | 70 |
| switch-a1 | ether4 | -0.118 | 3.882 | 70 | 70 |
| switch-a1 | host2 | -0.118 | 3.882 | 70 | 70 |
| switch-a1 | inter-pair | -0.118 | 3.882 | 70 | 70 |
| switch-a1 | mgmt | -0.118 | 3.882 | 71 | 58 |
| switch-a2 | ether1 | -0.118 | 3.883 | 87 | 73 |
| switch-a2 | ether2 | -0.118 | 3.883 | 8 | 8 |
| switch-a2 | ether3 | -0.118 | 3.883 | 4 | 3 |
| switch-a2 | ether4 | -0.118 | 3.883 | 4 | 4 |
| switch-a2 | host2 | -0.118 | 3.883 | 4 | 4 |
| switch-a2 | inter-pair | -0.118 | 3.883 | 4 | 3 |
| switch-a2 | mgmt | -0.118 | 3.883 | 86 | 72 |
| switch-b1 | ether1 | -0.117 | 3.883 | 110 | 94 |
| switch-b1 | ether2 | -0.117 | 3.883 | 10 | 10 |
| switch-b1 | ether3 | -0.117 | 3.883 | 65 | 66 |
| switch-b1 | ether4 | -0.117 | 3.883 | 66 | 66 |
| switch-b1 | host1 | -0.117 | 3.883 | 66 | 66 |
| switch-b1 | inter-pair | -0.117 | 3.883 | 65 | 66 |
| switch-b1 | mgmt | -0.117 | 3.883 | 110 | 94 |
| switch-b2 | ether1 | -0.117 | 3.884 | 91 | 78 |
| switch-b2 | ether2 | -0.117 | 3.884 | 10 | 10 |
| switch-b2 | ether3 | -0.117 | 3.884 | 3 | 4 |
| switch-b2 | ether4 | -0.117 | 3.884 | 4 | 4 |
| switch-b2 | host1 | -0.117 | 3.884 | 4 | 4 |
| switch-b2 | inter-pair | -0.117 | 3.884 | 3 | 4 |
| switch-b2 | mgmt | -0.117 | 3.884 | 90 | 77 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.882 | 7.883 | 32 | 30 |
| switch-a1 | ether2 | 3.882 | 7.883 | 8 | 12 |
| switch-a1 | ether3 | 3.882 | 7.883 | 82 | 81 |
| switch-a1 | ether4 | 3.882 | 7.883 | 82 | 82 |
| switch-a1 | host2 | 3.882 | 7.883 | 82 | 82 |
| switch-a1 | inter-pair | 3.882 | 7.883 | 82 | 81 |
| switch-a1 | mgmt | 3.882 | 7.883 | 32 | 30 |
| switch-a2 | ether1 | 3.883 | 7.883 | 30 | 27 |
| switch-a2 | ether2 | 3.883 | 7.883 | 14 | 10 |
| switch-a2 | ether3 | 3.883 | 7.883 | 4 | 9 |
| switch-a2 | ether4 | 3.883 | 7.883 | 8 | 4 |
| switch-a2 | host2 | 3.883 | 7.883 | 8 | 4 |
| switch-a2 | inter-pair | 3.883 | 7.883 | 4 | 9 |
| switch-a2 | mgmt | 3.883 | 7.883 | 30 | 27 |
| switch-b1 | ether1 | 3.883 | 7.883 | 34 | 31 |
| switch-b1 | ether2 | 3.883 | 7.883 | 10 | 15 |
| switch-b1 | ether3 | 3.883 | 7.883 | 80 | 79 |
| switch-b1 | ether4 | 3.883 | 7.883 | 80 | 80 |
| switch-b1 | host1 | 3.883 | 7.883 | 80 | 80 |
| switch-b1 | inter-pair | 3.883 | 7.883 | 80 | 79 |
| switch-b1 | mgmt | 3.883 | 7.883 | 33 | 30 |
| switch-b2 | ether1 | 3.884 | 7.885 | 30 | 29 |
| switch-b2 | ether2 | 3.884 | 7.885 | 14 | 9 |
| switch-b2 | ether3 | 3.884 | 7.885 | 9 | 4 |
| switch-b2 | ether4 | 3.884 | 7.885 | 9 | 3 |
| switch-b2 | host1 | 3.884 | 7.885 | 9 | 3 |
| switch-b2 | inter-pair | 3.884 | 7.885 | 9 | 4 |
| switch-b2 | lo | 3.884 | 7.885 | 1 | 1 |
| switch-b2 | mgmt | 3.884 | 7.885 | 32 | 31 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.883 | 45.887 | 414 | 347 |
| switch-a1 | ether2 | 7.883 | 45.887 | 78 | 93 |
| switch-a1 | ether3 | 7.883 | 45.887 | 770 | 770 |
| switch-a1 | ether4 | 7.883 | 45.887 | 774 | 766 |
| switch-a1 | bridge | 7.883 | 45.887 | 4 | 0 |
| switch-a1 | host2 | 7.883 | 45.887 | 774 | 766 |
| switch-a1 | inter-pair | 7.883 | 45.887 | 770 | 770 |
| switch-a1 | lo | 7.883 | 45.887 | 1 | 1 |
| switch-a1 | mgmt | 7.883 | 45.887 | 415 | 346 |
| switch-a2 | ether1 | 7.883 | 46.124 | 459 | 382 |
| switch-a2 | ether2 | 7.883 | 46.124 | 86 | 75 |
| switch-a2 | ether3 | 7.883 | 46.124 | 44 | 33 |
| switch-a2 | ether4 | 7.883 | 46.124 | 45 | 31 |
| switch-a2 | bridge | 7.883 | 46.124 | 10 | 0 |
| switch-a2 | host2 | 7.883 | 46.124 | 45 | 31 |
| switch-a2 | inter-pair | 7.883 | 46.124 | 44 | 33 |
| switch-a2 | lo | 7.883 | 46.124 | 2 | 2 |
| switch-a2 | mgmt | 7.883 | 46.124 | 435 | 365 |
| switch-b1 | ether1 | 7.883 | 45.888 | 410 | 356 |
| switch-b1 | ether2 | 7.883 | 45.888 | 98 | 106 |
| switch-b1 | ether3 | 7.883 | 45.888 | 771 | 773 |
| switch-b1 | ether4 | 7.883 | 45.888 | 775 | 769 |
| switch-b1 | host1 | 7.883 | 45.888 | 775 | 769 |
| switch-b1 | inter-pair | 7.883 | 45.888 | 771 | 773 |
| switch-b1 | lo | 7.883 | 45.888 | 1 | 1 |
| switch-b1 | mgmt | 7.883 | 45.888 | 412 | 356 |
| switch-b2 | ether1 | 7.885 | 45.890 | 408 | 372 |
| switch-b2 | ether2 | 7.885 | 45.890 | 106 | 98 |
| switch-b2 | ether3 | 7.885 | 45.890 | 40 | 48 |
| switch-b2 | ether4 | 7.885 | 45.890 | 51 | 37 |
| switch-b2 | host1 | 7.885 | 45.890 | 51 | 37 |
| switch-b2 | inter-pair | 7.885 | 45.890 | 40 | 48 |
| switch-b2 | lo | 7.885 | 45.890 | 1 | 1 |
| switch-b2 | mgmt | 7.885 | 45.890 | 410 | 371 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.887 | 48.887 | 28 | 20 |
| switch-a1 | ether2 | 45.887 | 48.887 | 6 | 6 |
| switch-a1 | ether3 | 45.887 | 48.887 | 61 | 60 |
| switch-a1 | ether4 | 45.887 | 48.887 | 61 | 61 |
| switch-a1 | host2 | 45.887 | 48.887 | 61 | 61 |
| switch-a1 | inter-pair | 45.887 | 48.887 | 61 | 60 |
| switch-a1 | mgmt | 45.887 | 48.887 | 28 | 20 |
| switch-a2 | ether1 | 46.124 | 49.125 | 24 | 24 |
| switch-a2 | ether2 | 46.124 | 49.125 | 6 | 6 |
| switch-a2 | ether3 | 46.124 | 49.125 | 2 | 3 |
| switch-a2 | ether4 | 46.124 | 49.125 | 2 | 3 |
| switch-a2 | host2 | 46.124 | 49.125 | 2 | 3 |
| switch-a2 | inter-pair | 46.124 | 49.125 | 2 | 3 |
| switch-a2 | mgmt | 46.124 | 49.125 | 24 | 24 |
| switch-b1 | ether1 | 45.888 | 48.888 | 26 | 23 |
| switch-b1 | ether2 | 45.888 | 48.888 | 7 | 7 |
| switch-b1 | ether3 | 45.888 | 48.888 | 61 | 61 |
| switch-b1 | ether4 | 45.888 | 48.888 | 61 | 60 |
| switch-b1 | host1 | 45.888 | 48.888 | 61 | 60 |
| switch-b1 | inter-pair | 45.888 | 48.888 | 61 | 61 |
| switch-b1 | mgmt | 45.888 | 48.888 | 26 | 23 |
| switch-b2 | ether1 | 45.890 | 48.890 | 28 | 22 |
| switch-b2 | ether2 | 45.890 | 48.890 | 7 | 7 |
| switch-b2 | ether3 | 45.890 | 48.890 | 2 | 3 |
| switch-b2 | ether4 | 45.890 | 48.890 | 3 | 3 |
| switch-b2 | host1 | 45.890 | 48.890 | 3 | 3 |
| switch-b2 | inter-pair | 45.890 | 48.890 | 2 | 3 |
| switch-b2 | mgmt | 45.890 | 48.890 | 28 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00265 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00151 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.115 | 3.885 | 80 | 80 |
| host1 | eth2 | -0.115 | 3.885 | 4 | 4 |
| host2 | eth1 | -0.116 | 3.885 | 80 | 80 |
| host2 | eth2 | -0.116 | 3.885 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.885 | 7.886 | 82 | 82 |
| host1 | eth2 | 3.885 | 7.886 | 4 | 8 |
| host2 | eth1 | 3.885 | 7.888 | 82 | 81 |
| host2 | eth2 | 3.885 | 7.888 | 3 | 7 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.886 | 45.895 | 766 | 773 |
| host1 | eth2 | 7.886 | 45.895 | 37 | 52 |
| host2 | eth1 | 7.888 | 45.895 | 767 | 775 |
| host2 | eth2 | 7.888 | 45.895 | 39 | 51 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.895 | 48.896 | 61 | 61 |
| host1 | eth2 | 45.895 | 48.896 | 3 | 3 |
| host2 | eth1 | 45.895 | 48.895 | 61 | 60 |
| host2 | eth2 | 45.895 | 48.895 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.146 | test | reboot-a-secondary started in lab two-pair-strict |
| -0.541 | state | lab state before the test, try 1: pass |
| -0.512 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.478 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.442 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.400 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.390 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.119 | state | All four switches run with spanning tree off. pass |
| -0.119 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.119 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.119 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | watching host bonds on host1, host2 |
| -0.118 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:0d:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:0d:03 |
| -0.115 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5f:e2:03 |
| -0.115 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5f:e2:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.888 | quiet window | clean |
| 3.888 | step | Baseline |
| 7.889 | step | Reboot switch-a2 |
| 7.983 | reboot | dispatching the reboot to switch-a2 |
| 8.020 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.020 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.022 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.022 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.027 | reboot | switch-a2 command returned: accepted |
| 8.883 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.883 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.889 | host2 eth2 | eligible yes → no; between 10.888 and 11.954 s |
| 14.889 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:41:0d:03 → 00:00:00:00:00:00; between 13.888 and 14.954 s |
| 14.891 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.889 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:16:d8:03; between 14.889 and 15.946 s |
| 15.907 | switch-a2 log | interface,info lo link up |
| 15.907 | switch-a2 log | interface,info mgmt link up |
| 15.907 | switch-a2 log | interface,info inter-pair link up |
| 15.907 | switch-a2 log | interface,info host2 link up |
| 17.582 | recovery | full lab state after reboot of switch-a2: fail |
| 20.627 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.024 | switch-a2 log | interface,info inter-pair link down |
| 23.024 | switch-a2 log | interface,info inter-pair link up |
| 23.031 | switch-a2 log | interface,info host2 link down |
| 23.033 | switch-a2 log | interface,info host2 link up |
| 23.122 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.884 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.891 | host2 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:16:d8:03 → 52:54:00:41:0d:03; between 22.890 and 24.004 s |
| 24.114 | recovery | full lab state after reboot of switch-a2: error |
| 30.536 | recovery | full lab state after reboot of switch-a2: pass |
| 46.536 | step | Reboot recovery |
| 49.537 | state | MLAG-state sampling stopped |
| 49.537 | state | host-bond sampling stopped |
| 49.538 | steps | last step ended |
| 50.387 | state | check after the steps: pass |
| 50.387 | state | All four switches run RouterOS 7.26rc4. pass |
| 50.387 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.387 | state | All four switches run with spanning tree off. pass |
| 50.387 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.387 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.387 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.387 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.387 | streams | measurement ended; captures wait for final replies |
| 50.898 | stopped | captures and streams stopped |
| 50.922 | switch-a1 log | script,info networka reboot-a-secondary end |
| 50.956 | switch-a2 log | script,info networka reboot-a-secondary end |
| 50.990 | switch-b1 log | script,info networka reboot-a-secondary end |
| 51.024 | switch-b2 log | script,info networka reboot-a-secondary end |
| 51.034 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
