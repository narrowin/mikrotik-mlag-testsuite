# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 80 at one ping every 100 ms | 8.21602 to 8.42402 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 80 at one ping every 100 ms | 8.21602 to 8.42402 s | fail |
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

- Uptime before dispatch was 157 s. The switch reported 4 s at +7.18404 s.
- Full lab state was pass at +14.5699 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00016 s.
- switch-b1 · 38 samples, 2 unreachable, longest interval 5.00703 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00094 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: none; first unreachable sample: switch-b1 at 8.884 s; traffic back: host1-to-host2 at 16.325 s, host2-to-host1 at 16.325 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.118 | 2.882 | 24 | 24 |
| switch-a1 | ether2 | -0.118 | 2.882 | 8 | 8 |
| switch-a1 | ether3 | -0.118 | 2.882 | 49 | 49 |
| switch-a1 | ether4 | -0.118 | 2.882 | 49 | 49 |
| switch-a1 | host2 | -0.118 | 2.882 | 49 | 49 |
| switch-a1 | inter-pair | -0.118 | 2.882 | 49 | 49 |
| switch-a1 | mgmt | -0.118 | 2.882 | 23 | 23 |
| switch-a2 | ether1 | -0.118 | 2.882 | 17 | 15 |
| switch-a2 | ether2 | -0.118 | 2.882 | 8 | 8 |
| switch-a2 | ether3 | -0.118 | 2.882 | 3 | 3 |
| switch-a2 | ether4 | -0.118 | 2.882 | 3 | 2 |
| switch-a2 | host2 | -0.118 | 2.882 | 3 | 2 |
| switch-a2 | inter-pair | -0.118 | 2.882 | 3 | 3 |
| switch-a2 | mgmt | -0.118 | 2.882 | 17 | 15 |
| switch-b1 | ether1 | -0.117 | 2.883 | 22 | 21 |
| switch-b1 | ether2 | -0.117 | 2.883 | 7 | 7 |
| switch-b1 | ether3 | -0.117 | 2.883 | 53 | 53 |
| switch-b1 | ether4 | -0.117 | 2.883 | 52 | 53 |
| switch-b1 | host1 | -0.117 | 2.883 | 52 | 53 |
| switch-b1 | inter-pair | -0.117 | 2.883 | 53 | 53 |
| switch-b1 | mgmt | -0.117 | 2.883 | 21 | 20 |
| switch-b2 | ether1 | -0.117 | 2.883 | 21 | 20 |
| switch-b2 | ether2 | -0.117 | 2.883 | 7 | 7 |
| switch-b2 | ether3 | -0.117 | 2.883 | 3 | 3 |
| switch-b2 | ether4 | -0.117 | 2.883 | 2 | 3 |
| switch-b2 | host1 | -0.117 | 2.883 | 2 | 3 |
| switch-b2 | inter-pair | -0.117 | 2.883 | 3 | 3 |
| switch-b2 | mgmt | -0.117 | 2.883 | 20 | 19 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.882 | 6.882 | 30 | 28 |
| switch-a1 | ether2 | 2.882 | 6.882 | 10 | 10 |
| switch-a1 | ether3 | 2.882 | 6.882 | 81 | 82 |
| switch-a1 | ether4 | 2.882 | 6.882 | 81 | 82 |
| switch-a1 | host2 | 2.882 | 6.882 | 81 | 82 |
| switch-a1 | inter-pair | 2.882 | 6.882 | 81 | 82 |
| switch-a1 | mgmt | 2.882 | 6.882 | 30 | 28 |
| switch-a2 | ether1 | 2.882 | 6.883 | 29 | 28 |
| switch-a2 | ether2 | 2.882 | 6.883 | 10 | 10 |
| switch-a2 | ether3 | 2.882 | 6.883 | 4 | 4 |
| switch-a2 | ether4 | 2.882 | 6.883 | 4 | 4 |
| switch-a2 | host2 | 2.882 | 6.883 | 4 | 4 |
| switch-a2 | inter-pair | 2.882 | 6.883 | 4 | 4 |
| switch-a2 | mgmt | 2.882 | 6.883 | 29 | 28 |
| switch-b1 | ether1 | 2.883 | 6.883 | 30 | 27 |
| switch-b1 | ether2 | 2.883 | 6.883 | 9 | 9 |
| switch-b1 | ether3 | 2.883 | 6.883 | 82 | 81 |
| switch-b1 | ether4 | 2.883 | 6.883 | 82 | 81 |
| switch-b1 | host1 | 2.883 | 6.883 | 82 | 81 |
| switch-b1 | inter-pair | 2.883 | 6.883 | 82 | 81 |
| switch-b1 | mgmt | 2.883 | 6.883 | 30 | 27 |
| switch-b2 | ether1 | 2.883 | 6.884 | 28 | 28 |
| switch-b2 | ether2 | 2.883 | 6.884 | 9 | 9 |
| switch-b2 | ether3 | 2.883 | 6.884 | 4 | 4 |
| switch-b2 | ether4 | 2.883 | 6.884 | 4 | 3 |
| switch-b2 | host1 | 2.883 | 6.884 | 4 | 3 |
| switch-b2 | inter-pair | 2.883 | 6.884 | 4 | 4 |
| switch-b2 | mgmt | 2.883 | 6.884 | 28 | 28 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.882 | 37.885 | 303 | 249 |
| switch-a1 | ether2 | 6.882 | 37.885 | 94 | 83 |
| switch-a1 | ether3 | 6.882 | 37.885 | 549 | 472 |
| switch-a1 | ether4 | 6.882 | 37.885 | 484 | 598 |
| switch-a1 | host2 | 6.882 | 37.885 | 484 | 598 |
| switch-a1 | inter-pair | 6.882 | 37.885 | 549 | 472 |
| switch-a1 | lo | 6.882 | 37.885 | 2 | 2 |
| switch-a1 | mgmt | 6.882 | 37.885 | 307 | 250 |
| switch-a2 | ether1 | 6.883 | 37.885 | 296 | 261 |
| switch-a2 | ether2 | 6.883 | 37.885 | 83 | 94 |
| switch-a2 | ether3 | 6.883 | 37.885 | 33 | 85 |
| switch-a2 | ether4 | 6.883 | 37.885 | 89 | 30 |
| switch-a2 | host2 | 6.883 | 37.885 | 89 | 30 |
| switch-a2 | inter-pair | 6.883 | 37.885 | 33 | 85 |
| switch-a2 | lo | 6.883 | 37.885 | 1 | 1 |
| switch-a2 | mgmt | 6.883 | 37.885 | 298 | 260 |
| switch-b1 | ether1 | 6.883 | 37.893 | 357 | 289 |
| switch-b1 | ether2 | 6.883 | 37.893 | 87 | 80 |
| switch-b1 | ether3 | 6.883 | 37.893 | 462 | 512 |
| switch-b1 | ether4 | 6.883 | 37.893 | 513 | 457 |
| switch-b1 | bridge | 6.883 | 37.893 | 8 | 0 |
| switch-b1 | host1 | 6.883 | 37.893 | 513 | 457 |
| switch-b1 | inter-pair | 6.883 | 37.893 | 462 | 512 |
| switch-b1 | lo | 6.883 | 37.893 | 1 | 1 |
| switch-b1 | mgmt | 6.883 | 37.893 | 329 | 271 |
| switch-b2 | ether1 | 6.884 | 37.887 | 297 | 267 |
| switch-b2 | ether2 | 6.884 | 37.887 | 91 | 90 |
| switch-b2 | ether3 | 6.884 | 37.887 | 85 | 33 |
| switch-b2 | ether4 | 6.884 | 37.887 | 38 | 82 |
| switch-b2 | bridge | 6.884 | 37.887 | 2 | 0 |
| switch-b2 | host1 | 6.884 | 37.887 | 38 | 82 |
| switch-b2 | inter-pair | 6.884 | 37.887 | 85 | 33 |
| switch-b2 | lo | 6.884 | 37.887 | 1 | 1 |
| switch-b2 | mgmt | 6.884 | 37.887 | 299 | 266 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.885 | 40.885 | 22 | 20 |
| switch-a1 | ether2 | 37.885 | 40.885 | 6 | 6 |
| switch-a1 | ether3 | 37.885 | 40.885 | 61 | 63 |
| switch-a1 | ether4 | 37.885 | 40.885 | 61 | 60 |
| switch-a1 | host2 | 37.885 | 40.885 | 61 | 60 |
| switch-a1 | inter-pair | 37.885 | 40.885 | 61 | 63 |
| switch-a1 | mgmt | 37.885 | 40.885 | 22 | 20 |
| switch-a2 | ether1 | 37.885 | 40.886 | 23 | 20 |
| switch-a2 | ether2 | 37.885 | 40.886 | 6 | 6 |
| switch-a2 | ether3 | 37.885 | 40.886 | 3 | 3 |
| switch-a2 | ether4 | 37.885 | 40.886 | 3 | 3 |
| switch-a2 | host2 | 37.885 | 40.886 | 3 | 3 |
| switch-a2 | inter-pair | 37.885 | 40.886 | 3 | 3 |
| switch-a2 | mgmt | 37.885 | 40.886 | 23 | 20 |
| switch-b1 | ether1 | 37.893 | 40.893 | 27 | 18 |
| switch-b1 | ether2 | 37.893 | 40.893 | 8 | 8 |
| switch-b1 | ether3 | 37.893 | 40.893 | 64 | 61 |
| switch-b1 | ether4 | 37.893 | 40.893 | 61 | 61 |
| switch-b1 | host1 | 37.893 | 40.893 | 61 | 61 |
| switch-b1 | inter-pair | 37.893 | 40.893 | 64 | 61 |
| switch-b1 | mgmt | 37.893 | 40.893 | 27 | 18 |
| switch-b2 | ether1 | 37.887 | 40.887 | 23 | 21 |
| switch-b2 | ether2 | 37.887 | 40.887 | 8 | 8 |
| switch-b2 | ether3 | 37.887 | 40.887 | 3 | 3 |
| switch-b2 | ether4 | 37.887 | 40.887 | 3 | 3 |
| switch-b2 | host1 | 37.887 | 40.887 | 3 | 3 |
| switch-b2 | inter-pair | 37.887 | 40.887 | 3 | 3 |
| switch-b2 | mgmt | 37.887 | 40.887 | 23 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00248 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00114 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.117 | 2.884 | 61 | 61 |
| host1 | eth2 | -0.117 | 2.884 | 3 | 3 |
| host2 | eth1 | -0.116 | 2.884 | 60 | 61 |
| host2 | eth2 | -0.116 | 2.884 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.884 | 6.887 | 80 | 80 |
| host1 | eth2 | 2.884 | 6.887 | 4 | 4 |
| host2 | eth1 | 2.884 | 6.885 | 80 | 80 |
| host2 | eth2 | 2.884 | 6.885 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.887 | 37.891 | 497 | 524 |
| host1 | eth2 | 6.887 | 37.891 | 82 | 38 |
| host2 | eth1 | 6.885 | 37.891 | 598 | 484 |
| host2 | eth2 | 6.885 | 37.891 | 30 | 89 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.891 | 40.891 | 61 | 61 |
| host1 | eth2 | 37.891 | 40.891 | 2 | 3 |
| host2 | eth1 | 37.891 | 40.891 | 61 | 61 |
| host2 | eth2 | 37.891 | 40.891 | 2 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.066 | test | reboot-b-primary started in lab two-pair |
| -1.393 | state | lab state before the test, try 1: pass |
| -1.367 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.324 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.293 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.263 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.257 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| -0.117 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:52:03 |
| -0.117 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:52:03 |
| -0.116 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:3b:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:3b:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.845 | quiet window | clean |
| 3.845 | step | Baseline |
| 7.846 | step | Reboot switch-b1 |
| 7.928 | reboot | dispatching the reboot to switch-b1 |
| 7.971 | reboot | switch-b1 command returned: accepted |
| 8.109 | host2-to-host1 | 80 pings lost at one ping every 100 ms, traffic stopped for 8.216 to 8.424 s, request absent at destination |
| 8.109 | host1-to-host2 | 80 pings lost at one ping every 100 ms, traffic stopped for 8.216 to 8.424 s, reply absent at source, request absent at destination |
| 8.884 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 10.887 | host1 eth1 | eligible yes → no |
| 14.665 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 14.665 | switch-b2 log | bridge,warning "bridge" peer link down |
| 14.891 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.680 | switch-b1 log | interface,info lo link up |
| 15.680 | switch-b1 log | interface,info mgmt link up |
| 15.680 | switch-b1 log | interface,info inter-pair link up |
| 15.680 | switch-b1 log | interface,info host1 link up |
| 15.680 | switch-b1 log | interface,info inter-pair link down |
| 15.680 | switch-b1 log | interface,info inter-pair link up |
| 15.680 | switch-b1 log | interface,info host1 link down |
| 15.680 | switch-b1 log | interface,info host1 link up |
| 16.334 | recovery | full lab state after reboot of switch-b1: fail |
| 16.888 | host1 eth1 | eligible no → yes |
| 22.498 | recovery | full lab state after reboot of switch-b1: pass |
| 38.498 | step | Reboot recovery |
| 41.499 | state | MLAG-state sampling stopped |
| 41.499 | state | host-bond sampling stopped |
| 41.499 | steps | last step ended |
| 43.236 | state | check after the steps: pass |
| 43.236 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.236 | state | All four switches run with spanning tree off. pass |
| 43.236 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.236 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.236 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.236 | streams | measurement ended; captures wait for final replies |
| 43.748 | stopped | captures and streams stopped |
| 43.774 | switch-a1 log | script,info networka reboot-b-primary end |
| 43.801 | switch-a2 log | script,info networka reboot-b-primary end |
| 43.848 | switch-b1 log | script,info networka reboot-b-primary end |
| 43.884 | switch-b2 log | script,info networka reboot-b-primary end |
| 43.894 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
