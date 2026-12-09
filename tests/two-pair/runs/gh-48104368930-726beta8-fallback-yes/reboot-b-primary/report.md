# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 88 at one ping every 100 ms | 9.04902 to 9.25602 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 88 at one ping every 100 ms | 9.04901 to 9.25699 s | fail |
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

- Uptime before dispatch was 162 s. The switch reported 5 s at +8.19955 s.
- Full lab state was pass at +15.5508 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 43 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 43 samples, 0 unreachable, longest interval 1.00013 s.
- switch-b1 · 39 samples, 2 unreachable, longest interval 5.00834 s.
- switch-b2 · 43 samples, 0 unreachable, longest interval 1.00084 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: none; first unreachable sample: switch-b1 at 8.880 s; traffic back: host1-to-host2 at 17.261 s, host2-to-host1 at 17.261 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 2.878 | 22 | 20 |
| switch-a1 | ether2 | -0.122 | 2.878 | 8 | 8 |
| switch-a1 | ether3 | -0.122 | 2.878 | 53 | 52 |
| switch-a1 | ether4 | -0.122 | 2.878 | 53 | 53 |
| switch-a1 | host2 | -0.122 | 2.878 | 53 | 53 |
| switch-a1 | inter-pair | -0.122 | 2.878 | 53 | 52 |
| switch-a1 | mgmt | -0.122 | 2.878 | 22 | 20 |
| switch-a2 | ether1 | -0.121 | 2.879 | 22 | 22 |
| switch-a2 | ether2 | -0.121 | 2.879 | 8 | 8 |
| switch-a2 | ether3 | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | ether4 | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | host2 | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | inter-pair | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | mgmt | -0.121 | 2.879 | 22 | 22 |
| switch-b1 | ether1 | -0.121 | 2.879 | 24 | 21 |
| switch-b1 | ether2 | -0.121 | 2.879 | 6 | 6 |
| switch-b1 | ether3 | -0.121 | 2.879 | 56 | 57 |
| switch-b1 | ether4 | -0.121 | 2.879 | 56 | 57 |
| switch-b1 | host1 | -0.121 | 2.879 | 56 | 57 |
| switch-b1 | inter-pair | -0.121 | 2.879 | 56 | 57 |
| switch-b1 | mgmt | -0.121 | 2.879 | 23 | 20 |
| switch-b2 | ether1 | -0.121 | 2.880 | 24 | 23 |
| switch-b2 | ether2 | -0.121 | 2.880 | 6 | 6 |
| switch-b2 | ether3 | -0.121 | 2.880 | 3 | 2 |
| switch-b2 | ether4 | -0.121 | 2.880 | 3 | 3 |
| switch-b2 | host1 | -0.121 | 2.880 | 3 | 3 |
| switch-b2 | inter-pair | -0.121 | 2.880 | 3 | 2 |
| switch-b2 | mgmt | -0.121 | 2.880 | 23 | 22 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.878 | 6.879 | 31 | 27 |
| switch-a1 | ether2 | 2.878 | 6.879 | 15 | 10 |
| switch-a1 | ether3 | 2.878 | 6.879 | 86 | 82 |
| switch-a1 | ether4 | 2.878 | 6.879 | 86 | 82 |
| switch-a1 | host2 | 2.878 | 6.879 | 86 | 82 |
| switch-a1 | inter-pair | 2.878 | 6.879 | 86 | 82 |
| switch-a1 | lo | 2.878 | 6.879 | 1 | 1 |
| switch-a1 | mgmt | 2.878 | 6.879 | 33 | 29 |
| switch-a2 | ether1 | 2.879 | 6.879 | 30 | 29 |
| switch-a2 | ether2 | 2.879 | 6.879 | 10 | 15 |
| switch-a2 | ether3 | 2.879 | 6.879 | 4 | 3 |
| switch-a2 | ether4 | 2.879 | 6.879 | 4 | 4 |
| switch-a2 | host2 | 2.879 | 6.879 | 4 | 4 |
| switch-a2 | inter-pair | 2.879 | 6.879 | 4 | 3 |
| switch-a2 | mgmt | 2.879 | 6.879 | 30 | 29 |
| switch-b1 | ether1 | 2.879 | 6.880 | 30 | 29 |
| switch-b1 | ether2 | 2.879 | 6.880 | 13 | 9 |
| switch-b1 | ether3 | 2.879 | 6.880 | 80 | 84 |
| switch-b1 | ether4 | 2.879 | 6.880 | 84 | 80 |
| switch-b1 | host1 | 2.879 | 6.880 | 84 | 80 |
| switch-b1 | inter-pair | 2.879 | 6.880 | 80 | 84 |
| switch-b1 | mgmt | 2.879 | 6.880 | 30 | 29 |
| switch-b2 | ether1 | 2.880 | 6.880 | 29 | 29 |
| switch-b2 | ether2 | 2.880 | 6.880 | 9 | 13 |
| switch-b2 | ether3 | 2.880 | 6.880 | 4 | 4 |
| switch-b2 | ether4 | 2.880 | 6.880 | 3 | 4 |
| switch-b2 | host1 | 2.880 | 6.880 | 3 | 4 |
| switch-b2 | inter-pair | 2.880 | 6.880 | 4 | 4 |
| switch-b2 | mgmt | 2.880 | 6.880 | 29 | 29 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.879 | 38.882 | 316 | 281 |
| switch-a1 | ether2 | 6.879 | 38.882 | 90 | 86 |
| switch-a1 | ether3 | 6.879 | 38.882 | 565 | 475 |
| switch-a1 | ether4 | 6.879 | 38.882 | 480 | 616 |
| switch-a1 | host2 | 6.879 | 38.882 | 480 | 616 |
| switch-a1 | inter-pair | 6.879 | 38.882 | 565 | 475 |
| switch-a1 | lo | 6.879 | 38.882 | 1 | 1 |
| switch-a1 | mgmt | 6.879 | 38.882 | 318 | 280 |
| switch-a2 | ether1 | 6.879 | 38.882 | 309 | 268 |
| switch-a2 | ether2 | 6.879 | 38.882 | 86 | 90 |
| switch-a2 | ether3 | 6.879 | 38.882 | 34 | 97 |
| switch-a2 | ether4 | 6.879 | 38.882 | 98 | 30 |
| switch-a2 | host2 | 6.879 | 38.882 | 98 | 30 |
| switch-a2 | inter-pair | 6.879 | 38.882 | 34 | 97 |
| switch-a2 | lo | 6.879 | 38.882 | 1 | 1 |
| switch-a2 | mgmt | 6.879 | 38.882 | 311 | 267 |
| switch-b1 | ether1 | 6.880 | 39.136 | 365 | 292 |
| switch-b1 | ether2 | 6.880 | 39.136 | 82 | 79 |
| switch-b1 | ether3 | 6.880 | 39.136 | 464 | 511 |
| switch-b1 | ether4 | 6.880 | 39.136 | 512 | 456 |
| switch-b1 | bridge | 6.880 | 39.136 | 9 | 0 |
| switch-b1 | host1 | 6.880 | 39.136 | 512 | 456 |
| switch-b1 | inter-pair | 6.880 | 39.136 | 464 | 511 |
| switch-b1 | lo | 6.880 | 39.136 | 1 | 1 |
| switch-b1 | mgmt | 6.880 | 39.136 | 338 | 275 |
| switch-b2 | ether1 | 6.880 | 38.884 | 318 | 285 |
| switch-b2 | ether2 | 6.880 | 38.884 | 99 | 87 |
| switch-b2 | ether3 | 6.880 | 38.884 | 96 | 34 |
| switch-b2 | ether4 | 6.880 | 38.884 | 39 | 90 |
| switch-b2 | bridge | 6.880 | 38.884 | 2 | 0 |
| switch-b2 | host1 | 6.880 | 38.884 | 39 | 90 |
| switch-b2 | inter-pair | 6.880 | 38.884 | 96 | 34 |
| switch-b2 | lo | 6.880 | 38.884 | 1 | 1 |
| switch-b2 | mgmt | 6.880 | 38.884 | 320 | 284 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 38.882 | 41.882 | 23 | 22 |
| switch-a1 | ether2 | 38.882 | 41.882 | 8 | 8 |
| switch-a1 | ether3 | 38.882 | 41.882 | 61 | 62 |
| switch-a1 | ether4 | 38.882 | 41.882 | 61 | 61 |
| switch-a1 | host2 | 38.882 | 41.882 | 61 | 61 |
| switch-a1 | inter-pair | 38.882 | 41.882 | 61 | 62 |
| switch-a1 | mgmt | 38.882 | 41.882 | 23 | 22 |
| switch-a2 | ether1 | 38.882 | 41.882 | 23 | 21 |
| switch-a2 | ether2 | 38.882 | 41.882 | 8 | 8 |
| switch-a2 | ether3 | 38.882 | 41.882 | 2 | 2 |
| switch-a2 | ether4 | 38.882 | 41.882 | 2 | 3 |
| switch-a2 | host2 | 38.882 | 41.882 | 2 | 3 |
| switch-a2 | inter-pair | 38.882 | 41.882 | 2 | 2 |
| switch-a2 | mgmt | 38.882 | 41.882 | 23 | 21 |
| switch-b1 | ether1 | 39.136 | 42.136 | 27 | 20 |
| switch-b1 | ether2 | 39.136 | 42.136 | 8 | 8 |
| switch-b1 | ether3 | 39.136 | 42.136 | 62 | 61 |
| switch-b1 | ether4 | 39.136 | 42.136 | 61 | 61 |
| switch-b1 | host1 | 39.136 | 42.136 | 61 | 61 |
| switch-b1 | inter-pair | 39.136 | 42.136 | 62 | 61 |
| switch-b1 | mgmt | 39.136 | 42.136 | 27 | 20 |
| switch-b2 | ether1 | 38.884 | 41.885 | 24 | 23 |
| switch-b2 | ether2 | 38.884 | 41.885 | 8 | 8 |
| switch-b2 | ether3 | 38.884 | 41.885 | 3 | 3 |
| switch-b2 | ether4 | 38.884 | 41.885 | 3 | 3 |
| switch-b2 | host1 | 38.884 | 41.885 | 3 | 3 |
| switch-b2 | inter-pair | 38.884 | 41.885 | 3 | 3 |
| switch-b2 | mgmt | 38.884 | 41.885 | 24 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00218 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00279 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.119 | 2.882 | 61 | 61 |
| host1 | eth2 | -0.119 | 2.882 | 3 | 3 |
| host2 | eth1 | -0.113 | 2.887 | 61 | 61 |
| host2 | eth2 | -0.113 | 2.887 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.882 | 6.885 | 80 | 83 |
| host1 | eth2 | 2.882 | 6.885 | 4 | 3 |
| host2 | eth1 | 2.887 | 6.889 | 80 | 85 |
| host2 | eth2 | 2.887 | 6.889 | 4 | 3 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.885 | 38.891 | 501 | 526 |
| host1 | eth2 | 6.885 | 38.891 | 90 | 40 |
| host2 | eth1 | 6.889 | 38.895 | 619 | 482 |
| host2 | eth2 | 6.889 | 38.895 | 31 | 98 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.891 | 41.892 | 61 | 61 |
| host1 | eth2 | 38.891 | 41.892 | 3 | 2 |
| host2 | eth1 | 38.895 | 41.896 | 61 | 60 |
| host2 | eth2 | 38.895 | 41.896 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.011 | test | reboot-b-primary started in lab two-pair |
| -1.412 | state | lab state before the test, try 1: pass |
| -1.385 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.359 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.320 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.276 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.267 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:7f:03 |
| -0.119 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:7f:03 |
| -0.113 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:61:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:61:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.869 | quiet window | clean |
| 3.869 | step | Baseline |
| 7.869 | step | Reboot switch-b1 |
| 7.968 | reboot | dispatching the reboot to switch-b1 |
| 8.011 | reboot | switch-b1 command returned: accepted |
| 8.212 | host1-to-host2 | 88 pings lost at one ping every 100 ms, traffic stopped for 9.049 to 9.256 s, reply absent at source, request absent at destination |
| 8.212 | host2-to-host1 | 88 pings lost at one ping every 100 ms, traffic stopped for 9.049 to 9.257 s, request absent at destination |
| 8.880 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 11.886 | host1 eth1 | eligible yes → no |
| 14.887 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:01:7f:03 → 00:00:00:00:00:00 |
| 14.889 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.474 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 15.475 | switch-b2 log | bridge,warning "bridge" peer link down |
| 15.887 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:01:7f:03 |
| 16.492 | switch-b1 log | interface,info lo link up |
| 16.492 | switch-b1 log | interface,info mgmt link up |
| 16.492 | switch-b1 log | interface,info inter-pair link up |
| 16.492 | switch-b1 log | interface,info host1 link up |
| 16.492 | switch-b1 log | interface,info inter-pair link down |
| 16.492 | switch-b1 log | interface,info inter-pair link up |
| 16.492 | switch-b1 log | interface,info host1 link down |
| 16.492 | switch-b1 log | interface,info host1 link up |
| 17.368 | recovery | full lab state after reboot of switch-b1: fail |
| 17.887 | host1 eth1 | eligible no → yes |
| 23.518 | recovery | full lab state after reboot of switch-b1: pass |
| 39.519 | step | Reboot recovery |
| 42.519 | state | MLAG-state sampling stopped |
| 42.520 | state | host-bond sampling stopped |
| 42.520 | steps | last step ended |
| 44.266 | state | check after the steps: pass |
| 44.266 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.266 | state | All four switches run with spanning tree off. pass |
| 44.266 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.266 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.266 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.266 | streams | measurement ended; captures wait for final replies |
| 44.777 | stopped | captures and streams stopped |
| 44.797 | switch-a1 log | script,info networka reboot-b-primary end |
| 44.822 | switch-a2 log | script,info networka reboot-b-primary end |
| 44.853 | switch-b1 log | script,info networka reboot-b-primary end |
| 44.886 | switch-b2 log | script,info networka reboot-b-primary end |
| 44.888 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
