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

- Uptime before dispatch was 213 s. The switch reported 5 s at +7.4184 s.
- Full lab state was pass at +14.721 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 0 unreachable, longest interval 1.0001 s.
- switch-a2 · 42 samples, 0 unreachable, longest interval 1.00028 s.
- switch-b1 · 42 samples, 0 unreachable, longest interval 1.00017 s.
- switch-b2 · 38 samples, 2 unreachable, longest interval 5.00743 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: none; first unreachable sample: switch-b2 at 8.887 s; no stream had an outage; a state other than connected in the step: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-b2 connected, switch-a2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.114 | 2.886 | 22 | 22 |
| switch-a1 | ether2 | -0.114 | 2.886 | 6 | 6 |
| switch-a1 | ether3 | -0.114 | 2.886 | 48 | 49 |
| switch-a1 | ether4 | -0.114 | 2.886 | 48 | 49 |
| switch-a1 | host2 | -0.114 | 2.886 | 48 | 49 |
| switch-a1 | inter-pair | -0.114 | 2.886 | 48 | 49 |
| switch-a1 | mgmt | -0.114 | 2.886 | 21 | 21 |
| switch-a2 | ether1 | -0.113 | 2.887 | 22 | 22 |
| switch-a2 | ether2 | -0.113 | 2.887 | 6 | 6 |
| switch-a2 | ether3 | -0.113 | 2.887 | 3 | 2 |
| switch-a2 | ether4 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | host2 | -0.113 | 2.887 | 3 | 3 |
| switch-a2 | inter-pair | -0.113 | 2.887 | 3 | 2 |
| switch-a2 | mgmt | -0.113 | 2.887 | 21 | 21 |
| switch-b1 | ether1 | -0.114 | 2.886 | 49 | 39 |
| switch-b1 | ether2 | -0.114 | 2.886 | 8 | 7 |
| switch-b1 | ether3 | -0.114 | 2.886 | 41 | 41 |
| switch-b1 | ether4 | -0.114 | 2.886 | 41 | 41 |
| switch-b1 | host1 | -0.114 | 2.886 | 41 | 41 |
| switch-b1 | inter-pair | -0.114 | 2.886 | 41 | 41 |
| switch-b1 | mgmt | -0.114 | 2.886 | 49 | 39 |
| switch-b2 | ether1 | -0.114 | 2.887 | 21 | 20 |
| switch-b2 | ether2 | -0.114 | 2.887 | 7 | 7 |
| switch-b2 | ether3 | -0.114 | 2.887 | 3 | 2 |
| switch-b2 | ether4 | -0.114 | 2.887 | 2 | 3 |
| switch-b2 | host1 | -0.114 | 2.887 | 2 | 3 |
| switch-b2 | inter-pair | -0.114 | 2.887 | 3 | 2 |
| switch-b2 | mgmt | -0.114 | 2.887 | 20 | 19 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.886 | 6.886 | 31 | 29 |
| switch-a1 | ether2 | 2.886 | 6.886 | 10 | 10 |
| switch-a1 | ether3 | 2.886 | 6.886 | 82 | 81 |
| switch-a1 | ether4 | 2.886 | 6.886 | 82 | 82 |
| switch-a1 | host2 | 2.886 | 6.886 | 82 | 82 |
| switch-a1 | inter-pair | 2.886 | 6.886 | 82 | 81 |
| switch-a1 | mgmt | 2.886 | 6.886 | 31 | 29 |
| switch-a2 | ether1 | 2.887 | 6.887 | 31 | 31 |
| switch-a2 | ether2 | 2.887 | 6.887 | 10 | 10 |
| switch-a2 | ether3 | 2.887 | 6.887 | 4 | 4 |
| switch-a2 | ether4 | 2.887 | 6.887 | 4 | 3 |
| switch-a2 | host2 | 2.887 | 6.887 | 4 | 3 |
| switch-a2 | inter-pair | 2.887 | 6.887 | 4 | 4 |
| switch-a2 | mgmt | 2.887 | 6.887 | 31 | 31 |
| switch-b1 | ether1 | 2.886 | 6.887 | 31 | 27 |
| switch-b1 | ether2 | 2.886 | 6.887 | 11 | 12 |
| switch-b1 | ether3 | 2.886 | 6.887 | 80 | 80 |
| switch-b1 | ether4 | 2.886 | 6.887 | 80 | 80 |
| switch-b1 | host1 | 2.886 | 6.887 | 80 | 80 |
| switch-b1 | inter-pair | 2.886 | 6.887 | 80 | 80 |
| switch-b1 | mgmt | 2.886 | 6.887 | 31 | 27 |
| switch-b2 | ether1 | 2.887 | 6.887 | 29 | 27 |
| switch-b2 | ether2 | 2.887 | 6.887 | 10 | 10 |
| switch-b2 | ether3 | 2.887 | 6.887 | 4 | 4 |
| switch-b2 | ether4 | 2.887 | 6.887 | 4 | 4 |
| switch-b2 | host1 | 2.887 | 6.887 | 4 | 4 |
| switch-b2 | inter-pair | 2.887 | 6.887 | 4 | 4 |
| switch-b2 | mgmt | 2.887 | 6.887 | 29 | 27 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.886 | 37.889 | 305 | 254 |
| switch-a1 | ether2 | 6.886 | 37.889 | 83 | 83 |
| switch-a1 | ether3 | 6.886 | 37.889 | 629 | 631 |
| switch-a1 | ether4 | 6.886 | 37.889 | 633 | 626 |
| switch-a1 | host2 | 6.886 | 37.889 | 633 | 626 |
| switch-a1 | inter-pair | 6.886 | 37.889 | 629 | 631 |
| switch-a1 | lo | 6.886 | 37.889 | 1 | 1 |
| switch-a1 | mgmt | 6.886 | 37.889 | 307 | 252 |
| switch-a2 | ether1 | 6.887 | 37.890 | 300 | 270 |
| switch-a2 | ether2 | 6.887 | 37.890 | 83 | 83 |
| switch-a2 | ether3 | 6.887 | 37.890 | 34 | 39 |
| switch-a2 | ether4 | 6.887 | 37.890 | 37 | 30 |
| switch-a2 | host2 | 6.887 | 37.890 | 37 | 30 |
| switch-a2 | inter-pair | 6.887 | 37.890 | 34 | 39 |
| switch-a2 | lo | 6.887 | 37.890 | 1 | 1 |
| switch-a2 | mgmt | 6.887 | 37.890 | 302 | 268 |
| switch-b1 | ether1 | 6.887 | 37.890 | 306 | 261 |
| switch-b1 | ether2 | 6.887 | 37.890 | 90 | 87 |
| switch-b1 | ether3 | 6.887 | 37.890 | 651 | 650 |
| switch-b1 | ether4 | 6.887 | 37.890 | 655 | 646 |
| switch-b1 | bridge | 6.887 | 37.890 | 2 | 0 |
| switch-b1 | host1 | 6.887 | 37.890 | 655 | 646 |
| switch-b1 | inter-pair | 6.887 | 37.890 | 651 | 650 |
| switch-b1 | lo | 6.887 | 37.890 | 1 | 1 |
| switch-b1 | mgmt | 6.887 | 37.890 | 307 | 259 |
| switch-b2 | ether1 | 6.887 | 37.897 | 351 | 278 |
| switch-b2 | ether2 | 6.887 | 37.897 | 80 | 74 |
| switch-b2 | ether3 | 6.887 | 37.897 | 33 | 29 |
| switch-b2 | ether4 | 6.887 | 37.897 | 33 | 26 |
| switch-b2 | bridge | 6.887 | 37.897 | 8 | 0 |
| switch-b2 | host1 | 6.887 | 37.897 | 33 | 26 |
| switch-b2 | inter-pair | 6.887 | 37.897 | 33 | 29 |
| switch-b2 | lo | 6.887 | 37.897 | 1 | 1 |
| switch-b2 | mgmt | 6.887 | 37.897 | 325 | 259 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 37.889 | 40.889 | 24 | 22 |
| switch-a1 | ether2 | 37.889 | 40.889 | 13 | 8 |
| switch-a1 | ether3 | 37.889 | 40.889 | 66 | 60 |
| switch-a1 | ether4 | 37.889 | 40.889 | 66 | 60 |
| switch-a1 | host2 | 37.889 | 40.889 | 66 | 60 |
| switch-a1 | inter-pair | 37.889 | 40.889 | 66 | 60 |
| switch-a1 | lo | 37.889 | 40.889 | 1 | 1 |
| switch-a1 | mgmt | 37.889 | 40.889 | 26 | 24 |
| switch-a2 | ether1 | 37.890 | 40.891 | 24 | 23 |
| switch-a2 | ether2 | 37.890 | 40.891 | 8 | 13 |
| switch-a2 | ether3 | 37.890 | 40.891 | 2 | 3 |
| switch-a2 | ether4 | 37.890 | 40.891 | 2 | 3 |
| switch-a2 | host2 | 37.890 | 40.891 | 2 | 3 |
| switch-a2 | inter-pair | 37.890 | 40.891 | 2 | 3 |
| switch-a2 | mgmt | 37.890 | 40.891 | 24 | 23 |
| switch-b1 | ether1 | 37.890 | 40.890 | 24 | 21 |
| switch-b1 | ether2 | 37.890 | 40.890 | 12 | 8 |
| switch-b1 | ether3 | 37.890 | 40.890 | 61 | 65 |
| switch-b1 | ether4 | 37.890 | 40.890 | 65 | 61 |
| switch-b1 | host1 | 37.890 | 40.890 | 65 | 61 |
| switch-b1 | inter-pair | 37.890 | 40.890 | 61 | 65 |
| switch-b1 | mgmt | 37.890 | 40.890 | 24 | 20 |
| switch-b2 | ether1 | 37.897 | 40.897 | 28 | 22 |
| switch-b2 | ether2 | 37.897 | 40.897 | 8 | 12 |
| switch-b2 | ether3 | 37.897 | 40.897 | 3 | 2 |
| switch-b2 | ether4 | 37.897 | 40.897 | 3 | 3 |
| switch-b2 | host1 | 37.897 | 40.897 | 3 | 3 |
| switch-b2 | inter-pair | 37.897 | 40.897 | 3 | 2 |
| switch-b2 | mgmt | 37.897 | 40.897 | 28 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.0015 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00081 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.113 | 2.887 | 61 | 61 |
| host1 | eth2 | -0.113 | 2.887 | 2 | 3 |
| host2 | eth1 | -0.113 | 2.888 | 60 | 61 |
| host2 | eth2 | -0.113 | 2.888 | 3 | 2 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.887 | 6.888 | 80 | 80 |
| host1 | eth2 | 2.887 | 6.888 | 4 | 3 |
| host2 | eth1 | 2.888 | 6.888 | 80 | 80 |
| host2 | eth2 | 2.888 | 6.888 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.888 | 37.893 | 626 | 634 |
| host1 | eth2 | 6.888 | 37.893 | 34 | 39 |
| host2 | eth1 | 6.888 | 37.894 | 626 | 633 |
| host2 | eth2 | 6.888 | 37.894 | 30 | 37 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 37.893 | 40.893 | 60 | 65 |
| host1 | eth2 | 37.893 | 40.893 | 3 | 2 |
| host2 | eth1 | 37.894 | 40.894 | 61 | 66 |
| host2 | eth2 | 37.894 | 40.894 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.017 | test | reboot-b-secondary started in lab two-pair |
| -1.448 | state | lab state before the test, try 1: pass |
| -1.417 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.374 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.335 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.290 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.286 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.115 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | watching host bonds on host1, host2 |
| -0.114 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.113 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c6:31:03 |
| -0.113 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c6:31:03 |
| -0.113 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:9a:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:9a:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.841 | quiet window | clean |
| 3.841 | step | Baseline |
| 7.841 | step | Reboot switch-b2 |
| 7.940 | reboot | dispatching the reboot to switch-b2 |
| 7.983 | reboot | switch-b2 command returned: accepted |
| 8.887 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.890 | host1 eth2 | eligible yes → no |
| 13.890 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:c6:31:03 → 52:54:00:ac:3e:03 |
| 14.458 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 14.458 | switch-b1 log | bridge,warning "bridge" peer link down |
| 14.890 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:ac:3e:03 → 52:54:00:c6:31:03 |
| 14.895 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.466 | switch-b2 log | interface,info lo link up |
| 15.466 | switch-b2 log | interface,info mgmt link up |
| 15.466 | switch-b2 log | interface,info inter-pair link up |
| 15.466 | switch-b2 log | interface,info host1 link up |
| 15.466 | switch-b2 log | interface,info inter-pair link down |
| 15.466 | switch-b2 log | interface,info inter-pair link up |
| 15.466 | switch-b2 log | interface,info host1 link down |
| 15.466 | switch-b2 log | interface,info host1 link up |
| 16.493 | recovery | full lab state after reboot of switch-b2: fail |
| 16.890 | host1 eth2 | eligible no → yes |
| 22.661 | recovery | full lab state after reboot of switch-b2: pass |
| 38.661 | step | Reboot recovery |
| 41.662 | state | MLAG-state sampling stopped |
| 41.662 | state | host-bond sampling stopped |
| 41.662 | steps | last step ended |
| 43.394 | state | check after the steps: pass |
| 43.394 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 43.394 | state | All four switches run with spanning tree off. pass |
| 43.394 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 43.394 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 43.394 | state | Both cables of every host are eligible in its LACP bond. pass |
| 43.395 | streams | measurement ended; captures wait for final replies |
| 43.904 | stopped | captures and streams stopped |
| 43.925 | switch-a1 log | script,info networka reboot-b-secondary end |
| 43.959 | switch-a2 log | script,info networka reboot-b-secondary end |
| 43.984 | switch-b1 log | script,info networka reboot-b-secondary end |
| 44.010 | switch-b2 log | script,info networka reboot-b-secondary end |
| 44.014 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
