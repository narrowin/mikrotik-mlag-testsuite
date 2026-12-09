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

- Uptime before dispatch was 199 s. The switch reported 5 s at +7.18774 s.
- Full lab state was pass at +14.5536 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00022 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00025 s.
- switch-b2 · 38 samples, 2 unreachable, longest interval 5.00683 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: none; first unreachable sample: switch-b2 at 8.887 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.116 | 2.885 | 23 | 19 |
| switch-a1 | ether2 | -0.116 | 2.885 | 6 | 6 |
| switch-a1 | ether3 | -0.116 | 2.885 | 40 | 41 |
| switch-a1 | ether4 | -0.116 | 2.885 | 41 | 41 |
| switch-a1 | host2 | -0.116 | 2.885 | 41 | 41 |
| switch-a1 | inter-pair | -0.116 | 2.885 | 40 | 41 |
| switch-a1 | mgmt | -0.116 | 2.885 | 22 | 18 |
| switch-a2 | ether1 | -0.115 | 2.885 | 22 | 20 |
| switch-a2 | ether2 | -0.115 | 2.885 | 6 | 6 |
| switch-a2 | ether3 | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | ether4 | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | host2 | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | inter-pair | -0.115 | 2.885 | 3 | 3 |
| switch-a2 | mgmt | -0.115 | 2.885 | 21 | 19 |
| switch-b1 | ether1 | -0.115 | 2.886 | 47 | 41 |
| switch-b1 | ether2 | -0.115 | 2.886 | 8 | 8 |
| switch-b1 | ether3 | -0.115 | 2.886 | 43 | 42 |
| switch-b1 | ether4 | -0.115 | 2.886 | 43 | 43 |
| switch-b1 | host1 | -0.115 | 2.886 | 43 | 43 |
| switch-b1 | inter-pair | -0.115 | 2.886 | 43 | 42 |
| switch-b1 | mgmt | -0.115 | 2.886 | 47 | 41 |
| switch-b2 | ether1 | -0.115 | 2.886 | 22 | 21 |
| switch-b2 | ether2 | -0.115 | 2.886 | 8 | 8 |
| switch-b2 | ether3 | -0.115 | 2.886 | 2 | 3 |
| switch-b2 | ether4 | -0.115 | 2.886 | 3 | 3 |
| switch-b2 | host1 | -0.115 | 2.886 | 3 | 3 |
| switch-b2 | inter-pair | -0.115 | 2.886 | 2 | 3 |
| switch-b2 | mgmt | -0.115 | 2.886 | 22 | 21 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.885 | 30 | 27 |
| switch-a1 | ether2 | 2.885 | 6.885 | 10 | 10 |
| switch-a1 | ether3 | 2.885 | 6.885 | 82 | 82 |
| switch-a1 | ether4 | 2.885 | 6.885 | 82 | 82 |
| switch-a1 | host2 | 2.885 | 6.885 | 82 | 82 |
| switch-a1 | inter-pair | 2.885 | 6.885 | 82 | 82 |
| switch-a1 | mgmt | 2.885 | 6.885 | 30 | 27 |
| switch-a2 | ether1 | 2.885 | 6.885 | 31 | 31 |
| switch-a2 | ether2 | 2.885 | 6.885 | 10 | 10 |
| switch-a2 | ether3 | 2.885 | 6.885 | 3 | 4 |
| switch-a2 | ether4 | 2.885 | 6.885 | 3 | 4 |
| switch-a2 | host2 | 2.885 | 6.885 | 3 | 4 |
| switch-a2 | inter-pair | 2.885 | 6.885 | 3 | 4 |
| switch-a2 | mgmt | 2.885 | 6.885 | 31 | 31 |
| switch-b1 | ether1 | 2.886 | 6.886 | 31 | 30 |
| switch-b1 | ether2 | 2.886 | 6.886 | 8 | 8 |
| switch-b1 | ether3 | 2.886 | 6.886 | 80 | 80 |
| switch-b1 | ether4 | 2.886 | 6.886 | 80 | 80 |
| switch-b1 | host1 | 2.886 | 6.886 | 80 | 80 |
| switch-b1 | inter-pair | 2.886 | 6.886 | 80 | 80 |
| switch-b1 | mgmt | 2.886 | 6.886 | 31 | 30 |
| switch-b2 | ether1 | 2.886 | 6.886 | 31 | 30 |
| switch-b2 | ether2 | 2.886 | 6.886 | 10 | 10 |
| switch-b2 | ether3 | 2.886 | 6.886 | 4 | 4 |
| switch-b2 | ether4 | 2.886 | 6.886 | 4 | 3 |
| switch-b2 | host1 | 2.886 | 6.886 | 4 | 3 |
| switch-b2 | inter-pair | 2.886 | 6.886 | 4 | 4 |
| switch-b2 | mgmt | 2.886 | 6.886 | 31 | 30 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 37.888 | 306 | 256 |
| switch-a1 | ether2 | 6.885 | 37.888 | 83 | 91 |
| switch-a1 | ether3 | 6.885 | 37.888 | 629 | 630 |
| switch-a1 | ether4 | 6.885 | 37.888 | 633 | 625 |
| switch-a1 | host2 | 6.885 | 37.888 | 633 | 625 |
| switch-a1 | inter-pair | 6.885 | 37.888 | 629 | 630 |
| switch-a1 | lo | 6.885 | 37.888 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 37.888 | 308 | 255 |
| switch-a2 | ether1 | 6.885 | 37.888 | 304 | 265 |
| switch-a2 | ether2 | 6.885 | 37.888 | 96 | 83 |
| switch-a2 | ether3 | 6.885 | 37.888 | 39 | 38 |
| switch-a2 | ether4 | 6.885 | 37.888 | 51 | 30 |
| switch-a2 | host2 | 6.885 | 37.888 | 51 | 30 |
| switch-a2 | inter-pair | 6.885 | 37.888 | 39 | 38 |
| switch-a2 | lo | 6.885 | 37.888 | 2 | 2 |
| switch-a2 | mgmt | 6.885 | 37.888 | 308 | 267 |
| switch-b1 | ether1 | 6.886 | 37.889 | 294 | 261 |
| switch-b1 | ether2 | 6.886 | 37.889 | 91 | 95 |
| switch-b1 | ether3 | 6.886 | 37.889 | 630 | 629 |
| switch-b1 | ether4 | 6.886 | 37.889 | 634 | 626 |
| switch-b1 | bridge | 6.886 | 37.889 | 2 | 0 |
| switch-b1 | host1 | 6.886 | 37.889 | 634 | 626 |
| switch-b1 | inter-pair | 6.886 | 37.889 | 630 | 629 |
| switch-b1 | lo | 6.886 | 37.889 | 1 | 1 |
| switch-b1 | mgmt | 6.886 | 37.889 | 296 | 261 |
| switch-b2 | ether1 | 6.886 | 37.895 | 344 | 285 |
| switch-b2 | ether2 | 6.886 | 37.895 | 85 | 78 |
| switch-b2 | ether3 | 6.886 | 37.895 | 28 | 33 |
| switch-b2 | ether4 | 6.886 | 37.895 | 36 | 25 |
| switch-b2 | bridge | 6.886 | 37.895 | 6 | 0 |
| switch-b2 | host1 | 6.886 | 37.895 | 36 | 25 |
| switch-b2 | inter-pair | 6.886 | 37.895 | 28 | 33 |
| switch-b2 | lo | 6.886 | 37.895 | 1 | 1 |
| switch-b2 | mgmt | 6.886 | 37.895 | 316 | 266 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.888 | 40.888 | 24 | 21 |
| switch-a1 | ether2 | 37.888 | 40.888 | 8 | 13 |
| switch-a1 | ether3 | 37.888 | 40.888 | 61 | 61 |
| switch-a1 | ether4 | 37.888 | 40.888 | 61 | 61 |
| switch-a1 | host2 | 37.888 | 40.888 | 61 | 61 |
| switch-a1 | inter-pair | 37.888 | 40.888 | 61 | 61 |
| switch-a1 | mgmt | 37.888 | 40.888 | 24 | 21 |
| switch-a2 | ether1 | 37.888 | 40.889 | 24 | 24 |
| switch-a2 | ether2 | 37.888 | 40.889 | 8 | 8 |
| switch-a2 | ether3 | 37.888 | 40.889 | 3 | 4 |
| switch-a2 | ether4 | 37.888 | 40.889 | 2 | 2 |
| switch-a2 | host2 | 37.888 | 40.889 | 2 | 2 |
| switch-a2 | inter-pair | 37.888 | 40.889 | 3 | 4 |
| switch-a2 | mgmt | 37.888 | 40.889 | 24 | 23 |
| switch-b1 | ether1 | 37.889 | 40.889 | 23 | 23 |
| switch-b1 | ether2 | 37.889 | 40.889 | 8 | 12 |
| switch-b1 | ether3 | 37.889 | 40.889 | 61 | 61 |
| switch-b1 | ether4 | 37.889 | 40.889 | 61 | 60 |
| switch-b1 | host1 | 37.889 | 40.889 | 61 | 60 |
| switch-b1 | inter-pair | 37.889 | 40.889 | 61 | 61 |
| switch-b1 | mgmt | 37.889 | 40.889 | 23 | 23 |
| switch-b2 | ether1 | 37.895 | 40.896 | 28 | 21 |
| switch-b2 | ether2 | 37.895 | 40.896 | 8 | 8 |
| switch-b2 | ether3 | 37.895 | 40.896 | 6 | 3 |
| switch-b2 | ether4 | 37.895 | 40.896 | 3 | 3 |
| switch-b2 | host1 | 37.895 | 40.896 | 3 | 3 |
| switch-b2 | inter-pair | 37.895 | 40.896 | 6 | 3 |
| switch-b2 | mgmt | 37.895 | 40.896 | 28 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00271 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.0007 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 2.887 | 61 | 61 |
| host1 | eth2 | -0.114 | 2.887 | 3 | 2 |
| host2 | eth1 | -0.112 | 2.889 | 61 | 61 |
| host2 | eth2 | -0.112 | 2.889 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.887 | 6.887 | 80 | 80 |
| host1 | eth2 | 2.887 | 6.887 | 4 | 4 |
| host2 | eth1 | 2.889 | 6.889 | 80 | 80 |
| host2 | eth2 | 2.889 | 6.889 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.887 | 37.895 | 625 | 634 |
| host1 | eth2 | 6.887 | 37.895 | 31 | 46 |
| host2 | eth1 | 6.889 | 37.894 | 625 | 633 |
| host2 | eth2 | 6.889 | 37.894 | 29 | 50 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.895 | 40.895 | 61 | 61 |
| host1 | eth2 | 37.895 | 40.895 | 3 | 3 |
| host2 | eth1 | 37.894 | 40.894 | 61 | 61 |
| host2 | eth2 | 37.894 | 40.894 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.947 | test | reboot-b-secondary started in lab two-pair |
| -1.399 | state | lab state before the test, try 1: pass |
| -1.372 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.325 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.294 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.263 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.258 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| -0.115 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:8f:85:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:8f:85:03 |
| -0.112 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:3e:03 |
| -0.112 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:3e:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.853 | quiet window | clean |
| 3.853 | step | Baseline |
| 7.854 | step | Reboot switch-b2 |
| 7.934 | reboot | dispatching the reboot to switch-b2 |
| 7.977 | reboot | switch-b2 command returned: accepted |
| 8.887 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.891 | host1 eth2 | eligible yes → no |
| 13.832 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 13.832 | switch-b1 log | bridge,warning "bridge" peer link down |
| 13.892 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:8f:85:03 → 00:00:00:00:00:00 |
| 14.893 | host1 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:8f:85:03 |
| 14.894 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.313 | recovery | full lab state after reboot of switch-b2: fail |
| 16.893 | host1 eth2 | eligible no → yes |
| 22.487 | recovery | full lab state after reboot of switch-b2: pass |
| 38.487 | step | Reboot recovery |
| 41.488 | state | MLAG-state sampling stopped |
| 41.488 | state | host-bond sampling stopped |
| 41.489 | steps | last step ended |
| 43.209 | state | check after the steps: pass |
| 43.209 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.209 | state | All four switches run with spanning tree off. pass |
| 43.209 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.209 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.209 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.209 | streams | measurement ended; captures wait for final replies |
| 43.725 | stopped | captures and streams stopped |
| 43.747 | switch-a1 log | script,info networka reboot-b-secondary end |
| 43.773 | switch-a2 log | script,info networka reboot-b-secondary end |
| 43.821 | switch-b1 log | script,info networka reboot-b-secondary end |
| 43.854 | switch-b2 log | script,info networka reboot-b-secondary end |
| 43.855 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
