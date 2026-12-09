# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 77 at one ping every 100 ms | 7.905 to 8.112 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 77 at one ping every 100 ms | 7.905 to 8.112 s | fail |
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

- Uptime before dispatch was 158 s. The switch reported 4 s at +7.17169 s.
- Full lab state was pass at +14.5158 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00025 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00031 s.
- switch-b1 · 38 samples, 2 unreachable, longest interval 5.00782 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00024 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: none; first unreachable sample: switch-b1 at 8.886 s; traffic back: host1-to-host2 at 16.016 s, host2-to-host1 at 16.016 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.116 | 2.885 | 22 | 19 |
| switch-a1 | ether2 | -0.116 | 2.885 | 8 | 8 |
| switch-a1 | ether3 | -0.116 | 2.885 | 47 | 46 |
| switch-a1 | ether4 | -0.116 | 2.885 | 47 | 47 |
| switch-a1 | host2 | -0.116 | 2.885 | 47 | 47 |
| switch-a1 | inter-pair | -0.116 | 2.885 | 47 | 46 |
| switch-a1 | mgmt | -0.116 | 2.885 | 22 | 19 |
| switch-a2 | ether1 | -0.115 | 2.885 | 23 | 20 |
| switch-a2 | ether2 | -0.115 | 2.885 | 8 | 8 |
| switch-a2 | ether3 | -0.115 | 2.885 | 3 | 2 |
| switch-a2 | ether4 | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | host2 | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | inter-pair | -0.115 | 2.885 | 3 | 2 |
| switch-a2 | mgmt | -0.115 | 2.885 | 23 | 20 |
| switch-b1 | ether1 | -0.115 | 2.885 | 24 | 22 |
| switch-b1 | ether2 | -0.115 | 2.885 | 7 | 7 |
| switch-b1 | ether3 | -0.115 | 2.885 | 48 | 49 |
| switch-b1 | ether4 | -0.115 | 2.885 | 49 | 49 |
| switch-b1 | host1 | -0.115 | 2.885 | 49 | 49 |
| switch-b1 | inter-pair | -0.115 | 2.885 | 48 | 49 |
| switch-b1 | mgmt | -0.115 | 2.885 | 23 | 21 |
| switch-b2 | ether1 | -0.115 | 2.886 | 38 | 32 |
| switch-b2 | ether2 | -0.115 | 2.886 | 7 | 7 |
| switch-b2 | ether3 | -0.115 | 2.886 | 2 | 3 |
| switch-b2 | ether4 | -0.115 | 2.886 | 3 | 3 |
| switch-b2 | host1 | -0.115 | 2.886 | 3 | 3 |
| switch-b2 | inter-pair | -0.115 | 2.886 | 2 | 3 |
| switch-b2 | mgmt | -0.115 | 2.886 | 37 | 31 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.885 | 29 | 23 |
| switch-a1 | ether2 | 2.885 | 6.885 | 10 | 10 |
| switch-a1 | ether3 | 2.885 | 6.885 | 81 | 82 |
| switch-a1 | ether4 | 2.885 | 6.885 | 81 | 82 |
| switch-a1 | host2 | 2.885 | 6.885 | 81 | 82 |
| switch-a1 | inter-pair | 2.885 | 6.885 | 81 | 82 |
| switch-a1 | mgmt | 2.885 | 6.885 | 29 | 23 |
| switch-a2 | ether1 | 2.885 | 6.885 | 29 | 29 |
| switch-a2 | ether2 | 2.885 | 6.885 | 10 | 10 |
| switch-a2 | ether3 | 2.885 | 6.885 | 4 | 4 |
| switch-a2 | ether4 | 2.885 | 6.885 | 4 | 4 |
| switch-a2 | host2 | 2.885 | 6.885 | 4 | 4 |
| switch-a2 | inter-pair | 2.885 | 6.885 | 4 | 4 |
| switch-a2 | mgmt | 2.885 | 6.885 | 29 | 29 |
| switch-b1 | ether1 | 2.885 | 6.886 | 30 | 27 |
| switch-b1 | ether2 | 2.885 | 6.886 | 8 | 8 |
| switch-b1 | ether3 | 2.885 | 6.886 | 80 | 79 |
| switch-b1 | ether4 | 2.885 | 6.886 | 79 | 79 |
| switch-b1 | host1 | 2.885 | 6.886 | 79 | 79 |
| switch-b1 | inter-pair | 2.885 | 6.886 | 80 | 79 |
| switch-b1 | mgmt | 2.885 | 6.886 | 30 | 27 |
| switch-b2 | ether1 | 2.886 | 6.887 | 28 | 28 |
| switch-b2 | ether2 | 2.886 | 6.887 | 8 | 8 |
| switch-b2 | ether3 | 2.886 | 6.887 | 4 | 4 |
| switch-b2 | ether4 | 2.886 | 6.887 | 3 | 3 |
| switch-b2 | host1 | 2.886 | 6.887 | 3 | 3 |
| switch-b2 | inter-pair | 2.886 | 6.887 | 4 | 4 |
| switch-b2 | mgmt | 2.886 | 6.887 | 28 | 28 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 37.888 | 287 | 262 |
| switch-a1 | ether2 | 6.885 | 37.888 | 93 | 82 |
| switch-a1 | ether3 | 6.885 | 37.888 | 556 | 477 |
| switch-a1 | ether4 | 6.885 | 37.888 | 489 | 600 |
| switch-a1 | host2 | 6.885 | 37.888 | 489 | 600 |
| switch-a1 | inter-pair | 6.885 | 37.888 | 556 | 477 |
| switch-a1 | lo | 6.885 | 37.888 | 2 | 2 |
| switch-a1 | mgmt | 6.885 | 37.888 | 291 | 264 |
| switch-a2 | ether1 | 6.885 | 37.889 | 295 | 261 |
| switch-a2 | ether2 | 6.885 | 37.889 | 82 | 93 |
| switch-a2 | ether3 | 6.885 | 37.889 | 33 | 84 |
| switch-a2 | ether4 | 6.885 | 37.889 | 87 | 29 |
| switch-a2 | host2 | 6.885 | 37.889 | 87 | 29 |
| switch-a2 | inter-pair | 6.885 | 37.889 | 33 | 84 |
| switch-a2 | lo | 6.885 | 37.889 | 1 | 1 |
| switch-a2 | mgmt | 6.885 | 37.889 | 297 | 261 |
| switch-b1 | ether1 | 6.886 | 37.896 | 332 | 279 |
| switch-b1 | ether2 | 6.886 | 37.896 | 90 | 82 |
| switch-b1 | ether3 | 6.886 | 37.896 | 462 | 514 |
| switch-b1 | ether4 | 6.886 | 37.896 | 516 | 458 |
| switch-b1 | bridge | 6.886 | 37.896 | 7 | 0 |
| switch-b1 | host1 | 6.886 | 37.896 | 516 | 458 |
| switch-b1 | inter-pair | 6.886 | 37.896 | 462 | 514 |
| switch-b1 | lo | 6.886 | 37.896 | 1 | 1 |
| switch-b1 | mgmt | 6.886 | 37.896 | 306 | 263 |
| switch-b2 | ether1 | 6.887 | 37.890 | 300 | 263 |
| switch-b2 | ether2 | 6.887 | 37.890 | 91 | 95 |
| switch-b2 | ether3 | 6.887 | 37.890 | 84 | 33 |
| switch-b2 | ether4 | 6.887 | 37.890 | 37 | 80 |
| switch-b2 | bridge | 6.887 | 37.890 | 2 | 0 |
| switch-b2 | host1 | 6.887 | 37.890 | 37 | 80 |
| switch-b2 | inter-pair | 6.887 | 37.890 | 84 | 33 |
| switch-b2 | lo | 6.887 | 37.890 | 1 | 1 |
| switch-b2 | mgmt | 6.887 | 37.890 | 302 | 263 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.888 | 40.889 | 23 | 22 |
| switch-a1 | ether2 | 37.888 | 40.889 | 6 | 6 |
| switch-a1 | ether3 | 37.888 | 40.889 | 61 | 64 |
| switch-a1 | ether4 | 37.888 | 40.889 | 61 | 60 |
| switch-a1 | host2 | 37.888 | 40.889 | 61 | 60 |
| switch-a1 | inter-pair | 37.888 | 40.889 | 61 | 64 |
| switch-a1 | mgmt | 37.888 | 40.889 | 23 | 22 |
| switch-a2 | ether1 | 37.889 | 40.889 | 25 | 22 |
| switch-a2 | ether2 | 37.889 | 40.889 | 6 | 6 |
| switch-a2 | ether3 | 37.889 | 40.889 | 3 | 3 |
| switch-a2 | ether4 | 37.889 | 40.889 | 3 | 3 |
| switch-a2 | host2 | 37.889 | 40.889 | 3 | 3 |
| switch-a2 | inter-pair | 37.889 | 40.889 | 3 | 3 |
| switch-a2 | mgmt | 37.889 | 40.889 | 25 | 22 |
| switch-b1 | ether1 | 37.896 | 40.896 | 27 | 21 |
| switch-b1 | ether2 | 37.896 | 40.896 | 8 | 8 |
| switch-b1 | ether3 | 37.896 | 40.896 | 64 | 61 |
| switch-b1 | ether4 | 37.896 | 40.896 | 61 | 61 |
| switch-b1 | host1 | 37.896 | 40.896 | 61 | 61 |
| switch-b1 | inter-pair | 37.896 | 40.896 | 64 | 61 |
| switch-b1 | mgmt | 37.896 | 40.896 | 27 | 21 |
| switch-b2 | ether1 | 37.890 | 40.890 | 23 | 23 |
| switch-b2 | ether2 | 37.890 | 40.890 | 8 | 8 |
| switch-b2 | ether3 | 37.890 | 40.890 | 3 | 3 |
| switch-b2 | ether4 | 37.890 | 40.890 | 3 | 3 |
| switch-b2 | host1 | 37.890 | 40.890 | 3 | 3 |
| switch-b2 | inter-pair | 37.890 | 40.890 | 3 | 3 |
| switch-b2 | mgmt | 37.890 | 40.890 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00041 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00165 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 2.886 | 61 | 60 |
| host1 | eth2 | -0.114 | 2.886 | 3 | 2 |
| host2 | eth1 | -0.114 | 2.887 | 61 | 61 |
| host2 | eth2 | -0.114 | 2.887 | 2 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.886 | 6.887 | 80 | 80 |
| host1 | eth2 | 2.886 | 6.887 | 4 | 4 |
| host2 | eth1 | 2.887 | 6.887 | 79 | 80 |
| host2 | eth2 | 2.887 | 6.887 | 4 | 3 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.887 | 37.890 | 502 | 532 |
| host1 | eth2 | 6.887 | 37.890 | 80 | 37 |
| host2 | eth1 | 6.887 | 37.895 | 600 | 489 |
| host2 | eth2 | 6.887 | 37.895 | 30 | 87 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.890 | 40.891 | 61 | 60 |
| host1 | eth2 | 37.890 | 40.891 | 3 | 3 |
| host2 | eth1 | 37.895 | 40.895 | 61 | 61 |
| host2 | eth2 | 37.895 | 40.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.953 | test | reboot-b-primary started in lab two-pair |
| -1.418 | state | lab state before the test, try 1: pass |
| -1.381 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.340 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.293 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.265 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.265 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.116 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | watching host bonds on host1, host2 |
| -0.116 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:47:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:47:03 |
| -0.114 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:45:25:03 |
| -0.114 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:45:25:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.856 | quiet window | clean |
| 3.856 | step | Baseline |
| 7.856 | step | Reboot switch-b1 |
| 7.946 | reboot | dispatching the reboot to switch-b1 |
| 7.974 | reboot | switch-b1 command returned: accepted |
| 8.111 | host1-to-host2 | 77 pings lost at one ping every 100 ms, traffic stopped for 7.905 to 8.112 s, reply absent at source, request absent at destination |
| 8.111 | host2-to-host1 | 77 pings lost at one ping every 100 ms, traffic stopped for 7.905 to 8.112 s, request absent at destination |
| 8.886 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 10.887 | host1 eth1 | eligible yes → no |
| 14.315 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 14.316 | switch-b2 log | bridge,warning "bridge" peer link down |
| 14.894 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 16.306 | recovery | full lab state after reboot of switch-b1: fail |
| 16.888 | host1 eth1 | eligible no → yes |
| 22.462 | recovery | full lab state after reboot of switch-b1: pass |
| 38.462 | step | Reboot recovery |
| 41.463 | state | MLAG-state sampling stopped |
| 41.463 | state | host-bond sampling stopped |
| 41.464 | steps | last step ended |
| 43.186 | state | check after the steps: pass |
| 43.186 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.186 | state | All four switches run with spanning tree off. pass |
| 43.186 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.186 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.186 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.186 | streams | measurement ended; captures wait for final replies |
| 43.696 | stopped | captures and streams stopped |
| 43.727 | switch-a1 log | script,info networka reboot-b-primary end |
| 43.751 | switch-a2 log | script,info networka reboot-b-primary end |
| 43.797 | switch-b1 log | script,info networka reboot-b-primary end |
| 43.831 | switch-b2 log | script,info networka reboot-b-primary end |
| 43.832 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
