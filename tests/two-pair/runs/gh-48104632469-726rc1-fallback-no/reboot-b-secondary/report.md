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

- Uptime before dispatch was 224 s. The switch reported 4 s at +7.13801 s.
- Full lab state was pass at +20.7043 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00036 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00026 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00045 s.
- switch-b2 · 44 samples, 2 unreachable, longest interval 5.00974 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.886 s; first unreachable sample: switch-b2 at 8.887 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.116 | 2.885 | 23 | 22 |
| switch-a1 | ether2 | -0.116 | 2.885 | 7 | 7 |
| switch-a1 | ether3 | -0.116 | 2.885 | 47 | 46 |
| switch-a1 | ether4 | -0.116 | 2.885 | 46 | 47 |
| switch-a1 | host2 | -0.116 | 2.885 | 46 | 47 |
| switch-a1 | inter-pair | -0.116 | 2.885 | 47 | 46 |
| switch-a1 | mgmt | -0.116 | 2.885 | 22 | 21 |
| switch-a2 | ether1 | -0.115 | 2.885 | 25 | 23 |
| switch-a2 | ether2 | -0.115 | 2.885 | 7 | 7 |
| switch-a2 | ether3 | -0.115 | 2.885 | 2 | 3 |
| switch-a2 | ether4 | -0.115 | 2.885 | 2 | 2 |
| switch-a2 | host2 | -0.115 | 2.885 | 2 | 2 |
| switch-a2 | inter-pair | -0.115 | 2.885 | 2 | 3 |
| switch-a2 | mgmt | -0.115 | 2.885 | 24 | 22 |
| switch-b1 | ether1 | -0.115 | 2.885 | 49 | 40 |
| switch-b1 | ether2 | -0.115 | 2.885 | 8 | 8 |
| switch-b1 | ether3 | -0.115 | 2.885 | 43 | 43 |
| switch-b1 | ether4 | -0.115 | 2.885 | 43 | 43 |
| switch-b1 | host1 | -0.115 | 2.885 | 43 | 43 |
| switch-b1 | inter-pair | -0.115 | 2.885 | 43 | 43 |
| switch-b1 | mgmt | -0.115 | 2.885 | 49 | 40 |
| switch-b2 | ether1 | -0.114 | 2.886 | 22 | 20 |
| switch-b2 | ether2 | -0.114 | 2.886 | 8 | 8 |
| switch-b2 | ether3 | -0.114 | 2.886 | 3 | 2 |
| switch-b2 | ether4 | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | host1 | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | inter-pair | -0.114 | 2.886 | 3 | 2 |
| switch-b2 | mgmt | -0.114 | 2.886 | 21 | 19 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.885 | 30 | 28 |
| switch-a1 | ether2 | 2.885 | 6.885 | 9 | 9 |
| switch-a1 | ether3 | 2.885 | 6.885 | 80 | 80 |
| switch-a1 | ether4 | 2.885 | 6.885 | 80 | 80 |
| switch-a1 | host2 | 2.885 | 6.885 | 80 | 80 |
| switch-a1 | inter-pair | 2.885 | 6.885 | 80 | 80 |
| switch-a1 | mgmt | 2.885 | 6.885 | 30 | 28 |
| switch-a2 | ether1 | 2.885 | 6.885 | 29 | 27 |
| switch-a2 | ether2 | 2.885 | 6.885 | 9 | 9 |
| switch-a2 | ether3 | 2.885 | 6.885 | 4 | 3 |
| switch-a2 | ether4 | 2.885 | 6.885 | 4 | 4 |
| switch-a2 | host2 | 2.885 | 6.885 | 4 | 4 |
| switch-a2 | inter-pair | 2.885 | 6.885 | 4 | 3 |
| switch-a2 | mgmt | 2.885 | 6.885 | 29 | 27 |
| switch-b1 | ether1 | 2.885 | 6.886 | 30 | 28 |
| switch-b1 | ether2 | 2.885 | 6.886 | 10 | 10 |
| switch-b1 | ether3 | 2.885 | 6.886 | 80 | 79 |
| switch-b1 | ether4 | 2.885 | 6.886 | 80 | 80 |
| switch-b1 | host1 | 2.885 | 6.886 | 80 | 80 |
| switch-b1 | inter-pair | 2.885 | 6.886 | 80 | 79 |
| switch-b1 | mgmt | 2.885 | 6.886 | 30 | 28 |
| switch-b2 | ether1 | 2.886 | 6.887 | 28 | 27 |
| switch-b2 | ether2 | 2.886 | 6.887 | 10 | 10 |
| switch-b2 | ether3 | 2.886 | 6.887 | 3 | 4 |
| switch-b2 | ether4 | 2.886 | 6.887 | 4 | 4 |
| switch-b2 | host1 | 2.886 | 6.887 | 4 | 4 |
| switch-b2 | inter-pair | 2.886 | 6.887 | 3 | 4 |
| switch-b2 | mgmt | 2.886 | 6.887 | 28 | 27 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 43.889 | 377 | 320 |
| switch-a1 | ether2 | 6.885 | 43.889 | 99 | 103 |
| switch-a1 | ether3 | 6.885 | 43.889 | 750 | 751 |
| switch-a1 | ether4 | 6.885 | 43.889 | 755 | 748 |
| switch-a1 | host2 | 6.885 | 43.889 | 755 | 748 |
| switch-a1 | inter-pair | 6.885 | 43.889 | 750 | 751 |
| switch-a1 | lo | 6.885 | 43.889 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 43.889 | 379 | 319 |
| switch-a2 | ether1 | 6.885 | 43.889 | 374 | 329 |
| switch-a2 | ether2 | 6.885 | 43.889 | 103 | 99 |
| switch-a2 | ether3 | 6.885 | 43.889 | 39 | 43 |
| switch-a2 | ether4 | 6.885 | 43.889 | 46 | 36 |
| switch-a2 | host2 | 6.885 | 43.889 | 46 | 36 |
| switch-a2 | inter-pair | 6.885 | 43.889 | 39 | 43 |
| switch-a2 | lo | 6.885 | 43.889 | 1 | 1 |
| switch-a2 | mgmt | 6.885 | 43.889 | 376 | 327 |
| switch-b1 | ether1 | 6.886 | 43.890 | 369 | 312 |
| switch-b1 | ether2 | 6.886 | 43.890 | 67 | 75 |
| switch-b1 | ether3 | 6.886 | 43.890 | 750 | 751 |
| switch-b1 | ether4 | 6.886 | 43.890 | 754 | 747 |
| switch-b1 | bridge | 6.886 | 43.890 | 4 | 0 |
| switch-b1 | host1 | 6.886 | 43.890 | 754 | 747 |
| switch-b1 | inter-pair | 6.886 | 43.890 | 750 | 751 |
| switch-b1 | lo | 6.886 | 43.890 | 1 | 1 |
| switch-b1 | mgmt | 6.886 | 43.890 | 371 | 311 |
| switch-b2 | ether1 | 6.887 | 43.901 | 418 | 338 |
| switch-b2 | ether2 | 6.887 | 43.901 | 75 | 66 |
| switch-b2 | ether3 | 6.887 | 43.901 | 42 | 32 |
| switch-b2 | ether4 | 6.887 | 43.901 | 39 | 30 |
| switch-b2 | bridge | 6.887 | 43.901 | 9 | 0 |
| switch-b2 | host1 | 6.887 | 43.901 | 39 | 30 |
| switch-b2 | inter-pair | 6.887 | 43.901 | 42 | 32 |
| switch-b2 | lo | 6.887 | 43.901 | 2 | 2 |
| switch-b2 | mgmt | 6.887 | 43.901 | 391 | 319 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.889 | 46.889 | 24 | 22 |
| switch-a1 | ether2 | 43.889 | 46.889 | 10 | 10 |
| switch-a1 | ether3 | 43.889 | 46.889 | 61 | 65 |
| switch-a1 | ether4 | 43.889 | 46.889 | 64 | 61 |
| switch-a1 | host2 | 43.889 | 46.889 | 64 | 61 |
| switch-a1 | inter-pair | 43.889 | 46.889 | 61 | 65 |
| switch-a1 | mgmt | 43.889 | 46.889 | 24 | 22 |
| switch-a2 | ether1 | 43.889 | 46.890 | 24 | 22 |
| switch-a2 | ether2 | 43.889 | 46.890 | 10 | 10 |
| switch-a2 | ether3 | 43.889 | 46.890 | 3 | 7 |
| switch-a2 | ether4 | 43.889 | 46.890 | 7 | 3 |
| switch-a2 | host2 | 43.889 | 46.890 | 7 | 3 |
| switch-a2 | inter-pair | 43.889 | 46.890 | 3 | 7 |
| switch-a2 | mgmt | 43.889 | 46.890 | 24 | 22 |
| switch-b1 | ether1 | 43.890 | 46.890 | 24 | 21 |
| switch-b1 | ether2 | 43.890 | 46.890 | 8 | 13 |
| switch-b1 | ether3 | 43.890 | 46.890 | 61 | 61 |
| switch-b1 | ether4 | 43.890 | 46.890 | 61 | 61 |
| switch-b1 | host1 | 43.890 | 46.890 | 61 | 61 |
| switch-b1 | inter-pair | 43.890 | 46.890 | 61 | 61 |
| switch-b1 | mgmt | 43.890 | 46.890 | 24 | 21 |
| switch-b2 | ether1 | 43.901 | 46.901 | 24 | 23 |
| switch-b2 | ether2 | 43.901 | 46.901 | 6 | 11 |
| switch-b2 | ether3 | 43.901 | 46.901 | 3 | 3 |
| switch-b2 | ether4 | 43.901 | 46.901 | 3 | 3 |
| switch-b2 | host1 | 43.901 | 46.901 | 3 | 3 |
| switch-b2 | inter-pair | 43.901 | 46.901 | 3 | 3 |
| switch-b2 | mgmt | 43.901 | 46.901 | 24 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.0045 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.0022 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 2.887 | 61 | 61 |
| host1 | eth2 | -0.114 | 2.887 | 3 | 3 |
| host2 | eth1 | -0.113 | 2.887 | 61 | 61 |
| host2 | eth2 | -0.113 | 2.887 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.887 | 6.888 | 80 | 80 |
| host1 | eth2 | 2.887 | 6.888 | 4 | 3 |
| host2 | eth1 | 2.887 | 6.888 | 80 | 80 |
| host2 | eth2 | 2.887 | 6.888 | 4 | 3 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.888 | 43.897 | 747 | 754 |
| host1 | eth2 | 6.888 | 43.897 | 37 | 45 |
| host2 | eth1 | 6.888 | 43.896 | 747 | 754 |
| host2 | eth2 | 6.888 | 43.896 | 35 | 51 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.897 | 46.898 | 61 | 66 |
| host1 | eth2 | 43.897 | 46.898 | 3 | 3 |
| host2 | eth1 | 43.896 | 46.896 | 61 | 65 |
| host2 | eth2 | 43.896 | 46.896 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.988 | test | reboot-b-secondary started in lab two-pair |
| -1.413 | state | lab state before the test, try 1: pass |
| -1.385 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.353 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.314 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.271 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.261 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| -0.114 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e1:66:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e1:66:03 |
| -0.113 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:05:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:05:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.879 | quiet window | clean |
| 3.879 | step | Baseline |
| 7.880 | step | Reboot switch-b2 |
| 7.980 | reboot | dispatching the reboot to switch-b2 |
| 8.020 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.020 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.023 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.023 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.023 | reboot | switch-b2 command returned: accepted |
| 8.886 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.887 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 11.893 | host1 eth2 | eligible yes → no |
| 14.893 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:e1:66:03 → 00:00:00:00:00:00 |
| 14.897 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.894 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:74:7f:03 |
| 16.340 | recovery | full lab state after reboot of switch-b2: fail |
| 19.692 | switch-b2 log | bridge,warning "bridge" peer link down |
| 22.515 | recovery | full lab state after reboot of switch-b2: fail |
| 23.028 | switch-b2 log | interface,info inter-pair link down |
| 23.028 | switch-b2 log | interface,info inter-pair link up |
| 23.032 | switch-b2 log | interface,info host1 link down |
| 23.033 | switch-b2 log | interface,info host1 link up |
| 23.887 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.894 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:74:7f:03 → 52:54:00:e1:66:03 |
| 23.898 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.684 | recovery | full lab state after reboot of switch-b2: pass |
| 44.684 | step | Reboot recovery |
| 47.685 | state | MLAG-state sampling stopped |
| 47.685 | state | host-bond sampling stopped |
| 47.686 | steps | last step ended |
| 49.431 | state | check after the steps: pass |
| 49.431 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.431 | state | All four switches run with spanning tree off. pass |
| 49.431 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.431 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.431 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.431 | streams | measurement ended; captures wait for final replies |
| 49.940 | stopped | captures and streams stopped |
| 49.979 | switch-a1 log | script,info networka reboot-b-secondary end |
| 50.004 | switch-a2 log | script,info networka reboot-b-secondary end |
| 50.037 | switch-b1 log | script,info networka reboot-b-secondary end |
| 50.070 | switch-b2 log | script,info networka reboot-b-secondary end |
| 50.070 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
