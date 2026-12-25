# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 127 at one ping every 100 ms | 7.48701 to 7.69503 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 127 at one ping every 100 ms | 7.488 to 7.69603 s | fail |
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

- Uptime before dispatch was 223 s. The switch reported 5 s at +8.33546 s.
- Full lab state was pass at +22.8229 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00087 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00019 s.
- switch-b1 · 45 samples, 2 unreachable, longest interval 5.00981 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00187 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.887 s; first unreachable sample: switch-b1 at 8.884 s; traffic back: host1-to-host2 at 15.698 s, host2-to-host1 at 15.706 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.119 | 2.882 | 102 | 80 |
| switch-a1 | ether2 | -0.119 | 2.882 | 11 | 6 |
| switch-a1 | ether3 | -0.119 | 2.882 | 50 | 45 |
| switch-a1 | ether4 | -0.119 | 2.882 | 50 | 45 |
| switch-a1 | host2 | -0.119 | 2.882 | 50 | 45 |
| switch-a1 | inter-pair | -0.119 | 2.882 | 50 | 45 |
| switch-a1 | lo | -0.119 | 2.882 | 1 | 1 |
| switch-a1 | mgmt | -0.119 | 2.882 | 103 | 81 |
| switch-a2 | ether1 | -0.118 | 2.882 | 58 | 48 |
| switch-a2 | ether2 | -0.118 | 2.882 | 6 | 11 |
| switch-a2 | ether3 | -0.118 | 2.882 | 2 | 3 |
| switch-a2 | ether4 | -0.118 | 2.882 | 2 | 3 |
| switch-a2 | host2 | -0.118 | 2.882 | 2 | 3 |
| switch-a2 | inter-pair | -0.118 | 2.882 | 2 | 3 |
| switch-a2 | mgmt | -0.118 | 2.882 | 57 | 47 |
| switch-b1 | ether1 | -0.118 | 2.883 | 119 | 85 |
| switch-b1 | ether2 | -0.118 | 2.883 | 12 | 8 |
| switch-b1 | ether3 | -0.118 | 2.883 | 41 | 46 |
| switch-b1 | ether4 | -0.118 | 2.883 | 44 | 41 |
| switch-b1 | host1 | -0.118 | 2.883 | 44 | 41 |
| switch-b1 | inter-pair | -0.118 | 2.883 | 41 | 46 |
| switch-b1 | mgmt | -0.118 | 2.883 | 119 | 85 |
| switch-b2 | ether1 | -0.117 | 2.883 | 148 | 100 |
| switch-b2 | ether2 | -0.117 | 2.883 | 8 | 12 |
| switch-b2 | ether3 | -0.117 | 2.883 | 2 | 3 |
| switch-b2 | ether4 | -0.117 | 2.883 | 3 | 2 |
| switch-b2 | host1 | -0.117 | 2.883 | 3 | 2 |
| switch-b2 | inter-pair | -0.117 | 2.883 | 2 | 3 |
| switch-b2 | mgmt | -0.117 | 2.883 | 147 | 99 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.882 | 6.882 | 30 | 29 |
| switch-a1 | ether2 | 2.882 | 6.882 | 10 | 10 |
| switch-a1 | ether3 | 2.882 | 6.882 | 82 | 81 |
| switch-a1 | ether4 | 2.882 | 6.882 | 82 | 82 |
| switch-a1 | host2 | 2.882 | 6.882 | 82 | 82 |
| switch-a1 | inter-pair | 2.882 | 6.882 | 82 | 81 |
| switch-a1 | mgmt | 2.882 | 6.882 | 30 | 29 |
| switch-a2 | ether1 | 2.882 | 6.882 | 31 | 30 |
| switch-a2 | ether2 | 2.882 | 6.882 | 10 | 10 |
| switch-a2 | ether3 | 2.882 | 6.882 | 4 | 4 |
| switch-a2 | ether4 | 2.882 | 6.882 | 4 | 3 |
| switch-a2 | host2 | 2.882 | 6.882 | 4 | 3 |
| switch-a2 | inter-pair | 2.882 | 6.882 | 4 | 4 |
| switch-a2 | mgmt | 2.882 | 6.882 | 31 | 30 |
| switch-b1 | ether1 | 2.883 | 6.884 | 33 | 30 |
| switch-b1 | ether2 | 2.883 | 6.884 | 8 | 8 |
| switch-b1 | ether3 | 2.883 | 6.884 | 79 | 79 |
| switch-b1 | ether4 | 2.883 | 6.884 | 80 | 80 |
| switch-b1 | host1 | 2.883 | 6.884 | 80 | 80 |
| switch-b1 | inter-pair | 2.883 | 6.884 | 79 | 79 |
| switch-b1 | mgmt | 2.883 | 6.884 | 32 | 29 |
| switch-b2 | ether1 | 2.883 | 6.886 | 31 | 31 |
| switch-b2 | ether2 | 2.883 | 6.886 | 7 | 7 |
| switch-b2 | ether3 | 2.883 | 6.886 | 4 | 3 |
| switch-b2 | ether4 | 2.883 | 6.886 | 4 | 4 |
| switch-b2 | host1 | 2.883 | 6.886 | 4 | 4 |
| switch-b2 | inter-pair | 2.883 | 6.886 | 4 | 3 |
| switch-b2 | mgmt | 2.883 | 6.886 | 31 | 31 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.882 | 45.886 | 412 | 362 |
| switch-a1 | ether2 | 6.882 | 45.886 | 109 | 105 |
| switch-a1 | ether3 | 6.882 | 45.886 | 649 | 545 |
| switch-a1 | ether4 | 6.882 | 45.886 | 547 | 708 |
| switch-a1 | host2 | 6.882 | 45.886 | 547 | 708 |
| switch-a1 | inter-pair | 6.882 | 45.886 | 649 | 545 |
| switch-a1 | lo | 6.882 | 45.886 | 1 | 1 |
| switch-a1 | mgmt | 6.882 | 45.886 | 414 | 362 |
| switch-a2 | ether1 | 6.882 | 45.886 | 416 | 373 |
| switch-a2 | ether2 | 6.882 | 45.886 | 105 | 109 |
| switch-a2 | ether3 | 6.882 | 45.886 | 40 | 95 |
| switch-a2 | ether4 | 6.882 | 45.886 | 97 | 38 |
| switch-a2 | host2 | 6.882 | 45.886 | 97 | 38 |
| switch-a2 | inter-pair | 6.882 | 45.886 | 40 | 95 |
| switch-a2 | lo | 6.882 | 45.886 | 1 | 1 |
| switch-a2 | mgmt | 6.882 | 45.886 | 418 | 373 |
| switch-b1 | ether1 | 6.884 | 45.959 | 450 | 381 |
| switch-b1 | ether2 | 6.884 | 45.959 | 121 | 112 |
| switch-b1 | ether3 | 6.884 | 45.959 | 519 | 576 |
| switch-b1 | ether4 | 6.884 | 45.959 | 532 | 527 |
| switch-b1 | bridge | 6.884 | 45.959 | 10 | 0 |
| switch-b1 | host1 | 6.884 | 45.959 | 532 | 527 |
| switch-b1 | inter-pair | 6.884 | 45.959 | 519 | 576 |
| switch-b1 | lo | 6.884 | 45.959 | 2 | 2 |
| switch-b1 | mgmt | 6.884 | 45.959 | 428 | 362 |
| switch-b2 | ether1 | 6.886 | 45.891 | 405 | 365 |
| switch-b2 | ether2 | 6.886 | 45.891 | 117 | 125 |
| switch-b2 | ether3 | 6.886 | 45.891 | 96 | 41 |
| switch-b2 | ether4 | 6.886 | 45.891 | 81 | 120 |
| switch-b2 | bridge | 6.886 | 45.891 | 4 | 0 |
| switch-b2 | host1 | 6.886 | 45.891 | 81 | 120 |
| switch-b2 | inter-pair | 6.886 | 45.891 | 96 | 41 |
| switch-b2 | lo | 6.886 | 45.891 | 2 | 2 |
| switch-b2 | mgmt | 6.886 | 45.891 | 409 | 367 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.886 | 48.887 | 24 | 23 |
| switch-a1 | ether2 | 45.886 | 48.887 | 8 | 8 |
| switch-a1 | ether3 | 45.886 | 48.887 | 61 | 60 |
| switch-a1 | ether4 | 45.886 | 48.887 | 61 | 61 |
| switch-a1 | host2 | 45.886 | 48.887 | 61 | 61 |
| switch-a1 | inter-pair | 45.886 | 48.887 | 61 | 60 |
| switch-a1 | mgmt | 45.886 | 48.887 | 24 | 23 |
| switch-a2 | ether1 | 45.886 | 48.886 | 28 | 20 |
| switch-a2 | ether2 | 45.886 | 48.886 | 8 | 8 |
| switch-a2 | ether3 | 45.886 | 48.886 | 3 | 3 |
| switch-a2 | ether4 | 45.886 | 48.886 | 3 | 3 |
| switch-a2 | host2 | 45.886 | 48.886 | 3 | 3 |
| switch-a2 | inter-pair | 45.886 | 48.886 | 3 | 3 |
| switch-a2 | mgmt | 45.886 | 48.886 | 28 | 20 |
| switch-b1 | ether1 | 45.959 | 48.959 | 24 | 24 |
| switch-b1 | ether2 | 45.959 | 48.959 | 8 | 8 |
| switch-b1 | ether3 | 45.959 | 48.959 | 60 | 61 |
| switch-b1 | ether4 | 45.959 | 48.959 | 60 | 61 |
| switch-b1 | host1 | 45.959 | 48.959 | 60 | 61 |
| switch-b1 | inter-pair | 45.959 | 48.959 | 60 | 61 |
| switch-b1 | mgmt | 45.959 | 48.959 | 24 | 24 |
| switch-b2 | ether1 | 45.891 | 48.892 | 29 | 21 |
| switch-b2 | ether2 | 45.891 | 48.892 | 6 | 11 |
| switch-b2 | ether3 | 45.891 | 48.892 | 2 | 3 |
| switch-b2 | ether4 | 45.891 | 48.892 | 3 | 3 |
| switch-b2 | host1 | 45.891 | 48.892 | 3 | 3 |
| switch-b2 | inter-pair | 45.891 | 48.892 | 2 | 3 |
| switch-b2 | mgmt | 45.891 | 48.892 | 29 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00179 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00588 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.116 | 2.885 | 61 | 65 |
| host1 | eth2 | -0.116 | 2.885 | 2 | 3 |
| host2 | eth1 | -0.115 | 2.885 | 60 | 66 |
| host2 | eth2 | -0.115 | 2.885 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.885 | 6.886 | 80 | 80 |
| host1 | eth2 | 2.885 | 6.886 | 4 | 4 |
| host2 | eth1 | 2.885 | 6.886 | 80 | 79 |
| host2 | eth2 | 2.885 | 6.886 | 4 | 3 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.886 | 45.893 | 580 | 558 |
| host1 | eth2 | 6.886 | 45.893 | 120 | 81 |
| host2 | eth1 | 6.886 | 45.900 | 709 | 548 |
| host2 | eth2 | 6.886 | 45.900 | 37 | 98 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.893 | 48.894 | 61 | 60 |
| host1 | eth2 | 45.893 | 48.894 | 3 | 3 |
| host2 | eth1 | 45.900 | 48.900 | 61 | 60 |
| host2 | eth2 | 45.900 | 48.900 | 3 | 2 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.138 | test | reboot-b-primary started in lab two-pair-strict |
| -0.514 | state | lab state before the test, try 1: pass |
| -0.486 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.451 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.419 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.393 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.391 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.119 | state | All four switches run with spanning tree off. pass |
| -0.119 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.119 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.119 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | watching host bonds on host1, host2 |
| -0.119 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.118 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5f:e2:03 |
| -0.116 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5f:e2:03 |
| -0.115 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:0d:03 |
| -0.115 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:41:0d:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.878 | quiet window | clean |
| 3.878 | step | Baseline |
| 7.879 | step | Reboot switch-b1 |
| 7.995 | reboot | dispatching the reboot to switch-b1 |
| 8.028 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.028 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.028 | reboot | switch-b1 command returned: accepted |
| 8.030 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.030 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.211 | host1-to-host2 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.487 to 7.695 s, reply absent at source, request absent at destination |
| 8.218 | host2-to-host1 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, request absent at destination |
| 8.884 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.887 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.889 | host1 eth1 | eligible yes → no; between 9.887 and 10.955 s |
| 13.889 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:5f:e2:03 → 00:00:00:00:00:00; between 12.888 and 13.954 s |
| 14.894 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.889 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:5f:e2:03; between 14.889 and 15.940 s |
| 16.111 | switch-b1 log | interface,info lo link up |
| 16.111 | switch-b1 log | interface,info mgmt link up |
| 16.111 | switch-b1 log | interface,info inter-pair link up |
| 16.111 | switch-b1 log | interface,info host1 link up |
| 17.467 | host1-to-host2 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.511 to 5.72 s, request absent at destination |
| 17.474 | host2-to-host1 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.512 to 5.72 s, request absent at destination |
| 17.822 | recovery | full lab state after reboot of switch-b1: fail |
| 20.741 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.029 | switch-b1 log | interface,info inter-pair link down |
| 23.029 | switch-b1 log | interface,info inter-pair link up |
| 23.035 | switch-b1 log | interface,info host1 link down |
| 23.038 | switch-b1 log | interface,info host1 link up |
| 23.889 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.891 | host1 eth1 | eligible no → yes; between 22.890 and 23.980 s |
| 23.957 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.337 | recovery | full lab state after reboot of switch-b1: fail |
| 30.818 | recovery | full lab state after reboot of switch-b1: pass |
| 46.818 | step | Reboot recovery |
| 49.819 | state | MLAG-state sampling stopped |
| 49.819 | state | host-bond sampling stopped |
| 49.820 | steps | last step ended |
| 50.676 | state | check after the steps: pass |
| 50.676 | state | All four switches run RouterOS 7.26rc4. pass |
| 50.676 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.676 | state | All four switches run with spanning tree off. pass |
| 50.676 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.676 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.676 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.676 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.676 | streams | measurement ended; captures wait for final replies |
| 51.192 | stopped | captures and streams stopped |
| 51.226 | switch-a1 log | script,info networka reboot-b-primary end |
| 51.270 | switch-a2 log | script,info networka reboot-b-primary end |
| 51.301 | switch-b1 log | script,info networka reboot-b-primary end |
| 51.341 | switch-b2 log | script,info networka reboot-b-primary end |
| 51.349 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
