# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 127 at one ping every 100 ms | 7.17603 to 7.38402 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 127 at one ping every 100 ms | 7.17499 to 7.38401 s | fail |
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

- Uptime before dispatch was 177 s. The switch reported 5 s at +8.19572 s.
- Full lab state was pass at +21.7077 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 49 samples, 0 unreachable, longest interval 1.00015 s.
- switch-b1 · 45 samples, 2 unreachable, longest interval 5.01011 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00059 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.882 s; first unreachable sample: switch-b1 at 8.884 s; traffic back: host1-to-host2 at 15.385 s, host2-to-host1 at 15.393 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.120 | 3.881 | 32 | 26 |
| switch-a1 | ether2 | -0.120 | 3.881 | 14 | 14 |
| switch-a1 | ether3 | -0.120 | 3.881 | 66 | 71 |
| switch-a1 | ether4 | -0.120 | 3.881 | 70 | 66 |
| switch-a1 | host2 | -0.120 | 3.881 | 70 | 66 |
| switch-a1 | inter-pair | -0.120 | 3.881 | 66 | 71 |
| switch-a1 | mgmt | -0.120 | 3.881 | 31 | 25 |
| switch-a2 | ether1 | -0.119 | 3.881 | 58 | 50 |
| switch-a2 | ether2 | -0.119 | 3.881 | 14 | 14 |
| switch-a2 | ether3 | -0.119 | 3.881 | 3 | 9 |
| switch-a2 | ether4 | -0.119 | 3.881 | 7 | 4 |
| switch-a2 | host2 | -0.119 | 3.881 | 7 | 4 |
| switch-a2 | inter-pair | -0.119 | 3.881 | 3 | 9 |
| switch-a2 | mgmt | -0.119 | 3.881 | 58 | 50 |
| switch-b1 | ether1 | -0.118 | 3.882 | 43 | 38 |
| switch-b1 | ether2 | -0.118 | 3.882 | 15 | 15 |
| switch-b1 | ether3 | -0.118 | 3.882 | 71 | 66 |
| switch-b1 | ether4 | -0.118 | 3.882 | 71 | 66 |
| switch-b1 | host1 | -0.118 | 3.882 | 71 | 66 |
| switch-b1 | inter-pair | -0.118 | 3.882 | 71 | 66 |
| switch-b1 | lo | -0.118 | 3.882 | 1 | 1 |
| switch-b1 | mgmt | -0.118 | 3.882 | 44 | 39 |
| switch-b2 | ether1 | -0.119 | 3.882 | 57 | 50 |
| switch-b2 | ether2 | -0.119 | 3.882 | 15 | 15 |
| switch-b2 | ether3 | -0.119 | 3.882 | 8 | 4 |
| switch-b2 | ether4 | -0.119 | 3.882 | 8 | 4 |
| switch-b2 | host1 | -0.119 | 3.882 | 8 | 4 |
| switch-b2 | inter-pair | -0.119 | 3.882 | 8 | 4 |
| switch-b2 | lo | -0.119 | 3.882 | 1 | 1 |
| switch-b2 | mgmt | -0.119 | 3.882 | 58 | 51 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.881 | 7.881 | 31 | 26 |
| switch-a1 | ether2 | 3.881 | 7.881 | 13 | 11 |
| switch-a1 | ether3 | 3.881 | 7.881 | 81 | 80 |
| switch-a1 | ether4 | 3.881 | 7.881 | 81 | 81 |
| switch-a1 | host2 | 3.881 | 7.881 | 81 | 81 |
| switch-a1 | inter-pair | 3.881 | 7.881 | 81 | 80 |
| switch-a1 | mgmt | 3.881 | 7.881 | 31 | 26 |
| switch-a2 | ether1 | 3.881 | 7.882 | 28 | 26 |
| switch-a2 | ether2 | 3.881 | 7.882 | 8 | 10 |
| switch-a2 | ether3 | 3.881 | 7.882 | 4 | 4 |
| switch-a2 | ether4 | 3.881 | 7.882 | 4 | 3 |
| switch-a2 | host2 | 3.881 | 7.882 | 4 | 3 |
| switch-a2 | inter-pair | 3.881 | 7.882 | 4 | 4 |
| switch-a2 | mgmt | 3.881 | 7.882 | 28 | 26 |
| switch-b1 | ether1 | 3.882 | 7.883 | 26 | 27 |
| switch-b1 | ether2 | 3.882 | 7.883 | 12 | 10 |
| switch-b1 | ether3 | 3.882 | 7.883 | 82 | 83 |
| switch-b1 | ether4 | 3.882 | 7.883 | 83 | 83 |
| switch-b1 | host1 | 3.882 | 7.883 | 83 | 83 |
| switch-b1 | inter-pair | 3.882 | 7.883 | 82 | 83 |
| switch-b1 | mgmt | 3.882 | 7.883 | 26 | 27 |
| switch-b2 | ether1 | 3.882 | 7.882 | 30 | 28 |
| switch-b2 | ether2 | 3.882 | 7.882 | 10 | 12 |
| switch-b2 | ether3 | 3.882 | 7.882 | 4 | 3 |
| switch-b2 | ether4 | 3.882 | 7.882 | 4 | 4 |
| switch-b2 | host1 | 3.882 | 7.882 | 4 | 4 |
| switch-b2 | inter-pair | 3.882 | 7.882 | 4 | 3 |
| switch-b2 | mgmt | 3.882 | 7.882 | 30 | 28 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.881 | 44.885 | 374 | 314 |
| switch-a1 | ether2 | 7.881 | 44.885 | 100 | 96 |
| switch-a1 | ether3 | 7.881 | 44.885 | 609 | 498 |
| switch-a1 | ether4 | 7.881 | 44.885 | 503 | 664 |
| switch-a1 | host2 | 7.881 | 44.885 | 503 | 664 |
| switch-a1 | inter-pair | 7.881 | 44.885 | 609 | 498 |
| switch-a1 | lo | 7.881 | 44.885 | 1 | 1 |
| switch-a1 | mgmt | 7.881 | 44.885 | 376 | 313 |
| switch-a2 | ether1 | 7.882 | 44.885 | 373 | 334 |
| switch-a2 | ether2 | 7.882 | 44.885 | 101 | 109 |
| switch-a2 | ether3 | 7.882 | 44.885 | 39 | 84 |
| switch-a2 | ether4 | 7.882 | 44.885 | 88 | 37 |
| switch-a2 | host2 | 7.882 | 44.885 | 88 | 37 |
| switch-a2 | inter-pair | 7.882 | 44.885 | 39 | 84 |
| switch-a2 | lo | 7.882 | 44.885 | 1 | 1 |
| switch-a2 | mgmt | 7.882 | 44.885 | 377 | 333 |
| switch-b1 | ether1 | 7.883 | 45.164 | 409 | 341 |
| switch-b1 | ether2 | 7.883 | 45.164 | 111 | 106 |
| switch-b1 | ether3 | 7.883 | 45.164 | 490 | 554 |
| switch-b1 | ether4 | 7.883 | 45.164 | 501 | 503 |
| switch-b1 | bridge | 7.883 | 45.164 | 11 | 0 |
| switch-b1 | host1 | 7.883 | 45.164 | 501 | 503 |
| switch-b1 | inter-pair | 7.883 | 45.164 | 490 | 554 |
| switch-b1 | lo | 7.883 | 45.164 | 2 | 2 |
| switch-b1 | mgmt | 7.883 | 45.164 | 385 | 325 |
| switch-b2 | ether1 | 7.882 | 44.886 | 372 | 325 |
| switch-b2 | ether2 | 7.882 | 44.886 | 111 | 115 |
| switch-b2 | ether3 | 7.882 | 44.886 | 84 | 39 |
| switch-b2 | ether4 | 7.882 | 44.886 | 75 | 114 |
| switch-b2 | bridge | 7.882 | 44.886 | 4 | 0 |
| switch-b2 | host1 | 7.882 | 44.886 | 75 | 114 |
| switch-b2 | inter-pair | 7.882 | 44.886 | 84 | 39 |
| switch-b2 | lo | 7.882 | 44.886 | 1 | 1 |
| switch-b2 | mgmt | 7.882 | 44.886 | 374 | 324 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.885 | 47.885 | 25 | 19 |
| switch-a1 | ether2 | 44.885 | 47.885 | 11 | 7 |
| switch-a1 | ether3 | 44.885 | 47.885 | 61 | 66 |
| switch-a1 | ether4 | 44.885 | 47.885 | 65 | 61 |
| switch-a1 | host2 | 44.885 | 47.885 | 65 | 61 |
| switch-a1 | inter-pair | 44.885 | 47.885 | 61 | 66 |
| switch-a1 | mgmt | 44.885 | 47.885 | 25 | 19 |
| switch-a2 | ether1 | 44.885 | 47.886 | 18 | 17 |
| switch-a2 | ether2 | 44.885 | 47.886 | 4 | 4 |
| switch-a2 | ether3 | 44.885 | 47.886 | 2 | 2 |
| switch-a2 | ether4 | 44.885 | 47.886 | 2 | 2 |
| switch-a2 | host2 | 44.885 | 47.886 | 3 | 3 |
| switch-a2 | inter-pair | 44.885 | 47.886 | 3 | 3 |
| switch-a2 | mgmt | 44.885 | 47.886 | 25 | 26 |
| switch-b1 | ether1 | 45.164 | 48.164 | 22 | 22 |
| switch-b1 | ether2 | 45.164 | 48.164 | 6 | 6 |
| switch-b1 | ether3 | 45.164 | 48.164 | 59 | 60 |
| switch-b1 | ether4 | 45.164 | 48.164 | 59 | 60 |
| switch-b1 | host1 | 45.164 | 48.164 | 59 | 60 |
| switch-b1 | inter-pair | 45.164 | 48.164 | 59 | 60 |
| switch-b1 | mgmt | 45.164 | 48.164 | 22 | 22 |
| switch-b2 | ether1 | 44.886 | 47.887 | 25 | 24 |
| switch-b2 | ether2 | 44.886 | 47.887 | 6 | 11 |
| switch-b2 | ether3 | 44.886 | 47.887 | 2 | 3 |
| switch-b2 | ether4 | 44.886 | 47.887 | 3 | 2 |
| switch-b2 | host1 | 44.886 | 47.887 | 3 | 2 |
| switch-b2 | inter-pair | 44.886 | 47.887 | 2 | 3 |
| switch-b2 | mgmt | 44.886 | 47.887 | 25 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.0031 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00113 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.118 | 3.884 | 80 | 85 |
| host1 | eth2 | -0.118 | 3.884 | 4 | 9 |
| host2 | eth1 | -0.116 | 3.885 | 79 | 84 |
| host2 | eth2 | -0.116 | 3.885 | 4 | 7 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.884 | 7.885 | 83 | 83 |
| host1 | eth2 | 3.884 | 7.885 | 4 | 3 |
| host2 | eth1 | 3.885 | 7.887 | 83 | 82 |
| host2 | eth2 | 3.885 | 7.887 | 3 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.885 | 44.894 | 543 | 514 |
| host1 | eth2 | 7.885 | 44.894 | 113 | 76 |
| host2 | eth1 | 7.887 | 44.893 | 665 | 508 |
| host2 | eth2 | 7.887 | 44.893 | 36 | 87 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.894 | 47.895 | 61 | 61 |
| host1 | eth2 | 44.894 | 47.895 | 3 | 3 |
| host2 | eth1 | 44.893 | 47.894 | 61 | 61 |
| host2 | eth2 | 44.893 | 47.894 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.968 | test | reboot-b-primary started in lab two-pair |
| -1.380 | state | lab state before the test, try 1: pass |
| -1.355 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.332 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.301 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.261 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.254 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.120 | state | All four switches run with spanning tree off. pass |
| -0.120 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.120 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | watching host bonds on host1, host2 |
| -0.120 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f3:c2:03 |
| -0.118 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f3:c2:03 |
| -0.116 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:90:50:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:90:50:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.910 | quiet window | clean |
| 3.910 | step | Baseline |
| 7.910 | step | Reboot switch-b1 |
| 7.998 | reboot | dispatching the reboot to switch-b1 |
| 8.042 | reboot | switch-b1 command returned: accepted |
| 8.042 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.042 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.043 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.043 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.209 | host1-to-host2 | 70 pings lost at one ping every 100 ms, traffic stopped for 7.176 to 7.384 s, reply absent at source, request absent at destination |
| 8.218 | host2-to-host1 | 70 pings lost at one ping every 100 ms, traffic stopped for 7.175 to 7.384 s, request absent at destination |
| 8.882 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.884 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 10.888 | host1 eth1 | eligible yes → no |
| 14.888 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:f3:c2:03 → 00:00:00:00:00:00 |
| 14.894 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.768 | switch-b1 log | interface,info lo link up |
| 15.768 | switch-b1 log | interface,info mgmt link up |
| 15.768 | switch-b1 log | interface,info inter-pair link up |
| 15.768 | switch-b1 log | interface,info host1 link up |
| 15.888 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:f3:c2:03 |
| 17.147 | host1-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.822 to 6.026 s, request absent at destination |
| 17.161 | host2-to-host1 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.824 to 6.032 s, request absent at destination |
| 17.412 | recovery | full lab state after reboot of switch-b1: fail |
| 20.486 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.043 | switch-b1 log | interface,info inter-pair link down |
| 23.043 | switch-b1 log | interface,info inter-pair link up |
| 23.048 | switch-b1 log | interface,info host1 link down |
| 23.049 | switch-b1 log | interface,info host1 link up |
| 23.162 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.563 | recovery | full lab state after reboot of switch-b1: fail |
| 23.883 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.891 | host1 eth1 | eligible no → yes |
| 29.705 | recovery | full lab state after reboot of switch-b1: pass |
| 45.706 | step | Reboot recovery |
| 48.706 | state | MLAG-state sampling stopped |
| 48.706 | state | host-bond sampling stopped |
| 48.707 | steps | last step ended |
| 50.458 | state | check after the steps: pass |
| 50.458 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.458 | state | All four switches run with spanning tree off. pass |
| 50.458 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.458 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.458 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.458 | streams | measurement ended; captures wait for final replies |
| 50.969 | stopped | captures and streams stopped |
| 51.000 | switch-a1 log | script,info networka reboot-b-primary end |
| 51.036 | switch-a2 log | script,info networka reboot-b-primary end |
| 51.073 | switch-b1 log | script,info networka reboot-b-primary end |
| 51.103 | switch-b2 log | script,info networka reboot-b-primary end |
| 51.106 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
