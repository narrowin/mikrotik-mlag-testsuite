# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 168 at one ping every 100 ms | 17.368 to 17.576 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 168 at one ping every 100 ms | 17.368 to 17.576 s | fail |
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

- Uptime before dispatch was 156 s. The switch reported 14 s at +16.3014 s.
- Full lab state was pass at +23.6522 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 51 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 51 samples, 0 unreachable, longest interval 1.00017 s.
- switch-b1 · 40 samples, 3 unreachable, longest interval 5.00658 s.
- switch-b2 · 51 samples, 0 unreachable, longest interval 1.0014 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: none; first unreachable sample: switch-b1 at 8.879 s; traffic back: host1-to-host2 at 25.478 s, host2-to-host1 at 25.478 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.123 | 2.877 | 24 | 20 |
| switch-a1 | ether2 | -0.123 | 2.877 | 8 | 8 |
| switch-a1 | ether3 | -0.123 | 2.877 | 53 | 53 |
| switch-a1 | ether4 | -0.123 | 2.877 | 53 | 53 |
| switch-a1 | host2 | -0.123 | 2.877 | 53 | 53 |
| switch-a1 | inter-pair | -0.123 | 2.877 | 53 | 53 |
| switch-a1 | mgmt | -0.123 | 2.877 | 23 | 19 |
| switch-a2 | ether1 | -0.123 | 2.878 | 23 | 21 |
| switch-a2 | ether2 | -0.123 | 2.878 | 8 | 8 |
| switch-a2 | ether3 | -0.123 | 2.878 | 3 | 3 |
| switch-a2 | ether4 | -0.123 | 2.878 | 3 | 3 |
| switch-a2 | host2 | -0.123 | 2.878 | 3 | 3 |
| switch-a2 | inter-pair | -0.123 | 2.878 | 3 | 3 |
| switch-a2 | mgmt | -0.123 | 2.878 | 23 | 21 |
| switch-b1 | ether1 | -0.122 | 2.878 | 23 | 20 |
| switch-b1 | ether2 | -0.122 | 2.878 | 8 | 8 |
| switch-b1 | ether3 | -0.122 | 2.878 | 59 | 59 |
| switch-b1 | ether4 | -0.122 | 2.878 | 59 | 58 |
| switch-b1 | host1 | -0.122 | 2.878 | 59 | 58 |
| switch-b1 | inter-pair | -0.122 | 2.878 | 59 | 59 |
| switch-b1 | mgmt | -0.122 | 2.878 | 22 | 19 |
| switch-b2 | ether1 | -0.121 | 2.879 | 19 | 17 |
| switch-b2 | ether2 | -0.121 | 2.879 | 6 | 6 |
| switch-b2 | ether3 | -0.121 | 2.879 | 2 | 1 |
| switch-b2 | ether4 | -0.121 | 2.879 | 2 | 2 |
| switch-b2 | host1 | -0.121 | 2.879 | 2 | 2 |
| switch-b2 | inter-pair | -0.121 | 2.879 | 2 | 1 |
| switch-b2 | mgmt | -0.121 | 2.879 | 18 | 16 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.877 | 6.878 | 29 | 28 |
| switch-a1 | ether2 | 2.877 | 6.878 | 9 | 9 |
| switch-a1 | ether3 | 2.877 | 6.878 | 79 | 79 |
| switch-a1 | ether4 | 2.877 | 6.878 | 79 | 80 |
| switch-a1 | host2 | 2.877 | 6.878 | 79 | 80 |
| switch-a1 | inter-pair | 2.877 | 6.878 | 79 | 79 |
| switch-a1 | mgmt | 2.877 | 6.878 | 29 | 28 |
| switch-a2 | ether1 | 2.878 | 6.878 | 30 | 29 |
| switch-a2 | ether2 | 2.878 | 6.878 | 9 | 9 |
| switch-a2 | ether3 | 2.878 | 6.878 | 4 | 3 |
| switch-a2 | ether4 | 2.878 | 6.878 | 4 | 4 |
| switch-a2 | host2 | 2.878 | 6.878 | 4 | 4 |
| switch-a2 | inter-pair | 2.878 | 6.878 | 4 | 3 |
| switch-a2 | mgmt | 2.878 | 6.878 | 30 | 29 |
| switch-b1 | ether1 | 2.878 | 6.878 | 28 | 29 |
| switch-b1 | ether2 | 2.878 | 6.878 | 10 | 10 |
| switch-b1 | ether3 | 2.878 | 6.878 | 82 | 82 |
| switch-b1 | ether4 | 2.878 | 6.878 | 81 | 82 |
| switch-b1 | host1 | 2.878 | 6.878 | 81 | 82 |
| switch-b1 | inter-pair | 2.878 | 6.878 | 82 | 82 |
| switch-b1 | mgmt | 2.878 | 6.878 | 28 | 29 |
| switch-b2 | ether1 | 2.879 | 6.880 | 30 | 30 |
| switch-b2 | ether2 | 2.879 | 6.880 | 10 | 10 |
| switch-b2 | ether3 | 2.879 | 6.880 | 4 | 4 |
| switch-b2 | ether4 | 2.879 | 6.880 | 3 | 3 |
| switch-b2 | host1 | 2.879 | 6.880 | 3 | 3 |
| switch-b2 | inter-pair | 2.879 | 6.880 | 4 | 4 |
| switch-b2 | mgmt | 2.879 | 6.880 | 30 | 30 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.878 | 46.881 | 375 | 323 |
| switch-a1 | ether2 | 6.878 | 46.881 | 117 | 104 |
| switch-a1 | ether3 | 6.878 | 46.881 | 729 | 477 |
| switch-a1 | ether4 | 6.878 | 46.881 | 493 | 789 |
| switch-a1 | host2 | 6.878 | 46.881 | 493 | 789 |
| switch-a1 | inter-pair | 6.878 | 46.881 | 729 | 477 |
| switch-a1 | lo | 6.878 | 46.881 | 2 | 2 |
| switch-a1 | mgmt | 6.878 | 46.881 | 379 | 324 |
| switch-a2 | ether1 | 6.878 | 46.882 | 375 | 338 |
| switch-a2 | ether2 | 6.878 | 46.882 | 104 | 117 |
| switch-a2 | ether3 | 6.878 | 46.882 | 41 | 191 |
| switch-a2 | ether4 | 6.878 | 46.882 | 194 | 38 |
| switch-a2 | host2 | 6.878 | 46.882 | 194 | 38 |
| switch-a2 | inter-pair | 6.878 | 46.882 | 41 | 191 |
| switch-a2 | lo | 6.878 | 46.882 | 1 | 1 |
| switch-a2 | mgmt | 6.878 | 46.882 | 377 | 337 |
| switch-b1 | ether1 | 6.878 | 47.202 | 362 | 290 |
| switch-b1 | ether2 | 6.878 | 47.202 | 89 | 76 |
| switch-b1 | ether3 | 6.878 | 47.202 | 469 | 513 |
| switch-b1 | ether4 | 6.878 | 47.202 | 517 | 457 |
| switch-b1 | bridge | 6.878 | 47.202 | 2 | 0 |
| switch-b1 | host1 | 6.878 | 47.202 | 517 | 457 |
| switch-b1 | inter-pair | 6.878 | 47.202 | 469 | 513 |
| switch-b1 | lo | 6.878 | 47.202 | 2 | 2 |
| switch-b1 | mgmt | 6.878 | 47.202 | 338 | 273 |
| switch-b2 | ether1 | 6.880 | 46.886 | 383 | 338 |
| switch-b2 | ether2 | 6.880 | 46.886 | 124 | 94 |
| switch-b2 | ether3 | 6.880 | 46.886 | 191 | 42 |
| switch-b2 | ether4 | 6.880 | 46.886 | 48 | 189 |
| switch-b2 | bridge | 6.880 | 46.886 | 2 | 0 |
| switch-b2 | host1 | 6.880 | 46.886 | 48 | 189 |
| switch-b2 | inter-pair | 6.880 | 46.886 | 191 | 42 |
| switch-b2 | lo | 6.880 | 46.886 | 1 | 1 |
| switch-b2 | mgmt | 6.880 | 46.886 | 385 | 337 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.881 | 49.882 | 25 | 24 |
| switch-a1 | ether2 | 46.881 | 49.882 | 6 | 6 |
| switch-a1 | ether3 | 46.881 | 49.882 | 58 | 58 |
| switch-a1 | ether4 | 46.881 | 49.882 | 58 | 59 |
| switch-a1 | host2 | 46.881 | 49.882 | 58 | 59 |
| switch-a1 | inter-pair | 46.881 | 49.882 | 58 | 58 |
| switch-a1 | mgmt | 46.881 | 49.882 | 25 | 24 |
| switch-a2 | ether1 | 46.882 | 49.882 | 24 | 24 |
| switch-a2 | ether2 | 46.882 | 49.882 | 6 | 6 |
| switch-a2 | ether3 | 46.882 | 49.882 | 3 | 2 |
| switch-a2 | ether4 | 46.882 | 49.882 | 3 | 3 |
| switch-a2 | host2 | 46.882 | 49.882 | 3 | 3 |
| switch-a2 | inter-pair | 46.882 | 49.882 | 3 | 2 |
| switch-a2 | mgmt | 46.882 | 49.882 | 24 | 24 |
| switch-b1 | ether1 | 47.202 | 50.203 | 29 | 22 |
| switch-b1 | ether2 | 47.202 | 50.203 | 8 | 8 |
| switch-b1 | ether3 | 47.202 | 50.203 | 59 | 59 |
| switch-b1 | ether4 | 47.202 | 50.203 | 59 | 59 |
| switch-b1 | host1 | 47.202 | 50.203 | 59 | 59 |
| switch-b1 | inter-pair | 47.202 | 50.203 | 59 | 59 |
| switch-b1 | mgmt | 47.202 | 50.203 | 29 | 22 |
| switch-b2 | ether1 | 46.886 | 49.886 | 23 | 23 |
| switch-b2 | ether2 | 46.886 | 49.886 | 8 | 8 |
| switch-b2 | ether3 | 46.886 | 49.886 | 3 | 3 |
| switch-b2 | ether4 | 46.886 | 49.886 | 2 | 3 |
| switch-b2 | host1 | 46.886 | 49.886 | 2 | 3 |
| switch-b2 | inter-pair | 46.886 | 49.886 | 3 | 3 |
| switch-b2 | mgmt | 46.886 | 49.886 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00276 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00364 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.121 | 2.879 | 61 | 61 |
| host1 | eth2 | -0.121 | 2.879 | 3 | 3 |
| host2 | eth1 | -0.119 | 2.881 | 61 | 61 |
| host2 | eth2 | -0.119 | 2.881 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.879 | 6.883 | 79 | 79 |
| host1 | eth2 | 2.879 | 6.883 | 3 | 3 |
| host2 | eth1 | 2.881 | 6.882 | 79 | 80 |
| host2 | eth2 | 2.881 | 6.882 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.883 | 46.888 | 485 | 524 |
| host1 | eth2 | 6.883 | 46.888 | 188 | 47 |
| host2 | eth1 | 6.882 | 46.890 | 790 | 492 |
| host2 | eth2 | 6.882 | 46.890 | 38 | 195 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.888 | 49.888 | 61 | 61 |
| host1 | eth2 | 46.888 | 49.888 | 3 | 2 |
| host2 | eth1 | 46.890 | 49.890 | 61 | 61 |
| host2 | eth2 | 46.890 | 49.890 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.984 | test | reboot-b-primary started in lab two-pair |
| -1.420 | state | lab state before the test, try 1: pass |
| -1.382 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.353 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.324 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.281 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.277 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.124 | state | All four switches run with spanning tree off. pass |
| -0.124 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.124 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.123 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | watching host bonds on host1, host2 |
| -0.123 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.122 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c6:31:03 |
| -0.121 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c6:31:03 |
| -0.119 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:9a:03 |
| -0.119 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:9a:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.834 | quiet window | clean |
| 3.834 | step | Baseline |
| 7.834 | step | Reboot switch-b1 |
| 7.931 | reboot | dispatching the reboot to switch-b1 |
| 7.964 | reboot | switch-b1 command returned: accepted |
| 8.110 | host1-to-host2 | 168 pings lost at one ping every 100 ms, traffic stopped for 17.368 to 17.576 s, reply absent at source, request absent at destination |
| 8.110 | host2-to-host1 | 168 pings lost at one ping every 100 ms, traffic stopped for 17.368 to 17.576 s, request absent at destination |
| 8.879 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 10.883 | host1 eth1 | eligible yes → no |
| 13.883 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:c6:31:03 → 00:00:00:00:00:00 |
| 19.888 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.008 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 23.008 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.885 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:c6:31:03 |
| 24.022 | switch-b1 log | interface,info lo link up |
| 24.022 | switch-b1 log | interface,info mgmt link up |
| 24.022 | switch-b1 log | interface,info inter-pair link up |
| 24.022 | switch-b1 log | interface,info inter-pair link down |
| 24.022 | switch-b1 log | interface,info inter-pair link up |
| 24.022 | switch-b1 log | interface,info host1 link up |
| 24.122 | switch-b1 log | script,error collector logging could not find the active management route |
| 25.423 | recovery | full lab state after reboot of switch-b1: fail |
| 25.885 | host1 eth1 | eligible no → yes |
| 31.583 | recovery | full lab state after reboot of switch-b1: pass |
| 47.584 | step | Reboot recovery |
| 50.584 | state | MLAG-state sampling stopped |
| 50.584 | state | host-bond sampling stopped |
| 50.585 | steps | last step ended |
| 52.331 | state | check after the steps: pass |
| 52.331 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.331 | state | All four switches run with spanning tree off. pass |
| 52.331 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 52.331 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.331 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.331 | streams | measurement ended; captures wait for final replies |
| 52.846 | stopped | captures and streams stopped |
| 52.867 | switch-a1 log | script,info networka reboot-b-primary end |
| 52.897 | switch-a2 log | script,info networka reboot-b-primary end |
| 52.936 | switch-b1 log | script,info networka reboot-b-primary end |
| 52.969 | switch-b2 log | script,info networka reboot-b-primary end |
| 52.971 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
