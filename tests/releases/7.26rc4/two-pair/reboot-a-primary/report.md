# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 127 at one ping every 100 ms | 7.48801 to 7.69597 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 127 at one ping every 100 ms | 7.48801 to 7.69601 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 267 s. The switch reported 5 s at +8.367 s.
- Full lab state was pass at +21.8511 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 44 samples, 2 unreachable, longest interval 5.00794 s.
- switch-a2 · 49 samples, 0 unreachable, longest interval 1.00015 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00179 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00162 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.875 s; first unreachable sample: switch-a1 at 8.874 s; traffic back: host1-to-host2 at 15.700 s, host2-to-host1 at 15.708 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.127 | 3.874 | 126 | 103 |
| switch-a1 | ether2 | -0.127 | 3.874 | 13 | 18 |
| switch-a1 | ether3 | -0.127 | 3.874 | 82 | 81 |
| switch-a1 | ether4 | -0.127 | 3.874 | 82 | 82 |
| switch-a1 | host2 | -0.127 | 3.874 | 82 | 82 |
| switch-a1 | inter-pair | -0.127 | 3.874 | 82 | 81 |
| switch-a1 | mgmt | -0.127 | 3.874 | 125 | 102 |
| switch-a2 | ether1 | -0.126 | 3.874 | 59 | 52 |
| switch-a2 | ether2 | -0.126 | 3.874 | 13 | 8 |
| switch-a2 | ether3 | -0.126 | 3.874 | 9 | 4 |
| switch-a2 | ether4 | -0.126 | 3.874 | 9 | 4 |
| switch-a2 | host2 | -0.126 | 3.874 | 9 | 4 |
| switch-a2 | inter-pair | -0.126 | 3.874 | 9 | 4 |
| switch-a2 | lo | -0.126 | 3.874 | 1 | 1 |
| switch-a2 | mgmt | -0.126 | 3.874 | 60 | 53 |
| switch-b1 | ether1 | -0.126 | 3.875 | 146 | 106 |
| switch-b1 | ether2 | -0.126 | 3.875 | 17 | 21 |
| switch-b1 | ether3 | -0.126 | 3.875 | 83 | 84 |
| switch-b1 | ether4 | -0.126 | 3.875 | 83 | 83 |
| switch-b1 | host1 | -0.126 | 3.875 | 83 | 83 |
| switch-b1 | inter-pair | -0.126 | 3.875 | 83 | 84 |
| switch-b1 | mgmt | -0.126 | 3.875 | 145 | 105 |
| switch-b2 | ether1 | -0.125 | 3.875 | 107 | 85 |
| switch-b2 | ether2 | -0.125 | 3.875 | 13 | 13 |
| switch-b2 | ether3 | -0.125 | 3.875 | 5 | 5 |
| switch-b2 | ether4 | -0.125 | 3.875 | 5 | 5 |
| switch-b2 | host1 | -0.125 | 3.875 | 10 | 6 |
| switch-b2 | inter-pair | -0.125 | 3.875 | 6 | 11 |
| switch-b2 | mgmt | -0.125 | 3.875 | 112 | 90 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.874 | 7.874 | 27 | 26 |
| switch-a1 | ether2 | 3.874 | 7.874 | 10 | 10 |
| switch-a1 | ether3 | 3.874 | 7.874 | 79 | 79 |
| switch-a1 | ether4 | 3.874 | 7.874 | 79 | 80 |
| switch-a1 | host2 | 3.874 | 7.874 | 79 | 80 |
| switch-a1 | inter-pair | 3.874 | 7.874 | 79 | 79 |
| switch-a1 | mgmt | 3.874 | 7.874 | 27 | 26 |
| switch-a2 | ether1 | 3.874 | 7.874 | 31 | 31 |
| switch-a2 | ether2 | 3.874 | 7.874 | 10 | 10 |
| switch-a2 | ether3 | 3.874 | 7.874 | 4 | 3 |
| switch-a2 | ether4 | 3.874 | 7.874 | 4 | 4 |
| switch-a2 | host2 | 3.874 | 7.874 | 4 | 4 |
| switch-a2 | inter-pair | 3.874 | 7.874 | 4 | 3 |
| switch-a2 | mgmt | 3.874 | 7.874 | 31 | 31 |
| switch-b1 | ether1 | 3.875 | 7.875 | 31 | 30 |
| switch-b1 | ether2 | 3.875 | 7.875 | 10 | 10 |
| switch-b1 | ether3 | 3.875 | 7.875 | 79 | 79 |
| switch-b1 | ether4 | 3.875 | 7.875 | 79 | 80 |
| switch-b1 | host1 | 3.875 | 7.875 | 79 | 80 |
| switch-b1 | inter-pair | 3.875 | 7.875 | 79 | 79 |
| switch-b1 | mgmt | 3.875 | 7.875 | 31 | 30 |
| switch-b2 | ether1 | 3.875 | 7.875 | 27 | 26 |
| switch-b2 | ether2 | 3.875 | 7.875 | 14 | 10 |
| switch-b2 | ether3 | 3.875 | 7.875 | 3 | 9 |
| switch-b2 | ether4 | 3.875 | 7.875 | 7 | 4 |
| switch-b2 | host1 | 3.875 | 7.875 | 2 | 3 |
| switch-b2 | inter-pair | 3.875 | 7.875 | 2 | 3 |
| switch-b2 | mgmt | 3.875 | 7.875 | 22 | 21 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.874 | 44.948 | 424 | 351 |
| switch-a1 | ether2 | 7.874 | 44.948 | 106 | 107 |
| switch-a1 | ether3 | 7.874 | 44.948 | 469 | 530 |
| switch-a1 | ether4 | 7.874 | 44.948 | 483 | 485 |
| switch-a1 | bridge | 7.874 | 44.948 | 10 | 0 |
| switch-a1 | host2 | 7.874 | 44.948 | 483 | 485 |
| switch-a1 | inter-pair | 7.874 | 44.948 | 469 | 530 |
| switch-a1 | lo | 7.874 | 44.948 | 1 | 1 |
| switch-a1 | mgmt | 7.874 | 44.948 | 398 | 331 |
| switch-a2 | ether1 | 7.874 | 44.878 | 373 | 322 |
| switch-a2 | ether2 | 7.874 | 44.878 | 110 | 117 |
| switch-a2 | ether3 | 7.874 | 44.878 | 96 | 39 |
| switch-a2 | ether4 | 7.874 | 44.878 | 75 | 126 |
| switch-a2 | bridge | 7.874 | 44.878 | 4 | 0 |
| switch-a2 | host2 | 7.874 | 44.878 | 75 | 126 |
| switch-a2 | inter-pair | 7.874 | 44.878 | 96 | 39 |
| switch-a2 | lo | 7.874 | 44.878 | 1 | 1 |
| switch-a2 | mgmt | 7.874 | 44.878 | 375 | 322 |
| switch-b1 | ether1 | 7.875 | 44.880 | 384 | 335 |
| switch-b1 | ether2 | 7.875 | 44.880 | 102 | 93 |
| switch-b1 | ether3 | 7.875 | 44.880 | 621 | 496 |
| switch-b1 | ether4 | 7.875 | 44.880 | 510 | 677 |
| switch-b1 | host1 | 7.875 | 44.880 | 510 | 677 |
| switch-b1 | inter-pair | 7.875 | 44.880 | 621 | 496 |
| switch-b1 | lo | 7.875 | 44.880 | 2 | 2 |
| switch-b1 | mgmt | 7.875 | 44.880 | 388 | 336 |
| switch-b2 | ether1 | 7.875 | 44.880 | 372 | 340 |
| switch-b2 | ether2 | 7.875 | 44.880 | 94 | 98 |
| switch-b2 | ether3 | 7.875 | 44.880 | 39 | 96 |
| switch-b2 | ether4 | 7.875 | 44.880 | 99 | 36 |
| switch-b2 | host1 | 7.875 | 44.880 | 100 | 37 |
| switch-b2 | inter-pair | 7.875 | 44.880 | 40 | 97 |
| switch-b2 | lo | 7.875 | 44.880 | 1 | 1 |
| switch-b2 | mgmt | 7.875 | 44.880 | 385 | 349 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.948 | 47.949 | 24 | 24 |
| switch-a1 | ether2 | 44.948 | 47.949 | 15 | 6 |
| switch-a1 | ether3 | 44.948 | 47.949 | 69 | 66 |
| switch-a1 | ether4 | 44.948 | 47.949 | 70 | 61 |
| switch-a1 | host2 | 44.948 | 47.949 | 70 | 61 |
| switch-a1 | inter-pair | 44.948 | 47.949 | 69 | 66 |
| switch-a1 | lo | 44.948 | 47.949 | 1 | 1 |
| switch-a1 | mgmt | 44.948 | 47.949 | 26 | 26 |
| switch-a2 | ether1 | 44.878 | 47.878 | 24 | 22 |
| switch-a2 | ether2 | 44.878 | 47.878 | 6 | 11 |
| switch-a2 | ether3 | 44.878 | 47.878 | 2 | 3 |
| switch-a2 | ether4 | 44.878 | 47.878 | 3 | 3 |
| switch-a2 | host2 | 44.878 | 47.878 | 3 | 3 |
| switch-a2 | inter-pair | 44.878 | 47.878 | 2 | 3 |
| switch-a2 | mgmt | 44.878 | 47.878 | 24 | 22 |
| switch-b1 | ether1 | 44.880 | 47.880 | 25 | 24 |
| switch-b1 | ether2 | 44.880 | 47.880 | 12 | 8 |
| switch-b1 | ether3 | 44.880 | 47.880 | 61 | 69 |
| switch-b1 | ether4 | 44.880 | 47.880 | 65 | 61 |
| switch-b1 | host1 | 44.880 | 47.880 | 65 | 61 |
| switch-b1 | inter-pair | 44.880 | 47.880 | 61 | 69 |
| switch-b1 | mgmt | 44.880 | 47.880 | 25 | 24 |
| switch-b2 | ether1 | 44.880 | 47.881 | 34 | 33 |
| switch-b2 | ether2 | 44.880 | 47.881 | 10 | 19 |
| switch-b2 | ether3 | 44.880 | 47.881 | 4 | 3 |
| switch-b2 | ether4 | 44.880 | 47.881 | 3 | 4 |
| switch-b2 | host1 | 44.880 | 47.881 | 2 | 3 |
| switch-b2 | inter-pair | 44.880 | 47.881 | 3 | 2 |
| switch-b2 | mgmt | 44.880 | 47.881 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00428 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00669 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.123 | 3.877 | 79 | 80 |
| host1 | eth2 | -0.123 | 3.877 | 3 | 8 |
| host2 | eth1 | -0.124 | 3.877 | 80 | 80 |
| host2 | eth2 | -0.124 | 3.877 | 4 | 8 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.877 | 7.878 | 82 | 82 |
| host1 | eth2 | 3.877 | 7.878 | 4 | 3 |
| host2 | eth1 | 3.877 | 7.877 | 82 | 81 |
| host2 | eth2 | 3.877 | 7.877 | 3 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.878 | 44.889 | 676 | 508 |
| host1 | eth2 | 7.878 | 44.889 | 36 | 99 |
| host2 | eth1 | 7.877 | 44.890 | 530 | 515 |
| host2 | eth2 | 7.877 | 44.890 | 126 | 75 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.889 | 47.890 | 61 | 65 |
| host1 | eth2 | 44.889 | 47.890 | 3 | 3 |
| host2 | eth1 | 44.890 | 47.890 | 60 | 64 |
| host2 | eth2 | 44.890 | 47.890 | 3 | 3 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.106 | test | reboot-a-primary started in lab two-pair |
| -0.474 | state | lab state before the test, try 1: pass |
| -0.448 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.425 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.401 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.375 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.372 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.127 | state | All four switches run with spanning tree off. pass |
| -0.127 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.127 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.127 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.127 | state | watching host bonds on host1, host2 |
| -0.127 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.126 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.126 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:06:03 |
| -0.124 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:06:03 |
| -0.123 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f9:b3:03 |
| -0.123 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f9:b3:03 |
| -0.110 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.891 | quiet window | clean |
| 3.891 | step | Baseline |
| 7.891 | step | Reboot switch-a1 |
| 7.984 | reboot | dispatching the reboot to switch-a1 |
| 8.017 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.017 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.018 | reboot | switch-a1 command returned: accepted |
| 8.019 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.019 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.212 | host1-to-host2 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, request absent at destination |
| 8.220 | host2-to-host1 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, reply absent at source, request absent at destination |
| 8.874 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.875 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.878 | host2 eth1 | eligible yes → no; between 9.877 and 10.943 s |
| 13.878 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:50:06:03 → 00:00:00:00:00:00; between 12.878 and 13.943 s |
| 14.882 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.878 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:50:06:03; between 14.878 and 15.943 s |
| 16.069 | switch-a1 log | interface,info lo link up |
| 16.069 | switch-a1 log | interface,info mgmt link up |
| 16.069 | switch-a1 log | interface,info inter-pair link up |
| 16.069 | switch-a1 log | interface,info host2 link up |
| 17.461 | host1-to-host2 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.512 to 5.715 s, request absent at destination |
| 17.477 | host2-to-host1 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.511 to 5.72 s, request absent at destination |
| 17.513 | recovery | full lab state after reboot of switch-a1: fail |
| 20.761 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.030 | switch-a1 log | interface,info inter-pair link down |
| 23.030 | switch-a1 log | interface,info inter-pair link up |
| 23.037 | switch-a1 log | interface,info host2 link down |
| 23.042 | switch-a1 log | interface,info host2 link up |
| 23.675 | recovery | full lab state after reboot of switch-a1: fail |
| 23.876 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.879 | host2 eth1 | eligible no → yes; between 22.879 and 23.929 s |
| 23.947 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.835 | recovery | full lab state after reboot of switch-a1: pass |
| 45.835 | step | Reboot recovery |
| 48.836 | state | MLAG-state sampling stopped |
| 48.836 | state | host-bond sampling stopped |
| 48.837 | steps | last step ended |
| 49.705 | state | check after the steps: pass |
| 49.705 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.705 | state | All four switches run with spanning tree off. pass |
| 49.705 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.705 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.705 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.705 | streams | measurement ended; captures wait for final replies |
| 50.216 | stopped | captures and streams stopped |
| 50.237 | switch-a1 log | script,info networka reboot-a-primary end |
| 50.262 | switch-a2 log | script,info networka reboot-a-primary end |
| 50.291 | switch-b1 log | script,info networka reboot-a-primary end |
| 50.313 | switch-b2 log | script,info networka reboot-a-primary end |
| 50.317 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
