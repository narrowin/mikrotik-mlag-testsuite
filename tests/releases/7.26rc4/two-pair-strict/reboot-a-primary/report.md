# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 128 at one ping every 100 ms | 7.59194 to 7.80004 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 127 at one ping every 100 ms | 7.59202 to 7.80003 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 260 s. The switch reported 6 s at +9.19468 s.
- Full lab state was pass at +17.1098 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 39 samples, 2 unreachable, longest interval 5.00894 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00038 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00033 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00103 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.884 s; first unreachable sample: switch-a1 at 8.883 s; traffic back: host1-to-host2 at 15.808 s, host2-to-host1 at 15.808 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.118 | 3.883 | 177 | 130 |
| switch-a1 | ether2 | -0.118 | 3.883 | 15 | 20 |
| switch-a1 | ether3 | -0.118 | 3.883 | 81 | 82 |
| switch-a1 | ether4 | -0.118 | 3.883 | 81 | 82 |
| switch-a1 | host2 | -0.118 | 3.883 | 81 | 82 |
| switch-a1 | inter-pair | -0.118 | 3.883 | 81 | 82 |
| switch-a1 | mgmt | -0.118 | 3.883 | 176 | 128 |
| switch-a2 | ether1 | -0.117 | 3.883 | 156 | 116 |
| switch-a2 | ether2 | -0.117 | 3.883 | 17 | 12 |
| switch-a2 | ether3 | -0.117 | 3.883 | 9 | 5 |
| switch-a2 | ether4 | -0.117 | 3.883 | 9 | 5 |
| switch-a2 | host2 | -0.117 | 3.883 | 9 | 5 |
| switch-a2 | inter-pair | -0.117 | 3.883 | 9 | 5 |
| switch-a2 | lo | -0.117 | 3.883 | 1 | 1 |
| switch-a2 | mgmt | -0.117 | 3.883 | 157 | 117 |
| switch-b1 | ether1 | -0.117 | 3.883 | 151 | 117 |
| switch-b1 | ether2 | -0.117 | 3.883 | 17 | 21 |
| switch-b1 | ether3 | -0.117 | 3.883 | 83 | 82 |
| switch-b1 | ether4 | -0.117 | 3.883 | 83 | 83 |
| switch-b1 | host1 | -0.117 | 3.883 | 83 | 83 |
| switch-b1 | inter-pair | -0.117 | 3.883 | 83 | 82 |
| switch-b1 | mgmt | -0.117 | 3.883 | 150 | 116 |
| switch-b2 | ether1 | -0.116 | 3.884 | 156 | 116 |
| switch-b2 | ether2 | -0.116 | 3.884 | 18 | 14 |
| switch-b2 | ether3 | -0.116 | 3.884 | 5 | 10 |
| switch-b2 | ether4 | -0.116 | 3.884 | 9 | 5 |
| switch-b2 | host1 | -0.116 | 3.884 | 9 | 5 |
| switch-b2 | inter-pair | -0.116 | 3.884 | 5 | 10 |
| switch-b2 | mgmt | -0.116 | 3.884 | 155 | 115 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.883 | 7.883 | 30 | 25 |
| switch-a1 | ether2 | 3.883 | 7.883 | 8 | 8 |
| switch-a1 | ether3 | 3.883 | 7.883 | 80 | 79 |
| switch-a1 | ether4 | 3.883 | 7.883 | 80 | 80 |
| switch-a1 | host2 | 3.883 | 7.883 | 80 | 80 |
| switch-a1 | inter-pair | 3.883 | 7.883 | 80 | 79 |
| switch-a1 | mgmt | 3.883 | 7.883 | 30 | 25 |
| switch-a2 | ether1 | 3.883 | 7.884 | 32 | 25 |
| switch-a2 | ether2 | 3.883 | 7.884 | 8 | 8 |
| switch-a2 | ether3 | 3.883 | 7.884 | 4 | 3 |
| switch-a2 | ether4 | 3.883 | 7.884 | 4 | 4 |
| switch-a2 | host2 | 3.883 | 7.884 | 4 | 4 |
| switch-a2 | inter-pair | 3.883 | 7.884 | 4 | 3 |
| switch-a2 | mgmt | 3.883 | 7.884 | 32 | 25 |
| switch-b1 | ether1 | 3.883 | 7.884 | 34 | 27 |
| switch-b1 | ether2 | 3.883 | 7.884 | 9 | 9 |
| switch-b1 | ether3 | 3.883 | 7.884 | 79 | 80 |
| switch-b1 | ether4 | 3.883 | 7.884 | 79 | 80 |
| switch-b1 | host1 | 3.883 | 7.884 | 79 | 80 |
| switch-b1 | inter-pair | 3.883 | 7.884 | 79 | 80 |
| switch-b1 | mgmt | 3.883 | 7.884 | 34 | 27 |
| switch-b2 | ether1 | 3.884 | 7.885 | 30 | 30 |
| switch-b2 | ether2 | 3.884 | 7.885 | 10 | 10 |
| switch-b2 | ether3 | 3.884 | 7.885 | 3 | 4 |
| switch-b2 | ether4 | 3.884 | 7.885 | 3 | 4 |
| switch-b2 | host1 | 3.884 | 7.885 | 3 | 4 |
| switch-b2 | inter-pair | 3.884 | 7.885 | 3 | 4 |
| switch-b2 | mgmt | 3.884 | 7.885 | 30 | 30 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.883 | 40.142 | 373 | 311 |
| switch-a1 | ether2 | 7.883 | 40.142 | 96 | 97 |
| switch-a1 | ether3 | 7.883 | 40.142 | 389 | 453 |
| switch-a1 | ether4 | 7.883 | 40.142 | 404 | 404 |
| switch-a1 | bridge | 7.883 | 40.142 | 10 | 0 |
| switch-a1 | host2 | 7.883 | 40.142 | 404 | 404 |
| switch-a1 | inter-pair | 7.883 | 40.142 | 389 | 453 |
| switch-a1 | lo | 7.883 | 40.142 | 1 | 1 |
| switch-a1 | mgmt | 7.883 | 40.142 | 345 | 287 |
| switch-a2 | ether1 | 7.884 | 40.887 | 330 | 285 |
| switch-a2 | ether2 | 7.884 | 40.887 | 100 | 103 |
| switch-a2 | ether3 | 7.884 | 40.887 | 89 | 35 |
| switch-a2 | ether4 | 7.884 | 40.887 | 72 | 118 |
| switch-a2 | bridge | 7.884 | 40.887 | 4 | 0 |
| switch-a2 | host2 | 7.884 | 40.887 | 72 | 118 |
| switch-a2 | inter-pair | 7.884 | 40.887 | 89 | 35 |
| switch-a2 | lo | 7.884 | 40.887 | 1 | 1 |
| switch-a2 | mgmt | 7.884 | 40.887 | 332 | 285 |
| switch-b1 | ether1 | 7.884 | 40.888 | 339 | 290 |
| switch-b1 | ether2 | 7.884 | 40.888 | 95 | 91 |
| switch-b1 | ether3 | 7.884 | 40.888 | 529 | 415 |
| switch-b1 | ether4 | 7.884 | 40.888 | 423 | 593 |
| switch-b1 | host1 | 7.884 | 40.888 | 423 | 593 |
| switch-b1 | inter-pair | 7.884 | 40.888 | 529 | 415 |
| switch-b1 | lo | 7.884 | 40.888 | 1 | 1 |
| switch-b1 | mgmt | 7.884 | 40.888 | 341 | 289 |
| switch-b2 | ether1 | 7.885 | 40.891 | 340 | 308 |
| switch-b2 | ether2 | 7.885 | 40.891 | 91 | 95 |
| switch-b2 | ether3 | 7.885 | 40.891 | 36 | 90 |
| switch-b2 | ether4 | 7.885 | 40.891 | 93 | 33 |
| switch-b2 | host1 | 7.885 | 40.891 | 93 | 33 |
| switch-b2 | inter-pair | 7.885 | 40.891 | 36 | 90 |
| switch-b2 | lo | 7.885 | 40.891 | 1 | 1 |
| switch-b2 | mgmt | 7.885 | 40.891 | 342 | 307 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.142 | 43.142 | 27 | 24 |
| switch-a1 | ether2 | 40.142 | 43.142 | 8 | 8 |
| switch-a1 | ether3 | 40.142 | 43.142 | 60 | 60 |
| switch-a1 | ether4 | 40.142 | 43.142 | 60 | 60 |
| switch-a1 | host2 | 40.142 | 43.142 | 60 | 60 |
| switch-a1 | inter-pair | 40.142 | 43.142 | 60 | 60 |
| switch-a1 | mgmt | 40.142 | 43.142 | 27 | 24 |
| switch-a2 | ether1 | 40.887 | 43.888 | 20 | 19 |
| switch-a2 | ether2 | 40.887 | 43.888 | 8 | 12 |
| switch-a2 | ether3 | 40.887 | 43.888 | 3 | 3 |
| switch-a2 | ether4 | 40.887 | 43.888 | 3 | 3 |
| switch-a2 | host2 | 40.887 | 43.888 | 3 | 3 |
| switch-a2 | inter-pair | 40.887 | 43.888 | 3 | 3 |
| switch-a2 | mgmt | 40.887 | 43.888 | 20 | 19 |
| switch-b1 | ether1 | 40.888 | 43.888 | 21 | 16 |
| switch-b1 | ether2 | 40.888 | 43.888 | 9 | 4 |
| switch-b1 | ether3 | 40.888 | 43.888 | 65 | 61 |
| switch-b1 | ether4 | 40.888 | 43.888 | 66 | 61 |
| switch-b1 | host1 | 40.888 | 43.888 | 66 | 61 |
| switch-b1 | inter-pair | 40.888 | 43.888 | 65 | 61 |
| switch-b1 | lo | 40.888 | 43.888 | 1 | 1 |
| switch-b1 | mgmt | 40.888 | 43.888 | 23 | 18 |
| switch-b2 | ether1 | 40.891 | 43.891 | 26 | 25 |
| switch-b2 | ether2 | 40.891 | 43.891 | 6 | 11 |
| switch-b2 | ether3 | 40.891 | 43.891 | 3 | 3 |
| switch-b2 | ether4 | 40.891 | 43.891 | 3 | 3 |
| switch-b2 | host1 | 40.891 | 43.891 | 3 | 3 |
| switch-b2 | inter-pair | 40.891 | 43.891 | 3 | 3 |
| switch-b2 | mgmt | 40.891 | 43.891 | 26 | 25 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00184 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00131 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.116 | 3.885 | 80 | 80 |
| host1 | eth2 | -0.116 | 3.885 | 3 | 8 |
| host2 | eth1 | -0.115 | 3.886 | 79 | 79 |
| host2 | eth2 | -0.115 | 3.886 | 4 | 8 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.885 | 7.886 | 82 | 81 |
| host1 | eth2 | 3.885 | 7.886 | 4 | 3 |
| host2 | eth1 | 3.886 | 7.887 | 82 | 82 |
| host2 | eth2 | 3.886 | 7.887 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.886 | 40.892 | 592 | 422 |
| host1 | eth2 | 7.886 | 40.892 | 32 | 92 |
| host2 | eth1 | 7.887 | 40.895 | 453 | 429 |
| host2 | eth2 | 7.887 | 40.895 | 118 | 72 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.892 | 43.893 | 61 | 66 |
| host1 | eth2 | 40.892 | 43.893 | 3 | 3 |
| host2 | eth1 | 40.895 | 43.895 | 61 | 65 |
| host2 | eth2 | 40.895 | 43.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.124 | test | reboot-a-primary started in lab two-pair-strict |
| -0.512 | state | lab state before the test, try 1: pass |
| -0.477 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.441 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.414 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.384 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.379 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.118 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.118 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | watching host bonds on host1, host2 |
| -0.118 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5f:e2:03 |
| -0.116 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5f:e2:03 |
| -0.115 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:0d:03 |
| -0.115 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:0d:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.891 | quiet window | clean |
| 3.892 | step | Baseline |
| 7.893 | step | Reboot switch-a1 |
| 7.988 | reboot | dispatching the reboot to switch-a1 |
| 8.026 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.026 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.028 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.028 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.032 | reboot | switch-a1 command returned: accepted |
| 8.216 | host2-to-host1 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.8 s, reply absent at source, request absent at destination |
| 8.216 | host1-to-host2 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.8 s, request absent at destination |
| 8.883 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.884 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.888 | host2 eth1 | eligible yes → no; between 9.887 and 10.943 s |
| 13.888 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:41:0d:03 → 00:00:00:00:00:00; between 12.888 and 13.943 s |
| 14.892 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.889 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:41:0d:03; between 14.888 and 15.943 s |
| 16.174 | switch-a1 log | interface,info lo link up |
| 16.174 | switch-a1 log | interface,info mgmt link up |
| 16.174 | switch-a1 log | interface,info inter-pair link up |
| 16.174 | switch-a1 log | interface,info host2 link up |
| 17.523 | host1-to-host2 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.509 to 5.713 s, request absent at destination |
| 17.568 | host2-to-host1 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.408 to 5.616 s, request absent at destination |
| 18.632 | recovery | full lab state after reboot of switch-a1: fail |
| 20.895 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.037 | switch-a1 log | interface,info inter-pair link down |
| 23.039 | switch-a1 log | interface,info inter-pair link up |
| 23.045 | switch-a1 log | interface,info host2 link down |
| 23.047 | switch-a1 log | interface,info host2 link up |
| 23.140 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.886 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.890 | host2 eth1 | eligible no → yes; between 22.890 and 23.937 s |
| 25.098 | recovery | full lab state after reboot of switch-a1: pass |
| 41.098 | step | Reboot recovery |
| 44.099 | state | MLAG-state sampling stopped |
| 44.099 | state | host-bond sampling stopped |
| 44.100 | steps | last step ended |
| 44.971 | state | check after the steps: pass |
| 44.971 | state | All four switches run RouterOS 7.26rc4. pass |
| 44.971 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.971 | state | All four switches run with spanning tree off. pass |
| 44.971 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 44.971 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 44.971 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.971 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.971 | streams | measurement ended; captures wait for final replies |
| 45.480 | stopped | captures and streams stopped |
| 45.507 | switch-a1 log | script,info networka reboot-a-primary end |
| 45.550 | switch-a2 log | script,info networka reboot-a-primary end |
| 45.590 | switch-b1 log | script,info networka reboot-a-primary end |
| 45.619 | switch-b2 log | script,info networka reboot-a-primary end |
| 45.621 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
