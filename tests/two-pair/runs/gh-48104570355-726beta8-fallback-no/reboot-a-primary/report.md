# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 83 at one ping every 100 ms | 8.52804 to 8.7392 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 83 at one ping every 100 ms | 8.52804 to 8.73936 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 5 s at +8.15615 s.
- Full lab state was pass at +15.5388 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 39 samples, 2 unreachable, longest interval 5.01899 s.
- switch-a2 · 43 samples, 0 unreachable, longest interval 1.00017 s.
- switch-b1 · 43 samples, 0 unreachable, longest interval 1.00328 s.
- switch-b2 · 43 samples, 0 unreachable, longest interval 1.00305 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: none; first unreachable sample: switch-a1 at 8.825 s; traffic back: host1-to-host2 at 16.639 s, host2-to-host1 at 16.639 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.176 | 3.825 | 90 | 80 |
| switch-a1 | ether2 | -0.176 | 3.825 | 35 | 33 |
| switch-a1 | ether3 | -0.176 | 3.825 | 93 | 90 |
| switch-a1 | ether4 | -0.176 | 3.825 | 94 | 86 |
| switch-a1 | host2 | -0.176 | 3.825 | 94 | 86 |
| switch-a1 | inter-pair | -0.176 | 3.825 | 93 | 90 |
| switch-a1 | lo | -0.176 | 3.825 | 1 | 1 |
| switch-a1 | mgmt | -0.176 | 3.825 | 92 | 79 |
| switch-a2 | ether1 | -0.176 | 3.824 | 151 | 124 |
| switch-a2 | ether2 | -0.176 | 3.824 | 35 | 37 |
| switch-a2 | ether3 | -0.176 | 3.824 | 14 | 20 |
| switch-a2 | ether4 | -0.176 | 3.824 | 19 | 12 |
| switch-a2 | host2 | -0.176 | 3.824 | 19 | 12 |
| switch-a2 | inter-pair | -0.176 | 3.824 | 14 | 20 |
| switch-a2 | lo | -0.176 | 3.824 | 1 | 1 |
| switch-a2 | mgmt | -0.176 | 3.824 | 153 | 119 |
| switch-b1 | ether1 | -0.175 | 3.826 | 167 | 125 |
| switch-b1 | ether2 | -0.175 | 3.826 | 57 | 50 |
| switch-b1 | ether3 | -0.175 | 3.826 | 93 | 95 |
| switch-b1 | ether4 | -0.175 | 3.826 | 96 | 90 |
| switch-b1 | host1 | -0.175 | 3.826 | 96 | 90 |
| switch-b1 | inter-pair | -0.175 | 3.826 | 93 | 95 |
| switch-b1 | lo | -0.175 | 3.826 | 1 | 1 |
| switch-b1 | mgmt | -0.175 | 3.826 | 169 | 119 |
| switch-b2 | ether1 | -0.175 | 3.826 | 177 | 134 |
| switch-b2 | ether2 | -0.175 | 3.826 | 50 | 57 |
| switch-b2 | ether3 | -0.175 | 3.826 | 22 | 18 |
| switch-b2 | ether4 | -0.175 | 3.826 | 21 | 14 |
| switch-b2 | host1 | -0.175 | 3.826 | 21 | 14 |
| switch-b2 | inter-pair | -0.175 | 3.826 | 22 | 18 |
| switch-b2 | lo | -0.175 | 3.826 | 1 | 1 |
| switch-b2 | mgmt | -0.175 | 3.826 | 179 | 127 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.825 | 7.825 | 28 | 21 |
| switch-a1 | ether2 | 3.825 | 7.825 | 9 | 7 |
| switch-a1 | ether3 | 3.825 | 7.825 | 61 | 62 |
| switch-a1 | ether4 | 3.825 | 7.825 | 62 | 62 |
| switch-a1 | host2 | 3.825 | 7.825 | 62 | 62 |
| switch-a1 | inter-pair | 3.825 | 7.825 | 61 | 62 |
| switch-a1 | mgmt | 3.825 | 7.825 | 28 | 21 |
| switch-a2 | ether1 | 3.824 | 7.825 | 32 | 29 |
| switch-a2 | ether2 | 3.824 | 7.825 | 9 | 11 |
| switch-a2 | ether3 | 3.824 | 7.825 | 4 | 3 |
| switch-a2 | ether4 | 3.824 | 7.825 | 4 | 4 |
| switch-a2 | host2 | 3.824 | 7.825 | 4 | 4 |
| switch-a2 | inter-pair | 3.824 | 7.825 | 4 | 3 |
| switch-a2 | mgmt | 3.824 | 7.825 | 32 | 29 |
| switch-b1 | ether1 | 3.826 | 7.826 | 31 | 25 |
| switch-b1 | ether2 | 3.826 | 7.826 | 11 | 9 |
| switch-b1 | ether3 | 3.826 | 7.826 | 80 | 81 |
| switch-b1 | ether4 | 3.826 | 7.826 | 81 | 81 |
| switch-b1 | host1 | 3.826 | 7.826 | 81 | 81 |
| switch-b1 | inter-pair | 3.826 | 7.826 | 80 | 81 |
| switch-b1 | mgmt | 3.826 | 7.826 | 31 | 25 |
| switch-b2 | ether1 | 3.826 | 7.826 | 34 | 29 |
| switch-b2 | ether2 | 3.826 | 7.826 | 9 | 11 |
| switch-b2 | ether3 | 3.826 | 7.826 | 3 | 4 |
| switch-b2 | ether4 | 3.826 | 7.826 | 4 | 4 |
| switch-b2 | host1 | 3.826 | 7.826 | 4 | 4 |
| switch-b2 | inter-pair | 3.826 | 7.826 | 3 | 4 |
| switch-b2 | mgmt | 3.826 | 7.826 | 33 | 28 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.825 | 39.062 | 354 | 294 |
| switch-a1 | ether2 | 7.825 | 39.062 | 79 | 75 |
| switch-a1 | ether3 | 7.825 | 39.062 | 445 | 489 |
| switch-a1 | ether4 | 7.825 | 39.062 | 492 | 437 |
| switch-a1 | bridge | 7.825 | 39.062 | 8 | 0 |
| switch-a1 | host2 | 7.825 | 39.062 | 492 | 437 |
| switch-a1 | inter-pair | 7.825 | 39.062 | 445 | 489 |
| switch-a1 | lo | 7.825 | 39.062 | 1 | 1 |
| switch-a1 | mgmt | 7.825 | 39.062 | 329 | 273 |
| switch-a2 | ether1 | 7.825 | 38.828 | 309 | 286 |
| switch-a2 | ether2 | 7.825 | 38.828 | 87 | 83 |
| switch-a2 | ether3 | 7.825 | 38.828 | 92 | 34 |
| switch-a2 | ether4 | 7.825 | 38.828 | 38 | 89 |
| switch-a2 | bridge | 7.825 | 38.828 | 2 | 0 |
| switch-a2 | host2 | 7.825 | 38.828 | 38 | 89 |
| switch-a2 | inter-pair | 7.825 | 38.828 | 92 | 34 |
| switch-a2 | lo | 7.825 | 38.828 | 1 | 1 |
| switch-a2 | mgmt | 7.825 | 38.828 | 310 | 284 |
| switch-b1 | ether1 | 7.826 | 38.834 | 301 | 275 |
| switch-b1 | ether2 | 7.826 | 38.834 | 87 | 80 |
| switch-b1 | ether3 | 7.826 | 38.834 | 547 | 471 |
| switch-b1 | ether4 | 7.826 | 38.834 | 474 | 605 |
| switch-b1 | host1 | 7.826 | 38.834 | 474 | 605 |
| switch-b1 | inter-pair | 7.826 | 38.834 | 547 | 471 |
| switch-b1 | lo | 7.826 | 38.834 | 1 | 1 |
| switch-b1 | mgmt | 7.826 | 38.834 | 303 | 273 |
| switch-b2 | ether1 | 7.826 | 38.832 | 306 | 272 |
| switch-b2 | ether2 | 7.826 | 38.832 | 80 | 87 |
| switch-b2 | ether3 | 7.826 | 38.832 | 33 | 92 |
| switch-b2 | ether4 | 7.826 | 38.832 | 95 | 30 |
| switch-b2 | host1 | 7.826 | 38.832 | 95 | 30 |
| switch-b2 | inter-pair | 7.826 | 38.832 | 33 | 92 |
| switch-b2 | lo | 7.826 | 38.832 | 1 | 1 |
| switch-b2 | mgmt | 7.826 | 38.832 | 308 | 271 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 39.062 | 42.063 | 30 | 20 |
| switch-a1 | ether2 | 39.062 | 42.063 | 8 | 8 |
| switch-a1 | ether3 | 39.062 | 42.063 | 61 | 61 |
| switch-a1 | ether4 | 39.062 | 42.063 | 61 | 61 |
| switch-a1 | host2 | 39.062 | 42.063 | 61 | 61 |
| switch-a1 | inter-pair | 39.062 | 42.063 | 61 | 61 |
| switch-a1 | mgmt | 39.062 | 42.063 | 30 | 20 |
| switch-a2 | ether1 | 38.828 | 41.828 | 24 | 23 |
| switch-a2 | ether2 | 38.828 | 41.828 | 8 | 8 |
| switch-a2 | ether3 | 38.828 | 41.828 | 3 | 2 |
| switch-a2 | ether4 | 38.828 | 41.828 | 3 | 3 |
| switch-a2 | host2 | 38.828 | 41.828 | 3 | 3 |
| switch-a2 | inter-pair | 38.828 | 41.828 | 3 | 2 |
| switch-a2 | mgmt | 38.828 | 41.828 | 24 | 23 |
| switch-b1 | ether1 | 38.834 | 41.835 | 24 | 22 |
| switch-b1 | ether2 | 38.834 | 41.835 | 8 | 8 |
| switch-b1 | ether3 | 38.834 | 41.835 | 59 | 59 |
| switch-b1 | ether4 | 38.834 | 41.835 | 59 | 59 |
| switch-b1 | host1 | 38.834 | 41.835 | 59 | 59 |
| switch-b1 | inter-pair | 38.834 | 41.835 | 59 | 59 |
| switch-b1 | mgmt | 38.834 | 41.835 | 24 | 22 |
| switch-b2 | ether1 | 38.832 | 41.832 | 24 | 24 |
| switch-b2 | ether2 | 38.832 | 41.832 | 8 | 8 |
| switch-b2 | ether3 | 38.832 | 41.832 | 3 | 3 |
| switch-b2 | ether4 | 38.832 | 41.832 | 3 | 3 |
| switch-b2 | host1 | 38.832 | 41.832 | 3 | 3 |
| switch-b2 | inter-pair | 38.832 | 41.832 | 3 | 3 |
| switch-b2 | mgmt | 38.832 | 41.832 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00224 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00141 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.174 | 3.827 | 79 | 80 |
| host1 | eth2 | -0.174 | 3.827 | 3 | 3 |
| host2 | eth1 | -0.174 | 3.827 | 79 | 79 |
| host2 | eth2 | -0.174 | 3.827 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.827 | 7.827 | 81 | 80 |
| host1 | eth2 | 3.827 | 7.827 | 4 | 4 |
| host2 | eth1 | 3.827 | 7.828 | 81 | 81 |
| host2 | eth2 | 3.827 | 7.828 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.827 | 38.836 | 603 | 472 |
| host1 | eth2 | 7.827 | 38.836 | 30 | 95 |
| host2 | eth1 | 7.828 | 38.834 | 487 | 516 |
| host2 | eth2 | 7.828 | 38.834 | 89 | 38 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.836 | 41.837 | 61 | 61 |
| host1 | eth2 | 38.836 | 41.837 | 3 | 3 |
| host2 | eth1 | 38.834 | 41.834 | 61 | 61 |
| host2 | eth2 | 38.834 | 41.834 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.355 | test | reboot-a-primary started in lab two-pair |
| -6.731 | state | lab state before the test, try 1: fail |
| -1.485 | state | lab state before the test, try 2: pass |
| -1.445 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.412 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.369 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.344 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.342 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.177 | state | check before the steps: pass |
| -0.177 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.177 | state | All four switches run with spanning tree off. pass |
| -0.177 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.177 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.177 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.177 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.176 | state | watching host bonds on host1, host2 |
| -0.176 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.176 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.175 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.175 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.174 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cc:18:03 |
| -0.174 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cc:18:03 |
| -0.174 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7d:b7:03 |
| -0.174 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7d:b7:03 |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host2:bond0 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.855 | quiet window | clean |
| 3.855 | step | Baseline |
| 7.855 | step | Reboot switch-a1 |
| 7.947 | reboot | dispatching the reboot to switch-a1 |
| 7.990 | reboot | switch-a1 command returned: accepted |
| 8.111 | host2-to-host1 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.528 to 8.739 s, reply absent at source, request absent at destination |
| 8.111 | host1-to-host2 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.528 to 8.739 s, request absent at destination |
| 8.825 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 10.830 | host2 eth1 | eligible yes → no |
| 13.830 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:7d:b7:03 → 00:00:00:00:00:00 |
| 14.830 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:7d:b7:03 |
| 14.844 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 14.903 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 14.903 | switch-a2 log | bridge,warning "bridge" peer link down |
| 15.916 | switch-a1 log | interface,info lo link up |
| 15.916 | switch-a1 log | interface,info mgmt link up |
| 15.916 | switch-a1 log | interface,info inter-pair link up |
| 15.916 | switch-a1 log | interface,info host2 link up |
| 15.916 | switch-a1 log | interface,info inter-pair link down |
| 15.916 | switch-a1 log | interface,info inter-pair link up |
| 15.916 | switch-a1 log | interface,info host2 link down |
| 15.916 | switch-a1 log | interface,info host2 link up |
| 16.831 | host2 eth1 | eligible no → yes |
| 17.348 | recovery | full lab state after reboot of switch-a1: fail |
| 23.485 | recovery | full lab state after reboot of switch-a1: pass |
| 39.486 | step | Reboot recovery |
| 42.486 | state | MLAG-state sampling stopped |
| 42.487 | state | host-bond sampling stopped |
| 42.487 | steps | last step ended |
| 44.233 | state | check after the steps: pass |
| 44.233 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.233 | state | All four switches run with spanning tree off. pass |
| 44.233 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.233 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.233 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.233 | streams | measurement ended; captures wait for final replies |
| 44.744 | stopped | captures and streams stopped |
| 44.771 | switch-a1 log | script,info networka reboot-a-primary end |
| 44.800 | switch-a2 log | script,info networka reboot-a-primary end |
| 44.841 | switch-b1 log | script,info networka reboot-a-primary end |
| 44.877 | switch-b2 log | script,info networka reboot-a-primary end |
| 44.879 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
