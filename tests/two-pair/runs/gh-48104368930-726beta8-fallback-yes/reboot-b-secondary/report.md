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

- Uptime before dispatch was 210 s. The switch reported 5 s at +8.20474 s.
- Full lab state was pass at +15.5739 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 43 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 43 samples, 0 unreachable, longest interval 1.00063 s.
- switch-b1 · 43 samples, 0 unreachable, longest interval 1.00025 s.
- switch-b2 · 39 samples, 2 unreachable, longest interval 5.00807 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: none; first unreachable sample: switch-b2 at 8.880 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-b2 connected, switch-a2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.123 | 2.878 | 25 | 22 |
| switch-a1 | ether2 | -0.123 | 2.878 | 6 | 10 |
| switch-a1 | ether3 | -0.123 | 2.878 | 43 | 43 |
| switch-a1 | ether4 | -0.123 | 2.878 | 43 | 43 |
| switch-a1 | host2 | -0.123 | 2.878 | 43 | 43 |
| switch-a1 | inter-pair | -0.123 | 2.878 | 43 | 43 |
| switch-a1 | mgmt | -0.123 | 2.878 | 24 | 21 |
| switch-a2 | ether1 | -0.121 | 2.879 | 24 | 22 |
| switch-a2 | ether2 | -0.121 | 2.879 | 6 | 6 |
| switch-a2 | ether3 | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | ether4 | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | host2 | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | inter-pair | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | mgmt | -0.121 | 2.879 | 23 | 21 |
| switch-b1 | ether1 | -0.122 | 2.878 | 27 | 25 |
| switch-b1 | ether2 | -0.122 | 2.878 | 8 | 13 |
| switch-b1 | ether3 | -0.122 | 2.878 | 45 | 45 |
| switch-b1 | ether4 | -0.122 | 2.878 | 45 | 45 |
| switch-b1 | host1 | -0.122 | 2.878 | 45 | 45 |
| switch-b1 | inter-pair | -0.122 | 2.878 | 45 | 45 |
| switch-b1 | mgmt | -0.122 | 2.878 | 27 | 25 |
| switch-b2 | ether1 | -0.122 | 2.879 | 43 | 38 |
| switch-b2 | ether2 | -0.122 | 2.879 | 13 | 8 |
| switch-b2 | ether3 | -0.122 | 2.879 | 8 | 3 |
| switch-b2 | ether4 | -0.122 | 2.879 | 8 | 3 |
| switch-b2 | host1 | -0.122 | 2.879 | 8 | 3 |
| switch-b2 | inter-pair | -0.122 | 2.879 | 8 | 3 |
| switch-b2 | lo | -0.122 | 2.879 | 1 | 1 |
| switch-b2 | mgmt | -0.122 | 2.879 | 44 | 39 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.878 | 6.878 | 31 | 28 |
| switch-a1 | ether2 | 2.878 | 6.878 | 8 | 13 |
| switch-a1 | ether3 | 2.878 | 6.878 | 81 | 82 |
| switch-a1 | ether4 | 2.878 | 6.878 | 82 | 82 |
| switch-a1 | host2 | 2.878 | 6.878 | 82 | 82 |
| switch-a1 | inter-pair | 2.878 | 6.878 | 81 | 82 |
| switch-a1 | mgmt | 2.878 | 6.878 | 31 | 28 |
| switch-a2 | ether1 | 2.879 | 6.880 | 28 | 28 |
| switch-a2 | ether2 | 2.879 | 6.880 | 15 | 10 |
| switch-a2 | ether3 | 2.879 | 6.880 | 8 | 4 |
| switch-a2 | ether4 | 2.879 | 6.880 | 8 | 4 |
| switch-a2 | host2 | 2.879 | 6.880 | 8 | 4 |
| switch-a2 | inter-pair | 2.879 | 6.880 | 8 | 4 |
| switch-a2 | lo | 2.879 | 6.880 | 1 | 1 |
| switch-a2 | mgmt | 2.879 | 6.880 | 30 | 30 |
| switch-b1 | ether1 | 2.878 | 6.879 | 31 | 30 |
| switch-b1 | ether2 | 2.878 | 6.879 | 10 | 14 |
| switch-b1 | ether3 | 2.878 | 6.879 | 82 | 81 |
| switch-b1 | ether4 | 2.878 | 6.879 | 82 | 82 |
| switch-b1 | host1 | 2.878 | 6.879 | 82 | 82 |
| switch-b1 | inter-pair | 2.878 | 6.879 | 82 | 81 |
| switch-b1 | mgmt | 2.878 | 6.879 | 31 | 30 |
| switch-b2 | ether1 | 2.879 | 6.879 | 29 | 30 |
| switch-b2 | ether2 | 2.879 | 6.879 | 14 | 10 |
| switch-b2 | ether3 | 2.879 | 6.879 | 3 | 9 |
| switch-b2 | ether4 | 2.879 | 6.879 | 8 | 4 |
| switch-b2 | host1 | 2.879 | 6.879 | 8 | 4 |
| switch-b2 | inter-pair | 2.879 | 6.879 | 3 | 9 |
| switch-b2 | mgmt | 2.879 | 6.879 | 29 | 30 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.878 | 38.881 | 318 | 272 |
| switch-a1 | ether2 | 6.878 | 38.881 | 87 | 91 |
| switch-a1 | ether3 | 6.878 | 38.881 | 648 | 648 |
| switch-a1 | ether4 | 6.878 | 38.881 | 652 | 645 |
| switch-a1 | host2 | 6.878 | 38.881 | 652 | 645 |
| switch-a1 | inter-pair | 6.878 | 38.881 | 648 | 648 |
| switch-a1 | lo | 6.878 | 38.881 | 1 | 1 |
| switch-a1 | mgmt | 6.878 | 38.881 | 320 | 271 |
| switch-a2 | ether1 | 6.880 | 38.884 | 311 | 277 |
| switch-a2 | ether2 | 6.880 | 38.884 | 89 | 85 |
| switch-a2 | ether3 | 6.880 | 38.884 | 36 | 37 |
| switch-a2 | ether4 | 6.880 | 38.884 | 42 | 31 |
| switch-a2 | host2 | 6.880 | 38.884 | 42 | 31 |
| switch-a2 | inter-pair | 6.880 | 38.884 | 36 | 37 |
| switch-a2 | lo | 6.880 | 38.884 | 1 | 1 |
| switch-a2 | mgmt | 6.880 | 38.884 | 313 | 276 |
| switch-b1 | ether1 | 6.879 | 38.882 | 315 | 279 |
| switch-b1 | ether2 | 6.879 | 38.882 | 90 | 85 |
| switch-b1 | ether3 | 6.879 | 38.882 | 648 | 649 |
| switch-b1 | ether4 | 6.879 | 38.882 | 652 | 644 |
| switch-b1 | bridge | 6.879 | 38.882 | 2 | 0 |
| switch-b1 | host1 | 6.879 | 38.882 | 652 | 644 |
| switch-b1 | inter-pair | 6.879 | 38.882 | 648 | 649 |
| switch-b1 | lo | 6.879 | 38.882 | 1 | 1 |
| switch-b1 | mgmt | 6.879 | 38.882 | 316 | 277 |
| switch-b2 | ether1 | 6.879 | 39.133 | 361 | 295 |
| switch-b2 | ether2 | 6.879 | 39.133 | 80 | 78 |
| switch-b2 | ether3 | 6.879 | 39.133 | 32 | 29 |
| switch-b2 | ether4 | 6.879 | 39.133 | 33 | 26 |
| switch-b2 | bridge | 6.879 | 39.133 | 9 | 0 |
| switch-b2 | host1 | 6.879 | 39.133 | 33 | 26 |
| switch-b2 | inter-pair | 6.879 | 39.133 | 32 | 29 |
| switch-b2 | lo | 6.879 | 39.133 | 1 | 1 |
| switch-b2 | mgmt | 6.879 | 39.133 | 334 | 276 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 38.881 | 41.881 | 24 | 19 |
| switch-a1 | ether2 | 38.881 | 41.881 | 6 | 6 |
| switch-a1 | ether3 | 38.881 | 41.881 | 61 | 60 |
| switch-a1 | ether4 | 38.881 | 41.881 | 60 | 60 |
| switch-a1 | host2 | 38.881 | 41.881 | 60 | 60 |
| switch-a1 | inter-pair | 38.881 | 41.881 | 61 | 60 |
| switch-a1 | mgmt | 38.881 | 41.881 | 24 | 19 |
| switch-a2 | ether1 | 38.884 | 41.884 | 24 | 20 |
| switch-a2 | ether2 | 38.884 | 41.884 | 8 | 8 |
| switch-a2 | ether3 | 38.884 | 41.884 | 3 | 4 |
| switch-a2 | ether4 | 38.884 | 41.884 | 3 | 2 |
| switch-a2 | host2 | 38.884 | 41.884 | 3 | 2 |
| switch-a2 | inter-pair | 38.884 | 41.884 | 3 | 4 |
| switch-a2 | mgmt | 38.884 | 41.884 | 24 | 20 |
| switch-b1 | ether1 | 38.882 | 41.882 | 24 | 23 |
| switch-b1 | ether2 | 38.882 | 41.882 | 8 | 8 |
| switch-b1 | ether3 | 38.882 | 41.882 | 60 | 60 |
| switch-b1 | ether4 | 38.882 | 41.882 | 60 | 61 |
| switch-b1 | host1 | 38.882 | 41.882 | 60 | 61 |
| switch-b1 | inter-pair | 38.882 | 41.882 | 60 | 60 |
| switch-b1 | mgmt | 38.882 | 41.882 | 24 | 23 |
| switch-b2 | ether1 | 39.133 | 42.133 | 29 | 23 |
| switch-b2 | ether2 | 39.133 | 42.133 | 8 | 8 |
| switch-b2 | ether3 | 39.133 | 42.133 | 4 | 3 |
| switch-b2 | ether4 | 39.133 | 42.133 | 3 | 3 |
| switch-b2 | host1 | 39.133 | 42.133 | 3 | 3 |
| switch-b2 | inter-pair | 39.133 | 42.133 | 4 | 3 |
| switch-b2 | mgmt | 39.133 | 42.133 | 29 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00158 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.0031 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.120 | 2.881 | 61 | 61 |
| host1 | eth2 | -0.120 | 2.881 | 3 | 3 |
| host2 | eth1 | -0.121 | 2.880 | 61 | 61 |
| host2 | eth2 | -0.121 | 2.880 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.881 | 6.881 | 79 | 79 |
| host1 | eth2 | 2.881 | 6.881 | 3 | 7 |
| host2 | eth1 | 2.880 | 6.881 | 80 | 80 |
| host2 | eth2 | 2.880 | 6.881 | 4 | 8 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.881 | 38.889 | 647 | 654 |
| host1 | eth2 | 6.881 | 38.889 | 33 | 38 |
| host2 | eth1 | 6.881 | 38.890 | 646 | 654 |
| host2 | eth2 | 6.881 | 38.890 | 31 | 42 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.889 | 41.890 | 61 | 61 |
| host1 | eth2 | 38.889 | 41.890 | 3 | 3 |
| host2 | eth1 | 38.890 | 41.891 | 61 | 60 |
| host2 | eth2 | 38.890 | 41.891 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.046 | test | reboot-b-secondary started in lab two-pair |
| -1.442 | state | lab state before the test, try 1: pass |
| -1.401 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.360 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.332 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.294 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.286 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.123 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | watching host bonds on host1, host2 |
| -0.123 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:61:03 |
| -0.121 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:61:03 |
| -0.120 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:7f:03 |
| -0.120 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:7f:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.859 | quiet window | clean |
| 3.859 | step | Baseline |
| 7.859 | step | Reboot switch-b2 |
| 7.969 | reboot | dispatching the reboot to switch-b2 |
| 8.012 | reboot | switch-b2 command returned: accepted |
| 8.880 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.884 | host1 eth2 | eligible yes → no |
| 13.885 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:01:7f:03 → 00:00:00:00:00:00 |
| 14.889 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.563 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 15.564 | switch-b1 log | bridge,warning "bridge" peer link down |
| 15.885 | host1 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:01:7f:03 |
| 16.578 | switch-b2 log | interface,info lo link up |
| 16.578 | switch-b2 log | interface,info mgmt link up |
| 16.578 | switch-b2 log | interface,info inter-pair link up |
| 16.578 | switch-b2 log | interface,info host1 link up |
| 16.578 | switch-b2 log | interface,info inter-pair link down |
| 16.578 | switch-b2 log | interface,info inter-pair link up |
| 16.578 | switch-b2 log | interface,info host1 link down |
| 16.578 | switch-b2 log | interface,info host1 link up |
| 17.388 | recovery | full lab state after reboot of switch-b2: fail |
| 17.886 | host1 eth2 | eligible no → yes |
| 23.542 | recovery | full lab state after reboot of switch-b2: pass |
| 39.543 | step | Reboot recovery |
| 42.544 | state | MLAG-state sampling stopped |
| 42.544 | state | host-bond sampling stopped |
| 42.544 | steps | last step ended |
| 44.270 | state | check after the steps: pass |
| 44.270 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.270 | state | All four switches run with spanning tree off. pass |
| 44.270 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.270 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.270 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.270 | streams | measurement ended; captures wait for final replies |
| 44.778 | stopped | captures and streams stopped |
| 44.815 | switch-a1 log | script,info networka reboot-b-secondary end |
| 44.851 | switch-a2 log | script,info networka reboot-b-secondary end |
| 44.875 | switch-b1 log | script,info networka reboot-b-secondary end |
| 44.915 | switch-b2 log | script,info networka reboot-b-secondary end |
| 44.919 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
