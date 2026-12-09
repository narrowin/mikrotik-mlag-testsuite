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

- Uptime before dispatch was 102 s. The switch reported 4 s at +7.16123 s.
- Full lab state was pass at +14.5198 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.0002 s.
- switch-a2 · 38 samples, 2 unreachable, longest interval 5.00718 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00019 s.
- switch-b2 · 42 samples, 0 unreachable, longest interval 1.00156 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: none; first unreachable sample: switch-a2 at 8.882 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.119 | 2.881 | 23 | 19 |
| switch-a1 | ether2 | -0.119 | 2.881 | 8 | 8 |
| switch-a1 | ether3 | -0.119 | 2.881 | 43 | 42 |
| switch-a1 | ether4 | -0.119 | 2.881 | 43 | 42 |
| switch-a1 | host2 | -0.119 | 2.881 | 43 | 42 |
| switch-a1 | inter-pair | -0.119 | 2.881 | 43 | 42 |
| switch-a1 | mgmt | -0.119 | 2.881 | 23 | 19 |
| switch-a2 | ether1 | -0.119 | 2.881 | 21 | 19 |
| switch-a2 | ether2 | -0.119 | 2.881 | 8 | 8 |
| switch-a2 | ether3 | -0.119 | 2.881 | 3 | 3 |
| switch-a2 | ether4 | -0.119 | 2.881 | 3 | 3 |
| switch-a2 | host2 | -0.119 | 2.881 | 3 | 3 |
| switch-a2 | inter-pair | -0.119 | 2.881 | 3 | 3 |
| switch-a2 | mgmt | -0.119 | 2.881 | 20 | 18 |
| switch-b1 | ether1 | -0.119 | 2.882 | 24 | 17 |
| switch-b1 | ether2 | -0.119 | 2.882 | 6 | 6 |
| switch-b1 | ether3 | -0.119 | 2.882 | 58 | 59 |
| switch-b1 | ether4 | -0.119 | 2.882 | 59 | 59 |
| switch-b1 | host1 | -0.119 | 2.882 | 59 | 59 |
| switch-b1 | inter-pair | -0.119 | 2.882 | 58 | 59 |
| switch-b1 | mgmt | -0.119 | 2.882 | 23 | 16 |
| switch-b2 | ether1 | -0.118 | 2.882 | 24 | 23 |
| switch-b2 | ether2 | -0.118 | 2.882 | 6 | 6 |
| switch-b2 | ether3 | -0.118 | 2.882 | 3 | 3 |
| switch-b2 | ether4 | -0.118 | 2.882 | 3 | 3 |
| switch-b2 | host1 | -0.118 | 2.882 | 3 | 3 |
| switch-b2 | inter-pair | -0.118 | 2.882 | 3 | 3 |
| switch-b2 | mgmt | -0.118 | 2.882 | 23 | 22 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.881 | 6.881 | 31 | 30 |
| switch-a1 | ether2 | 2.881 | 6.881 | 8 | 8 |
| switch-a1 | ether3 | 2.881 | 6.881 | 80 | 80 |
| switch-a1 | ether4 | 2.881 | 6.881 | 80 | 80 |
| switch-a1 | host2 | 2.881 | 6.881 | 80 | 80 |
| switch-a1 | inter-pair | 2.881 | 6.881 | 80 | 80 |
| switch-a1 | mgmt | 2.881 | 6.881 | 31 | 30 |
| switch-a2 | ether1 | 2.881 | 6.882 | 28 | 28 |
| switch-a2 | ether2 | 2.881 | 6.882 | 8 | 8 |
| switch-a2 | ether3 | 2.881 | 6.882 | 3 | 4 |
| switch-a2 | ether4 | 2.881 | 6.882 | 3 | 4 |
| switch-a2 | host2 | 2.881 | 6.882 | 3 | 4 |
| switch-a2 | inter-pair | 2.881 | 6.882 | 3 | 4 |
| switch-a2 | mgmt | 2.881 | 6.882 | 28 | 28 |
| switch-b1 | ether1 | 2.882 | 6.882 | 29 | 28 |
| switch-b1 | ether2 | 2.882 | 6.882 | 10 | 10 |
| switch-b1 | ether3 | 2.882 | 6.882 | 80 | 80 |
| switch-b1 | ether4 | 2.882 | 6.882 | 80 | 80 |
| switch-b1 | host1 | 2.882 | 6.882 | 80 | 80 |
| switch-b1 | inter-pair | 2.882 | 6.882 | 80 | 80 |
| switch-b1 | mgmt | 2.882 | 6.882 | 29 | 28 |
| switch-b2 | ether1 | 2.882 | 6.883 | 30 | 29 |
| switch-b2 | ether2 | 2.882 | 6.883 | 10 | 10 |
| switch-b2 | ether3 | 2.882 | 6.883 | 4 | 3 |
| switch-b2 | ether4 | 2.882 | 6.883 | 3 | 4 |
| switch-b2 | host1 | 2.882 | 6.883 | 3 | 4 |
| switch-b2 | inter-pair | 2.882 | 6.883 | 4 | 3 |
| switch-b2 | mgmt | 2.882 | 6.883 | 30 | 29 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.881 | 37.884 | 300 | 260 |
| switch-a1 | ether2 | 6.881 | 37.884 | 91 | 83 |
| switch-a1 | ether3 | 6.881 | 37.884 | 630 | 629 |
| switch-a1 | ether4 | 6.881 | 37.884 | 634 | 627 |
| switch-a1 | bridge | 6.881 | 37.884 | 2 | 0 |
| switch-a1 | host2 | 6.881 | 37.884 | 634 | 627 |
| switch-a1 | inter-pair | 6.881 | 37.884 | 630 | 629 |
| switch-a1 | lo | 6.881 | 37.884 | 1 | 1 |
| switch-a1 | mgmt | 6.881 | 37.884 | 301 | 257 |
| switch-a2 | ether1 | 6.882 | 37.891 | 349 | 286 |
| switch-a2 | ether2 | 6.882 | 37.891 | 79 | 77 |
| switch-a2 | ether3 | 6.882 | 37.891 | 29 | 26 |
| switch-a2 | ether4 | 6.882 | 37.891 | 29 | 26 |
| switch-a2 | bridge | 6.882 | 37.891 | 9 | 0 |
| switch-a2 | host2 | 6.882 | 37.891 | 29 | 26 |
| switch-a2 | inter-pair | 6.882 | 37.891 | 29 | 26 |
| switch-a2 | lo | 6.882 | 37.891 | 1 | 1 |
| switch-a2 | mgmt | 6.882 | 37.891 | 322 | 267 |
| switch-b1 | ether1 | 6.882 | 37.885 | 301 | 265 |
| switch-b1 | ether2 | 6.882 | 37.885 | 84 | 81 |
| switch-b1 | ether3 | 6.882 | 37.885 | 629 | 630 |
| switch-b1 | ether4 | 6.882 | 37.885 | 634 | 627 |
| switch-b1 | host1 | 6.882 | 37.885 | 634 | 627 |
| switch-b1 | inter-pair | 6.882 | 37.885 | 629 | 630 |
| switch-b1 | lo | 6.882 | 37.885 | 1 | 1 |
| switch-b1 | mgmt | 6.882 | 37.885 | 303 | 263 |
| switch-b2 | ether1 | 6.883 | 37.889 | 298 | 271 |
| switch-b2 | ether2 | 6.883 | 37.889 | 81 | 84 |
| switch-b2 | ether3 | 6.883 | 37.889 | 31 | 34 |
| switch-b2 | ether4 | 6.883 | 37.889 | 37 | 30 |
| switch-b2 | host1 | 6.883 | 37.889 | 37 | 30 |
| switch-b2 | inter-pair | 6.883 | 37.889 | 31 | 34 |
| switch-b2 | lo | 6.883 | 37.889 | 1 | 1 |
| switch-b2 | mgmt | 6.883 | 37.889 | 300 | 269 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.884 | 40.885 | 23 | 19 |
| switch-a1 | ether2 | 37.884 | 40.885 | 8 | 8 |
| switch-a1 | ether3 | 37.884 | 40.885 | 61 | 61 |
| switch-a1 | ether4 | 37.884 | 40.885 | 61 | 61 |
| switch-a1 | host2 | 37.884 | 40.885 | 61 | 61 |
| switch-a1 | inter-pair | 37.884 | 40.885 | 61 | 61 |
| switch-a1 | mgmt | 37.884 | 40.885 | 23 | 19 |
| switch-a2 | ether1 | 37.891 | 40.892 | 27 | 21 |
| switch-a2 | ether2 | 37.891 | 40.892 | 8 | 8 |
| switch-a2 | ether3 | 37.891 | 40.892 | 3 | 2 |
| switch-a2 | ether4 | 37.891 | 40.892 | 3 | 3 |
| switch-a2 | host2 | 37.891 | 40.892 | 3 | 3 |
| switch-a2 | inter-pair | 37.891 | 40.892 | 3 | 2 |
| switch-a2 | mgmt | 37.891 | 40.892 | 27 | 21 |
| switch-b1 | ether1 | 37.885 | 40.885 | 23 | 20 |
| switch-b1 | ether2 | 37.885 | 40.885 | 8 | 8 |
| switch-b1 | ether3 | 37.885 | 40.885 | 61 | 61 |
| switch-b1 | ether4 | 37.885 | 40.885 | 60 | 61 |
| switch-b1 | host1 | 37.885 | 40.885 | 60 | 61 |
| switch-b1 | inter-pair | 37.885 | 40.885 | 61 | 61 |
| switch-b1 | mgmt | 37.885 | 40.885 | 23 | 20 |
| switch-b2 | ether1 | 37.889 | 40.889 | 22 | 20 |
| switch-b2 | ether2 | 37.889 | 40.889 | 8 | 8 |
| switch-b2 | ether3 | 37.889 | 40.889 | 3 | 2 |
| switch-b2 | ether4 | 37.889 | 40.889 | 3 | 3 |
| switch-b2 | host1 | 37.889 | 40.889 | 3 | 3 |
| switch-b2 | inter-pair | 37.889 | 40.889 | 3 | 2 |
| switch-b2 | mgmt | 37.889 | 40.889 | 22 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00071 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00107 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.118 | 2.883 | 61 | 61 |
| host1 | eth2 | -0.118 | 2.883 | 3 | 3 |
| host2 | eth1 | -0.117 | 2.883 | 61 | 61 |
| host2 | eth2 | -0.117 | 2.883 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.883 | 6.883 | 80 | 80 |
| host1 | eth2 | 2.883 | 6.883 | 4 | 4 |
| host2 | eth1 | 2.883 | 6.883 | 80 | 80 |
| host2 | eth2 | 2.883 | 6.883 | 4 | 3 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.883 | 37.887 | 627 | 634 |
| host1 | eth2 | 6.883 | 37.887 | 30 | 36 |
| host2 | eth1 | 6.883 | 37.888 | 627 | 634 |
| host2 | eth2 | 6.883 | 37.888 | 33 | 36 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.887 | 40.887 | 61 | 60 |
| host1 | eth2 | 37.887 | 40.887 | 3 | 3 |
| host2 | eth1 | 37.888 | 40.888 | 61 | 61 |
| host2 | eth2 | 37.888 | 40.888 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.964 | test | reboot-a-secondary started in lab two-pair |
| -1.442 | state | lab state before the test, try 1: pass |
| -1.403 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.356 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.302 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.259 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.255 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.120 | state | All four switches run with spanning tree off. pass |
| -0.120 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.120 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | watching host bonds on host1, host2 |
| -0.119 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:8f:85:03 |
| -0.118 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:8f:85:03 |
| -0.118 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.117 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:3e:03 |
| -0.117 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:96:3e:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.859 | quiet window | clean |
| 3.859 | step | Baseline |
| 7.859 | step | Reboot switch-a2 |
| 7.955 | reboot | dispatching the reboot to switch-a2 |
| 7.998 | reboot | switch-a2 command returned: accepted |
| 8.882 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.885 | host2 eth2 | eligible yes → no |
| 13.885 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:96:3e:03 → 52:54:00:71:52:03 |
| 14.064 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 14.064 | switch-a1 log | bridge,warning "bridge" peer link down |
| 14.885 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:71:52:03 → 52:54:00:96:3e:03 |
| 14.889 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.073 | switch-a2 log | interface,info lo link up |
| 15.073 | switch-a2 log | interface,info mgmt link up |
| 15.073 | switch-a2 log | interface,info inter-pair link up |
| 15.073 | switch-a2 log | interface,info host2 link up |
| 15.073 | switch-a2 log | interface,info inter-pair link down |
| 15.073 | switch-a2 log | interface,info inter-pair link up |
| 15.073 | switch-a2 log | interface,info host2 link down |
| 15.073 | switch-a2 log | interface,info host2 link up |
| 15.885 | host2 eth2 | eligible no → yes |
| 16.329 | recovery | full lab state after reboot of switch-a2: fail |
| 22.474 | recovery | full lab state after reboot of switch-a2: pass |
| 38.475 | step | Reboot recovery |
| 41.475 | state | MLAG-state sampling stopped |
| 41.476 | state | host-bond sampling stopped |
| 41.476 | steps | last step ended |
| 43.190 | state | check after the steps: pass |
| 43.190 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.190 | state | All four switches run with spanning tree off. pass |
| 43.190 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.190 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.190 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.190 | streams | measurement ended; captures wait for final replies |
| 43.703 | stopped | captures and streams stopped |
| 43.738 | switch-a1 log | script,info networka reboot-a-secondary end |
| 43.767 | switch-a2 log | script,info networka reboot-a-secondary end |
| 43.802 | switch-b1 log | script,info networka reboot-a-secondary end |
| 43.833 | switch-b2 log | script,info networka reboot-a-secondary end |
| 43.835 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
