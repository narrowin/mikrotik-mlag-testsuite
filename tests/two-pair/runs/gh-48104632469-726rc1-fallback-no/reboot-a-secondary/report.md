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

- Uptime before dispatch was 110 s. The switch reported 4 s at +7.18237 s.
- Full lab state was pass at +20.7771 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00017 s.
- switch-a2 · 44 samples, 2 unreachable, longest interval 5.00823 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00013 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00131 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.886 s; first unreachable sample: switch-a2 at 8.887 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-a2 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.115 | 2.885 | 21 | 19 |
| switch-a1 | ether2 | -0.115 | 2.885 | 6 | 6 |
| switch-a1 | ether3 | -0.115 | 2.885 | 48 | 49 |
| switch-a1 | ether4 | -0.115 | 2.885 | 48 | 49 |
| switch-a1 | host2 | -0.115 | 2.885 | 48 | 49 |
| switch-a1 | inter-pair | -0.115 | 2.885 | 48 | 49 |
| switch-a1 | mgmt | -0.115 | 2.885 | 21 | 19 |
| switch-a2 | ether1 | -0.115 | 2.886 | 24 | 19 |
| switch-a2 | ether2 | -0.115 | 2.886 | 6 | 6 |
| switch-a2 | ether3 | -0.115 | 2.886 | 3 | 3 |
| switch-a2 | ether4 | -0.115 | 2.886 | 2 | 3 |
| switch-a2 | host2 | -0.115 | 2.886 | 2 | 3 |
| switch-a2 | inter-pair | -0.115 | 2.886 | 3 | 3 |
| switch-a2 | mgmt | -0.115 | 2.886 | 23 | 18 |
| switch-b1 | ether1 | -0.115 | 2.885 | 25 | 24 |
| switch-b1 | ether2 | -0.115 | 2.885 | 6 | 6 |
| switch-b1 | ether3 | -0.115 | 2.885 | 53 | 53 |
| switch-b1 | ether4 | -0.115 | 2.885 | 53 | 53 |
| switch-b1 | host1 | -0.115 | 2.885 | 53 | 53 |
| switch-b1 | inter-pair | -0.115 | 2.885 | 53 | 53 |
| switch-b1 | mgmt | -0.115 | 2.885 | 24 | 23 |
| switch-b2 | ether1 | -0.113 | 2.887 | 25 | 22 |
| switch-b2 | ether2 | -0.113 | 2.887 | 6 | 6 |
| switch-b2 | ether3 | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | ether4 | -0.113 | 2.887 | 2 | 3 |
| switch-b2 | host1 | -0.113 | 2.887 | 2 | 3 |
| switch-b2 | inter-pair | -0.113 | 2.887 | 3 | 3 |
| switch-b2 | mgmt | -0.113 | 2.887 | 24 | 21 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.885 | 6.885 | 33 | 30 |
| switch-a1 | ether2 | 2.885 | 6.885 | 13 | 14 |
| switch-a1 | ether3 | 2.885 | 6.885 | 80 | 83 |
| switch-a1 | ether4 | 2.885 | 6.885 | 83 | 79 |
| switch-a1 | host2 | 2.885 | 6.885 | 83 | 79 |
| switch-a1 | inter-pair | 2.885 | 6.885 | 80 | 83 |
| switch-a1 | mgmt | 2.885 | 6.885 | 32 | 29 |
| switch-a2 | ether1 | 2.886 | 6.886 | 30 | 30 |
| switch-a2 | ether2 | 2.886 | 6.886 | 14 | 13 |
| switch-a2 | ether3 | 2.886 | 6.886 | 4 | 8 |
| switch-a2 | ether4 | 2.886 | 6.886 | 8 | 4 |
| switch-a2 | host2 | 2.886 | 6.886 | 8 | 4 |
| switch-a2 | inter-pair | 2.886 | 6.886 | 4 | 8 |
| switch-a2 | mgmt | 2.886 | 6.886 | 30 | 30 |
| switch-b1 | ether1 | 2.885 | 6.886 | 31 | 29 |
| switch-b1 | ether2 | 2.885 | 6.886 | 14 | 14 |
| switch-b1 | ether3 | 2.885 | 6.886 | 84 | 79 |
| switch-b1 | ether4 | 2.885 | 6.886 | 84 | 80 |
| switch-b1 | host1 | 2.885 | 6.886 | 84 | 80 |
| switch-b1 | inter-pair | 2.885 | 6.886 | 84 | 79 |
| switch-b1 | lo | 2.885 | 6.886 | 1 | 1 |
| switch-b1 | mgmt | 2.885 | 6.886 | 33 | 31 |
| switch-b2 | ether1 | 2.887 | 6.888 | 32 | 30 |
| switch-b2 | ether2 | 2.887 | 6.888 | 14 | 14 |
| switch-b2 | ether3 | 2.887 | 6.888 | 8 | 4 |
| switch-b2 | ether4 | 2.887 | 6.888 | 9 | 4 |
| switch-b2 | host1 | 2.887 | 6.888 | 9 | 4 |
| switch-b2 | inter-pair | 2.887 | 6.888 | 8 | 4 |
| switch-b2 | lo | 2.887 | 6.888 | 1 | 1 |
| switch-b2 | mgmt | 2.887 | 6.888 | 34 | 32 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 43.889 | 377 | 331 |
| switch-a1 | ether2 | 6.885 | 43.889 | 70 | 86 |
| switch-a1 | ether3 | 6.885 | 43.889 | 751 | 750 |
| switch-a1 | ether4 | 6.885 | 43.889 | 754 | 748 |
| switch-a1 | bridge | 6.885 | 43.889 | 4 | 0 |
| switch-a1 | host2 | 6.885 | 43.889 | 754 | 748 |
| switch-a1 | inter-pair | 6.885 | 43.889 | 751 | 750 |
| switch-a1 | lo | 6.885 | 43.889 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 43.889 | 379 | 329 |
| switch-a2 | ether1 | 6.886 | 43.899 | 427 | 350 |
| switch-a2 | ether2 | 6.886 | 43.899 | 83 | 65 |
| switch-a2 | ether3 | 6.886 | 43.899 | 49 | 35 |
| switch-a2 | ether4 | 6.886 | 43.899 | 50 | 31 |
| switch-a2 | bridge | 6.886 | 43.899 | 11 | 0 |
| switch-a2 | host2 | 6.886 | 43.899 | 50 | 31 |
| switch-a2 | inter-pair | 6.886 | 43.899 | 49 | 35 |
| switch-a2 | lo | 6.886 | 43.899 | 3 | 3 |
| switch-a2 | mgmt | 6.886 | 43.899 | 404 | 335 |
| switch-b1 | ether1 | 6.886 | 43.889 | 375 | 327 |
| switch-b1 | ether2 | 6.886 | 43.889 | 95 | 101 |
| switch-b1 | ether3 | 6.886 | 43.889 | 749 | 751 |
| switch-b1 | ether4 | 6.886 | 43.889 | 755 | 748 |
| switch-b1 | host1 | 6.886 | 43.889 | 755 | 748 |
| switch-b1 | inter-pair | 6.886 | 43.889 | 749 | 751 |
| switch-b1 | lo | 6.886 | 43.889 | 1 | 1 |
| switch-b1 | mgmt | 6.886 | 43.889 | 377 | 325 |
| switch-b2 | ether1 | 6.888 | 43.895 | 379 | 339 |
| switch-b2 | ether2 | 6.888 | 43.895 | 101 | 95 |
| switch-b2 | ether3 | 6.888 | 43.895 | 41 | 53 |
| switch-b2 | ether4 | 6.888 | 43.895 | 49 | 36 |
| switch-b2 | host1 | 6.888 | 43.895 | 49 | 36 |
| switch-b2 | inter-pair | 6.888 | 43.895 | 41 | 53 |
| switch-b2 | lo | 6.888 | 43.895 | 1 | 1 |
| switch-b2 | mgmt | 6.888 | 43.895 | 381 | 337 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.889 | 46.889 | 24 | 22 |
| switch-a1 | ether2 | 43.889 | 46.889 | 6 | 11 |
| switch-a1 | ether3 | 43.889 | 46.889 | 61 | 61 |
| switch-a1 | ether4 | 43.889 | 46.889 | 61 | 61 |
| switch-a1 | host2 | 43.889 | 46.889 | 61 | 61 |
| switch-a1 | inter-pair | 43.889 | 46.889 | 61 | 61 |
| switch-a1 | mgmt | 43.889 | 46.889 | 24 | 22 |
| switch-a2 | ether1 | 43.899 | 46.899 | 23 | 22 |
| switch-a2 | ether2 | 43.899 | 46.899 | 6 | 6 |
| switch-a2 | ether3 | 43.899 | 46.899 | 2 | 3 |
| switch-a2 | ether4 | 43.899 | 46.899 | 2 | 3 |
| switch-a2 | host2 | 43.899 | 46.899 | 2 | 3 |
| switch-a2 | inter-pair | 43.899 | 46.899 | 2 | 3 |
| switch-a2 | mgmt | 43.899 | 46.899 | 23 | 22 |
| switch-b1 | ether1 | 43.889 | 46.889 | 24 | 22 |
| switch-b1 | ether2 | 43.889 | 46.889 | 9 | 9 |
| switch-b1 | ether3 | 43.889 | 46.889 | 61 | 61 |
| switch-b1 | ether4 | 43.889 | 46.889 | 60 | 60 |
| switch-b1 | host1 | 43.889 | 46.889 | 60 | 60 |
| switch-b1 | inter-pair | 43.889 | 46.889 | 61 | 61 |
| switch-b1 | mgmt | 43.889 | 46.889 | 24 | 22 |
| switch-b2 | ether1 | 43.895 | 46.896 | 24 | 24 |
| switch-b2 | ether2 | 43.895 | 46.896 | 9 | 9 |
| switch-b2 | ether3 | 43.895 | 46.896 | 3 | 2 |
| switch-b2 | ether4 | 43.895 | 46.896 | 2 | 2 |
| switch-b2 | host1 | 43.895 | 46.896 | 2 | 2 |
| switch-b2 | inter-pair | 43.895 | 46.896 | 3 | 2 |
| switch-b2 | mgmt | 43.895 | 46.896 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00108 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00169 s.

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
| host1 | eth1 | 2.887 | 6.887 | 79 | 84 |
| host1 | eth2 | 2.887 | 6.887 | 3 | 8 |
| host2 | eth1 | 2.887 | 6.888 | 80 | 83 |
| host2 | eth2 | 2.887 | 6.888 | 3 | 7 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.887 | 43.892 | 748 | 755 |
| host1 | eth2 | 6.887 | 43.892 | 36 | 49 |
| host2 | eth1 | 6.888 | 43.893 | 748 | 753 |
| host2 | eth2 | 6.888 | 43.893 | 38 | 55 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.892 | 46.892 | 61 | 61 |
| host1 | eth2 | 43.892 | 46.892 | 3 | 3 |
| host2 | eth1 | 43.893 | 46.893 | 60 | 61 |
| host2 | eth2 | 43.893 | 46.893 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.985 | test | reboot-a-secondary started in lab two-pair |
| -1.411 | state | lab state before the test, try 1: pass |
| -1.383 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.344 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.309 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.276 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.275 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.116 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | watching host bonds on host1, host2 |
| -0.115 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.115 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.114 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e1:66:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e1:66:03 |
| -0.113 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:05:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:05:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.841 | quiet window | clean |
| 3.841 | step | Baseline |
| 7.841 | step | Reboot switch-a2 |
| 7.931 | reboot | dispatching the reboot to switch-a2 |
| 7.967 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.967 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.968 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.968 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.974 | reboot | switch-a2 command returned: accepted |
| 8.886 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.887 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.890 | host2 eth2 | eligible yes → no |
| 13.890 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:c1:05:03 → 52:54:00:6c:f4:03 |
| 14.895 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.360 | recovery | full lab state after reboot of switch-a2: fail |
| 19.260 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.551 | recovery | full lab state after reboot of switch-a2: fail |
| 22.976 | switch-a2 log | interface,info inter-pair link down |
| 22.976 | switch-a2 log | interface,info inter-pair link up |
| 22.980 | switch-a2 log | interface,info host2 link down |
| 22.981 | switch-a2 log | interface,info host2 link up |
| 23.887 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.891 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:6c:f4:03 → 52:54:00:c1:05:03 |
| 23.896 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.708 | recovery | full lab state after reboot of switch-a2: pass |
| 44.709 | step | Reboot recovery |
| 47.709 | state | MLAG-state sampling stopped |
| 47.709 | state | host-bond sampling stopped |
| 47.710 | steps | last step ended |
| 49.454 | state | check after the steps: pass |
| 49.454 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.454 | state | All four switches run with spanning tree off. pass |
| 49.454 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.454 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.454 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.454 | streams | measurement ended; captures wait for final replies |
| 49.964 | stopped | captures and streams stopped |
| 49.990 | switch-a1 log | script,info networka reboot-a-secondary end |
| 50.028 | switch-a2 log | script,info networka reboot-a-secondary end |
| 50.060 | switch-b1 log | script,info networka reboot-a-secondary end |
| 50.084 | switch-b2 log | script,info networka reboot-a-secondary end |
| 50.085 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
