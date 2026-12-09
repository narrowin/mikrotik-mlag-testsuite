# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 205 s. The switch reported 4 s at +7.16439 s.
- Full lab state was pass at +14.5424 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00019 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.0004 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00044 s.
- switch-b2 · 38 samples, 2 unreachable, longest interval 5.00713 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: none; first unreachable sample: switch-b2 at 8.888 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.115 | 2.886 | 23 | 19 |
| switch-a1 | ether2 | -0.115 | 2.886 | 6 | 6 |
| switch-a1 | ether3 | -0.115 | 2.886 | 48 | 49 |
| switch-a1 | ether4 | -0.115 | 2.886 | 48 | 49 |
| switch-a1 | host2 | -0.115 | 2.886 | 48 | 49 |
| switch-a1 | inter-pair | -0.115 | 2.886 | 48 | 49 |
| switch-a1 | mgmt | -0.115 | 2.886 | 22 | 18 |
| switch-a2 | ether1 | -0.114 | 2.886 | 22 | 22 |
| switch-a2 | ether2 | -0.114 | 2.886 | 6 | 6 |
| switch-a2 | ether3 | -0.114 | 2.886 | 3 | 3 |
| switch-a2 | ether4 | -0.114 | 2.886 | 3 | 3 |
| switch-a2 | host2 | -0.114 | 2.886 | 3 | 3 |
| switch-a2 | inter-pair | -0.114 | 2.886 | 3 | 3 |
| switch-a2 | mgmt | -0.114 | 2.886 | 21 | 21 |
| switch-b1 | ether1 | -0.114 | 2.886 | 21 | 19 |
| switch-b1 | ether2 | -0.114 | 2.886 | 8 | 8 |
| switch-b1 | ether3 | -0.114 | 2.886 | 57 | 57 |
| switch-b1 | ether4 | -0.114 | 2.886 | 57 | 57 |
| switch-b1 | host1 | -0.114 | 2.886 | 57 | 57 |
| switch-b1 | inter-pair | -0.114 | 2.886 | 57 | 57 |
| switch-b1 | mgmt | -0.114 | 2.886 | 21 | 19 |
| switch-b2 | ether1 | -0.113 | 2.887 | 24 | 21 |
| switch-b2 | ether2 | -0.113 | 2.887 | 8 | 8 |
| switch-b2 | ether3 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | ether4 | -0.113 | 2.887 | 2 | 3 |
| switch-b2 | host1 | -0.113 | 2.887 | 2 | 3 |
| switch-b2 | inter-pair | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | mgmt | -0.113 | 2.887 | 23 | 20 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.886 | 6.886 | 31 | 27 |
| switch-a1 | ether2 | 2.886 | 6.886 | 9 | 13 |
| switch-a1 | ether3 | 2.886 | 6.886 | 80 | 79 |
| switch-a1 | ether4 | 2.886 | 6.886 | 80 | 80 |
| switch-a1 | host2 | 2.886 | 6.886 | 80 | 80 |
| switch-a1 | inter-pair | 2.886 | 6.886 | 80 | 79 |
| switch-a1 | mgmt | 2.886 | 6.886 | 31 | 27 |
| switch-a2 | ether1 | 2.886 | 6.886 | 29 | 28 |
| switch-a2 | ether2 | 2.886 | 6.886 | 13 | 9 |
| switch-a2 | ether3 | 2.886 | 6.886 | 3 | 9 |
| switch-a2 | ether4 | 2.886 | 6.886 | 7 | 3 |
| switch-a2 | host2 | 2.886 | 6.886 | 7 | 3 |
| switch-a2 | inter-pair | 2.886 | 6.886 | 3 | 9 |
| switch-a2 | mgmt | 2.886 | 6.886 | 29 | 28 |
| switch-b1 | ether1 | 2.886 | 6.886 | 30 | 30 |
| switch-b1 | ether2 | 2.886 | 6.886 | 9 | 14 |
| switch-b1 | ether3 | 2.886 | 6.886 | 82 | 81 |
| switch-b1 | ether4 | 2.886 | 6.886 | 82 | 82 |
| switch-b1 | host1 | 2.886 | 6.886 | 82 | 82 |
| switch-b1 | inter-pair | 2.886 | 6.886 | 82 | 81 |
| switch-b1 | mgmt | 2.886 | 6.886 | 29 | 29 |
| switch-b2 | ether1 | 2.887 | 6.888 | 28 | 28 |
| switch-b2 | ether2 | 2.887 | 6.888 | 13 | 8 |
| switch-b2 | ether3 | 2.887 | 6.888 | 9 | 3 |
| switch-b2 | ether4 | 2.887 | 6.888 | 9 | 4 |
| switch-b2 | host1 | 2.887 | 6.888 | 9 | 4 |
| switch-b2 | inter-pair | 2.887 | 6.888 | 9 | 3 |
| switch-b2 | lo | 2.887 | 6.888 | 1 | 1 |
| switch-b2 | mgmt | 2.887 | 6.888 | 30 | 30 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.886 | 37.889 | 295 | 257 |
| switch-a1 | ether2 | 6.886 | 37.889 | 83 | 83 |
| switch-a1 | ether3 | 6.886 | 37.889 | 629 | 631 |
| switch-a1 | ether4 | 6.886 | 37.889 | 633 | 626 |
| switch-a1 | host2 | 6.886 | 37.889 | 633 | 626 |
| switch-a1 | inter-pair | 6.886 | 37.889 | 629 | 631 |
| switch-a1 | lo | 6.886 | 37.889 | 1 | 1 |
| switch-a1 | mgmt | 6.886 | 37.889 | 297 | 256 |
| switch-a2 | ether1 | 6.886 | 37.890 | 296 | 264 |
| switch-a2 | ether2 | 6.886 | 37.890 | 88 | 83 |
| switch-a2 | ether3 | 6.886 | 37.890 | 40 | 34 |
| switch-a2 | ether4 | 6.886 | 37.890 | 42 | 30 |
| switch-a2 | host2 | 6.886 | 37.890 | 42 | 30 |
| switch-a2 | inter-pair | 6.886 | 37.890 | 40 | 34 |
| switch-a2 | lo | 6.886 | 37.890 | 2 | 2 |
| switch-a2 | mgmt | 6.886 | 37.890 | 300 | 266 |
| switch-b1 | ether1 | 6.886 | 37.890 | 298 | 260 |
| switch-b1 | ether2 | 6.886 | 37.890 | 88 | 90 |
| switch-b1 | ether3 | 6.886 | 37.890 | 630 | 630 |
| switch-b1 | ether4 | 6.886 | 37.890 | 634 | 625 |
| switch-b1 | bridge | 6.886 | 37.890 | 2 | 0 |
| switch-b1 | host1 | 6.886 | 37.890 | 634 | 625 |
| switch-b1 | inter-pair | 6.886 | 37.890 | 630 | 630 |
| switch-b1 | lo | 6.886 | 37.890 | 1 | 1 |
| switch-b1 | mgmt | 6.886 | 37.890 | 300 | 260 |
| switch-b2 | ether1 | 6.888 | 37.897 | 339 | 285 |
| switch-b2 | ether2 | 6.888 | 37.897 | 86 | 80 |
| switch-b2 | ether3 | 6.888 | 37.897 | 28 | 35 |
| switch-b2 | ether4 | 6.888 | 37.897 | 37 | 26 |
| switch-b2 | bridge | 6.888 | 37.897 | 9 | 0 |
| switch-b2 | host1 | 6.888 | 37.897 | 37 | 26 |
| switch-b2 | inter-pair | 6.888 | 37.897 | 28 | 35 |
| switch-b2 | lo | 6.888 | 37.897 | 1 | 1 |
| switch-b2 | mgmt | 6.888 | 37.897 | 313 | 269 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.889 | 40.889 | 23 | 18 |
| switch-a1 | ether2 | 37.889 | 40.889 | 8 | 13 |
| switch-a1 | ether3 | 37.889 | 40.889 | 61 | 60 |
| switch-a1 | ether4 | 37.889 | 40.889 | 61 | 61 |
| switch-a1 | host2 | 37.889 | 40.889 | 61 | 61 |
| switch-a1 | inter-pair | 37.889 | 40.889 | 61 | 60 |
| switch-a1 | mgmt | 37.889 | 40.889 | 23 | 18 |
| switch-a2 | ether1 | 37.890 | 40.890 | 22 | 21 |
| switch-a2 | ether2 | 37.890 | 40.890 | 8 | 8 |
| switch-a2 | ether3 | 37.890 | 40.890 | 3 | 6 |
| switch-a2 | ether4 | 37.890 | 40.890 | 3 | 3 |
| switch-a2 | host2 | 37.890 | 40.890 | 3 | 3 |
| switch-a2 | inter-pair | 37.890 | 40.890 | 3 | 6 |
| switch-a2 | mgmt | 37.890 | 40.890 | 22 | 21 |
| switch-b1 | ether1 | 37.890 | 40.891 | 23 | 22 |
| switch-b1 | ether2 | 37.890 | 40.891 | 8 | 8 |
| switch-b1 | ether3 | 37.890 | 40.891 | 59 | 58 |
| switch-b1 | ether4 | 37.890 | 40.891 | 59 | 59 |
| switch-b1 | host1 | 37.890 | 40.891 | 59 | 59 |
| switch-b1 | inter-pair | 37.890 | 40.891 | 59 | 58 |
| switch-b1 | mgmt | 37.890 | 40.891 | 23 | 21 |
| switch-b2 | ether1 | 37.897 | 40.897 | 28 | 20 |
| switch-b2 | ether2 | 37.897 | 40.897 | 8 | 8 |
| switch-b2 | ether3 | 37.897 | 40.897 | 6 | 2 |
| switch-b2 | ether4 | 37.897 | 40.897 | 3 | 3 |
| switch-b2 | host1 | 37.897 | 40.897 | 3 | 3 |
| switch-b2 | inter-pair | 37.897 | 40.897 | 6 | 2 |
| switch-b2 | mgmt | 37.897 | 40.897 | 28 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00093 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00309 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.112 | 2.888 | 61 | 60 |
| host1 | eth2 | -0.112 | 2.888 | 3 | 8 |
| host2 | eth1 | -0.112 | 2.889 | 61 | 61 |
| host2 | eth2 | -0.112 | 2.889 | 3 | 7 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.888 | 6.889 | 80 | 80 |
| host1 | eth2 | 2.888 | 6.889 | 4 | 3 |
| host2 | eth1 | 2.889 | 6.891 | 79 | 80 |
| host2 | eth2 | 2.889 | 6.891 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.889 | 37.893 | 627 | 635 |
| host1 | eth2 | 6.889 | 37.893 | 33 | 43 |
| host2 | eth1 | 6.891 | 37.897 | 627 | 634 |
| host2 | eth2 | 6.891 | 37.897 | 30 | 42 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.893 | 40.894 | 59 | 60 |
| host1 | eth2 | 37.893 | 40.894 | 3 | 2 |
| host2 | eth1 | 37.897 | 40.897 | 60 | 59 |
| host2 | eth2 | 37.897 | 40.897 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.953 | test | reboot-b-secondary started in lab two-pair |
| -1.398 | state | lab state before the test, try 1: pass |
| -1.373 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.342 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.309 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.279 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.273 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.115 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | watching host bonds on host1, host2 |
| -0.115 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.113 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.112 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:52:03 |
| -0.112 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:52:03 |
| -0.112 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:3b:03 |
| -0.112 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:3b:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.856 | quiet window | clean |
| 3.856 | step | Baseline |
| 7.856 | step | Reboot switch-b2 |
| 7.960 | reboot | dispatching the reboot to switch-b2 |
| 8.005 | reboot | switch-b2 command returned: accepted |
| 8.888 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.890 | host1 eth2 | eligible yes → no |
| 13.891 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:c0:52:03 → 52:54:00:e9:51:03 |
| 14.355 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 14.355 | switch-b1 log | bridge,warning "bridge" peer link down |
| 14.891 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:e9:51:03 → 52:54:00:c0:52:03 |
| 14.895 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.345 | recovery | full lab state after reboot of switch-b2: fail |
| 16.891 | host1 eth2 | eligible no → yes |
| 22.502 | recovery | full lab state after reboot of switch-b2: pass |
| 38.502 | step | Reboot recovery |
| 41.503 | state | MLAG-state sampling stopped |
| 41.503 | state | host-bond sampling stopped |
| 41.504 | steps | last step ended |
| 43.249 | state | check after the steps: pass |
| 43.249 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.249 | state | All four switches run with spanning tree off. pass |
| 43.249 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.249 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.249 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.249 | streams | measurement ended; captures wait for final replies |
| 43.759 | stopped | captures and streams stopped |
| 43.780 | switch-a1 log | script,info networka reboot-b-secondary end |
| 43.808 | switch-a2 log | script,info networka reboot-b-secondary end |
| 43.834 | switch-b1 log | script,info networka reboot-b-secondary end |
| 43.859 | switch-b2 log | script,info networka reboot-b-secondary end |
| 43.859 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
