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

- Uptime before dispatch was 116 s. The switch reported 6 s at +9.18587 s.
- Full lab state was pass at +16.6131 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 39 samples, 2 unreachable, longest interval 5.0087 s.
- switch-b1 · 44 samples, 0 unreachable, longest interval 1.0008 s.
- switch-b2 · 44 samples, 0 unreachable, longest interval 1.00127 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.884 s; first unreachable sample: switch-a2 at 8.884 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.117 | 3.883 | 31 | 27 |
| switch-a1 | ether2 | -0.117 | 3.883 | 9 | 17 |
| switch-a1 | ether3 | -0.117 | 3.883 | 61 | 62 |
| switch-a1 | ether4 | -0.117 | 3.883 | 61 | 61 |
| switch-a1 | host2 | -0.117 | 3.883 | 61 | 61 |
| switch-a1 | inter-pair | -0.117 | 3.883 | 61 | 62 |
| switch-a1 | mgmt | -0.117 | 3.883 | 31 | 27 |
| switch-a2 | ether1 | -0.117 | 3.884 | 29 | 26 |
| switch-a2 | ether2 | -0.117 | 3.884 | 17 | 12 |
| switch-a2 | ether3 | -0.117 | 3.884 | 8 | 9 |
| switch-a2 | ether4 | -0.117 | 3.884 | 13 | 3 |
| switch-a2 | host2 | -0.117 | 3.884 | 13 | 3 |
| switch-a2 | inter-pair | -0.117 | 3.884 | 8 | 9 |
| switch-a2 | lo | -0.117 | 3.884 | 1 | 1 |
| switch-a2 | mgmt | -0.117 | 3.884 | 30 | 27 |
| switch-b1 | ether1 | -0.116 | 3.885 | 30 | 31 |
| switch-b1 | ether2 | -0.116 | 3.885 | 14 | 17 |
| switch-b1 | ether3 | -0.116 | 3.885 | 82 | 77 |
| switch-b1 | ether4 | -0.116 | 3.885 | 83 | 77 |
| switch-b1 | host1 | -0.116 | 3.885 | 83 | 77 |
| switch-b1 | inter-pair | -0.116 | 3.885 | 82 | 77 |
| switch-b1 | lo | -0.116 | 3.885 | 1 | 1 |
| switch-b1 | mgmt | -0.116 | 3.885 | 31 | 31 |
| switch-b2 | ether1 | -0.116 | 3.885 | 25 | 23 |
| switch-b2 | ether2 | -0.116 | 3.885 | 17 | 14 |
| switch-b2 | ether3 | -0.116 | 3.885 | 9 | 8 |
| switch-b2 | ether4 | -0.116 | 3.885 | 11 | 3 |
| switch-b2 | host1 | -0.116 | 3.885 | 11 | 3 |
| switch-b2 | inter-pair | -0.116 | 3.885 | 9 | 8 |
| switch-b2 | lo | -0.116 | 3.885 | 1 | 1 |
| switch-b2 | mgmt | -0.116 | 3.885 | 26 | 24 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.883 | 7.884 | 29 | 27 |
| switch-a1 | ether2 | 3.883 | 7.884 | 12 | 8 |
| switch-a1 | ether3 | 3.883 | 7.884 | 81 | 84 |
| switch-a1 | ether4 | 3.883 | 7.884 | 83 | 81 |
| switch-a1 | host2 | 3.883 | 7.884 | 83 | 81 |
| switch-a1 | inter-pair | 3.883 | 7.884 | 81 | 84 |
| switch-a1 | mgmt | 3.883 | 7.884 | 29 | 27 |
| switch-a2 | ether1 | 3.884 | 7.884 | 31 | 29 |
| switch-a2 | ether2 | 3.884 | 7.884 | 10 | 11 |
| switch-a2 | ether3 | 3.884 | 7.884 | 3 | 3 |
| switch-a2 | ether4 | 3.884 | 7.884 | 3 | 4 |
| switch-a2 | host2 | 3.884 | 7.884 | 3 | 4 |
| switch-a2 | inter-pair | 3.884 | 7.884 | 3 | 3 |
| switch-a2 | mgmt | 3.884 | 7.884 | 31 | 29 |
| switch-b1 | ether1 | 3.885 | 7.885 | 24 | 26 |
| switch-b1 | ether2 | 3.885 | 7.885 | 9 | 8 |
| switch-b1 | ether3 | 3.885 | 7.885 | 82 | 83 |
| switch-b1 | ether4 | 3.885 | 7.885 | 82 | 82 |
| switch-b1 | host1 | 3.885 | 7.885 | 82 | 82 |
| switch-b1 | inter-pair | 3.885 | 7.885 | 82 | 83 |
| switch-b1 | mgmt | 3.885 | 7.885 | 24 | 26 |
| switch-b2 | ether1 | 3.885 | 7.886 | 30 | 31 |
| switch-b2 | ether2 | 3.885 | 7.886 | 8 | 9 |
| switch-b2 | ether3 | 3.885 | 7.886 | 3 | 3 |
| switch-b2 | ether4 | 3.885 | 7.886 | 4 | 4 |
| switch-b2 | host1 | 3.885 | 7.886 | 4 | 4 |
| switch-b2 | inter-pair | 3.885 | 7.886 | 3 | 3 |
| switch-b2 | mgmt | 3.885 | 7.886 | 30 | 30 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.884 | 39.887 | 317 | 273 |
| switch-a1 | ether2 | 7.884 | 39.887 | 60 | 71 |
| switch-a1 | ether3 | 7.884 | 39.887 | 651 | 649 |
| switch-a1 | ether4 | 7.884 | 39.887 | 654 | 647 |
| switch-a1 | bridge | 7.884 | 39.887 | 4 | 0 |
| switch-a1 | host2 | 7.884 | 39.887 | 654 | 647 |
| switch-a1 | inter-pair | 7.884 | 39.887 | 651 | 649 |
| switch-a1 | lo | 7.884 | 39.887 | 1 | 1 |
| switch-a1 | mgmt | 7.884 | 39.887 | 318 | 270 |
| switch-a2 | ether1 | 7.884 | 40.165 | 351 | 288 |
| switch-a2 | ether2 | 7.884 | 40.165 | 61 | 53 |
| switch-a2 | ether3 | 7.884 | 40.165 | 32 | 28 |
| switch-a2 | ether4 | 7.884 | 40.165 | 32 | 24 |
| switch-a2 | bridge | 7.884 | 40.165 | 11 | 0 |
| switch-a2 | host2 | 7.884 | 40.165 | 32 | 24 |
| switch-a2 | inter-pair | 7.884 | 40.165 | 32 | 28 |
| switch-a2 | lo | 7.884 | 40.165 | 1 | 1 |
| switch-a2 | mgmt | 7.884 | 40.165 | 322 | 265 |
| switch-b1 | ether1 | 7.885 | 39.889 | 306 | 270 |
| switch-b1 | ether2 | 7.885 | 39.889 | 82 | 85 |
| switch-b1 | ether3 | 7.885 | 39.889 | 647 | 649 |
| switch-b1 | ether4 | 7.885 | 39.889 | 652 | 645 |
| switch-b1 | host1 | 7.885 | 39.889 | 652 | 645 |
| switch-b1 | inter-pair | 7.885 | 39.889 | 647 | 649 |
| switch-b1 | lo | 7.885 | 39.889 | 1 | 1 |
| switch-b1 | mgmt | 7.885 | 39.889 | 308 | 269 |
| switch-b2 | ether1 | 7.886 | 39.892 | 313 | 273 |
| switch-b2 | ether2 | 7.886 | 39.892 | 85 | 82 |
| switch-b2 | ether3 | 7.886 | 39.892 | 35 | 38 |
| switch-b2 | ether4 | 7.886 | 39.892 | 41 | 31 |
| switch-b2 | host1 | 7.886 | 39.892 | 41 | 31 |
| switch-b2 | inter-pair | 7.886 | 39.892 | 35 | 38 |
| switch-b2 | lo | 7.886 | 39.892 | 1 | 1 |
| switch-b2 | mgmt | 7.886 | 39.892 | 315 | 272 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 39.887 | 42.887 | 23 | 21 |
| switch-a1 | ether2 | 39.887 | 42.887 | 6 | 6 |
| switch-a1 | ether3 | 39.887 | 42.887 | 61 | 60 |
| switch-a1 | ether4 | 39.887 | 42.887 | 61 | 61 |
| switch-a1 | host2 | 39.887 | 42.887 | 61 | 61 |
| switch-a1 | inter-pair | 39.887 | 42.887 | 61 | 60 |
| switch-a1 | mgmt | 39.887 | 42.887 | 23 | 21 |
| switch-a2 | ether1 | 40.165 | 43.166 | 28 | 20 |
| switch-a2 | ether2 | 40.165 | 43.166 | 6 | 6 |
| switch-a2 | ether3 | 40.165 | 43.166 | 3 | 3 |
| switch-a2 | ether4 | 40.165 | 43.166 | 3 | 3 |
| switch-a2 | host2 | 40.165 | 43.166 | 3 | 3 |
| switch-a2 | inter-pair | 40.165 | 43.166 | 3 | 3 |
| switch-a2 | mgmt | 40.165 | 43.166 | 28 | 20 |
| switch-b1 | ether1 | 39.889 | 42.889 | 24 | 23 |
| switch-b1 | ether2 | 39.889 | 42.889 | 8 | 8 |
| switch-b1 | ether3 | 39.889 | 42.889 | 60 | 61 |
| switch-b1 | ether4 | 39.889 | 42.889 | 61 | 61 |
| switch-b1 | host1 | 39.889 | 42.889 | 61 | 61 |
| switch-b1 | inter-pair | 39.889 | 42.889 | 60 | 61 |
| switch-b1 | mgmt | 39.889 | 42.889 | 24 | 23 |
| switch-b2 | ether1 | 39.892 | 42.892 | 23 | 22 |
| switch-b2 | ether2 | 39.892 | 42.892 | 8 | 8 |
| switch-b2 | ether3 | 39.892 | 42.892 | 3 | 2 |
| switch-b2 | ether4 | 39.892 | 42.892 | 3 | 3 |
| switch-b2 | host1 | 39.892 | 42.892 | 3 | 3 |
| switch-b2 | inter-pair | 39.892 | 42.892 | 3 | 2 |
| switch-b2 | mgmt | 39.892 | 42.892 | 23 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00074 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.0012 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.115 | 3.886 | 80 | 85 |
| host1 | eth2 | -0.115 | 3.886 | 4 | 12 |
| host2 | eth1 | -0.115 | 3.887 | 79 | 82 |
| host2 | eth2 | -0.115 | 3.887 | 4 | 13 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.886 | 7.886 | 81 | 82 |
| host1 | eth2 | 3.886 | 7.886 | 3 | 3 |
| host2 | eth1 | 3.887 | 7.887 | 83 | 82 |
| host2 | eth2 | 3.887 | 7.887 | 3 | 3 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.886 | 39.892 | 647 | 654 |
| host1 | eth2 | 7.886 | 39.892 | 31 | 41 |
| host2 | eth1 | 7.887 | 39.894 | 647 | 654 |
| host2 | eth2 | 7.887 | 39.894 | 31 | 38 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.892 | 42.893 | 60 | 60 |
| host1 | eth2 | 39.892 | 42.893 | 3 | 3 |
| host2 | eth1 | 39.894 | 42.895 | 60 | 60 |
| host2 | eth2 | 39.894 | 42.895 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.025 | test | reboot-a-secondary started in lab two-pair |
| -1.422 | state | lab state before the test, try 1: pass |
| -1.401 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.360 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.327 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.291 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.290 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.118 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | watching host bonds on host1, host2 |
| -0.117 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:45:03 |
| -0.115 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:45:03 |
| -0.115 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3b:89:03 |
| -0.115 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3b:89:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.908 | quiet window | clean |
| 3.908 | step | Baseline |
| 7.908 | step | Reboot switch-a2 |
| 8.020 | reboot | dispatching the reboot to switch-a2 |
| 8.053 | reboot | switch-a2 command returned: accepted |
| 8.053 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.053 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.055 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.055 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.884 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.884 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.889 | host2 eth2 | eligible yes → no |
| 13.889 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:3b:89:03 → 00:00:00:00:00:00 |
| 14.893 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.889 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:55:7c:03 |
| 16.294 | switch-a2 log | interface,info lo link up |
| 16.294 | switch-a2 log | interface,info mgmt link up |
| 16.294 | switch-a2 log | interface,info inter-pair link up |
| 16.294 | switch-a2 log | interface,info host2 link up |
| 18.444 | recovery | full lab state after reboot of switch-a2: fail |
| 21.029 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.066 | switch-a2 log | interface,info inter-pair link down |
| 23.068 | switch-a2 log | interface,info inter-pair link up |
| 23.075 | switch-a2 log | interface,info host2 link down |
| 23.076 | switch-a2 log | interface,info host2 link up |
| 23.164 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.885 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.890 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:55:7c:03 → 52:54:00:3b:89:03 |
| 24.633 | recovery | full lab state after reboot of switch-a2: pass |
| 40.633 | step | Reboot recovery |
| 43.634 | state | MLAG-state sampling stopped |
| 43.634 | state | host-bond sampling stopped |
| 43.635 | steps | last step ended |
| 45.379 | state | check after the steps: pass |
| 45.379 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.379 | state | All four switches run with spanning tree off. pass |
| 45.379 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 45.379 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.379 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.379 | streams | measurement ended; captures wait for final replies |
| 45.889 | stopped | captures and streams stopped |
| 45.927 | switch-a1 log | script,info networka reboot-a-secondary end |
| 45.964 | switch-a2 log | script,info networka reboot-a-secondary end |
| 45.989 | switch-b1 log | script,info networka reboot-a-secondary end |
| 46.026 | switch-b2 log | script,info networka reboot-a-secondary end |
| 46.036 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
