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

- Uptime before dispatch was 210 s. The switch reported 6 s at +9.24134 s.
- Full lab state was pass at +17.2224 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00146 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00016 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00067 s.
- switch-b2 · 40 samples, 2 unreachable, longest interval 5.00712 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.886 s; first unreachable sample: switch-b2 at 8.886 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.116 | 2.884 | 24 | 23 |
| switch-a1 | ether2 | -0.116 | 2.884 | 8 | 8 |
| switch-a1 | ether3 | -0.116 | 2.884 | 46 | 47 |
| switch-a1 | ether4 | -0.116 | 2.884 | 47 | 46 |
| switch-a1 | host2 | -0.116 | 2.884 | 47 | 46 |
| switch-a1 | inter-pair | -0.116 | 2.884 | 46 | 47 |
| switch-a1 | mgmt | -0.116 | 2.884 | 23 | 22 |
| switch-a2 | ether1 | -0.116 | 2.885 | 24 | 23 |
| switch-a2 | ether2 | -0.116 | 2.885 | 6 | 6 |
| switch-a2 | ether3 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | ether4 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | host2 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | inter-pair | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | mgmt | -0.116 | 2.885 | 23 | 22 |
| switch-b1 | ether1 | -0.115 | 2.885 | 22 | 22 |
| switch-b1 | ether2 | -0.115 | 2.885 | 8 | 8 |
| switch-b1 | ether3 | -0.115 | 2.885 | 51 | 51 |
| switch-b1 | ether4 | -0.115 | 2.885 | 51 | 51 |
| switch-b1 | host1 | -0.115 | 2.885 | 51 | 51 |
| switch-b1 | inter-pair | -0.115 | 2.885 | 51 | 51 |
| switch-b1 | mgmt | -0.115 | 2.885 | 22 | 21 |
| switch-b2 | ether1 | -0.115 | 2.886 | 33 | 29 |
| switch-b2 | ether2 | -0.115 | 2.886 | 8 | 8 |
| switch-b2 | ether3 | -0.115 | 2.886 | 3 | 2 |
| switch-b2 | ether4 | -0.115 | 2.886 | 2 | 2 |
| switch-b2 | host1 | -0.115 | 2.886 | 2 | 2 |
| switch-b2 | inter-pair | -0.115 | 2.886 | 3 | 2 |
| switch-b2 | mgmt | -0.115 | 2.886 | 32 | 28 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.884 | 6.885 | 30 | 25 |
| switch-a1 | ether2 | 2.884 | 6.885 | 15 | 10 |
| switch-a1 | ether3 | 2.884 | 6.885 | 85 | 79 |
| switch-a1 | ether4 | 2.884 | 6.885 | 85 | 80 |
| switch-a1 | host2 | 2.884 | 6.885 | 85 | 80 |
| switch-a1 | inter-pair | 2.884 | 6.885 | 85 | 79 |
| switch-a1 | lo | 2.884 | 6.885 | 1 | 1 |
| switch-a1 | mgmt | 2.884 | 6.885 | 32 | 27 |
| switch-a2 | ether1 | 2.885 | 6.885 | 29 | 28 |
| switch-a2 | ether2 | 2.885 | 6.885 | 10 | 15 |
| switch-a2 | ether3 | 2.885 | 6.885 | 3 | 4 |
| switch-a2 | ether4 | 2.885 | 6.885 | 3 | 4 |
| switch-a2 | host2 | 2.885 | 6.885 | 3 | 4 |
| switch-a2 | inter-pair | 2.885 | 6.885 | 3 | 4 |
| switch-a2 | mgmt | 2.885 | 6.885 | 29 | 28 |
| switch-b1 | ether1 | 2.885 | 6.885 | 31 | 28 |
| switch-b1 | ether2 | 2.885 | 6.885 | 12 | 8 |
| switch-b1 | ether3 | 2.885 | 6.885 | 82 | 86 |
| switch-b1 | ether4 | 2.885 | 6.885 | 86 | 82 |
| switch-b1 | host1 | 2.885 | 6.885 | 86 | 82 |
| switch-b1 | inter-pair | 2.885 | 6.885 | 82 | 86 |
| switch-b1 | mgmt | 2.885 | 6.885 | 31 | 28 |
| switch-b2 | ether1 | 2.886 | 6.886 | 27 | 27 |
| switch-b2 | ether2 | 2.886 | 6.886 | 8 | 12 |
| switch-b2 | ether3 | 2.886 | 6.886 | 4 | 4 |
| switch-b2 | ether4 | 2.886 | 6.886 | 4 | 4 |
| switch-b2 | host1 | 2.886 | 6.886 | 4 | 4 |
| switch-b2 | inter-pair | 2.886 | 6.886 | 4 | 4 |
| switch-b2 | mgmt | 2.886 | 6.886 | 27 | 27 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 40.889 | 346 | 288 |
| switch-a1 | ether2 | 6.885 | 40.889 | 91 | 95 |
| switch-a1 | ether3 | 6.885 | 40.889 | 690 | 692 |
| switch-a1 | ether4 | 6.885 | 40.889 | 694 | 687 |
| switch-a1 | host2 | 6.885 | 40.889 | 694 | 687 |
| switch-a1 | inter-pair | 6.885 | 40.889 | 690 | 692 |
| switch-a1 | lo | 6.885 | 40.889 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 40.889 | 348 | 286 |
| switch-a2 | ether1 | 6.885 | 40.889 | 342 | 307 |
| switch-a2 | ether2 | 6.885 | 40.889 | 95 | 91 |
| switch-a2 | ether3 | 6.885 | 40.889 | 37 | 39 |
| switch-a2 | ether4 | 6.885 | 40.889 | 44 | 32 |
| switch-a2 | host2 | 6.885 | 40.889 | 44 | 32 |
| switch-a2 | inter-pair | 6.885 | 40.889 | 37 | 39 |
| switch-a2 | lo | 6.885 | 40.889 | 1 | 1 |
| switch-a2 | mgmt | 6.885 | 40.889 | 344 | 306 |
| switch-b1 | ether1 | 6.885 | 40.890 | 346 | 301 |
| switch-b1 | ether2 | 6.885 | 40.890 | 67 | 76 |
| switch-b1 | ether3 | 6.885 | 40.890 | 691 | 690 |
| switch-b1 | ether4 | 6.885 | 40.890 | 695 | 686 |
| switch-b1 | bridge | 6.885 | 40.890 | 4 | 0 |
| switch-b1 | host1 | 6.885 | 40.890 | 695 | 686 |
| switch-b1 | inter-pair | 6.885 | 40.890 | 691 | 690 |
| switch-b1 | lo | 6.885 | 40.890 | 1 | 1 |
| switch-b1 | mgmt | 6.885 | 40.890 | 347 | 299 |
| switch-b2 | ether1 | 6.886 | 41.118 | 363 | 299 |
| switch-b2 | ether2 | 6.886 | 41.118 | 67 | 62 |
| switch-b2 | ether3 | 6.886 | 41.118 | 34 | 30 |
| switch-b2 | ether4 | 6.886 | 41.118 | 34 | 26 |
| switch-b2 | bridge | 6.886 | 41.118 | 11 | 0 |
| switch-b2 | host1 | 6.886 | 41.118 | 34 | 26 |
| switch-b2 | inter-pair | 6.886 | 41.118 | 34 | 30 |
| switch-b2 | lo | 6.886 | 41.118 | 1 | 1 |
| switch-b2 | mgmt | 6.886 | 41.118 | 337 | 280 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.889 | 43.889 | 23 | 23 |
| switch-a1 | ether2 | 40.889 | 43.889 | 8 | 6 |
| switch-a1 | ether3 | 40.889 | 43.889 | 62 | 62 |
| switch-a1 | ether4 | 40.889 | 43.889 | 61 | 62 |
| switch-a1 | host2 | 40.889 | 43.889 | 61 | 62 |
| switch-a1 | inter-pair | 40.889 | 43.889 | 62 | 62 |
| switch-a1 | mgmt | 40.889 | 43.889 | 23 | 23 |
| switch-a2 | ether1 | 40.889 | 43.889 | 23 | 22 |
| switch-a2 | ether2 | 40.889 | 43.889 | 6 | 8 |
| switch-a2 | ether3 | 40.889 | 43.889 | 2 | 3 |
| switch-a2 | ether4 | 40.889 | 43.889 | 3 | 3 |
| switch-a2 | host2 | 40.889 | 43.889 | 3 | 3 |
| switch-a2 | inter-pair | 40.889 | 43.889 | 2 | 3 |
| switch-a2 | mgmt | 40.889 | 43.889 | 23 | 22 |
| switch-b1 | ether1 | 40.890 | 43.890 | 23 | 23 |
| switch-b1 | ether2 | 40.890 | 43.890 | 10 | 8 |
| switch-b1 | ether3 | 40.890 | 43.890 | 62 | 62 |
| switch-b1 | ether4 | 40.890 | 43.890 | 62 | 62 |
| switch-b1 | host1 | 40.890 | 43.890 | 62 | 62 |
| switch-b1 | inter-pair | 40.890 | 43.890 | 62 | 62 |
| switch-b1 | mgmt | 40.890 | 43.890 | 23 | 23 |
| switch-b2 | ether1 | 41.118 | 44.119 | 25 | 23 |
| switch-b2 | ether2 | 41.118 | 44.119 | 8 | 10 |
| switch-b2 | ether3 | 41.118 | 44.119 | 3 | 3 |
| switch-b2 | ether4 | 41.118 | 44.119 | 3 | 3 |
| switch-b2 | host1 | 41.118 | 44.119 | 3 | 3 |
| switch-b2 | inter-pair | 41.118 | 44.119 | 3 | 3 |
| switch-b2 | mgmt | 41.118 | 44.119 | 25 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00509 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00469 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 2.891 | 61 | 60 |
| host1 | eth2 | -0.114 | 2.891 | 3 | 3 |
| host2 | eth1 | -0.114 | 2.891 | 61 | 61 |
| host2 | eth2 | -0.114 | 2.891 | 2 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.891 | 6.892 | 80 | 84 |
| host1 | eth2 | 2.891 | 6.892 | 4 | 3 |
| host2 | eth1 | 2.891 | 6.892 | 80 | 84 |
| host2 | eth2 | 2.891 | 6.892 | 4 | 3 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.892 | 40.895 | 688 | 697 |
| host1 | eth2 | 6.892 | 40.895 | 33 | 39 |
| host2 | eth1 | 6.892 | 40.896 | 688 | 695 |
| host2 | eth2 | 6.892 | 40.896 | 33 | 45 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.895 | 43.896 | 61 | 61 |
| host1 | eth2 | 40.895 | 43.896 | 2 | 3 |
| host2 | eth1 | 40.896 | 43.896 | 61 | 61 |
| host2 | eth2 | 40.896 | 43.896 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.252 | test | reboot-b-secondary started in lab two-pair-strict |
| -1.695 | state | lab state before the test, try 1: pass |
| -1.669 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.630 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.594 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.569 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.567 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.117 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | watching host bonds on host1, host2 |
| -0.116 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:29:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:29:03 |
| -0.114 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:37:03 |
| -0.114 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:37:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.832 | quiet window | clean |
| 3.832 | step | Baseline |
| 7.833 | step | Reboot switch-b2 |
| 7.907 | reboot | dispatching the reboot to switch-b2 |
| 7.950 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.951 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.952 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.952 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.954 | reboot | switch-b2 command returned: accepted |
| 8.886 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.886 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.892 | host1 eth2 | eligible yes → no; between 9.891 and 10.956 s |
| 13.892 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:f8:29:03 → 00:00:00:00:00:00; between 12.892 and 13.957 s |
| 14.894 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.892 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:77:5f:03; between 14.892 and 15.957 s |
| 16.724 | switch-b2 log | interface,info lo link up |
| 16.724 | switch-b2 log | interface,info mgmt link up |
| 16.724 | switch-b2 log | interface,info inter-pair link up |
| 16.724 | switch-b2 log | interface,info host1 link up |
| 18.627 | recovery | full lab state after reboot of switch-b2: fail |
| 21.330 | switch-b2 log | bridge,warning "bridge" peer link down |
| 22.949 | switch-b2 log | interface,info inter-pair link down |
| 22.949 | switch-b2 log | interface,info inter-pair link up |
| 22.954 | switch-b2 log | interface,info host1 link down |
| 22.955 | switch-b2 log | interface,info host1 link up |
| 23.116 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.888 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.893 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:77:5f:03 → 52:54:00:f8:29:03; between 22.893 and 23.948 s |
| 25.129 | recovery | full lab state after reboot of switch-b2: pass |
| 41.130 | step | Reboot recovery |
| 44.130 | state | MLAG-state sampling stopped |
| 44.130 | state | host-bond sampling stopped |
| 44.131 | steps | last step ended |
| 46.151 | state | check after the steps: pass |
| 46.151 | state | All four switches run RouterOS 7.26rc2. pass |
| 46.151 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.151 | state | All four switches run with spanning tree off. pass |
| 46.151 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.151 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 46.151 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.151 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.151 | streams | measurement ended; captures wait for final replies |
| 46.672 | stopped | captures and streams stopped |
| 46.694 | switch-a1 log | script,info networka reboot-b-secondary end |
| 46.730 | switch-a2 log | script,info networka reboot-b-secondary end |
| 46.762 | switch-b1 log | script,info networka reboot-b-secondary end |
| 46.786 | switch-b2 log | script,info networka reboot-b-secondary end |
| 46.791 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
