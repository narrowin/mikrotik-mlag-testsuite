# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 127 at one ping every 100 ms | 7.38497 to 7.59204 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 128 at one ping every 100 ms | 7.38401 to 7.59649 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 167 s. The switch reported 5 s at +8.34714 s.
- Full lab state was pass at +21.8694 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00087 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00018 s.
- switch-b1 · 44 samples, 2 unreachable, longest interval 5.00864 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00036 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.886 s; first unreachable sample: switch-b1 at 8.886 s; traffic back: host1-to-host2 at 15.598 s, host2-to-host1 at 15.597 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.116 | 3.885 | 27 | 26 |
| switch-a1 | ether2 | -0.116 | 3.885 | 10 | 13 |
| switch-a1 | ether3 | -0.116 | 3.885 | 64 | 64 |
| switch-a1 | ether4 | -0.116 | 3.885 | 64 | 64 |
| switch-a1 | host2 | -0.116 | 3.885 | 64 | 64 |
| switch-a1 | inter-pair | -0.116 | 3.885 | 64 | 64 |
| switch-a1 | mgmt | -0.116 | 3.885 | 27 | 26 |
| switch-a2 | ether1 | -0.116 | 3.885 | 28 | 23 |
| switch-a2 | ether2 | -0.116 | 3.885 | 13 | 10 |
| switch-a2 | ether3 | -0.116 | 3.885 | 4 | 4 |
| switch-a2 | ether4 | -0.116 | 3.885 | 4 | 4 |
| switch-a2 | host2 | -0.116 | 3.885 | 4 | 4 |
| switch-a2 | inter-pair | -0.116 | 3.885 | 4 | 4 |
| switch-a2 | mgmt | -0.116 | 3.885 | 27 | 22 |
| switch-b1 | ether1 | -0.115 | 3.885 | 53 | 47 |
| switch-b1 | ether2 | -0.115 | 3.885 | 10 | 10 |
| switch-b1 | ether3 | -0.115 | 3.885 | 61 | 62 |
| switch-b1 | ether4 | -0.115 | 3.885 | 62 | 61 |
| switch-b1 | host1 | -0.115 | 3.885 | 62 | 61 |
| switch-b1 | inter-pair | -0.115 | 3.885 | 61 | 62 |
| switch-b1 | mgmt | -0.115 | 3.885 | 52 | 46 |
| switch-b2 | ether1 | -0.115 | 3.885 | 51 | 46 |
| switch-b2 | ether2 | -0.115 | 3.885 | 10 | 10 |
| switch-b2 | ether3 | -0.115 | 3.885 | 3 | 4 |
| switch-b2 | ether4 | -0.115 | 3.885 | 4 | 3 |
| switch-b2 | host1 | -0.115 | 3.885 | 4 | 3 |
| switch-b2 | inter-pair | -0.115 | 3.885 | 3 | 4 |
| switch-b2 | mgmt | -0.115 | 3.885 | 50 | 45 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.885 | 7.885 | 30 | 28 |
| switch-a1 | ether2 | 3.885 | 7.885 | 8 | 8 |
| switch-a1 | ether3 | 3.885 | 7.885 | 81 | 81 |
| switch-a1 | ether4 | 3.885 | 7.885 | 81 | 81 |
| switch-a1 | host2 | 3.885 | 7.885 | 81 | 81 |
| switch-a1 | inter-pair | 3.885 | 7.885 | 81 | 81 |
| switch-a1 | mgmt | 3.885 | 7.885 | 30 | 28 |
| switch-a2 | ether1 | 3.885 | 7.885 | 27 | 27 |
| switch-a2 | ether2 | 3.885 | 7.885 | 10 | 10 |
| switch-a2 | ether3 | 3.885 | 7.885 | 3 | 3 |
| switch-a2 | ether4 | 3.885 | 7.885 | 3 | 4 |
| switch-a2 | host2 | 3.885 | 7.885 | 3 | 4 |
| switch-a2 | inter-pair | 3.885 | 7.885 | 3 | 3 |
| switch-a2 | mgmt | 3.885 | 7.885 | 27 | 27 |
| switch-b1 | ether1 | 3.885 | 7.886 | 32 | 29 |
| switch-b1 | ether2 | 3.885 | 7.886 | 10 | 10 |
| switch-b1 | ether3 | 3.885 | 7.886 | 80 | 79 |
| switch-b1 | ether4 | 3.885 | 7.886 | 80 | 80 |
| switch-b1 | host1 | 3.885 | 7.886 | 80 | 80 |
| switch-b1 | inter-pair | 3.885 | 7.886 | 80 | 79 |
| switch-b1 | mgmt | 3.885 | 7.886 | 32 | 29 |
| switch-b2 | ether1 | 3.885 | 7.886 | 29 | 27 |
| switch-b2 | ether2 | 3.885 | 7.886 | 10 | 10 |
| switch-b2 | ether3 | 3.885 | 7.886 | 4 | 3 |
| switch-b2 | ether4 | 3.885 | 7.886 | 4 | 4 |
| switch-b2 | host1 | 3.885 | 7.886 | 4 | 4 |
| switch-b2 | inter-pair | 3.885 | 7.886 | 4 | 3 |
| switch-b2 | mgmt | 3.885 | 7.886 | 29 | 27 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.885 | 45.889 | 380 | 323 |
| switch-a1 | ether2 | 7.885 | 45.889 | 108 | 104 |
| switch-a1 | ether3 | 7.885 | 45.889 | 628 | 523 |
| switch-a1 | ether4 | 7.885 | 45.889 | 526 | 686 |
| switch-a1 | host2 | 7.885 | 45.889 | 526 | 686 |
| switch-a1 | inter-pair | 7.885 | 45.889 | 628 | 523 |
| switch-a1 | lo | 7.885 | 45.889 | 1 | 1 |
| switch-a1 | mgmt | 7.885 | 45.889 | 382 | 322 |
| switch-a2 | ether1 | 7.885 | 45.889 | 373 | 338 |
| switch-a2 | ether2 | 7.885 | 45.889 | 102 | 106 |
| switch-a2 | ether3 | 7.885 | 45.889 | 40 | 93 |
| switch-a2 | ether4 | 7.885 | 45.889 | 95 | 36 |
| switch-a2 | host2 | 7.885 | 45.889 | 95 | 36 |
| switch-a2 | inter-pair | 7.885 | 45.889 | 40 | 93 |
| switch-a2 | lo | 7.885 | 45.889 | 1 | 1 |
| switch-a2 | mgmt | 7.885 | 45.889 | 375 | 337 |
| switch-b1 | ether1 | 7.886 | 44.990 | 419 | 345 |
| switch-b1 | ether2 | 7.886 | 44.990 | 117 | 107 |
| switch-b1 | ether3 | 7.886 | 44.990 | 496 | 556 |
| switch-b1 | ether4 | 7.886 | 44.990 | 510 | 504 |
| switch-b1 | bridge | 7.886 | 44.990 | 10 | 0 |
| switch-b1 | host1 | 7.886 | 44.990 | 510 | 504 |
| switch-b1 | inter-pair | 7.886 | 44.990 | 496 | 556 |
| switch-b1 | lo | 7.886 | 44.990 | 2 | 2 |
| switch-b1 | mgmt | 7.886 | 44.990 | 394 | 326 |
| switch-b2 | ether1 | 7.886 | 45.890 | 371 | 331 |
| switch-b2 | ether2 | 7.886 | 45.890 | 113 | 126 |
| switch-b2 | ether3 | 7.886 | 45.890 | 92 | 40 |
| switch-b2 | ether4 | 7.886 | 45.890 | 81 | 118 |
| switch-b2 | bridge | 7.886 | 45.890 | 4 | 0 |
| switch-b2 | host1 | 7.886 | 45.890 | 81 | 118 |
| switch-b2 | inter-pair | 7.886 | 45.890 | 92 | 40 |
| switch-b2 | lo | 7.886 | 45.890 | 2 | 2 |
| switch-b2 | mgmt | 7.886 | 45.890 | 375 | 332 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.889 | 48.889 | 26 | 20 |
| switch-a1 | ether2 | 45.889 | 48.889 | 8 | 8 |
| switch-a1 | ether3 | 45.889 | 48.889 | 61 | 60 |
| switch-a1 | ether4 | 45.889 | 48.889 | 61 | 61 |
| switch-a1 | host2 | 45.889 | 48.889 | 61 | 61 |
| switch-a1 | inter-pair | 45.889 | 48.889 | 61 | 60 |
| switch-a1 | mgmt | 45.889 | 48.889 | 26 | 20 |
| switch-a2 | ether1 | 45.889 | 48.889 | 23 | 21 |
| switch-a2 | ether2 | 45.889 | 48.889 | 8 | 8 |
| switch-a2 | ether3 | 45.889 | 48.889 | 3 | 3 |
| switch-a2 | ether4 | 45.889 | 48.889 | 3 | 3 |
| switch-a2 | host2 | 45.889 | 48.889 | 3 | 3 |
| switch-a2 | inter-pair | 45.889 | 48.889 | 3 | 3 |
| switch-a2 | mgmt | 45.889 | 48.889 | 23 | 21 |
| switch-b1 | ether1 | 44.990 | 47.990 | 24 | 24 |
| switch-b1 | ether2 | 44.990 | 47.990 | 6 | 6 |
| switch-b1 | ether3 | 44.990 | 47.990 | 59 | 60 |
| switch-b1 | ether4 | 44.990 | 47.990 | 59 | 60 |
| switch-b1 | host1 | 44.990 | 47.990 | 59 | 60 |
| switch-b1 | inter-pair | 44.990 | 47.990 | 59 | 60 |
| switch-b1 | mgmt | 44.990 | 47.990 | 24 | 24 |
| switch-b2 | ether1 | 45.890 | 48.891 | 26 | 22 |
| switch-b2 | ether2 | 45.890 | 48.891 | 6 | 6 |
| switch-b2 | ether3 | 45.890 | 48.891 | 3 | 2 |
| switch-b2 | ether4 | 45.890 | 48.891 | 3 | 3 |
| switch-b2 | host1 | 45.890 | 48.891 | 3 | 3 |
| switch-b2 | inter-pair | 45.890 | 48.891 | 3 | 2 |
| switch-b2 | mgmt | 45.890 | 48.891 | 26 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00244 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00161 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.114 | 3.887 | 79 | 80 |
| host1 | eth2 | -0.114 | 3.887 | 3 | 4 |
| host2 | eth1 | -0.113 | 3.888 | 80 | 79 |
| host2 | eth2 | -0.113 | 3.888 | 4 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.887 | 7.887 | 82 | 81 |
| host1 | eth2 | 3.887 | 7.887 | 4 | 3 |
| host2 | eth1 | 3.888 | 7.888 | 82 | 82 |
| host2 | eth2 | 3.888 | 7.888 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.887 | 45.897 | 561 | 539 |
| host1 | eth2 | 7.887 | 45.897 | 118 | 82 |
| host2 | eth1 | 7.888 | 45.897 | 688 | 528 |
| host2 | eth2 | 7.888 | 45.897 | 37 | 95 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.897 | 48.897 | 61 | 60 |
| host1 | eth2 | 45.897 | 48.897 | 3 | 3 |
| host2 | eth1 | 45.897 | 48.897 | 60 | 60 |
| host2 | eth2 | 45.897 | 48.897 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.028 | test | reboot-b-primary started in lab two-pair |
| -1.422 | state | lab state before the test, try 1: pass |
| -1.389 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.350 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.310 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.270 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.260 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| -0.115 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.114 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:45:03 |
| -0.114 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:45:03 |
| -0.113 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3b:89:03 |
| -0.113 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3b:89:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.931 | quiet window | clean |
| 3.931 | step | Baseline |
| 7.931 | step | Reboot switch-b1 |
| 8.048 | reboot | dispatching the reboot to switch-b1 |
| 8.085 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.085 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.087 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.087 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.091 | reboot | switch-b1 command returned: accepted |
| 8.213 | host2-to-host1 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.384 to 7.596 s, request absent at destination |
| 8.213 | host1-to-host2 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.385 to 7.592 s, reply absent at source, request absent at destination |
| 8.886 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.886 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 11.889 | host1 eth1 | eligible yes → no |
| 14.889 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:04:45:03 → 00:00:00:00:00:00 |
| 14.895 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.890 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:04:45:03 |
| 16.021 | switch-b1 log | interface,info lo link up |
| 16.021 | switch-b1 log | interface,info mgmt link up |
| 16.021 | switch-b1 log | interface,info inter-pair link up |
| 16.021 | switch-b1 log | interface,info host1 link up |
| 17.357 | host2-to-host1 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.932 s, request absent at destination |
| 17.429 | host1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.616 to 5.828 s, request absent at destination |
| 17.573 | recovery | full lab state after reboot of switch-b1: fail |
| 20.703 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.089 | switch-b1 log | interface,info inter-pair link down |
| 23.089 | switch-b1 log | interface,info inter-pair link up |
| 23.095 | switch-b1 log | interface,info host1 link down |
| 23.096 | switch-b1 log | interface,info host1 link up |
| 23.763 | recovery | full lab state after reboot of switch-b1: fail |
| 23.888 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.892 | host1 eth1 | eligible no → yes |
| 23.988 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.917 | recovery | full lab state after reboot of switch-b1: pass |
| 45.918 | step | Reboot recovery |
| 48.918 | state | MLAG-state sampling stopped |
| 48.963 | state | host-bond sampling stopped |
| 48.964 | steps | last step ended |
| 50.720 | state | check after the steps: pass |
| 50.720 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.720 | state | All four switches run with spanning tree off. pass |
| 50.720 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.720 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.720 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.720 | streams | measurement ended; captures wait for final replies |
| 51.229 | stopped | captures and streams stopped |
| 51.255 | switch-a1 log | script,info networka reboot-b-primary end |
| 51.294 | switch-a2 log | script,info networka reboot-b-primary end |
| 51.333 | switch-b1 log | script,info networka reboot-b-primary end |
| 51.372 | switch-b2 log | script,info networka reboot-b-primary end |
| 51.381 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
