# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 129 at one ping every 100 ms | 6.86402 to 7.07202 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 129 at one ping every 100 ms | 6.86403 to 7.07202 s | fail |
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

- Uptime before dispatch was 226 s. The switch reported 5 s at +8.20068 s.
- Full lab state was pass at +22.5961 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 244 frames (122 from 52:54:00:38:a0:01, 122 from 52:54:00:9c:9e:01), most in 10 s: 56, from 6.69536 s (Baseline), most in 1 s: 12 · pass.
- switch-a2:eth1 · 244 frames (122 from 52:54:00:38:a0:01, 122 from 52:54:00:9c:9e:01), most in 10 s: 56, from 6.69535 s (Baseline), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 201 frames (98 from 52:54:00:51:9d:01, 103 from 52:54:00:e1:7d:01), most in 10 s: 67, from 22.0474 s (Reboot switch-b1), most in 1 s: 31 · pass.
- switch-b2:eth1 · 201 frames (98 from 52:54:00:51:9d:01, 103 from 52:54:00:e1:7d:01), most in 10 s: 67, from 22.0474 s (Reboot switch-b1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00185 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00014 s.
- switch-b1 · 46 samples, 2 unreachable, longest interval 5.00732 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00262 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.879 s; first unreachable sample: switch-b1 at 8.878 s; traffic back: host1-to-host2 at 14.973 s, host2-to-host1 at 14.973 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.123 | 2.877 | 67 | 56 |
| switch-a1 | ether2 | -0.123 | 2.877 | 8 | 12 |
| switch-a1 | ether3 | -0.123 | 2.877 | 48 | 49 |
| switch-a1 | ether4 | -0.123 | 2.877 | 48 | 49 |
| switch-a1 | host2 | -0.123 | 2.877 | 48 | 49 |
| switch-a1 | inter-pair | -0.123 | 2.877 | 48 | 49 |
| switch-a1 | mgmt | -0.123 | 2.877 | 66 | 55 |
| switch-a2 | ether1 | -0.124 | 2.876 | 123 | 93 |
| switch-a2 | ether2 | -0.124 | 2.876 | 12 | 8 |
| switch-a2 | ether3 | -0.124 | 2.876 | 2 | 8 |
| switch-a2 | ether4 | -0.124 | 2.876 | 6 | 2 |
| switch-a2 | host2 | -0.124 | 2.876 | 6 | 2 |
| switch-a2 | inter-pair | -0.124 | 2.876 | 2 | 8 |
| switch-a2 | mgmt | -0.124 | 2.876 | 123 | 93 |
| switch-b1 | ether1 | -0.123 | 2.877 | 60 | 50 |
| switch-b1 | ether2 | -0.123 | 2.877 | 7 | 12 |
| switch-b1 | ether3 | -0.123 | 2.877 | 54 | 55 |
| switch-b1 | ether4 | -0.123 | 2.877 | 55 | 55 |
| switch-b1 | host1 | -0.123 | 2.877 | 55 | 55 |
| switch-b1 | inter-pair | -0.123 | 2.877 | 54 | 55 |
| switch-b1 | mgmt | -0.123 | 2.877 | 59 | 49 |
| switch-b2 | ether1 | -0.123 | 2.878 | 59 | 50 |
| switch-b2 | ether2 | -0.123 | 2.878 | 12 | 7 |
| switch-b2 | ether3 | -0.123 | 2.878 | 8 | 3 |
| switch-b2 | ether4 | -0.123 | 2.878 | 8 | 3 |
| switch-b2 | host1 | -0.123 | 2.878 | 8 | 3 |
| switch-b2 | inter-pair | -0.123 | 2.878 | 8 | 3 |
| switch-b2 | lo | -0.123 | 2.878 | 1 | 1 |
| switch-b2 | mgmt | -0.123 | 2.878 | 60 | 51 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.877 | 6.877 | 30 | 27 |
| switch-a1 | ether2 | 2.877 | 6.877 | 8 | 8 |
| switch-a1 | ether3 | 2.877 | 6.877 | 82 | 82 |
| switch-a1 | ether4 | 2.877 | 6.877 | 82 | 82 |
| switch-a1 | host2 | 2.877 | 6.877 | 82 | 82 |
| switch-a1 | inter-pair | 2.877 | 6.877 | 82 | 82 |
| switch-a1 | mgmt | 2.877 | 6.877 | 30 | 27 |
| switch-a2 | ether1 | 2.876 | 6.877 | 30 | 30 |
| switch-a2 | ether2 | 2.876 | 6.877 | 8 | 8 |
| switch-a2 | ether3 | 2.876 | 6.877 | 4 | 4 |
| switch-a2 | ether4 | 2.876 | 6.877 | 4 | 4 |
| switch-a2 | host2 | 2.876 | 6.877 | 4 | 4 |
| switch-a2 | inter-pair | 2.876 | 6.877 | 4 | 4 |
| switch-a2 | mgmt | 2.876 | 6.877 | 30 | 30 |
| switch-b1 | ether1 | 2.877 | 6.877 | 30 | 29 |
| switch-b1 | ether2 | 2.877 | 6.877 | 8 | 8 |
| switch-b1 | ether3 | 2.877 | 6.877 | 80 | 79 |
| switch-b1 | ether4 | 2.877 | 6.877 | 80 | 80 |
| switch-b1 | host1 | 2.877 | 6.877 | 80 | 80 |
| switch-b1 | inter-pair | 2.877 | 6.877 | 80 | 79 |
| switch-b1 | mgmt | 2.877 | 6.877 | 30 | 29 |
| switch-b2 | ether1 | 2.878 | 6.878 | 28 | 28 |
| switch-b2 | ether2 | 2.878 | 6.878 | 8 | 8 |
| switch-b2 | ether3 | 2.878 | 6.878 | 3 | 4 |
| switch-b2 | ether4 | 2.878 | 6.878 | 4 | 4 |
| switch-b2 | host1 | 2.878 | 6.878 | 4 | 4 |
| switch-b2 | inter-pair | 2.878 | 6.878 | 3 | 4 |
| switch-b2 | mgmt | 2.878 | 6.878 | 28 | 28 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.877 | 45.882 | 414 | 368 |
| switch-a1 | ether2 | 6.877 | 45.882 | 112 | 103 |
| switch-a1 | ether3 | 6.877 | 45.882 | 643 | 539 |
| switch-a1 | ether4 | 6.877 | 45.882 | 543 | 702 |
| switch-a1 | host2 | 6.877 | 45.882 | 543 | 702 |
| switch-a1 | inter-pair | 6.877 | 45.882 | 643 | 539 |
| switch-a1 | lo | 6.877 | 45.882 | 1 | 1 |
| switch-a1 | mgmt | 6.877 | 45.882 | 416 | 368 |
| switch-a2 | ether1 | 6.877 | 45.881 | 418 | 364 |
| switch-a2 | ether2 | 6.877 | 45.881 | 103 | 112 |
| switch-a2 | ether3 | 6.877 | 45.881 | 40 | 84 |
| switch-a2 | ether4 | 6.877 | 45.881 | 87 | 38 |
| switch-a2 | host2 | 6.877 | 45.881 | 87 | 38 |
| switch-a2 | inter-pair | 6.877 | 45.881 | 40 | 84 |
| switch-a2 | lo | 6.877 | 45.881 | 1 | 1 |
| switch-a2 | mgmt | 6.877 | 45.881 | 420 | 364 |
| switch-b1 | ether1 | 6.877 | 46.085 | 453 | 384 |
| switch-b1 | ether2 | 6.877 | 46.085 | 115 | 110 |
| switch-b1 | ether3 | 6.877 | 46.085 | 520 | 590 |
| switch-b1 | ether4 | 6.877 | 46.085 | 534 | 539 |
| switch-b1 | bridge | 6.877 | 46.085 | 10 | 0 |
| switch-b1 | host1 | 6.877 | 46.085 | 534 | 539 |
| switch-b1 | inter-pair | 6.877 | 46.085 | 520 | 590 |
| switch-b1 | lo | 6.877 | 46.085 | 2 | 2 |
| switch-b1 | mgmt | 6.877 | 46.085 | 429 | 366 |
| switch-b2 | ether1 | 6.878 | 45.888 | 407 | 369 |
| switch-b2 | ether2 | 6.878 | 45.888 | 113 | 122 |
| switch-b2 | ether3 | 6.878 | 45.888 | 85 | 40 |
| switch-b2 | ether4 | 6.878 | 45.888 | 76 | 113 |
| switch-b2 | bridge | 6.878 | 45.888 | 4 | 0 |
| switch-b2 | host1 | 6.878 | 45.888 | 76 | 113 |
| switch-b2 | inter-pair | 6.878 | 45.888 | 85 | 40 |
| switch-b2 | lo | 6.878 | 45.888 | 1 | 1 |
| switch-b2 | mgmt | 6.878 | 45.888 | 409 | 369 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.882 | 48.883 | 25 | 20 |
| switch-a1 | ether2 | 45.882 | 48.883 | 8 | 13 |
| switch-a1 | ether3 | 45.882 | 48.883 | 61 | 60 |
| switch-a1 | ether4 | 45.882 | 48.883 | 61 | 61 |
| switch-a1 | host2 | 45.882 | 48.883 | 61 | 61 |
| switch-a1 | inter-pair | 45.882 | 48.883 | 61 | 60 |
| switch-a1 | mgmt | 45.882 | 48.883 | 25 | 20 |
| switch-a2 | ether1 | 45.881 | 48.881 | 28 | 20 |
| switch-a2 | ether2 | 45.881 | 48.881 | 13 | 8 |
| switch-a2 | ether3 | 45.881 | 48.881 | 8 | 3 |
| switch-a2 | ether4 | 45.881 | 48.881 | 8 | 3 |
| switch-a2 | host2 | 45.881 | 48.881 | 8 | 3 |
| switch-a2 | inter-pair | 45.881 | 48.881 | 8 | 3 |
| switch-a2 | lo | 45.881 | 48.881 | 1 | 1 |
| switch-a2 | mgmt | 45.881 | 48.881 | 30 | 22 |
| switch-b1 | ether1 | 46.085 | 49.086 | 22 | 22 |
| switch-b1 | ether2 | 46.085 | 49.086 | 8 | 12 |
| switch-b1 | ether3 | 46.085 | 49.086 | 60 | 61 |
| switch-b1 | ether4 | 46.085 | 49.086 | 60 | 61 |
| switch-b1 | host1 | 46.085 | 49.086 | 60 | 61 |
| switch-b1 | inter-pair | 46.085 | 49.086 | 60 | 61 |
| switch-b1 | mgmt | 46.085 | 49.086 | 22 | 22 |
| switch-b2 | ether1 | 45.888 | 48.888 | 27 | 19 |
| switch-b2 | ether2 | 45.888 | 48.888 | 12 | 8 |
| switch-b2 | ether3 | 45.888 | 48.888 | 2 | 8 |
| switch-b2 | ether4 | 45.888 | 48.888 | 7 | 3 |
| switch-b2 | host1 | 45.888 | 48.888 | 7 | 3 |
| switch-b2 | inter-pair | 45.888 | 48.888 | 2 | 8 |
| switch-b2 | mgmt | 45.888 | 48.888 | 27 | 19 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00031 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00138 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.122 | 2.878 | 60 | 61 |
| host1 | eth2 | -0.122 | 2.878 | 3 | 7 |
| host2 | eth1 | -0.122 | 2.879 | 61 | 61 |
| host2 | eth2 | -0.122 | 2.879 | 3 | 6 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.878 | 6.878 | 80 | 80 |
| host1 | eth2 | 2.878 | 6.878 | 4 | 4 |
| host2 | eth1 | 2.879 | 6.879 | 80 | 80 |
| host2 | eth2 | 2.879 | 6.879 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.878 | 45.882 | 586 | 553 |
| host1 | eth2 | 6.878 | 45.882 | 114 | 76 |
| host2 | eth1 | 6.879 | 45.885 | 701 | 543 |
| host2 | eth2 | 6.879 | 45.885 | 38 | 87 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.882 | 48.882 | 60 | 61 |
| host1 | eth2 | 45.882 | 48.882 | 2 | 7 |
| host2 | eth1 | 45.885 | 48.885 | 61 | 61 |
| host2 | eth2 | 45.885 | 48.885 | 2 | 8 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.515316 to 50.9423 s, switch-a2 -0.472583 to 50.9832 s, switch-b1 -0.430705 to 51.0228 s, switch-b2 -0.389976 to 51.0645 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.140 | test | reboot-b-primary started in lab two-pair-strict |
| -0.553 | state | lab state before the test, try 1: pass |
| -0.515 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.473 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.431 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.390 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.382 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.124 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.124 | state | All four switches run with spanning tree off. pass |
| -0.124 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.124 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.124 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.124 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | watching host bonds on host1, host2 |
| -0.124 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.123 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.122 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e1:7d:03 |
| -0.122 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e1:7d:03 |
| -0.122 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:a0:03 |
| -0.122 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:a0:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.835 | quiet window | clean |
| 3.835 | step | Baseline |
| 7.835 | step | Reboot switch-b1 |
| 7.925 | reboot | dispatching the reboot to switch-b1 |
| 7.963 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.963 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.965 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.965 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.968 | reboot | switch-b1 command returned: accepted |
| 8.109 | host1-to-host2 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.864 to 7.072 s, reply absent at source, request absent at destination |
| 8.109 | host2-to-host1 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.864 to 7.072 s, request absent at destination |
| 8.878 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.879 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.879 | host1 eth1 | eligible yes → no; between 9.878 and 10.944 s |
| 13.879 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:e1:7d:03 → 00:00:00:00:00:00; between 12.879 and 13.926 s |
| 14.879 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:e1:7d:03; between 13.879 and 14.934 s |
| 14.885 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.320 | switch-b1 log | interface,info lo link up |
| 15.320 | switch-b1 log | interface,info mgmt link up |
| 15.320 | switch-b1 log | interface,info inter-pair link up |
| 15.320 | switch-b1 log | interface,info host1 link up |
| 16.621 | host2-to-host1 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.344 to 6.552 s, reply absent at source, request absent at destination |
| 16.626 | host1-to-host2 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.348 to 6.552 s, request absent at destination |
| 17.568 | recovery | full lab state after reboot of switch-b1: fail |
| 20.038 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.974 | switch-b1 log | interface,info inter-pair link down |
| 22.976 | switch-b1 log | interface,info inter-pair link up |
| 22.981 | switch-b1 log | interface,info host1 link down |
| 22.983 | switch-b1 log | interface,info host1 link up |
| 23.083 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.880 | host1 eth1 | eligible no → yes; between 22.880 and 23.945 s |
| 23.885 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.061 | recovery | full lab state after reboot of switch-b1: fail |
| 30.521 | recovery | full lab state after reboot of switch-b1: pass |
| 46.521 | step | Reboot recovery |
| 49.522 | state | MLAG-state sampling stopped |
| 49.522 | state | host-bond sampling stopped |
| 49.523 | steps | last step ended |
| 50.390 | state | check after the steps: pass |
| 50.390 | state | All four switches run RouterOS 7.26rc4. pass |
| 50.390 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.390 | state | All four switches run with spanning tree off. pass |
| 50.390 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.390 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.390 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.390 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.391 | streams | measurement ended; captures wait for final replies |
| 50.903 | stopped | captures and streams stopped |
| 50.942 | switch-a1 log | script,info networka reboot-b-primary end |
| 50.983 | switch-a2 log | script,info networka reboot-b-primary end |
| 51.023 | switch-b1 log | script,info networka reboot-b-primary end |
| 51.065 | switch-b2 log | script,info networka reboot-b-primary end |
| 51.080 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
