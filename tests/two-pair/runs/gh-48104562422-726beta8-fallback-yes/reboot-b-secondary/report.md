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

- Uptime before dispatch was 205 s. The switch reported 4 s at +7.17214 s.
- Full lab state was pass at +14.5634 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00021 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00094 s.
- switch-b2 · 38 samples, 2 unreachable, longest interval 5.00877 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: none; first unreachable sample: switch-b2 at 8.888 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.114 | 2.886 | 22 | 21 |
| switch-a1 | ether2 | -0.114 | 2.886 | 6 | 6 |
| switch-a1 | ether3 | -0.114 | 2.886 | 47 | 47 |
| switch-a1 | ether4 | -0.114 | 2.886 | 46 | 47 |
| switch-a1 | host2 | -0.114 | 2.886 | 46 | 47 |
| switch-a1 | inter-pair | -0.114 | 2.886 | 47 | 47 |
| switch-a1 | mgmt | -0.114 | 2.886 | 21 | 20 |
| switch-a2 | ether1 | -0.114 | 2.886 | 22 | 19 |
| switch-a2 | ether2 | -0.114 | 2.886 | 6 | 6 |
| switch-a2 | ether3 | -0.114 | 2.886 | 3 | 3 |
| switch-a2 | ether4 | -0.114 | 2.886 | 3 | 3 |
| switch-a2 | host2 | -0.114 | 2.886 | 3 | 3 |
| switch-a2 | inter-pair | -0.114 | 2.886 | 3 | 3 |
| switch-a2 | mgmt | -0.114 | 2.886 | 21 | 18 |
| switch-b1 | ether1 | -0.114 | 2.887 | 22 | 21 |
| switch-b1 | ether2 | -0.114 | 2.887 | 7 | 7 |
| switch-b1 | ether3 | -0.114 | 2.887 | 51 | 51 |
| switch-b1 | ether4 | -0.114 | 2.887 | 51 | 51 |
| switch-b1 | host1 | -0.114 | 2.887 | 51 | 51 |
| switch-b1 | inter-pair | -0.114 | 2.887 | 51 | 51 |
| switch-b1 | mgmt | -0.114 | 2.887 | 22 | 21 |
| switch-b2 | ether1 | -0.113 | 2.887 | 40 | 37 |
| switch-b2 | ether2 | -0.113 | 2.887 | 7 | 7 |
| switch-b2 | ether3 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | ether4 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | host1 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | inter-pair | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | mgmt | -0.113 | 2.887 | 39 | 36 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.886 | 6.887 | 29 | 25 |
| switch-a1 | ether2 | 2.886 | 6.887 | 9 | 13 |
| switch-a1 | ether3 | 2.886 | 6.887 | 79 | 80 |
| switch-a1 | ether4 | 2.886 | 6.887 | 80 | 80 |
| switch-a1 | host2 | 2.886 | 6.887 | 80 | 80 |
| switch-a1 | inter-pair | 2.886 | 6.887 | 79 | 80 |
| switch-a1 | mgmt | 2.886 | 6.887 | 29 | 25 |
| switch-a2 | ether1 | 2.886 | 6.887 | 30 | 30 |
| switch-a2 | ether2 | 2.886 | 6.887 | 13 | 9 |
| switch-a2 | ether3 | 2.886 | 6.887 | 3 | 9 |
| switch-a2 | ether4 | 2.886 | 6.887 | 7 | 4 |
| switch-a2 | host2 | 2.886 | 6.887 | 7 | 4 |
| switch-a2 | inter-pair | 2.886 | 6.887 | 3 | 9 |
| switch-a2 | mgmt | 2.886 | 6.887 | 30 | 30 |
| switch-b1 | ether1 | 2.887 | 6.887 | 29 | 26 |
| switch-b1 | ether2 | 2.887 | 6.887 | 10 | 15 |
| switch-b1 | ether3 | 2.887 | 6.887 | 80 | 79 |
| switch-b1 | ether4 | 2.887 | 6.887 | 80 | 80 |
| switch-b1 | host1 | 2.887 | 6.887 | 80 | 80 |
| switch-b1 | inter-pair | 2.887 | 6.887 | 80 | 79 |
| switch-b1 | mgmt | 2.887 | 6.887 | 29 | 26 |
| switch-b2 | ether1 | 2.887 | 6.888 | 29 | 29 |
| switch-b2 | ether2 | 2.887 | 6.888 | 13 | 8 |
| switch-b2 | ether3 | 2.887 | 6.888 | 8 | 3 |
| switch-b2 | ether4 | 2.887 | 6.888 | 9 | 4 |
| switch-b2 | host1 | 2.887 | 6.888 | 9 | 4 |
| switch-b2 | inter-pair | 2.887 | 6.888 | 8 | 3 |
| switch-b2 | lo | 2.887 | 6.888 | 1 | 1 |
| switch-b2 | mgmt | 2.887 | 6.888 | 31 | 31 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.887 | 37.890 | 302 | 255 |
| switch-a1 | ether2 | 6.887 | 37.890 | 81 | 85 |
| switch-a1 | ether3 | 6.887 | 37.890 | 631 | 632 |
| switch-a1 | ether4 | 6.887 | 37.890 | 635 | 628 |
| switch-a1 | host2 | 6.887 | 37.890 | 635 | 628 |
| switch-a1 | inter-pair | 6.887 | 37.890 | 631 | 632 |
| switch-a1 | lo | 6.887 | 37.890 | 1 | 1 |
| switch-a1 | mgmt | 6.887 | 37.890 | 304 | 254 |
| switch-a2 | ether1 | 6.887 | 37.890 | 304 | 262 |
| switch-a2 | ether2 | 6.887 | 37.890 | 90 | 81 |
| switch-a2 | ether3 | 6.887 | 37.890 | 39 | 32 |
| switch-a2 | ether4 | 6.887 | 37.890 | 46 | 30 |
| switch-a2 | host2 | 6.887 | 37.890 | 46 | 30 |
| switch-a2 | inter-pair | 6.887 | 37.890 | 39 | 32 |
| switch-a2 | lo | 6.887 | 37.890 | 2 | 2 |
| switch-a2 | mgmt | 6.887 | 37.890 | 308 | 264 |
| switch-b1 | ether1 | 6.887 | 37.891 | 294 | 259 |
| switch-b1 | ether2 | 6.887 | 37.891 | 87 | 88 |
| switch-b1 | ether3 | 6.887 | 37.891 | 630 | 629 |
| switch-b1 | ether4 | 6.887 | 37.891 | 634 | 626 |
| switch-b1 | bridge | 6.887 | 37.891 | 2 | 0 |
| switch-b1 | host1 | 6.887 | 37.891 | 634 | 626 |
| switch-b1 | inter-pair | 6.887 | 37.891 | 630 | 629 |
| switch-b1 | lo | 6.887 | 37.891 | 1 | 1 |
| switch-b1 | mgmt | 6.887 | 37.891 | 296 | 258 |
| switch-b2 | ether1 | 6.888 | 37.899 | 335 | 279 |
| switch-b2 | ether2 | 6.888 | 37.899 | 85 | 78 |
| switch-b2 | ether3 | 6.888 | 37.899 | 28 | 32 |
| switch-b2 | ether4 | 6.888 | 37.899 | 35 | 24 |
| switch-b2 | bridge | 6.888 | 37.899 | 7 | 0 |
| switch-b2 | host1 | 6.888 | 37.899 | 35 | 24 |
| switch-b2 | inter-pair | 6.888 | 37.899 | 28 | 32 |
| switch-b2 | lo | 6.888 | 37.899 | 1 | 1 |
| switch-b2 | mgmt | 6.888 | 37.899 | 307 | 261 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.890 | 40.890 | 24 | 20 |
| switch-a1 | ether2 | 37.890 | 40.890 | 8 | 13 |
| switch-a1 | ether3 | 37.890 | 40.890 | 59 | 59 |
| switch-a1 | ether4 | 37.890 | 40.890 | 59 | 59 |
| switch-a1 | host2 | 37.890 | 40.890 | 59 | 59 |
| switch-a1 | inter-pair | 37.890 | 40.890 | 59 | 59 |
| switch-a1 | mgmt | 37.890 | 40.890 | 24 | 20 |
| switch-a2 | ether1 | 37.890 | 40.890 | 23 | 22 |
| switch-a2 | ether2 | 37.890 | 40.890 | 8 | 8 |
| switch-a2 | ether3 | 37.890 | 40.890 | 2 | 5 |
| switch-a2 | ether4 | 37.890 | 40.890 | 3 | 2 |
| switch-a2 | host2 | 37.890 | 40.890 | 3 | 2 |
| switch-a2 | inter-pair | 37.890 | 40.890 | 2 | 5 |
| switch-a2 | mgmt | 37.890 | 40.890 | 23 | 22 |
| switch-b1 | ether1 | 37.891 | 40.891 | 24 | 22 |
| switch-b1 | ether2 | 37.891 | 40.891 | 8 | 8 |
| switch-b1 | ether3 | 37.891 | 40.891 | 61 | 61 |
| switch-b1 | ether4 | 37.891 | 40.891 | 61 | 60 |
| switch-b1 | host1 | 37.891 | 40.891 | 61 | 60 |
| switch-b1 | inter-pair | 37.891 | 40.891 | 61 | 61 |
| switch-b1 | mgmt | 37.891 | 40.891 | 24 | 22 |
| switch-b2 | ether1 | 37.899 | 40.899 | 27 | 20 |
| switch-b2 | ether2 | 37.899 | 40.899 | 8 | 8 |
| switch-b2 | ether3 | 37.899 | 40.899 | 6 | 3 |
| switch-b2 | ether4 | 37.899 | 40.899 | 3 | 3 |
| switch-b2 | host1 | 37.899 | 40.899 | 3 | 3 |
| switch-b2 | inter-pair | 37.899 | 40.899 | 6 | 3 |
| switch-b2 | mgmt | 37.899 | 40.899 | 27 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00046 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00148 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.113 | 2.888 | 61 | 61 |
| host1 | eth2 | -0.113 | 2.888 | 3 | 3 |
| host2 | eth1 | -0.113 | 2.889 | 61 | 61 |
| host2 | eth2 | -0.113 | 2.889 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.888 | 6.888 | 80 | 79 |
| host1 | eth2 | 2.888 | 6.888 | 4 | 8 |
| host2 | eth1 | 2.889 | 6.889 | 80 | 80 |
| host2 | eth2 | 2.889 | 6.889 | 3 | 8 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.888 | 37.892 | 626 | 634 |
| host1 | eth2 | 6.888 | 37.892 | 32 | 42 |
| host2 | eth1 | 6.889 | 37.895 | 626 | 633 |
| host2 | eth2 | 6.889 | 37.895 | 30 | 46 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.892 | 40.893 | 61 | 61 |
| host1 | eth2 | 37.892 | 40.893 | 3 | 2 |
| host2 | eth1 | 37.895 | 40.896 | 60 | 60 |
| host2 | eth2 | 37.895 | 40.896 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.977 | test | reboot-b-secondary started in lab two-pair |
| -1.439 | state | lab state before the test, try 1: pass |
| -1.410 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.368 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.329 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.290 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.288 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.115 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | watching host bonds on host1, host2 |
| -0.114 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.113 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:47:03 |
| -0.113 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d1:47:03 |
| -0.113 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:45:25:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:45:25:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.870 | quiet window | clean |
| 3.870 | step | Baseline |
| 7.870 | step | Reboot switch-b2 |
| 7.956 | reboot | dispatching the reboot to switch-b2 |
| 7.999 | reboot | switch-b2 command returned: accepted |
| 8.888 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 11.889 | host1 eth2 | eligible yes → no |
| 14.526 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 14.526 | switch-b1 log | bridge,warning "bridge" peer link down |
| 14.897 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.359 | recovery | full lab state after reboot of switch-b2: fail |
| 17.890 | host1 eth2 | eligible no → yes |
| 22.519 | recovery | full lab state after reboot of switch-b2: pass |
| 38.519 | step | Reboot recovery |
| 41.520 | state | MLAG-state sampling stopped |
| 41.520 | state | host-bond sampling stopped |
| 41.521 | steps | last step ended |
| 43.275 | state | check after the steps: pass |
| 43.275 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.275 | state | All four switches run with spanning tree off. pass |
| 43.275 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.275 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.275 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.275 | streams | measurement ended; captures wait for final replies |
| 43.783 | stopped | captures and streams stopped |
| 43.820 | switch-a1 log | script,info networka reboot-b-secondary end |
| 43.847 | switch-a2 log | script,info networka reboot-b-secondary end |
| 43.875 | switch-b1 log | script,info networka reboot-b-secondary end |
| 43.901 | switch-b2 log | script,info networka reboot-b-secondary end |
| 43.902 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
