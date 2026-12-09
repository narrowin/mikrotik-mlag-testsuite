# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 140 at one ping every 100 ms | 13.919 to 14.128 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 139 at one ping every 100 ms | 13.936 to 14.144 s | fail |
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

- Uptime before dispatch was 169 s. The switch reported 4 s at +7.14718 s.
- Full lab state was pass at +20.6011 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00015 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00067 s.
- switch-b1 · 44 samples, 2 unreachable, longest interval 5.00761 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00095 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.887 s; first unreachable sample: switch-b1 at 8.885 s; traffic back: host1-to-host2 at 22.137 s, host2-to-host1 at 22.153 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.117 | 2.883 | 25 | 23 |
| switch-a1 | ether2 | -0.117 | 2.883 | 6 | 6 |
| switch-a1 | ether3 | -0.117 | 2.883 | 49 | 48 |
| switch-a1 | ether4 | -0.117 | 2.883 | 49 | 49 |
| switch-a1 | host2 | -0.117 | 2.883 | 49 | 49 |
| switch-a1 | inter-pair | -0.117 | 2.883 | 49 | 48 |
| switch-a1 | mgmt | -0.117 | 2.883 | 24 | 22 |
| switch-a2 | ether1 | -0.117 | 2.884 | 23 | 19 |
| switch-a2 | ether2 | -0.117 | 2.884 | 6 | 6 |
| switch-a2 | ether3 | -0.117 | 2.884 | 2 | 2 |
| switch-a2 | ether4 | -0.117 | 2.884 | 2 | 2 |
| switch-a2 | host2 | -0.117 | 2.884 | 2 | 2 |
| switch-a2 | inter-pair | -0.117 | 2.884 | 2 | 2 |
| switch-a2 | mgmt | -0.117 | 2.884 | 23 | 19 |
| switch-b1 | ether1 | -0.117 | 2.884 | 23 | 20 |
| switch-b1 | ether2 | -0.117 | 2.884 | 6 | 6 |
| switch-b1 | ether3 | -0.117 | 2.884 | 57 | 57 |
| switch-b1 | ether4 | -0.117 | 2.884 | 56 | 57 |
| switch-b1 | host1 | -0.117 | 2.884 | 56 | 57 |
| switch-b1 | inter-pair | -0.117 | 2.884 | 57 | 57 |
| switch-b1 | mgmt | -0.117 | 2.884 | 22 | 19 |
| switch-b2 | ether1 | -0.116 | 2.885 | 24 | 21 |
| switch-b2 | ether2 | -0.116 | 2.885 | 6 | 6 |
| switch-b2 | ether3 | -0.116 | 2.885 | 3 | 3 |
| switch-b2 | ether4 | -0.116 | 2.885 | 3 | 3 |
| switch-b2 | host1 | -0.116 | 2.885 | 3 | 3 |
| switch-b2 | inter-pair | -0.116 | 2.885 | 3 | 3 |
| switch-b2 | mgmt | -0.116 | 2.885 | 23 | 20 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.883 | 6.883 | 31 | 27 |
| switch-a1 | ether2 | 2.883 | 6.883 | 10 | 10 |
| switch-a1 | ether3 | 2.883 | 6.883 | 81 | 82 |
| switch-a1 | ether4 | 2.883 | 6.883 | 81 | 82 |
| switch-a1 | host2 | 2.883 | 6.883 | 81 | 82 |
| switch-a1 | inter-pair | 2.883 | 6.883 | 81 | 82 |
| switch-a1 | mgmt | 2.883 | 6.883 | 31 | 27 |
| switch-a2 | ether1 | 2.884 | 6.884 | 32 | 31 |
| switch-a2 | ether2 | 2.884 | 6.884 | 10 | 10 |
| switch-a2 | ether3 | 2.884 | 6.884 | 4 | 4 |
| switch-a2 | ether4 | 2.884 | 6.884 | 4 | 4 |
| switch-a2 | host2 | 2.884 | 6.884 | 4 | 4 |
| switch-a2 | inter-pair | 2.884 | 6.884 | 4 | 4 |
| switch-a2 | mgmt | 2.884 | 6.884 | 31 | 30 |
| switch-b1 | ether1 | 2.884 | 6.884 | 31 | 29 |
| switch-b1 | ether2 | 2.884 | 6.884 | 10 | 10 |
| switch-b1 | ether3 | 2.884 | 6.884 | 81 | 82 |
| switch-b1 | ether4 | 2.884 | 6.884 | 82 | 82 |
| switch-b1 | host1 | 2.884 | 6.884 | 82 | 82 |
| switch-b1 | inter-pair | 2.884 | 6.884 | 81 | 82 |
| switch-b1 | mgmt | 2.884 | 6.884 | 31 | 29 |
| switch-b2 | ether1 | 2.885 | 6.886 | 31 | 31 |
| switch-b2 | ether2 | 2.885 | 6.886 | 10 | 10 |
| switch-b2 | ether3 | 2.885 | 6.886 | 3 | 3 |
| switch-b2 | ether4 | 2.885 | 6.886 | 3 | 4 |
| switch-b2 | host1 | 2.885 | 6.886 | 3 | 4 |
| switch-b2 | inter-pair | 2.885 | 6.886 | 3 | 3 |
| switch-b2 | mgmt | 2.885 | 6.886 | 31 | 31 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.883 | 43.887 | 377 | 327 |
| switch-a1 | ether2 | 6.883 | 43.887 | 97 | 101 |
| switch-a1 | ether3 | 6.883 | 43.887 | 625 | 477 |
| switch-a1 | ether4 | 6.883 | 43.887 | 476 | 697 |
| switch-a1 | host2 | 6.883 | 43.887 | 476 | 697 |
| switch-a1 | inter-pair | 6.883 | 43.887 | 625 | 477 |
| switch-a1 | lo | 6.883 | 43.887 | 1 | 1 |
| switch-a1 | mgmt | 6.883 | 43.887 | 379 | 326 |
| switch-a2 | ether1 | 6.884 | 43.887 | 372 | 339 |
| switch-a2 | ether2 | 6.884 | 43.887 | 101 | 101 |
| switch-a2 | ether3 | 6.884 | 43.887 | 39 | 135 |
| switch-a2 | ether4 | 6.884 | 43.887 | 137 | 36 |
| switch-a2 | host2 | 6.884 | 43.887 | 137 | 36 |
| switch-a2 | inter-pair | 6.884 | 43.887 | 39 | 135 |
| switch-a2 | lo | 6.884 | 43.887 | 1 | 1 |
| switch-a2 | mgmt | 6.884 | 43.887 | 374 | 338 |
| switch-b1 | ether1 | 6.884 | 43.895 | 431 | 350 |
| switch-b1 | ether2 | 6.884 | 43.895 | 100 | 89 |
| switch-b1 | ether3 | 6.884 | 43.895 | 461 | 578 |
| switch-b1 | ether4 | 6.884 | 43.895 | 446 | 433 |
| switch-b1 | bridge | 6.884 | 43.895 | 11 | 0 |
| switch-b1 | host1 | 6.884 | 43.895 | 446 | 433 |
| switch-b1 | inter-pair | 6.884 | 43.895 | 461 | 578 |
| switch-b1 | lo | 6.884 | 43.895 | 2 | 2 |
| switch-b1 | mgmt | 6.884 | 43.895 | 406 | 334 |
| switch-b2 | ether1 | 6.886 | 43.891 | 374 | 332 |
| switch-b2 | ether2 | 6.886 | 43.891 | 94 | 109 |
| switch-b2 | ether3 | 6.886 | 43.891 | 136 | 39 |
| switch-b2 | ether4 | 6.886 | 43.891 | 61 | 142 |
| switch-b2 | bridge | 6.886 | 43.891 | 4 | 0 |
| switch-b2 | host1 | 6.886 | 43.891 | 61 | 142 |
| switch-b2 | inter-pair | 6.886 | 43.891 | 136 | 39 |
| switch-b2 | lo | 6.886 | 43.891 | 2 | 2 |
| switch-b2 | mgmt | 6.886 | 43.891 | 378 | 333 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.887 | 46.887 | 24 | 20 |
| switch-a1 | ether2 | 43.887 | 46.887 | 12 | 8 |
| switch-a1 | ether3 | 43.887 | 46.887 | 60 | 64 |
| switch-a1 | ether4 | 43.887 | 46.887 | 64 | 60 |
| switch-a1 | host2 | 43.887 | 46.887 | 64 | 60 |
| switch-a1 | inter-pair | 43.887 | 46.887 | 60 | 64 |
| switch-a1 | mgmt | 43.887 | 46.887 | 24 | 20 |
| switch-a2 | ether1 | 43.887 | 46.887 | 24 | 21 |
| switch-a2 | ether2 | 43.887 | 46.887 | 8 | 8 |
| switch-a2 | ether3 | 43.887 | 46.887 | 2 | 3 |
| switch-a2 | ether4 | 43.887 | 46.887 | 3 | 3 |
| switch-a2 | host2 | 43.887 | 46.887 | 3 | 3 |
| switch-a2 | inter-pair | 43.887 | 46.887 | 2 | 3 |
| switch-a2 | mgmt | 43.887 | 46.887 | 24 | 21 |
| switch-b1 | ether1 | 43.895 | 46.895 | 23 | 22 |
| switch-b1 | ether2 | 43.895 | 46.895 | 6 | 6 |
| switch-b1 | ether3 | 43.895 | 46.895 | 60 | 61 |
| switch-b1 | ether4 | 43.895 | 46.895 | 60 | 61 |
| switch-b1 | host1 | 43.895 | 46.895 | 60 | 61 |
| switch-b1 | inter-pair | 43.895 | 46.895 | 60 | 61 |
| switch-b1 | mgmt | 43.895 | 46.895 | 23 | 22 |
| switch-b2 | ether1 | 43.891 | 46.891 | 24 | 24 |
| switch-b2 | ether2 | 43.891 | 46.891 | 6 | 6 |
| switch-b2 | ether3 | 43.891 | 46.891 | 2 | 3 |
| switch-b2 | ether4 | 43.891 | 46.891 | 3 | 3 |
| switch-b2 | host1 | 43.891 | 46.891 | 3 | 3 |
| switch-b2 | inter-pair | 43.891 | 46.891 | 2 | 3 |
| switch-b2 | mgmt | 43.891 | 46.891 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00083 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.0008 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.116 | 2.884 | 61 | 60 |
| host1 | eth2 | -0.116 | 2.884 | 3 | 3 |
| host2 | eth1 | -0.116 | 2.885 | 61 | 61 |
| host2 | eth2 | -0.116 | 2.885 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.884 | 6.885 | 80 | 80 |
| host1 | eth2 | 2.884 | 6.885 | 4 | 3 |
| host2 | eth1 | 2.885 | 6.886 | 80 | 80 |
| host2 | eth2 | 2.885 | 6.886 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.885 | 43.891 | 477 | 467 |
| host1 | eth2 | 6.885 | 43.891 | 143 | 61 |
| host2 | eth1 | 6.886 | 43.891 | 698 | 479 |
| host2 | eth2 | 6.886 | 43.891 | 35 | 136 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.891 | 46.891 | 60 | 61 |
| host1 | eth2 | 43.891 | 46.891 | 3 | 3 |
| host2 | eth1 | 43.891 | 46.891 | 61 | 61 |
| host2 | eth2 | 43.891 | 46.891 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.955 | test | reboot-b-primary started in lab two-pair |
| -1.407 | state | lab state before the test, try 1: pass |
| -1.375 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.340 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.292 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.253 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.247 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.118 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | watching host bonds on host1, host2 |
| -0.117 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:a4:03 |
| -0.116 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:a4:03 |
| -0.116 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:61:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:61:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.873 | quiet window | clean |
| 3.873 | step | Baseline |
| 7.873 | step | Reboot switch-b1 |
| 7.972 | reboot | dispatching the reboot to switch-b1 |
| 8.013 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.013 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.014 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.015 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.015 | reboot | switch-b1 command returned: accepted |
| 8.217 | host2-to-host1 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.936 to 14.144 s, request absent at destination |
| 8.218 | host1-to-host2 | 136 pings lost at one ping every 100 ms, traffic stopped for 13.919 to 14.128 s, reply absent at source, request absent at destination |
| 8.885 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.886 | host1 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:41:a4:03 → 52:54:00:15:cb:03 |
| 8.887 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.887 | host1 eth1 | eligible yes → no |
| 13.887 | host1 eth2 | eligible no → yes |
| 14.518 | switch-b1 log | interface,info lo link up |
| 14.518 | switch-b1 log | interface,info mgmt link up |
| 14.518 | switch-b1 log | interface,info inter-pair link up |
| 14.518 | switch-b1 log | interface,info host1 link up |
| 14.892 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.317 | recovery | full lab state after reboot of switch-b1: fail |
| 19.216 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.441 | recovery | full lab state after reboot of switch-b1: fail |
| 23.018 | switch-b1 log | interface,info inter-pair link down |
| 23.018 | switch-b1 log | interface,info inter-pair link up |
| 23.022 | switch-b1 log | interface,info host1 link down |
| 23.024 | switch-b1 log | interface,info host1 link up |
| 23.074 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.521 s, reply absent at source |
| 23.089 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, request absent at destination |
| 23.888 | host1 eth1 | eligible no → yes |
| 23.888 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:15:cb:03 → 52:54:00:41:a4:03 |
| 23.889 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.893 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.574 | recovery | full lab state after reboot of switch-b1: pass |
| 44.574 | step | Reboot recovery |
| 47.574 | state | MLAG-state sampling stopped |
| 47.575 | state | host-bond sampling stopped |
| 47.575 | steps | last step ended |
| 49.326 | state | check after the steps: pass |
| 49.326 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.326 | state | All four switches run with spanning tree off. pass |
| 49.326 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.326 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.326 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.326 | streams | measurement ended; captures wait for final replies |
| 49.837 | stopped | captures and streams stopped |
| 49.876 | switch-a1 log | script,info networka reboot-b-primary end |
| 49.906 | switch-a2 log | script,info networka reboot-b-primary end |
| 49.929 | switch-b1 log | script,info networka reboot-b-primary end |
| 49.950 | switch-b2 log | script,info networka reboot-b-primary end |
| 49.952 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
