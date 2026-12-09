# PASS — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 109 s. The switch reported 4 s at +7.17117 s.
- Full lab state was pass at +14.5602 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 38 samples, 2 unreachable, longest interval 5.0076 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00049 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00123 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: none; first unreachable sample: switch-a2 at 8.881 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.120 | 2.880 | 23 | 23 |
| switch-a1 | ether2 | -0.120 | 2.880 | 9 | 8 |
| switch-a1 | ether3 | -0.120 | 2.880 | 54 | 53 |
| switch-a1 | ether4 | -0.120 | 2.880 | 53 | 54 |
| switch-a1 | host2 | -0.120 | 2.880 | 53 | 54 |
| switch-a1 | inter-pair | -0.120 | 2.880 | 54 | 53 |
| switch-a1 | mgmt | -0.120 | 2.880 | 22 | 22 |
| switch-a2 | ether1 | -0.120 | 2.880 | 50 | 39 |
| switch-a2 | ether2 | -0.120 | 2.880 | 8 | 9 |
| switch-a2 | ether3 | -0.120 | 2.880 | 2 | 2 |
| switch-a2 | ether4 | -0.120 | 2.880 | 3 | 3 |
| switch-a2 | host2 | -0.120 | 2.880 | 3 | 3 |
| switch-a2 | inter-pair | -0.120 | 2.880 | 2 | 2 |
| switch-a2 | mgmt | -0.120 | 2.880 | 49 | 38 |
| switch-b1 | ether1 | -0.119 | 2.881 | 49 | 42 |
| switch-b1 | ether2 | -0.119 | 2.881 | 7 | 6 |
| switch-b1 | ether3 | -0.119 | 2.881 | 40 | 41 |
| switch-b1 | ether4 | -0.119 | 2.881 | 42 | 41 |
| switch-b1 | host1 | -0.119 | 2.881 | 42 | 41 |
| switch-b1 | inter-pair | -0.119 | 2.881 | 40 | 41 |
| switch-b1 | mgmt | -0.119 | 2.881 | 48 | 41 |
| switch-b2 | ether1 | -0.119 | 2.881 | 50 | 42 |
| switch-b2 | ether2 | -0.119 | 2.881 | 6 | 7 |
| switch-b2 | ether3 | -0.119 | 2.881 | 2 | 2 |
| switch-b2 | ether4 | -0.119 | 2.881 | 3 | 3 |
| switch-b2 | host1 | -0.119 | 2.881 | 3 | 3 |
| switch-b2 | inter-pair | -0.119 | 2.881 | 2 | 2 |
| switch-b2 | mgmt | -0.119 | 2.881 | 49 | 41 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.880 | 6.881 | 31 | 29 |
| switch-a1 | ether2 | 2.880 | 6.881 | 11 | 10 |
| switch-a1 | ether3 | 2.880 | 6.881 | 80 | 81 |
| switch-a1 | ether4 | 2.880 | 6.881 | 81 | 80 |
| switch-a1 | host2 | 2.880 | 6.881 | 81 | 80 |
| switch-a1 | inter-pair | 2.880 | 6.881 | 80 | 81 |
| switch-a1 | mgmt | 2.880 | 6.881 | 31 | 29 |
| switch-a2 | ether1 | 2.880 | 6.881 | 29 | 28 |
| switch-a2 | ether2 | 2.880 | 6.881 | 8 | 9 |
| switch-a2 | ether3 | 2.880 | 6.881 | 4 | 4 |
| switch-a2 | ether4 | 2.880 | 6.881 | 4 | 4 |
| switch-a2 | host2 | 2.880 | 6.881 | 4 | 4 |
| switch-a2 | inter-pair | 2.880 | 6.881 | 4 | 4 |
| switch-a2 | mgmt | 2.880 | 6.881 | 29 | 28 |
| switch-b1 | ether1 | 2.881 | 6.881 | 30 | 28 |
| switch-b1 | ether2 | 2.881 | 6.881 | 10 | 9 |
| switch-b1 | ether3 | 2.881 | 6.881 | 81 | 80 |
| switch-b1 | ether4 | 2.881 | 6.881 | 80 | 81 |
| switch-b1 | host1 | 2.881 | 6.881 | 80 | 81 |
| switch-b1 | inter-pair | 2.881 | 6.881 | 81 | 80 |
| switch-b1 | mgmt | 2.881 | 6.881 | 30 | 28 |
| switch-b2 | ether1 | 2.881 | 6.882 | 31 | 31 |
| switch-b2 | ether2 | 2.881 | 6.882 | 9 | 10 |
| switch-b2 | ether3 | 2.881 | 6.882 | 4 | 4 |
| switch-b2 | ether4 | 2.881 | 6.882 | 4 | 4 |
| switch-b2 | host1 | 2.881 | 6.882 | 4 | 4 |
| switch-b2 | inter-pair | 2.881 | 6.882 | 4 | 4 |
| switch-b2 | mgmt | 2.881 | 6.882 | 31 | 31 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.881 | 37.883 | 304 | 269 |
| switch-a1 | ether2 | 6.881 | 37.883 | 89 | 85 |
| switch-a1 | ether3 | 6.881 | 37.883 | 630 | 628 |
| switch-a1 | ether4 | 6.881 | 37.883 | 633 | 626 |
| switch-a1 | bridge | 6.881 | 37.883 | 2 | 0 |
| switch-a1 | host2 | 6.881 | 37.883 | 633 | 626 |
| switch-a1 | inter-pair | 6.881 | 37.883 | 630 | 628 |
| switch-a1 | lo | 6.881 | 37.883 | 1 | 1 |
| switch-a1 | mgmt | 6.881 | 37.883 | 306 | 267 |
| switch-a2 | ether1 | 6.881 | 37.891 | 343 | 280 |
| switch-a2 | ether2 | 6.881 | 37.891 | 79 | 77 |
| switch-a2 | ether3 | 6.881 | 37.891 | 29 | 23 |
| switch-a2 | ether4 | 6.881 | 37.891 | 29 | 26 |
| switch-a2 | bridge | 6.881 | 37.891 | 8 | 0 |
| switch-a2 | host2 | 6.881 | 37.891 | 29 | 26 |
| switch-a2 | inter-pair | 6.881 | 37.891 | 29 | 23 |
| switch-a2 | lo | 6.881 | 37.891 | 1 | 1 |
| switch-a2 | mgmt | 6.881 | 37.891 | 316 | 263 |
| switch-b1 | ether1 | 6.881 | 37.884 | 309 | 268 |
| switch-b1 | ether2 | 6.881 | 37.884 | 82 | 86 |
| switch-b1 | ether3 | 6.881 | 37.884 | 628 | 630 |
| switch-b1 | ether4 | 6.881 | 37.884 | 633 | 626 |
| switch-b1 | host1 | 6.881 | 37.884 | 633 | 626 |
| switch-b1 | inter-pair | 6.881 | 37.884 | 628 | 630 |
| switch-b1 | lo | 6.881 | 37.884 | 1 | 1 |
| switch-b1 | mgmt | 6.881 | 37.884 | 311 | 266 |
| switch-b2 | ether1 | 6.882 | 37.887 | 298 | 270 |
| switch-b2 | ether2 | 6.882 | 37.887 | 86 | 82 |
| switch-b2 | ether3 | 6.882 | 37.887 | 34 | 40 |
| switch-b2 | ether4 | 6.882 | 37.887 | 41 | 30 |
| switch-b2 | host1 | 6.882 | 37.887 | 41 | 30 |
| switch-b2 | inter-pair | 6.882 | 37.887 | 34 | 40 |
| switch-b2 | lo | 6.882 | 37.887 | 1 | 1 |
| switch-b2 | mgmt | 6.882 | 37.887 | 300 | 268 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.883 | 40.884 | 24 | 21 |
| switch-a1 | ether2 | 37.883 | 40.884 | 11 | 12 |
| switch-a1 | ether3 | 37.883 | 40.884 | 61 | 65 |
| switch-a1 | ether4 | 37.883 | 40.884 | 64 | 61 |
| switch-a1 | host2 | 37.883 | 40.884 | 64 | 61 |
| switch-a1 | inter-pair | 37.883 | 40.884 | 61 | 65 |
| switch-a1 | mgmt | 37.883 | 40.884 | 24 | 21 |
| switch-a2 | ether1 | 37.891 | 40.891 | 29 | 21 |
| switch-a2 | ether2 | 37.891 | 40.891 | 12 | 11 |
| switch-a2 | ether3 | 37.891 | 40.891 | 4 | 8 |
| switch-a2 | ether4 | 37.891 | 40.891 | 7 | 3 |
| switch-a2 | host2 | 37.891 | 40.891 | 7 | 3 |
| switch-a2 | inter-pair | 37.891 | 40.891 | 4 | 8 |
| switch-a2 | mgmt | 37.891 | 40.891 | 29 | 21 |
| switch-b1 | ether1 | 37.884 | 40.885 | 24 | 20 |
| switch-b1 | ether2 | 37.884 | 40.885 | 12 | 12 |
| switch-b1 | ether3 | 37.884 | 40.885 | 65 | 61 |
| switch-b1 | ether4 | 37.884 | 40.885 | 65 | 61 |
| switch-b1 | host1 | 37.884 | 40.885 | 65 | 61 |
| switch-b1 | inter-pair | 37.884 | 40.885 | 65 | 61 |
| switch-b1 | lo | 37.884 | 40.885 | 1 | 1 |
| switch-b1 | mgmt | 37.884 | 40.885 | 26 | 22 |
| switch-b2 | ether1 | 37.887 | 40.887 | 24 | 23 |
| switch-b2 | ether2 | 37.887 | 40.887 | 12 | 12 |
| switch-b2 | ether3 | 37.887 | 40.887 | 8 | 2 |
| switch-b2 | ether4 | 37.887 | 40.887 | 7 | 3 |
| switch-b2 | host1 | 37.887 | 40.887 | 7 | 3 |
| switch-b2 | inter-pair | 37.887 | 40.887 | 8 | 2 |
| switch-b2 | lo | 37.887 | 40.887 | 1 | 1 |
| switch-b2 | mgmt | 37.887 | 40.887 | 26 | 25 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.0008 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00517 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.118 | 2.882 | 61 | 62 |
| host1 | eth2 | -0.118 | 2.882 | 3 | 3 |
| host2 | eth1 | -0.118 | 2.888 | 62 | 60 |
| host2 | eth2 | -0.118 | 2.888 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.882 | 6.882 | 81 | 79 |
| host1 | eth2 | 2.882 | 6.882 | 4 | 3 |
| host2 | eth1 | 2.888 | 6.888 | 80 | 81 |
| host2 | eth2 | 2.888 | 6.888 | 4 | 4 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.882 | 37.888 | 626 | 634 |
| host1 | eth2 | 6.882 | 37.888 | 30 | 42 |
| host2 | eth1 | 6.888 | 37.893 | 626 | 633 |
| host2 | eth2 | 6.888 | 37.893 | 33 | 39 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.888 | 40.888 | 61 | 66 |
| host1 | eth2 | 37.888 | 40.888 | 3 | 7 |
| host2 | eth1 | 37.893 | 40.893 | 61 | 64 |
| host2 | eth2 | 37.893 | 40.893 | 3 | 6 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.935 | test | reboot-a-secondary started in lab two-pair |
| -1.377 | state | lab state before the test, try 1: pass |
| -1.345 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.320 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.292 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.256 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.252 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.121 | state | All four switches run with spanning tree off. pass |
| -0.121 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.121 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.121 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.121 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | watching host bonds on host1, host2 |
| -0.120 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c6:31:03 |
| -0.118 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c6:31:03 |
| -0.118 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:9a:03 |
| -0.118 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:9a:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.849 | quiet window | clean |
| 3.849 | step | Baseline |
| 7.849 | step | Reboot switch-a2 |
| 7.946 | reboot | dispatching the reboot to switch-a2 |
| 7.990 | reboot | switch-a2 command returned: accepted |
| 8.881 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 9.889 | host2 eth2 | eligible yes → no |
| 13.889 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:07:9a:03 → 52:54:00:46:e2:03 |
| 14.311 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 14.311 | switch-a1 log | bridge,warning "bridge" peer link down |
| 14.889 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 14.889 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:46:e2:03 → 52:54:00:07:9a:03 |
| 15.325 | switch-a2 log | interface,info lo link up |
| 15.325 | switch-a2 log | interface,info mgmt link up |
| 15.325 | switch-a2 log | interface,info inter-pair link up |
| 15.325 | switch-a2 log | interface,info host2 link up |
| 15.325 | switch-a2 log | interface,info inter-pair link down |
| 15.325 | switch-a2 log | interface,info inter-pair link up |
| 15.325 | switch-a2 log | interface,info host2 link down |
| 15.325 | switch-a2 log | interface,info host2 link up |
| 16.348 | recovery | full lab state after reboot of switch-a2: fail |
| 16.889 | host2 eth2 | eligible no → yes |
| 22.507 | recovery | full lab state after reboot of switch-a2: pass |
| 38.507 | step | Reboot recovery |
| 41.507 | state | MLAG-state sampling stopped |
| 41.508 | state | host-bond sampling stopped |
| 41.508 | steps | last step ended |
| 43.271 | state | check after the steps: pass |
| 43.271 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.271 | state | All four switches run with spanning tree off. pass |
| 43.271 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.271 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.271 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.272 | streams | measurement ended; captures wait for final replies |
| 43.781 | stopped | captures and streams stopped |
| 43.822 | switch-a1 log | script,info networka reboot-a-secondary end |
| 43.846 | switch-a2 log | script,info networka reboot-a-secondary end |
| 43.882 | switch-b1 log | script,info networka reboot-a-secondary end |
| 43.916 | switch-b2 log | script,info networka reboot-a-secondary end |
| 43.922 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
