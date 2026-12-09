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

- Uptime before dispatch was 121 s. The switch reported 5 s at +8.39151 s.
- Full lab state was pass at +21.932 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00045 s.
- switch-a2 · 45 samples, 2 unreachable, longest interval 5.00997 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00063 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00251 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.883 s; first unreachable sample: switch-a2 at 8.883 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.118 | 3.883 | 30 | 28 |
| switch-a1 | ether2 | -0.118 | 3.883 | 11 | 11 |
| switch-a1 | ether3 | -0.118 | 3.883 | 66 | 66 |
| switch-a1 | ether4 | -0.118 | 3.883 | 66 | 66 |
| switch-a1 | host2 | -0.118 | 3.883 | 66 | 66 |
| switch-a1 | inter-pair | -0.118 | 3.883 | 66 | 66 |
| switch-a1 | mgmt | -0.118 | 3.883 | 30 | 28 |
| switch-a2 | ether1 | -0.118 | 3.883 | 31 | 30 |
| switch-a2 | ether2 | -0.118 | 3.883 | 9 | 9 |
| switch-a2 | ether3 | -0.118 | 3.883 | 3 | 3 |
| switch-a2 | ether4 | -0.118 | 3.883 | 3 | 4 |
| switch-a2 | host2 | -0.118 | 3.883 | 3 | 4 |
| switch-a2 | inter-pair | -0.118 | 3.883 | 3 | 3 |
| switch-a2 | mgmt | -0.118 | 3.883 | 30 | 28 |
| switch-b1 | ether1 | -0.117 | 3.883 | 39 | 35 |
| switch-b1 | ether2 | -0.117 | 3.883 | 9 | 9 |
| switch-b1 | ether3 | -0.117 | 3.883 | 66 | 66 |
| switch-b1 | ether4 | -0.117 | 3.883 | 65 | 66 |
| switch-b1 | host1 | -0.117 | 3.883 | 65 | 66 |
| switch-b1 | inter-pair | -0.117 | 3.883 | 66 | 66 |
| switch-b1 | mgmt | -0.117 | 3.883 | 38 | 34 |
| switch-b2 | ether1 | -0.117 | 3.883 | 57 | 51 |
| switch-b2 | ether2 | -0.117 | 3.883 | 9 | 9 |
| switch-b2 | ether3 | -0.117 | 3.883 | 3 | 3 |
| switch-b2 | ether4 | -0.117 | 3.883 | 3 | 4 |
| switch-b2 | host1 | -0.117 | 3.883 | 3 | 4 |
| switch-b2 | inter-pair | -0.117 | 3.883 | 3 | 3 |
| switch-b2 | mgmt | -0.117 | 3.883 | 56 | 49 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.883 | 7.883 | 29 | 26 |
| switch-a1 | ether2 | 3.883 | 7.883 | 8 | 8 |
| switch-a1 | ether3 | 3.883 | 7.883 | 80 | 80 |
| switch-a1 | ether4 | 3.883 | 7.883 | 80 | 80 |
| switch-a1 | host2 | 3.883 | 7.883 | 80 | 80 |
| switch-a1 | inter-pair | 3.883 | 7.883 | 80 | 80 |
| switch-a1 | mgmt | 3.883 | 7.883 | 29 | 26 |
| switch-a2 | ether1 | 3.883 | 7.883 | 29 | 28 |
| switch-a2 | ether2 | 3.883 | 7.883 | 10 | 10 |
| switch-a2 | ether3 | 3.883 | 7.883 | 4 | 4 |
| switch-a2 | ether4 | 3.883 | 7.883 | 4 | 4 |
| switch-a2 | host2 | 3.883 | 7.883 | 4 | 4 |
| switch-a2 | inter-pair | 3.883 | 7.883 | 4 | 4 |
| switch-a2 | mgmt | 3.883 | 7.883 | 29 | 28 |
| switch-b1 | ether1 | 3.883 | 7.884 | 32 | 30 |
| switch-b1 | ether2 | 3.883 | 7.884 | 9 | 9 |
| switch-b1 | ether3 | 3.883 | 7.884 | 80 | 80 |
| switch-b1 | ether4 | 3.883 | 7.884 | 80 | 80 |
| switch-b1 | host1 | 3.883 | 7.884 | 80 | 80 |
| switch-b1 | inter-pair | 3.883 | 7.884 | 80 | 80 |
| switch-b1 | mgmt | 3.883 | 7.884 | 32 | 29 |
| switch-b2 | ether1 | 3.883 | 7.884 | 27 | 27 |
| switch-b2 | ether2 | 3.883 | 7.884 | 9 | 9 |
| switch-b2 | ether3 | 3.883 | 7.884 | 4 | 4 |
| switch-b2 | ether4 | 3.883 | 7.884 | 4 | 4 |
| switch-b2 | host1 | 3.883 | 7.884 | 4 | 4 |
| switch-b2 | inter-pair | 3.883 | 7.884 | 4 | 4 |
| switch-b2 | mgmt | 3.883 | 7.884 | 27 | 27 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.883 | 45.887 | 388 | 334 |
| switch-a1 | ether2 | 7.883 | 45.887 | 73 | 87 |
| switch-a1 | ether3 | 7.883 | 45.887 | 770 | 770 |
| switch-a1 | ether4 | 7.883 | 45.887 | 775 | 767 |
| switch-a1 | bridge | 7.883 | 45.887 | 4 | 0 |
| switch-a1 | host2 | 7.883 | 45.887 | 775 | 767 |
| switch-a1 | inter-pair | 7.883 | 45.887 | 770 | 770 |
| switch-a1 | lo | 7.883 | 45.887 | 1 | 1 |
| switch-a1 | mgmt | 7.883 | 45.887 | 390 | 332 |
| switch-a2 | ether1 | 7.883 | 45.939 | 430 | 348 |
| switch-a2 | ether2 | 7.883 | 45.939 | 79 | 68 |
| switch-a2 | ether3 | 7.883 | 45.939 | 45 | 33 |
| switch-a2 | ether4 | 7.883 | 45.939 | 44 | 31 |
| switch-a2 | bridge | 7.883 | 45.939 | 11 | 0 |
| switch-a2 | host2 | 7.883 | 45.939 | 44 | 31 |
| switch-a2 | inter-pair | 7.883 | 45.939 | 45 | 33 |
| switch-a2 | lo | 7.883 | 45.939 | 2 | 2 |
| switch-a2 | mgmt | 7.883 | 45.939 | 403 | 331 |
| switch-b1 | ether1 | 7.884 | 45.888 | 384 | 332 |
| switch-b1 | ether2 | 7.884 | 45.888 | 98 | 106 |
| switch-b1 | ether3 | 7.884 | 45.888 | 771 | 771 |
| switch-b1 | ether4 | 7.884 | 45.888 | 775 | 769 |
| switch-b1 | host1 | 7.884 | 45.888 | 775 | 769 |
| switch-b1 | inter-pair | 7.884 | 45.888 | 771 | 771 |
| switch-b1 | lo | 7.884 | 45.888 | 1 | 1 |
| switch-b1 | mgmt | 7.884 | 45.888 | 386 | 331 |
| switch-b2 | ether1 | 7.884 | 45.892 | 383 | 336 |
| switch-b2 | ether2 | 7.884 | 45.892 | 106 | 98 |
| switch-b2 | ether3 | 7.884 | 45.892 | 39 | 50 |
| switch-b2 | ether4 | 7.884 | 45.892 | 52 | 37 |
| switch-b2 | host1 | 7.884 | 45.892 | 52 | 37 |
| switch-b2 | inter-pair | 7.884 | 45.892 | 39 | 50 |
| switch-b2 | lo | 7.884 | 45.892 | 1 | 1 |
| switch-b2 | mgmt | 7.884 | 45.892 | 385 | 335 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.887 | 48.887 | 24 | 22 |
| switch-a1 | ether2 | 45.887 | 48.887 | 13 | 10 |
| switch-a1 | ether3 | 45.887 | 48.887 | 65 | 60 |
| switch-a1 | ether4 | 45.887 | 48.887 | 65 | 60 |
| switch-a1 | host2 | 45.887 | 48.887 | 65 | 60 |
| switch-a1 | inter-pair | 45.887 | 48.887 | 65 | 60 |
| switch-a1 | lo | 45.887 | 48.887 | 1 | 1 |
| switch-a1 | mgmt | 45.887 | 48.887 | 26 | 24 |
| switch-a2 | ether1 | 45.939 | 48.939 | 24 | 24 |
| switch-a2 | ether2 | 45.939 | 48.939 | 11 | 13 |
| switch-a2 | ether3 | 45.939 | 48.939 | 2 | 3 |
| switch-a2 | ether4 | 45.939 | 48.939 | 2 | 3 |
| switch-a2 | host2 | 45.939 | 48.939 | 2 | 3 |
| switch-a2 | inter-pair | 45.939 | 48.939 | 2 | 3 |
| switch-a2 | mgmt | 45.939 | 48.939 | 24 | 24 |
| switch-b1 | ether1 | 45.888 | 48.888 | 26 | 20 |
| switch-b1 | ether2 | 45.888 | 48.888 | 12 | 8 |
| switch-b1 | ether3 | 45.888 | 48.888 | 61 | 66 |
| switch-b1 | ether4 | 45.888 | 48.888 | 65 | 61 |
| switch-b1 | host1 | 45.888 | 48.888 | 65 | 61 |
| switch-b1 | inter-pair | 45.888 | 48.888 | 61 | 66 |
| switch-b1 | mgmt | 45.888 | 48.888 | 26 | 20 |
| switch-b2 | ether1 | 45.892 | 48.893 | 26 | 19 |
| switch-b2 | ether2 | 45.892 | 48.893 | 8 | 12 |
| switch-b2 | ether3 | 45.892 | 48.893 | 2 | 3 |
| switch-b2 | ether4 | 45.892 | 48.893 | 2 | 3 |
| switch-b2 | host1 | 45.892 | 48.893 | 2 | 3 |
| switch-b2 | inter-pair | 45.892 | 48.893 | 2 | 3 |
| switch-b2 | mgmt | 45.892 | 48.893 | 26 | 19 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00189 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00265 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.116 | 3.885 | 80 | 80 |
| host1 | eth2 | -0.116 | 3.885 | 4 | 4 |
| host2 | eth1 | -0.114 | 3.888 | 81 | 81 |
| host2 | eth2 | -0.114 | 3.888 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.885 | 7.885 | 82 | 82 |
| host1 | eth2 | 3.885 | 7.885 | 4 | 4 |
| host2 | eth1 | 3.888 | 7.891 | 80 | 81 |
| host2 | eth2 | 3.888 | 7.891 | 4 | 3 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.885 | 45.892 | 766 | 773 |
| host1 | eth2 | 7.885 | 45.892 | 36 | 51 |
| host2 | eth1 | 7.891 | 45.895 | 767 | 774 |
| host2 | eth2 | 7.891 | 45.895 | 38 | 50 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.892 | 48.893 | 61 | 65 |
| host1 | eth2 | 45.892 | 48.893 | 3 | 3 |
| host2 | eth1 | 45.895 | 48.896 | 61 | 66 |
| host2 | eth2 | 45.895 | 48.896 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.028 | test | reboot-a-secondary started in lab two-pair |
| -1.430 | state | lab state before the test, try 1: pass |
| -1.396 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.348 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.320 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.281 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.274 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.119 | state | All four switches run with spanning tree off. pass |
| -0.119 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.119 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | watching host bonds on host1, host2 |
| -0.118 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f3:c2:03 |
| -0.116 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f3:c2:03 |
| -0.114 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:90:50:03 |
| -0.114 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:90:50:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.908 | quiet window | clean |
| 3.908 | step | Baseline |
| 7.908 | step | Reboot switch-a2 |
| 8.010 | reboot | dispatching the reboot to switch-a2 |
| 8.046 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.046 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.048 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.048 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.053 | reboot | switch-a2 command returned: accepted |
| 8.883 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.883 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.891 | host2 eth2 | eligible yes → no |
| 14.892 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:90:50:03 → 00:00:00:00:00:00 |
| 14.894 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.892 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:d6:16:03 |
| 17.574 | recovery | full lab state after reboot of switch-a2: fail |
| 20.692 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.057 | switch-a2 log | interface,info inter-pair link down |
| 23.057 | switch-a2 log | interface,info inter-pair link up |
| 23.061 | switch-a2 log | interface,info host2 link down |
| 23.062 | switch-a2 log | interface,info host2 link up |
| 23.747 | recovery | full lab state after reboot of switch-a2: fail |
| 23.885 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.893 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:d6:16:03 → 52:54:00:90:50:03 |
| 23.937 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 29.942 | recovery | full lab state after reboot of switch-a2: pass |
| 45.942 | step | Reboot recovery |
| 48.945 | state | MLAG-state sampling stopped |
| 48.960 | state | host-bond sampling stopped |
| 48.960 | steps | last step ended |
| 50.728 | state | check after the steps: pass |
| 50.728 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.728 | state | All four switches run with spanning tree off. pass |
| 50.728 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.728 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.728 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.728 | streams | measurement ended; captures wait for final replies |
| 51.239 | stopped | captures and streams stopped |
| 51.278 | switch-a1 log | script,info networka reboot-a-secondary end |
| 51.321 | switch-a2 log | script,info networka reboot-a-secondary end |
| 51.347 | switch-b1 log | script,info networka reboot-a-secondary end |
| 51.375 | switch-b2 log | script,info networka reboot-a-secondary end |
| 51.380 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
