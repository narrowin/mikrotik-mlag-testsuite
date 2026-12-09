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

- Uptime before dispatch was 209 s. The switch reported 5 s at +8.20945 s.
- Full lab state was pass at +15.5933 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 43 samples, 0 unreachable, longest interval 1.00027 s.
- switch-a2 · 43 samples, 0 unreachable, longest interval 1.00035 s.
- switch-b1 · 43 samples, 0 unreachable, longest interval 1.0003 s.
- switch-b2 · 39 samples, 2 unreachable, longest interval 5.00664 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: none; first unreachable sample: switch-b2 at 8.887 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.116 | 2.884 | 24 | 22 |
| switch-a1 | ether2 | -0.116 | 2.884 | 8 | 8 |
| switch-a1 | ether3 | -0.116 | 2.884 | 47 | 46 |
| switch-a1 | ether4 | -0.116 | 2.884 | 47 | 47 |
| switch-a1 | host2 | -0.116 | 2.884 | 47 | 47 |
| switch-a1 | inter-pair | -0.116 | 2.884 | 47 | 46 |
| switch-a1 | mgmt | -0.116 | 2.884 | 23 | 21 |
| switch-a2 | ether1 | -0.116 | 2.885 | 24 | 23 |
| switch-a2 | ether2 | -0.116 | 2.885 | 8 | 8 |
| switch-a2 | ether3 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | ether4 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | host2 | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | inter-pair | -0.116 | 2.885 | 3 | 3 |
| switch-a2 | mgmt | -0.116 | 2.885 | 23 | 22 |
| switch-b1 | ether1 | -0.115 | 2.885 | 21 | 20 |
| switch-b1 | ether2 | -0.115 | 2.885 | 8 | 8 |
| switch-b1 | ether3 | -0.115 | 2.885 | 59 | 59 |
| switch-b1 | ether4 | -0.115 | 2.885 | 59 | 59 |
| switch-b1 | host1 | -0.115 | 2.885 | 59 | 59 |
| switch-b1 | inter-pair | -0.115 | 2.885 | 59 | 59 |
| switch-b1 | mgmt | -0.115 | 2.885 | 21 | 20 |
| switch-b2 | ether1 | -0.114 | 2.886 | 23 | 22 |
| switch-b2 | ether2 | -0.114 | 2.886 | 8 | 8 |
| switch-b2 | ether3 | -0.114 | 2.886 | 2 | 3 |
| switch-b2 | ether4 | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | host1 | -0.114 | 2.886 | 3 | 3 |
| switch-b2 | inter-pair | -0.114 | 2.886 | 2 | 3 |
| switch-b2 | mgmt | -0.114 | 2.886 | 22 | 21 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.884 | 6.885 | 30 | 29 |
| switch-a1 | ether2 | 2.884 | 6.885 | 8 | 13 |
| switch-a1 | ether3 | 2.884 | 6.885 | 82 | 82 |
| switch-a1 | ether4 | 2.884 | 6.885 | 82 | 82 |
| switch-a1 | host2 | 2.884 | 6.885 | 82 | 82 |
| switch-a1 | inter-pair | 2.884 | 6.885 | 82 | 82 |
| switch-a1 | mgmt | 2.884 | 6.885 | 30 | 29 |
| switch-a2 | ether1 | 2.885 | 6.885 | 27 | 26 |
| switch-a2 | ether2 | 2.885 | 6.885 | 15 | 10 |
| switch-a2 | ether3 | 2.885 | 6.885 | 8 | 4 |
| switch-a2 | ether4 | 2.885 | 6.885 | 8 | 4 |
| switch-a2 | host2 | 2.885 | 6.885 | 8 | 4 |
| switch-a2 | inter-pair | 2.885 | 6.885 | 8 | 4 |
| switch-a2 | lo | 2.885 | 6.885 | 1 | 1 |
| switch-a2 | mgmt | 2.885 | 6.885 | 29 | 28 |
| switch-b1 | ether1 | 2.885 | 6.886 | 29 | 27 |
| switch-b1 | ether2 | 2.885 | 6.886 | 10 | 14 |
| switch-b1 | ether3 | 2.885 | 6.886 | 80 | 79 |
| switch-b1 | ether4 | 2.885 | 6.886 | 80 | 80 |
| switch-b1 | host1 | 2.885 | 6.886 | 80 | 80 |
| switch-b1 | inter-pair | 2.885 | 6.886 | 80 | 79 |
| switch-b1 | mgmt | 2.885 | 6.886 | 29 | 27 |
| switch-b2 | ether1 | 2.886 | 6.887 | 30 | 28 |
| switch-b2 | ether2 | 2.886 | 6.887 | 14 | 10 |
| switch-b2 | ether3 | 2.886 | 6.887 | 4 | 8 |
| switch-b2 | ether4 | 2.886 | 6.887 | 8 | 3 |
| switch-b2 | host1 | 2.886 | 6.887 | 8 | 3 |
| switch-b2 | inter-pair | 2.886 | 6.887 | 4 | 8 |
| switch-b2 | mgmt | 2.886 | 6.887 | 30 | 28 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.885 | 38.888 | 314 | 270 |
| switch-a1 | ether2 | 6.885 | 38.888 | 87 | 91 |
| switch-a1 | ether3 | 6.885 | 38.888 | 648 | 649 |
| switch-a1 | ether4 | 6.885 | 38.888 | 652 | 645 |
| switch-a1 | host2 | 6.885 | 38.888 | 652 | 645 |
| switch-a1 | inter-pair | 6.885 | 38.888 | 648 | 649 |
| switch-a1 | lo | 6.885 | 38.888 | 1 | 1 |
| switch-a1 | mgmt | 6.885 | 38.888 | 316 | 268 |
| switch-a2 | ether1 | 6.885 | 38.888 | 312 | 278 |
| switch-a2 | ether2 | 6.885 | 38.888 | 89 | 85 |
| switch-a2 | ether3 | 6.885 | 38.888 | 36 | 38 |
| switch-a2 | ether4 | 6.885 | 38.888 | 42 | 31 |
| switch-a2 | host2 | 6.885 | 38.888 | 42 | 31 |
| switch-a2 | inter-pair | 6.885 | 38.888 | 36 | 38 |
| switch-a2 | lo | 6.885 | 38.888 | 1 | 1 |
| switch-a2 | mgmt | 6.885 | 38.888 | 314 | 277 |
| switch-b1 | ether1 | 6.886 | 38.889 | 317 | 275 |
| switch-b1 | ether2 | 6.886 | 38.889 | 91 | 86 |
| switch-b1 | ether3 | 6.886 | 38.889 | 651 | 650 |
| switch-b1 | ether4 | 6.886 | 38.889 | 655 | 646 |
| switch-b1 | bridge | 6.886 | 38.889 | 2 | 0 |
| switch-b1 | host1 | 6.886 | 38.889 | 655 | 646 |
| switch-b1 | inter-pair | 6.886 | 38.889 | 651 | 650 |
| switch-b1 | lo | 6.886 | 38.889 | 1 | 1 |
| switch-b1 | mgmt | 6.886 | 38.889 | 319 | 274 |
| switch-b2 | ether1 | 6.887 | 39.124 | 359 | 299 |
| switch-b2 | ether2 | 6.887 | 39.124 | 81 | 79 |
| switch-b2 | ether3 | 6.887 | 39.124 | 33 | 29 |
| switch-b2 | ether4 | 6.887 | 39.124 | 33 | 28 |
| switch-b2 | bridge | 6.887 | 39.124 | 9 | 0 |
| switch-b2 | host1 | 6.887 | 39.124 | 33 | 28 |
| switch-b2 | inter-pair | 6.887 | 39.124 | 33 | 29 |
| switch-b2 | lo | 6.887 | 39.124 | 1 | 1 |
| switch-b2 | mgmt | 6.887 | 39.124 | 332 | 276 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 38.888 | 41.888 | 24 | 24 |
| switch-a1 | ether2 | 38.888 | 41.888 | 6 | 6 |
| switch-a1 | ether3 | 38.888 | 41.888 | 61 | 61 |
| switch-a1 | ether4 | 38.888 | 41.888 | 60 | 61 |
| switch-a1 | host2 | 38.888 | 41.888 | 60 | 61 |
| switch-a1 | inter-pair | 38.888 | 41.888 | 61 | 61 |
| switch-a1 | mgmt | 38.888 | 41.888 | 24 | 24 |
| switch-a2 | ether1 | 38.888 | 41.888 | 23 | 22 |
| switch-a2 | ether2 | 38.888 | 41.888 | 8 | 8 |
| switch-a2 | ether3 | 38.888 | 41.888 | 2 | 4 |
| switch-a2 | ether4 | 38.888 | 41.888 | 3 | 2 |
| switch-a2 | host2 | 38.888 | 41.888 | 3 | 2 |
| switch-a2 | inter-pair | 38.888 | 41.888 | 2 | 4 |
| switch-a2 | mgmt | 38.888 | 41.888 | 23 | 22 |
| switch-b1 | ether1 | 38.889 | 41.890 | 23 | 21 |
| switch-b1 | ether2 | 38.889 | 41.890 | 8 | 8 |
| switch-b1 | ether3 | 38.889 | 41.890 | 60 | 61 |
| switch-b1 | ether4 | 38.889 | 41.890 | 60 | 61 |
| switch-b1 | host1 | 38.889 | 41.890 | 60 | 61 |
| switch-b1 | inter-pair | 38.889 | 41.890 | 60 | 61 |
| switch-b1 | mgmt | 38.889 | 41.890 | 23 | 21 |
| switch-b2 | ether1 | 39.124 | 42.124 | 29 | 22 |
| switch-b2 | ether2 | 39.124 | 42.124 | 8 | 8 |
| switch-b2 | ether3 | 39.124 | 42.124 | 4 | 3 |
| switch-b2 | ether4 | 39.124 | 42.124 | 3 | 3 |
| switch-b2 | host1 | 39.124 | 42.124 | 3 | 3 |
| switch-b2 | inter-pair | 39.124 | 42.124 | 4 | 3 |
| switch-b2 | mgmt | 39.124 | 42.124 | 29 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00263 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00181 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 2.886 | 61 | 61 |
| host1 | eth2 | -0.114 | 2.886 | 3 | 3 |
| host2 | eth1 | -0.113 | 2.890 | 61 | 61 |
| host2 | eth2 | -0.113 | 2.890 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.886 | 6.887 | 80 | 80 |
| host1 | eth2 | 2.886 | 6.887 | 4 | 8 |
| host2 | eth1 | 2.890 | 6.890 | 80 | 79 |
| host2 | eth2 | 2.890 | 6.890 | 4 | 9 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.887 | 38.893 | 646 | 655 |
| host1 | eth2 | 6.887 | 38.893 | 33 | 39 |
| host2 | eth1 | 6.890 | 38.896 | 646 | 654 |
| host2 | eth2 | 6.890 | 38.896 | 31 | 42 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.893 | 41.894 | 61 | 61 |
| host1 | eth2 | 38.893 | 41.894 | 3 | 3 |
| host2 | eth1 | 38.896 | 41.897 | 61 | 61 |
| host2 | eth2 | 38.896 | 41.897 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.015 | test | reboot-b-secondary started in lab two-pair |
| -1.434 | state | lab state before the test, try 1: pass |
| -1.393 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.358 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.318 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.282 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.272 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | watching host bonds on host1, host2 |
| -0.116 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cc:18:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cc:18:03 |
| -0.114 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7d:b7:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7d:b7:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.850 | quiet window | clean |
| 3.850 | step | Baseline |
| 7.850 | step | Reboot switch-b2 |
| 7.955 | reboot | dispatching the reboot to switch-b2 |
| 7.999 | reboot | switch-b2 command returned: accepted |
| 8.887 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 11.887 | host1 eth2 | eligible yes → no |
| 14.801 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 14.801 | switch-b1 log | bridge,warning "bridge" peer link down |
| 14.894 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.815 | switch-b2 log | interface,info lo link up |
| 15.815 | switch-b2 log | interface,info mgmt link up |
| 15.815 | switch-b2 log | interface,info inter-pair link up |
| 15.815 | switch-b2 log | interface,info host1 link up |
| 15.815 | switch-b2 log | interface,info inter-pair link down |
| 15.815 | switch-b2 log | interface,info inter-pair link up |
| 15.815 | switch-b2 log | interface,info host1 link down |
| 15.815 | switch-b2 log | interface,info host1 link up |
| 16.888 | host1 eth2 | eligible no → yes |
| 17.382 | recovery | full lab state after reboot of switch-b2: fail |
| 23.549 | recovery | full lab state after reboot of switch-b2: pass |
| 39.549 | step | Reboot recovery |
| 42.550 | state | MLAG-state sampling stopped |
| 42.550 | state | host-bond sampling stopped |
| 42.550 | steps | last step ended |
| 44.288 | state | check after the steps: pass |
| 44.288 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.288 | state | All four switches run with spanning tree off. pass |
| 44.288 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.288 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.288 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.288 | streams | measurement ended; captures wait for final replies |
| 44.799 | stopped | captures and streams stopped |
| 44.827 | switch-a1 log | script,info networka reboot-b-secondary end |
| 44.857 | switch-a2 log | script,info networka reboot-b-secondary end |
| 44.888 | switch-b1 log | script,info networka reboot-b-secondary end |
| 44.921 | switch-b2 log | script,info networka reboot-b-secondary end |
| 44.925 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
