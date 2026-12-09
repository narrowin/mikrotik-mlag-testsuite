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

- Uptime before dispatch was 110 s. The switch reported 5 s at +8.20657 s.
- Full lab state was pass at +15.5635 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 43 samples, 0 unreachable, longest interval 1.00021 s.
- switch-a2 · 39 samples, 2 unreachable, longest interval 5.00852 s.
- switch-b1 · 43 samples, 0 unreachable, longest interval 1.00012 s.
- switch-b2 · 43 samples, 0 unreachable, longest interval 1.0008 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: none; first unreachable sample: switch-a2 at 8.881 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-b1 connected, switch-a2 connected, switch-a1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.120 | 2.881 | 23 | 22 |
| switch-a1 | ether2 | -0.120 | 2.881 | 7 | 7 |
| switch-a1 | ether3 | -0.120 | 2.881 | 59 | 59 |
| switch-a1 | ether4 | -0.120 | 2.881 | 59 | 59 |
| switch-a1 | host2 | -0.120 | 2.881 | 59 | 59 |
| switch-a1 | inter-pair | -0.120 | 2.881 | 59 | 59 |
| switch-a1 | mgmt | -0.120 | 2.881 | 23 | 22 |
| switch-a2 | ether1 | -0.120 | 2.880 | 22 | 21 |
| switch-a2 | ether2 | -0.120 | 2.880 | 7 | 7 |
| switch-a2 | ether3 | -0.120 | 2.880 | 3 | 2 |
| switch-a2 | ether4 | -0.120 | 2.880 | 3 | 3 |
| switch-a2 | host2 | -0.120 | 2.880 | 3 | 3 |
| switch-a2 | inter-pair | -0.120 | 2.880 | 3 | 2 |
| switch-a2 | mgmt | -0.120 | 2.880 | 21 | 20 |
| switch-b1 | ether1 | -0.120 | 2.880 | 22 | 22 |
| switch-b1 | ether2 | -0.120 | 2.880 | 8 | 8 |
| switch-b1 | ether3 | -0.120 | 2.880 | 50 | 51 |
| switch-b1 | ether4 | -0.120 | 2.880 | 51 | 50 |
| switch-b1 | host1 | -0.120 | 2.880 | 51 | 50 |
| switch-b1 | inter-pair | -0.120 | 2.880 | 50 | 51 |
| switch-b1 | mgmt | -0.120 | 2.880 | 21 | 21 |
| switch-b2 | ether1 | -0.119 | 2.882 | 25 | 24 |
| switch-b2 | ether2 | -0.119 | 2.882 | 8 | 8 |
| switch-b2 | ether3 | -0.119 | 2.882 | 2 | 3 |
| switch-b2 | ether4 | -0.119 | 2.882 | 3 | 3 |
| switch-b2 | host1 | -0.119 | 2.882 | 3 | 3 |
| switch-b2 | inter-pair | -0.119 | 2.882 | 2 | 3 |
| switch-b2 | mgmt | -0.119 | 2.882 | 24 | 23 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.881 | 6.881 | 32 | 32 |
| switch-a1 | ether2 | 2.881 | 6.881 | 11 | 14 |
| switch-a1 | ether3 | 2.881 | 6.881 | 81 | 79 |
| switch-a1 | ether4 | 2.881 | 6.881 | 80 | 81 |
| switch-a1 | host2 | 2.881 | 6.881 | 80 | 81 |
| switch-a1 | inter-pair | 2.881 | 6.881 | 81 | 79 |
| switch-a1 | mgmt | 2.881 | 6.881 | 31 | 30 |
| switch-a2 | ether1 | 2.880 | 6.881 | 29 | 29 |
| switch-a2 | ether2 | 2.880 | 6.881 | 14 | 11 |
| switch-a2 | ether3 | 2.880 | 6.881 | 4 | 9 |
| switch-a2 | ether4 | 2.880 | 6.881 | 8 | 3 |
| switch-a2 | host2 | 2.880 | 6.881 | 8 | 3 |
| switch-a2 | inter-pair | 2.880 | 6.881 | 4 | 9 |
| switch-a2 | mgmt | 2.880 | 6.881 | 29 | 29 |
| switch-b1 | ether1 | 2.880 | 6.880 | 31 | 28 |
| switch-b1 | ether2 | 2.880 | 6.880 | 11 | 14 |
| switch-b1 | ether3 | 2.880 | 6.880 | 82 | 82 |
| switch-b1 | ether4 | 2.880 | 6.880 | 83 | 82 |
| switch-b1 | host1 | 2.880 | 6.880 | 83 | 82 |
| switch-b1 | inter-pair | 2.880 | 6.880 | 82 | 82 |
| switch-b1 | mgmt | 2.880 | 6.880 | 31 | 28 |
| switch-b2 | ether1 | 2.882 | 6.883 | 32 | 31 |
| switch-b2 | ether2 | 2.882 | 6.883 | 14 | 11 |
| switch-b2 | ether3 | 2.882 | 6.883 | 9 | 4 |
| switch-b2 | ether4 | 2.882 | 6.883 | 9 | 4 |
| switch-b2 | host1 | 2.882 | 6.883 | 9 | 4 |
| switch-b2 | inter-pair | 2.882 | 6.883 | 9 | 4 |
| switch-b2 | lo | 2.882 | 6.883 | 1 | 1 |
| switch-b2 | mgmt | 2.882 | 6.883 | 34 | 33 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.881 | 38.884 | 315 | 262 |
| switch-a1 | ether2 | 6.881 | 38.884 | 94 | 85 |
| switch-a1 | ether3 | 6.881 | 38.884 | 651 | 654 |
| switch-a1 | ether4 | 6.881 | 38.884 | 658 | 646 |
| switch-a1 | bridge | 6.881 | 38.884 | 2 | 0 |
| switch-a1 | host2 | 6.881 | 38.884 | 658 | 646 |
| switch-a1 | inter-pair | 6.881 | 38.884 | 651 | 654 |
| switch-a1 | lo | 6.881 | 38.884 | 1 | 1 |
| switch-a1 | mgmt | 6.881 | 38.884 | 317 | 261 |
| switch-a2 | ether1 | 6.881 | 39.120 | 356 | 293 |
| switch-a2 | ether2 | 6.881 | 39.120 | 81 | 81 |
| switch-a2 | ether3 | 6.881 | 39.120 | 32 | 28 |
| switch-a2 | ether4 | 6.881 | 39.120 | 35 | 26 |
| switch-a2 | bridge | 6.881 | 39.120 | 8 | 0 |
| switch-a2 | host2 | 6.881 | 39.120 | 35 | 26 |
| switch-a2 | inter-pair | 6.881 | 39.120 | 32 | 28 |
| switch-a2 | lo | 6.881 | 39.120 | 1 | 1 |
| switch-a2 | mgmt | 6.881 | 39.120 | 327 | 271 |
| switch-b1 | ether1 | 6.880 | 38.883 | 317 | 270 |
| switch-b1 | ether2 | 6.880 | 38.883 | 89 | 88 |
| switch-b1 | ether3 | 6.880 | 38.883 | 652 | 649 |
| switch-b1 | ether4 | 6.880 | 38.883 | 657 | 646 |
| switch-b1 | host1 | 6.880 | 38.883 | 657 | 646 |
| switch-b1 | inter-pair | 6.880 | 38.883 | 652 | 649 |
| switch-b1 | lo | 6.880 | 38.883 | 2 | 2 |
| switch-b1 | mgmt | 6.880 | 38.883 | 321 | 270 |
| switch-b2 | ether1 | 6.883 | 38.888 | 311 | 277 |
| switch-b2 | ether2 | 6.883 | 38.888 | 88 | 89 |
| switch-b2 | ether3 | 6.883 | 38.888 | 35 | 36 |
| switch-b2 | ether4 | 6.883 | 38.888 | 42 | 31 |
| switch-b2 | host1 | 6.883 | 38.888 | 42 | 31 |
| switch-b2 | inter-pair | 6.883 | 38.888 | 35 | 36 |
| switch-b2 | lo | 6.883 | 38.888 | 1 | 1 |
| switch-b2 | mgmt | 6.883 | 38.888 | 313 | 275 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 38.884 | 41.884 | 23 | 21 |
| switch-a1 | ether2 | 38.884 | 41.884 | 8 | 8 |
| switch-a1 | ether3 | 38.884 | 41.884 | 60 | 61 |
| switch-a1 | ether4 | 38.884 | 41.884 | 60 | 61 |
| switch-a1 | host2 | 38.884 | 41.884 | 60 | 61 |
| switch-a1 | inter-pair | 38.884 | 41.884 | 60 | 61 |
| switch-a1 | mgmt | 38.884 | 41.884 | 23 | 21 |
| switch-a2 | ether1 | 39.120 | 42.120 | 28 | 21 |
| switch-a2 | ether2 | 39.120 | 42.120 | 8 | 8 |
| switch-a2 | ether3 | 39.120 | 42.120 | 5 | 3 |
| switch-a2 | ether4 | 39.120 | 42.120 | 3 | 3 |
| switch-a2 | host2 | 39.120 | 42.120 | 3 | 3 |
| switch-a2 | inter-pair | 39.120 | 42.120 | 5 | 3 |
| switch-a2 | mgmt | 39.120 | 42.120 | 28 | 21 |
| switch-b1 | ether1 | 38.883 | 41.884 | 23 | 20 |
| switch-b1 | ether2 | 38.883 | 41.884 | 8 | 8 |
| switch-b1 | ether3 | 38.883 | 41.884 | 61 | 61 |
| switch-b1 | ether4 | 38.883 | 41.884 | 60 | 61 |
| switch-b1 | host1 | 38.883 | 41.884 | 60 | 61 |
| switch-b1 | inter-pair | 38.883 | 41.884 | 61 | 61 |
| switch-b1 | mgmt | 38.883 | 41.884 | 23 | 20 |
| switch-b2 | ether1 | 38.888 | 41.889 | 24 | 24 |
| switch-b2 | ether2 | 38.888 | 41.889 | 8 | 8 |
| switch-b2 | ether3 | 38.888 | 41.889 | 3 | 5 |
| switch-b2 | ether4 | 38.888 | 41.889 | 2 | 3 |
| switch-b2 | host1 | 38.888 | 41.889 | 2 | 3 |
| switch-b2 | inter-pair | 38.888 | 41.889 | 3 | 5 |
| switch-b2 | mgmt | 38.888 | 41.889 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00028 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00164 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.119 | 2.881 | 61 | 60 |
| host1 | eth2 | -0.119 | 2.881 | 3 | 2 |
| host2 | eth1 | -0.118 | 2.882 | 61 | 61 |
| host2 | eth2 | -0.118 | 2.882 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.881 | 6.882 | 80 | 86 |
| host1 | eth2 | 2.881 | 6.882 | 4 | 9 |
| host2 | eth1 | 2.882 | 6.882 | 81 | 83 |
| host2 | eth2 | 2.882 | 6.882 | 4 | 8 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.882 | 38.885 | 647 | 654 |
| host1 | eth2 | 6.882 | 38.885 | 30 | 42 |
| host2 | eth1 | 6.882 | 38.888 | 646 | 655 |
| host2 | eth2 | 6.882 | 38.888 | 33 | 41 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.885 | 41.886 | 61 | 61 |
| host1 | eth2 | 38.885 | 41.886 | 3 | 3 |
| host2 | eth1 | 38.888 | 41.888 | 61 | 61 |
| host2 | eth2 | 38.888 | 41.888 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.986 | test | reboot-a-secondary started in lab two-pair |
| -1.397 | state | lab state before the test, try 1: pass |
| -1.362 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.322 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.292 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.262 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.256 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.121 | state | All four switches run with spanning tree off. pass |
| -0.121 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.121 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.121 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.121 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | watching host bonds on host1, host2 |
| -0.120 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cc:18:03 |
| -0.119 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cc:18:03 |
| -0.119 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7d:b7:03 |
| -0.118 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7d:b7:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.853 | quiet window | clean |
| 3.853 | step | Baseline |
| 7.853 | step | Reboot switch-a2 |
| 7.944 | reboot | dispatching the reboot to switch-a2 |
| 7.987 | reboot | switch-a2 command returned: accepted |
| 8.881 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.885 | host2 eth2 | eligible yes → no |
| 13.885 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:7d:b7:03 → 00:00:00:00:00:00 |
| 14.885 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:be:1e:03 |
| 14.890 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 14.956 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 14.956 | switch-a1 log | bridge,warning "bridge" peer link down |
| 15.885 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:be:1e:03 → 52:54:00:7d:b7:03 |
| 15.962 | switch-a2 log | interface,info lo link up |
| 15.962 | switch-a2 log | interface,info mgmt link up |
| 15.962 | switch-a2 log | interface,info inter-pair link up |
| 15.962 | switch-a2 log | interface,info host2 link up |
| 15.962 | switch-a2 log | interface,info inter-pair link down |
| 15.962 | switch-a2 log | interface,info inter-pair link up |
| 15.962 | switch-a2 log | interface,info host2 link down |
| 15.962 | switch-a2 log | interface,info host2 link up |
| 16.885 | host2 eth2 | eligible no → yes |
| 17.363 | recovery | full lab state after reboot of switch-a2: fail |
| 23.508 | recovery | full lab state after reboot of switch-a2: pass |
| 39.508 | step | Reboot recovery |
| 42.509 | state | MLAG-state sampling stopped |
| 42.509 | state | host-bond sampling stopped |
| 42.509 | steps | last step ended |
| 44.236 | state | check after the steps: pass |
| 44.236 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.236 | state | All four switches run with spanning tree off. pass |
| 44.236 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.236 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.236 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.236 | streams | measurement ended; captures wait for final replies |
| 44.747 | stopped | captures and streams stopped |
| 44.787 | switch-a1 log | script,info networka reboot-a-secondary end |
| 44.822 | switch-a2 log | script,info networka reboot-a-secondary end |
| 44.847 | switch-b1 log | script,info networka reboot-a-secondary end |
| 44.875 | switch-b2 log | script,info networka reboot-a-secondary end |
| 44.878 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
