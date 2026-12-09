# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 84 at one ping every 100 ms | 8.63203 to 8.84381 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 84 at one ping every 100 ms | 8.63201 to 8.84381 s | fail |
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

- Uptime before dispatch was 159 s. The switch reported 5 s at +8.21862 s.
- Full lab state was pass at +15.5642 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 43 samples, 0 unreachable, longest interval 1.00015 s.
- switch-a2 · 43 samples, 0 unreachable, longest interval 1.00013 s.
- switch-b1 · 39 samples, 2 unreachable, longest interval 5.00705 s.
- switch-b2 · 43 samples, 0 unreachable, longest interval 1.00101 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: none; first unreachable sample: switch-b1 at 8.890 s; traffic back: host1-to-host2 at 16.744 s, host2-to-host1 at 16.744 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.112 | 2.888 | 25 | 22 |
| switch-a1 | ether2 | -0.112 | 2.888 | 8 | 8 |
| switch-a1 | ether3 | -0.112 | 2.888 | 55 | 55 |
| switch-a1 | ether4 | -0.112 | 2.888 | 55 | 55 |
| switch-a1 | host2 | -0.112 | 2.888 | 55 | 55 |
| switch-a1 | inter-pair | -0.112 | 2.888 | 55 | 55 |
| switch-a1 | mgmt | -0.112 | 2.888 | 24 | 21 |
| switch-a2 | ether1 | -0.113 | 2.887 | 26 | 24 |
| switch-a2 | ether2 | -0.113 | 2.887 | 8 | 8 |
| switch-a2 | ether3 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | ether4 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | host2 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | inter-pair | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | mgmt | -0.113 | 2.887 | 26 | 24 |
| switch-b1 | ether1 | -0.112 | 2.888 | 27 | 25 |
| switch-b1 | ether2 | -0.112 | 2.888 | 8 | 8 |
| switch-b1 | ether3 | -0.112 | 2.888 | 47 | 47 |
| switch-b1 | ether4 | -0.112 | 2.888 | 46 | 47 |
| switch-b1 | host1 | -0.112 | 2.888 | 46 | 47 |
| switch-b1 | inter-pair | -0.112 | 2.888 | 47 | 47 |
| switch-b1 | mgmt | -0.112 | 2.888 | 26 | 24 |
| switch-b2 | ether1 | -0.112 | 2.889 | 50 | 45 |
| switch-b2 | ether2 | -0.112 | 2.889 | 8 | 8 |
| switch-b2 | ether3 | -0.112 | 2.889 | 3 | 2 |
| switch-b2 | ether4 | -0.112 | 2.889 | 2 | 2 |
| switch-b2 | host1 | -0.112 | 2.889 | 2 | 2 |
| switch-b2 | inter-pair | -0.112 | 2.889 | 3 | 2 |
| switch-b2 | mgmt | -0.112 | 2.889 | 49 | 44 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.888 | 6.888 | 30 | 28 |
| switch-a1 | ether2 | 2.888 | 6.888 | 15 | 10 |
| switch-a1 | ether3 | 2.888 | 6.888 | 84 | 80 |
| switch-a1 | ether4 | 2.888 | 6.888 | 84 | 80 |
| switch-a1 | host2 | 2.888 | 6.888 | 84 | 80 |
| switch-a1 | inter-pair | 2.888 | 6.888 | 84 | 80 |
| switch-a1 | lo | 2.888 | 6.888 | 1 | 1 |
| switch-a1 | mgmt | 2.888 | 6.888 | 32 | 30 |
| switch-a2 | ether1 | 2.887 | 6.888 | 30 | 30 |
| switch-a2 | ether2 | 2.887 | 6.888 | 10 | 15 |
| switch-a2 | ether3 | 2.887 | 6.888 | 4 | 3 |
| switch-a2 | ether4 | 2.887 | 6.888 | 4 | 4 |
| switch-a2 | host2 | 2.887 | 6.888 | 4 | 4 |
| switch-a2 | inter-pair | 2.887 | 6.888 | 4 | 3 |
| switch-a2 | mgmt | 2.887 | 6.888 | 30 | 30 |
| switch-b1 | ether1 | 2.888 | 6.890 | 30 | 30 |
| switch-b1 | ether2 | 2.888 | 6.890 | 12 | 8 |
| switch-b1 | ether3 | 2.888 | 6.890 | 79 | 85 |
| switch-b1 | ether4 | 2.888 | 6.890 | 84 | 79 |
| switch-b1 | host1 | 2.888 | 6.890 | 84 | 79 |
| switch-b1 | inter-pair | 2.888 | 6.890 | 79 | 85 |
| switch-b1 | mgmt | 2.888 | 6.890 | 30 | 30 |
| switch-b2 | ether1 | 2.889 | 6.889 | 31 | 30 |
| switch-b2 | ether2 | 2.889 | 6.889 | 8 | 12 |
| switch-b2 | ether3 | 2.889 | 6.889 | 3 | 4 |
| switch-b2 | ether4 | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | host1 | 2.889 | 6.889 | 4 | 4 |
| switch-b2 | inter-pair | 2.889 | 6.889 | 3 | 4 |
| switch-b2 | mgmt | 2.889 | 6.889 | 31 | 30 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.888 | 38.891 | 311 | 259 |
| switch-a1 | ether2 | 6.888 | 38.891 | 90 | 85 |
| switch-a1 | ether3 | 6.888 | 38.891 | 565 | 486 |
| switch-a1 | ether4 | 6.888 | 38.891 | 490 | 622 |
| switch-a1 | host2 | 6.888 | 38.891 | 490 | 622 |
| switch-a1 | inter-pair | 6.888 | 38.891 | 565 | 486 |
| switch-a1 | lo | 6.888 | 38.891 | 1 | 1 |
| switch-a1 | mgmt | 6.888 | 38.891 | 313 | 259 |
| switch-a2 | ether1 | 6.888 | 38.891 | 310 | 276 |
| switch-a2 | ether2 | 6.888 | 38.891 | 85 | 90 |
| switch-a2 | ether3 | 6.888 | 38.891 | 34 | 94 |
| switch-a2 | ether4 | 6.888 | 38.891 | 96 | 30 |
| switch-a2 | host2 | 6.888 | 38.891 | 96 | 30 |
| switch-a2 | inter-pair | 6.888 | 38.891 | 34 | 94 |
| switch-a2 | lo | 6.888 | 38.891 | 1 | 1 |
| switch-a2 | mgmt | 6.888 | 38.891 | 312 | 276 |
| switch-b1 | ether1 | 6.890 | 39.136 | 357 | 303 |
| switch-b1 | ether2 | 6.890 | 39.136 | 85 | 82 |
| switch-b1 | ether3 | 6.890 | 39.136 | 464 | 511 |
| switch-b1 | ether4 | 6.890 | 39.136 | 514 | 457 |
| switch-b1 | bridge | 6.890 | 39.136 | 8 | 0 |
| switch-b1 | host1 | 6.890 | 39.136 | 514 | 457 |
| switch-b1 | inter-pair | 6.890 | 39.136 | 464 | 511 |
| switch-b1 | lo | 6.890 | 39.136 | 1 | 1 |
| switch-b1 | mgmt | 6.890 | 39.136 | 332 | 284 |
| switch-b2 | ether1 | 6.889 | 38.894 | 317 | 271 |
| switch-b2 | ether2 | 6.889 | 38.894 | 96 | 92 |
| switch-b2 | ether3 | 6.889 | 38.894 | 94 | 34 |
| switch-b2 | ether4 | 6.889 | 38.894 | 39 | 89 |
| switch-b2 | bridge | 6.889 | 38.894 | 2 | 0 |
| switch-b2 | host1 | 6.889 | 38.894 | 39 | 89 |
| switch-b2 | inter-pair | 6.889 | 38.894 | 94 | 34 |
| switch-b2 | lo | 6.889 | 38.894 | 1 | 1 |
| switch-b2 | mgmt | 6.889 | 38.894 | 319 | 271 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 38.891 | 41.892 | 24 | 21 |
| switch-a1 | ether2 | 38.891 | 41.892 | 8 | 8 |
| switch-a1 | ether3 | 38.891 | 41.892 | 61 | 61 |
| switch-a1 | ether4 | 38.891 | 41.892 | 61 | 60 |
| switch-a1 | host2 | 38.891 | 41.892 | 61 | 60 |
| switch-a1 | inter-pair | 38.891 | 41.892 | 61 | 61 |
| switch-a1 | mgmt | 38.891 | 41.892 | 24 | 21 |
| switch-a2 | ether1 | 38.891 | 41.891 | 24 | 23 |
| switch-a2 | ether2 | 38.891 | 41.891 | 8 | 8 |
| switch-a2 | ether3 | 38.891 | 41.891 | 2 | 2 |
| switch-a2 | ether4 | 38.891 | 41.891 | 2 | 3 |
| switch-a2 | host2 | 38.891 | 41.891 | 2 | 3 |
| switch-a2 | inter-pair | 38.891 | 41.891 | 2 | 2 |
| switch-a2 | mgmt | 38.891 | 41.891 | 24 | 23 |
| switch-b1 | ether1 | 39.136 | 42.136 | 30 | 23 |
| switch-b1 | ether2 | 39.136 | 42.136 | 8 | 8 |
| switch-b1 | ether3 | 39.136 | 42.136 | 62 | 61 |
| switch-b1 | ether4 | 39.136 | 42.136 | 61 | 61 |
| switch-b1 | host1 | 39.136 | 42.136 | 61 | 61 |
| switch-b1 | inter-pair | 39.136 | 42.136 | 62 | 61 |
| switch-b1 | mgmt | 39.136 | 42.136 | 30 | 23 |
| switch-b2 | ether1 | 38.894 | 41.894 | 24 | 22 |
| switch-b2 | ether2 | 38.894 | 41.894 | 8 | 8 |
| switch-b2 | ether3 | 38.894 | 41.894 | 3 | 3 |
| switch-b2 | ether4 | 38.894 | 41.894 | 3 | 3 |
| switch-b2 | host1 | 38.894 | 41.894 | 3 | 3 |
| switch-b2 | inter-pair | 38.894 | 41.894 | 3 | 3 |
| switch-b2 | mgmt | 38.894 | 41.894 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00192 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00172 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.111 | 2.890 | 61 | 61 |
| host1 | eth2 | -0.111 | 2.890 | 3 | 2 |
| host2 | eth1 | -0.110 | 2.890 | 61 | 61 |
| host2 | eth2 | -0.110 | 2.890 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.890 | 6.890 | 80 | 84 |
| host1 | eth2 | 2.890 | 6.890 | 4 | 4 |
| host2 | eth1 | 2.890 | 6.891 | 80 | 85 |
| host2 | eth2 | 2.890 | 6.891 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.890 | 38.896 | 507 | 536 |
| host1 | eth2 | 6.890 | 38.896 | 89 | 39 |
| host2 | eth1 | 6.891 | 38.899 | 622 | 490 |
| host2 | eth2 | 6.891 | 38.899 | 30 | 96 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.896 | 41.896 | 61 | 61 |
| host1 | eth2 | 38.896 | 41.896 | 3 | 3 |
| host2 | eth1 | 38.899 | 41.899 | 61 | 60 |
| host2 | eth2 | 38.899 | 41.899 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.976 | test | reboot-b-primary started in lab two-pair |
| -1.410 | state | lab state before the test, try 1: pass |
| -1.382 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.343 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.311 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.274 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.267 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.113 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | watching host bonds on host1, host2 |
| -0.113 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.112 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.112 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.111 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cc:18:03 |
| -0.111 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cc:18:03 |
| -0.110 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7d:b7:03 |
| -0.110 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7d:b7:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.858 | quiet window | clean |
| 3.858 | step | Baseline |
| 7.858 | step | Reboot switch-b1 |
| 7.958 | reboot | dispatching the reboot to switch-b1 |
| 8.002 | reboot | switch-b1 command returned: accepted |
| 8.112 | host2-to-host1 | 84 pings lost at one ping every 100 ms, traffic stopped for 8.632 to 8.844 s, request absent at destination |
| 8.112 | host1-to-host2 | 84 pings lost at one ping every 100 ms, traffic stopped for 8.632 to 8.844 s, reply absent at source, request absent at destination |
| 8.890 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 10.893 | host1 eth1 | eligible yes → no |
| 13.893 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:cc:18:03 → 00:00:00:00:00:00 |
| 14.893 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:cc:18:03 |
| 14.898 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 14.904 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 14.904 | switch-b2 log | bridge,warning "bridge" peer link down |
| 16.893 | host1 eth1 | eligible no → yes |
| 17.388 | recovery | full lab state after reboot of switch-b1: fail |
| 23.522 | recovery | full lab state after reboot of switch-b1: pass |
| 39.523 | step | Reboot recovery |
| 42.523 | state | MLAG-state sampling stopped |
| 42.524 | state | host-bond sampling stopped |
| 42.524 | steps | last step ended |
| 44.309 | state | check after the steps: pass |
| 44.309 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.309 | state | All four switches run with spanning tree off. pass |
| 44.309 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.309 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.309 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.309 | streams | measurement ended; captures wait for final replies |
| 44.823 | stopped | captures and streams stopped |
| 44.844 | switch-a1 log | script,info networka reboot-b-primary end |
| 44.882 | switch-a2 log | script,info networka reboot-b-primary end |
| 44.924 | switch-b1 log | script,info networka reboot-b-primary end |
| 44.963 | switch-b2 log | script,info networka reboot-b-primary end |
| 44.964 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
