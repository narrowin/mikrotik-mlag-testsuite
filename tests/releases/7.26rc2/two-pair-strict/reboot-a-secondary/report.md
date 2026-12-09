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

- Uptime before dispatch was 251 s. The switch reported 14 s at +18.3396 s.
- Full lab state was pass at +26.3516 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 54 samples, 0 unreachable, longest interval 1.00021 s.
- switch-a2 · 41 samples, 4 unreachable, longest interval 5.00704 s.
- switch-b1 · 54 samples, 0 unreachable, longest interval 1.00136 s.
- switch-b2 · 54 samples, 0 unreachable, longest interval 1.00149 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.883 s; first unreachable sample: switch-a2 at 8.883 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.118 | 2.882 | 23 | 19 |
| switch-a1 | ether2 | -0.118 | 2.882 | 8 | 11 |
| switch-a1 | ether3 | -0.118 | 2.882 | 55 | 55 |
| switch-a1 | ether4 | -0.118 | 2.882 | 55 | 55 |
| switch-a1 | host2 | -0.118 | 2.882 | 55 | 55 |
| switch-a1 | inter-pair | -0.118 | 2.882 | 55 | 55 |
| switch-a1 | mgmt | -0.118 | 2.882 | 23 | 19 |
| switch-a2 | ether1 | -0.118 | 2.883 | 24 | 22 |
| switch-a2 | ether2 | -0.118 | 2.883 | 11 | 8 |
| switch-a2 | ether3 | -0.118 | 2.883 | 8 | 3 |
| switch-a2 | ether4 | -0.118 | 2.883 | 7 | 3 |
| switch-a2 | host2 | -0.118 | 2.883 | 7 | 3 |
| switch-a2 | inter-pair | -0.118 | 2.883 | 8 | 3 |
| switch-a2 | lo | -0.118 | 2.883 | 1 | 1 |
| switch-a2 | mgmt | -0.118 | 2.883 | 25 | 23 |
| switch-b1 | ether1 | -0.117 | 2.883 | 23 | 19 |
| switch-b1 | ether2 | -0.117 | 2.883 | 6 | 10 |
| switch-b1 | ether3 | -0.117 | 2.883 | 57 | 57 |
| switch-b1 | ether4 | -0.117 | 2.883 | 57 | 57 |
| switch-b1 | host1 | -0.117 | 2.883 | 57 | 57 |
| switch-b1 | inter-pair | -0.117 | 2.883 | 57 | 57 |
| switch-b1 | mgmt | -0.117 | 2.883 | 22 | 18 |
| switch-b2 | ether1 | -0.117 | 2.883 | 21 | 17 |
| switch-b2 | ether2 | -0.117 | 2.883 | 10 | 6 |
| switch-b2 | ether3 | -0.117 | 2.883 | 3 | 8 |
| switch-b2 | ether4 | -0.117 | 2.883 | 7 | 3 |
| switch-b2 | host1 | -0.117 | 2.883 | 7 | 3 |
| switch-b2 | inter-pair | -0.117 | 2.883 | 3 | 8 |
| switch-b2 | mgmt | -0.117 | 2.883 | 20 | 16 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.882 | 6.883 | 29 | 28 |
| switch-a1 | ether2 | 2.882 | 6.883 | 10 | 12 |
| switch-a1 | ether3 | 2.882 | 6.883 | 80 | 79 |
| switch-a1 | ether4 | 2.882 | 6.883 | 80 | 80 |
| switch-a1 | host2 | 2.882 | 6.883 | 80 | 80 |
| switch-a1 | inter-pair | 2.882 | 6.883 | 80 | 79 |
| switch-a1 | mgmt | 2.882 | 6.883 | 29 | 28 |
| switch-a2 | ether1 | 2.883 | 6.883 | 27 | 29 |
| switch-a2 | ether2 | 2.883 | 6.883 | 12 | 10 |
| switch-a2 | ether3 | 2.883 | 6.883 | 4 | 9 |
| switch-a2 | ether4 | 2.883 | 6.883 | 8 | 4 |
| switch-a2 | host2 | 2.883 | 6.883 | 8 | 4 |
| switch-a2 | inter-pair | 2.883 | 6.883 | 4 | 9 |
| switch-a2 | mgmt | 2.883 | 6.883 | 27 | 28 |
| switch-b1 | ether1 | 2.883 | 6.883 | 32 | 30 |
| switch-b1 | ether2 | 2.883 | 6.883 | 10 | 15 |
| switch-b1 | ether3 | 2.883 | 6.883 | 79 | 80 |
| switch-b1 | ether4 | 2.883 | 6.883 | 79 | 80 |
| switch-b1 | host1 | 2.883 | 6.883 | 79 | 80 |
| switch-b1 | inter-pair | 2.883 | 6.883 | 79 | 80 |
| switch-b1 | mgmt | 2.883 | 6.883 | 32 | 30 |
| switch-b2 | ether1 | 2.883 | 6.884 | 27 | 26 |
| switch-b2 | ether2 | 2.883 | 6.884 | 15 | 10 |
| switch-b2 | ether3 | 2.883 | 6.884 | 9 | 4 |
| switch-b2 | ether4 | 2.883 | 6.884 | 9 | 4 |
| switch-b2 | host1 | 2.883 | 6.884 | 9 | 4 |
| switch-b2 | inter-pair | 2.883 | 6.884 | 9 | 4 |
| switch-b2 | lo | 2.883 | 6.884 | 1 | 1 |
| switch-b2 | mgmt | 2.883 | 6.884 | 29 | 28 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.883 | 49.888 | 406 | 366 |
| switch-a1 | ether2 | 6.883 | 49.888 | 85 | 92 |
| switch-a1 | ether3 | 6.883 | 49.888 | 874 | 877 |
| switch-a1 | ether4 | 6.883 | 49.888 | 882 | 869 |
| switch-a1 | bridge | 6.883 | 49.888 | 4 | 0 |
| switch-a1 | host2 | 6.883 | 49.888 | 882 | 869 |
| switch-a1 | inter-pair | 6.883 | 49.888 | 874 | 877 |
| switch-a1 | lo | 6.883 | 49.888 | 1 | 1 |
| switch-a1 | mgmt | 6.883 | 49.888 | 407 | 364 |
| switch-a2 | ether1 | 6.883 | 49.933 | 377 | 311 |
| switch-a2 | ether2 | 6.883 | 49.933 | 85 | 75 |
| switch-a2 | ether3 | 6.883 | 49.933 | 36 | 28 |
| switch-a2 | ether4 | 6.883 | 49.933 | 37 | 25 |
| switch-a2 | bridge | 6.883 | 49.933 | 2 | 0 |
| switch-a2 | host2 | 6.883 | 49.933 | 37 | 25 |
| switch-a2 | inter-pair | 6.883 | 49.933 | 36 | 28 |
| switch-a2 | lo | 6.883 | 49.933 | 2 | 2 |
| switch-a2 | mgmt | 6.883 | 49.933 | 353 | 294 |
| switch-b1 | ether1 | 6.883 | 49.889 | 417 | 369 |
| switch-b1 | ether2 | 6.883 | 49.889 | 115 | 118 |
| switch-b1 | ether3 | 6.883 | 49.889 | 877 | 874 |
| switch-b1 | ether4 | 6.883 | 49.889 | 881 | 869 |
| switch-b1 | host1 | 6.883 | 49.889 | 881 | 869 |
| switch-b1 | inter-pair | 6.883 | 49.889 | 877 | 874 |
| switch-b1 | lo | 6.883 | 49.889 | 2 | 2 |
| switch-b1 | mgmt | 6.883 | 49.889 | 421 | 370 |
| switch-b2 | ether1 | 6.884 | 49.891 | 410 | 374 |
| switch-b2 | ether2 | 6.884 | 49.891 | 118 | 115 |
| switch-b2 | ether3 | 6.884 | 49.891 | 35 | 42 |
| switch-b2 | ether4 | 6.884 | 49.891 | 56 | 41 |
| switch-b2 | host1 | 6.884 | 49.891 | 56 | 41 |
| switch-b2 | inter-pair | 6.884 | 49.891 | 35 | 42 |
| switch-b2 | lo | 6.884 | 49.891 | 1 | 1 |
| switch-b2 | mgmt | 6.884 | 49.891 | 412 | 372 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 49.888 | 52.888 | 27 | 24 |
| switch-a1 | ether2 | 49.888 | 52.888 | 8 | 8 |
| switch-a1 | ether3 | 49.888 | 52.888 | 61 | 61 |
| switch-a1 | ether4 | 49.888 | 52.888 | 61 | 61 |
| switch-a1 | host2 | 49.888 | 52.888 | 61 | 61 |
| switch-a1 | inter-pair | 49.888 | 52.888 | 61 | 61 |
| switch-a1 | mgmt | 49.888 | 52.888 | 27 | 24 |
| switch-a2 | ether1 | 49.933 | 52.933 | 26 | 22 |
| switch-a2 | ether2 | 49.933 | 52.933 | 8 | 8 |
| switch-a2 | ether3 | 49.933 | 52.933 | 3 | 3 |
| switch-a2 | ether4 | 49.933 | 52.933 | 3 | 3 |
| switch-a2 | host2 | 49.933 | 52.933 | 3 | 3 |
| switch-a2 | inter-pair | 49.933 | 52.933 | 3 | 3 |
| switch-a2 | mgmt | 49.933 | 52.933 | 26 | 22 |
| switch-b1 | ether1 | 49.889 | 52.889 | 24 | 22 |
| switch-b1 | ether2 | 49.889 | 52.889 | 6 | 6 |
| switch-b1 | ether3 | 49.889 | 52.889 | 61 | 61 |
| switch-b1 | ether4 | 49.889 | 52.889 | 61 | 61 |
| switch-b1 | host1 | 49.889 | 52.889 | 61 | 61 |
| switch-b1 | inter-pair | 49.889 | 52.889 | 61 | 61 |
| switch-b1 | mgmt | 49.889 | 52.889 | 24 | 22 |
| switch-b2 | ether1 | 49.891 | 52.891 | 26 | 22 |
| switch-b2 | ether2 | 49.891 | 52.891 | 6 | 6 |
| switch-b2 | ether3 | 49.891 | 52.891 | 3 | 3 |
| switch-b2 | ether4 | 49.891 | 52.891 | 3 | 3 |
| switch-b2 | host1 | 49.891 | 52.891 | 3 | 3 |
| switch-b2 | inter-pair | 49.891 | 52.891 | 3 | 3 |
| switch-b2 | mgmt | 49.891 | 52.891 | 26 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 54 samples, 0 unreachable, longest interval 1.00602 s.
- host2 · 54 samples, 0 unreachable, longest interval 1.00583 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.117 | 2.889 | 61 | 61 |
| host1 | eth2 | -0.117 | 2.889 | 3 | 6 |
| host2 | eth1 | -0.117 | 2.890 | 61 | 60 |
| host2 | eth2 | -0.117 | 2.890 | 3 | 7 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.889 | 6.890 | 80 | 79 |
| host1 | eth2 | 2.889 | 6.890 | 4 | 9 |
| host2 | eth1 | 2.890 | 6.890 | 80 | 80 |
| host2 | eth2 | 2.890 | 6.890 | 4 | 8 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.890 | 49.894 | 869 | 882 |
| host1 | eth2 | 6.890 | 49.894 | 41 | 56 |
| host2 | eth1 | 6.890 | 49.894 | 869 | 882 |
| host2 | eth2 | 6.890 | 49.894 | 32 | 42 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 49.894 | 52.894 | 61 | 60 |
| host1 | eth2 | 49.894 | 52.894 | 3 | 3 |
| host2 | eth1 | 49.894 | 52.895 | 61 | 61 |
| host2 | eth2 | 49.894 | 52.895 | 2 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.293 | test | reboot-a-secondary started in lab two-pair-strict |
| -1.747 | state | lab state before the test, try 1: pass |
| -1.705 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.665 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.638 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.601 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.594 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | All four switches run RouterOS 7.26rc2. pass |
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
| -0.117 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:29:03 |
| -0.117 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f8:29:03 |
| -0.117 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:37:03 |
| -0.117 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:37:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.836 | quiet window | clean |
| 3.836 | step | Baseline |
| 7.837 | step | Reboot switch-a2 |
| 7.911 | reboot | dispatching the reboot to switch-a2 |
| 7.952 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.953 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.953 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.954 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.958 | reboot | switch-a2 command returned: accepted |
| 8.883 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.883 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.891 | host2 eth2 | eligible yes → no; between 9.890 and 10.946 s |
| 13.891 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:aa:37:03 → 00:00:00:00:00:00; between 12.891 and 13.941 s |
| 24.900 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.885 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 26.783 | switch-a2 log | interface,info lo link up |
| 26.783 | switch-a2 log | interface,info mgmt link up |
| 26.783 | switch-a2 log | interface,info inter-pair link up |
| 26.783 | switch-a2 log | interface,info host2 link up |
| 26.836 | switch-a2 log | script,error collector logging could not find the active management route |
| 26.893 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:aa:37:03; between 25.892 and 26.947 s |
| 27.728 | recovery | full lab state after reboot of switch-a2: fail |
| 28.893 | host2 eth2 | eligible no → yes; between 27.892 and 28.957 s |
| 34.263 | recovery | full lab state after reboot of switch-a2: pass |
| 50.263 | step | Reboot recovery |
| 53.264 | state | MLAG-state sampling stopped |
| 53.264 | state | host-bond sampling stopped |
| 53.265 | steps | last step ended |
| 55.263 | state | check after the steps: pass |
| 55.263 | state | All four switches run RouterOS 7.26rc2. pass |
| 55.263 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 55.263 | state | All four switches run with spanning tree off. pass |
| 55.263 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 55.263 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 55.263 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 55.263 | state | Both cables of every host are eligible in its LACP bond. pass |
| 55.263 | streams | measurement ended; captures wait for final replies |
| 55.780 | stopped | captures and streams stopped |
| 55.817 | switch-a1 log | script,info networka reboot-a-secondary end |
| 55.844 | switch-a2 log | script,info networka reboot-a-secondary end |
| 55.876 | switch-b1 log | script,info networka reboot-a-secondary end |
| 55.917 | switch-b2 log | script,info networka reboot-a-secondary end |
| 55.922 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
