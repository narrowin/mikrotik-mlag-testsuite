# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 82 at one ping every 100 ms | 6.03503 to 6.24 s | fail. 1 duplicated ping |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 82 at one ping every 100 ms | 6.03202 to 6.23901 s | fail |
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

- Uptime before dispatch was 230 s. The switch reported 5 s at +7.19032 s.
- Full lab state was pass at +21.6374 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 238 frames (119 from 52:54:00:10:6b:01, 119 from 52:54:00:2e:b7:01), most in 10 s: 52, from 8.05407 s (Reboot switch-b1), most in 1 s: 9 · pass.
- switch-a2:eth1 · 238 frames (119 from 52:54:00:10:6b:01, 119 from 52:54:00:2e:b7:01), most in 10 s: 52, from 8.05408 s (Reboot switch-b1), most in 1 s: 9 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 201 frames (104 from 52:54:00:4c:21:01, 97 from 52:54:00:bc:63:01), most in 10 s: 74, from 22.9663 s (Reboot switch-b1), most in 1 s: 31 · pass.
- switch-b2:eth1 · 201 frames (104 from 52:54:00:4c:21:01, 97 from 52:54:00:bc:63:01), most in 10 s: 74, from 22.9662 s (Reboot switch-b1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.00019 s.
- switch-a2 · 49 samples, 0 unreachable, longest interval 1.00049 s.
- switch-b1 · 45 samples, 2 unreachable, longest interval 5.00807 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00631 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.882 s; first unreachable sample: switch-b1 at 8.880 s; traffic back: host1-to-host2 at 21.515 s, host2-to-host1 at 21.531 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 2.878 | 151 | 103 |
| switch-a1 | ether2 | -0.122 | 2.878 | 5 | 4 |
| switch-a1 | ether3 | -0.122 | 2.878 | 42 | 43 |
| switch-a1 | ether4 | -0.122 | 2.878 | 42 | 43 |
| switch-a1 | host2 | -0.122 | 2.878 | 42 | 43 |
| switch-a1 | inter-pair | -0.122 | 2.878 | 42 | 43 |
| switch-a1 | mgmt | -0.122 | 2.878 | 150 | 102 |
| switch-a2 | ether1 | -0.122 | 2.879 | 127 | 96 |
| switch-a2 | ether2 | -0.122 | 2.879 | 6 | 6 |
| switch-a2 | ether3 | -0.122 | 2.879 | 2 | 3 |
| switch-a2 | ether4 | -0.122 | 2.879 | 2 | 3 |
| switch-a2 | host2 | -0.122 | 2.879 | 2 | 3 |
| switch-a2 | inter-pair | -0.122 | 2.879 | 2 | 3 |
| switch-a2 | mgmt | -0.122 | 2.879 | 127 | 96 |
| switch-b1 | ether1 | -0.121 | 2.879 | 67 | 58 |
| switch-b1 | ether2 | -0.121 | 2.879 | 7 | 7 |
| switch-b1 | ether3 | -0.121 | 2.879 | 49 | 49 |
| switch-b1 | ether4 | -0.121 | 2.879 | 49 | 49 |
| switch-b1 | host1 | -0.121 | 2.879 | 49 | 49 |
| switch-b1 | inter-pair | -0.121 | 2.879 | 49 | 49 |
| switch-b1 | mgmt | -0.121 | 2.879 | 66 | 57 |
| switch-b2 | ether1 | -0.120 | 2.880 | 72 | 56 |
| switch-b2 | ether2 | -0.120 | 2.880 | 7 | 7 |
| switch-b2 | ether3 | -0.120 | 2.880 | 2 | 3 |
| switch-b2 | ether4 | -0.120 | 2.880 | 2 | 3 |
| switch-b2 | host1 | -0.120 | 2.880 | 2 | 3 |
| switch-b2 | inter-pair | -0.120 | 2.880 | 2 | 3 |
| switch-b2 | mgmt | -0.120 | 2.880 | 71 | 55 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.878 | 6.879 | 30 | 29 |
| switch-a1 | ether2 | 2.878 | 6.879 | 9 | 10 |
| switch-a1 | ether3 | 2.878 | 6.879 | 82 | 81 |
| switch-a1 | ether4 | 2.878 | 6.879 | 82 | 82 |
| switch-a1 | host2 | 2.878 | 6.879 | 82 | 82 |
| switch-a1 | inter-pair | 2.878 | 6.879 | 82 | 81 |
| switch-a1 | mgmt | 2.878 | 6.879 | 30 | 29 |
| switch-a2 | ether1 | 2.879 | 6.879 | 28 | 27 |
| switch-a2 | ether2 | 2.879 | 6.879 | 9 | 9 |
| switch-a2 | ether3 | 2.879 | 6.879 | 4 | 4 |
| switch-a2 | ether4 | 2.879 | 6.879 | 4 | 4 |
| switch-a2 | host2 | 2.879 | 6.879 | 4 | 4 |
| switch-a2 | inter-pair | 2.879 | 6.879 | 4 | 4 |
| switch-a2 | mgmt | 2.879 | 6.879 | 28 | 27 |
| switch-b1 | ether1 | 2.879 | 6.880 | 31 | 29 |
| switch-b1 | ether2 | 2.879 | 6.880 | 9 | 9 |
| switch-b1 | ether3 | 2.879 | 6.880 | 82 | 81 |
| switch-b1 | ether4 | 2.879 | 6.880 | 82 | 81 |
| switch-b1 | host1 | 2.879 | 6.880 | 82 | 81 |
| switch-b1 | inter-pair | 2.879 | 6.880 | 82 | 81 |
| switch-b1 | mgmt | 2.879 | 6.880 | 31 | 29 |
| switch-b2 | ether1 | 2.880 | 6.881 | 28 | 27 |
| switch-b2 | ether2 | 2.880 | 6.881 | 9 | 9 |
| switch-b2 | ether3 | 2.880 | 6.881 | 4 | 3 |
| switch-b2 | ether4 | 2.880 | 6.881 | 4 | 4 |
| switch-b2 | host1 | 2.880 | 6.881 | 4 | 4 |
| switch-b2 | inter-pair | 2.880 | 6.881 | 4 | 3 |
| switch-b2 | mgmt | 2.880 | 6.881 | 28 | 27 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.879 | 44.882 | 406 | 339 |
| switch-a1 | ether2 | 6.879 | 44.882 | 202 | 101 |
| switch-a1 | ether3 | 6.879 | 44.882 | 595 | 516 |
| switch-a1 | ether4 | 6.879 | 44.882 | 518 | 688 |
| switch-a1 | host2 | 6.879 | 44.882 | 518 | 688 |
| switch-a1 | inter-pair | 6.879 | 44.882 | 595 | 516 |
| switch-a1 | lo | 6.879 | 44.882 | 1 | 1 |
| switch-a1 | mgmt | 6.879 | 44.882 | 408 | 339 |
| switch-a2 | ether1 | 6.879 | 44.883 | 404 | 349 |
| switch-a2 | ether2 | 6.879 | 44.883 | 101 | 202 |
| switch-a2 | ether3 | 6.879 | 44.883 | 136 | 139 |
| switch-a2 | ether4 | 6.879 | 44.883 | 142 | 37 |
| switch-a2 | host2 | 6.879 | 44.883 | 142 | 37 |
| switch-a2 | inter-pair | 6.879 | 44.883 | 136 | 139 |
| switch-a2 | lo | 6.879 | 44.883 | 1 | 1 |
| switch-a2 | mgmt | 6.879 | 44.883 | 406 | 349 |
| switch-b1 | ether1 | 6.880 | 44.893 | 464 | 380 |
| switch-b1 | ether2 | 6.880 | 44.893 | 88 | 75 |
| switch-b1 | ether3 | 6.880 | 44.893 | 508 | 561 |
| switch-b1 | ether4 | 6.880 | 44.893 | 513 | 560 |
| switch-b1 | bridge | 6.880 | 44.893 | 10 | 0 |
| switch-b1 | host1 | 6.880 | 44.893 | 513 | 560 |
| switch-b1 | inter-pair | 6.880 | 44.893 | 508 | 561 |
| switch-b1 | lo | 6.880 | 44.893 | 2 | 2 |
| switch-b1 | mgmt | 6.880 | 44.893 | 440 | 363 |
| switch-b2 | ether1 | 6.881 | 44.893 | 402 | 349 |
| switch-b2 | ether2 | 6.881 | 44.893 | 78 | 95 |
| switch-b2 | ether3 | 6.881 | 44.893 | 139 | 137 |
| switch-b2 | ether4 | 6.881 | 44.893 | 141 | 134 |
| switch-b2 | bridge | 6.881 | 44.893 | 4 | 0 |
| switch-b2 | host1 | 6.881 | 44.893 | 141 | 134 |
| switch-b2 | inter-pair | 6.881 | 44.893 | 139 | 137 |
| switch-b2 | lo | 6.881 | 44.893 | 1 | 1 |
| switch-b2 | mgmt | 6.881 | 44.893 | 404 | 349 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.882 | 47.883 | 25 | 24 |
| switch-a1 | ether2 | 44.882 | 47.883 | 6 | 6 |
| switch-a1 | ether3 | 44.882 | 47.883 | 60 | 61 |
| switch-a1 | ether4 | 44.882 | 47.883 | 60 | 61 |
| switch-a1 | host2 | 44.882 | 47.883 | 60 | 61 |
| switch-a1 | inter-pair | 44.882 | 47.883 | 60 | 61 |
| switch-a1 | mgmt | 44.882 | 47.883 | 25 | 24 |
| switch-a2 | ether1 | 44.883 | 47.883 | 29 | 22 |
| switch-a2 | ether2 | 44.883 | 47.883 | 6 | 6 |
| switch-a2 | ether3 | 44.883 | 47.883 | 3 | 3 |
| switch-a2 | ether4 | 44.883 | 47.883 | 3 | 3 |
| switch-a2 | host2 | 44.883 | 47.883 | 3 | 3 |
| switch-a2 | inter-pair | 44.883 | 47.883 | 3 | 3 |
| switch-a2 | mgmt | 44.883 | 47.883 | 29 | 22 |
| switch-b1 | ether1 | 44.893 | 47.893 | 23 | 22 |
| switch-b1 | ether2 | 44.893 | 47.893 | 6 | 6 |
| switch-b1 | ether3 | 44.893 | 47.893 | 60 | 61 |
| switch-b1 | ether4 | 44.893 | 47.893 | 60 | 61 |
| switch-b1 | host1 | 44.893 | 47.893 | 60 | 61 |
| switch-b1 | inter-pair | 44.893 | 47.893 | 60 | 61 |
| switch-b1 | mgmt | 44.893 | 47.893 | 23 | 22 |
| switch-b2 | ether1 | 44.893 | 47.894 | 29 | 23 |
| switch-b2 | ether2 | 44.893 | 47.894 | 6 | 6 |
| switch-b2 | ether3 | 44.893 | 47.894 | 3 | 2 |
| switch-b2 | ether4 | 44.893 | 47.894 | 3 | 3 |
| switch-b2 | host1 | 44.893 | 47.894 | 3 | 3 |
| switch-b2 | inter-pair | 44.893 | 47.894 | 3 | 2 |
| switch-b2 | mgmt | 44.893 | 47.894 | 29 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.0015 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00587 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.121 | 2.880 | 61 | 61 |
| host1 | eth2 | -0.121 | 2.880 | 3 | 3 |
| host2 | eth1 | -0.121 | 2.880 | 61 | 61 |
| host2 | eth2 | -0.121 | 2.880 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.880 | 6.881 | 80 | 79 |
| host1 | eth2 | 2.880 | 6.881 | 4 | 3 |
| host2 | eth1 | 2.880 | 6.880 | 80 | 80 |
| host2 | eth2 | 2.880 | 6.880 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.881 | 44.886 | 592 | 523 |
| host1 | eth2 | 6.881 | 44.886 | 135 | 142 |
| host2 | eth1 | 6.880 | 44.893 | 690 | 519 |
| host2 | eth2 | 6.880 | 44.893 | 37 | 142 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.886 | 47.886 | 60 | 59 |
| host1 | eth2 | 44.886 | 47.886 | 3 | 3 |
| host2 | eth1 | 44.893 | 47.894 | 60 | 61 |
| host2 | eth2 | 44.893 | 47.894 | 2 | 3 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.507096 to 49.9728 s, switch-a2 -0.467753 to 50 s, switch-b1 -0.427305 to 50.0296 s, switch-b2 -0.390577 to 50.0651 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.067 | test | reboot-b-primary started in lab two-pair-strict-min-links-1 |
| -0.529 | state | lab state before the test, try 1: pass |
| -0.507 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.468 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.427 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.391 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.387 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | check before the steps: pass |
| -0.122 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.122 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.122 | state | All four switches run with spanning tree off. pass |
| -0.122 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.122 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.122 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.122 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4c:21:03 |
| -0.121 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4c:21:03 |
| -0.121 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:10:6b:03 |
| -0.121 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:10:6b:03 |
| -0.120 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.110 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.848 | quiet window | clean |
| 3.848 | step | Baseline |
| 7.849 | step | Reboot switch-b1 |
| 7.925 | reboot | dispatching the reboot to switch-b1 |
| 7.961 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.961 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.962 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.962 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.968 | reboot | switch-b1 command returned: accepted |
| 8.107 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.497 s, reply absent at source, request absent at destination |
| 8.115 | host2-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.496 s, request absent at destination |
| 8.880 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.882 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.441 | switch-a1 log | interface,info inter-pair link down |
| 10.882 | host1 eth1 | eligible yes → no; between 9.881 and 10.937 s |
| 14.888 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.480 | host1-to-host2 | 59 pings lost at one ping every 100 ms, traffic stopped for 6.035 to 6.24 s, request absent at destination |
| 15.499 | host2-to-host1 | 59 pings lost at one ping every 100 ms, traffic stopped for 6.032 to 6.239 s, reply absent at source, request absent at destination |
| 15.501 | switch-a1 log | interface,info inter-pair link up |
| 16.557 | recovery | full lab state after reboot of switch-b1: fail |
| 18.782 | switch-b1 log | bridge,warning "bridge" peer link down |
| 21.616 | switch-b1 log | interface,info inter-pair link up |
| 21.882 | host1 eth1 | eligible no → yes; between 20.882 and 21.937 s |
| 22.971 | switch-b1 log | interface,info inter-pair link down |
| 22.971 | switch-b1 log | interface,info inter-pair link up |
| 22.974 | switch-b1 log | interface,info host1 link down |
| 22.975 | switch-b1 log | interface,info host1 link up |
| 23.096 | recovery | full lab state after reboot of switch-b1: error |
| 23.883 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.889 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.563 | recovery | full lab state after reboot of switch-b1: pass |
| 45.563 | step | Reboot recovery |
| 48.564 | state | MLAG-state sampling stopped |
| 48.564 | state | host-bond sampling stopped |
| 48.564 | steps | last step ended |
| 49.421 | state | check after the steps: pass |
| 49.421 | state | All four switches run RouterOS 7.26rc4. pass |
| 49.421 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.421 | state | All four switches run with spanning tree off. pass |
| 49.421 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 49.421 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 49.421 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.421 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.421 | streams | measurement ended; captures wait for final replies |
| 49.933 | stopped | captures and streams stopped |
| 49.973 | switch-a1 log | script,info networka reboot-b-primary end |
| 50.000 | switch-a2 log | script,info networka reboot-b-primary end |
| 50.030 | switch-b1 log | script,info networka reboot-b-primary end |
| 50.065 | switch-b2 log | script,info networka reboot-b-primary end |
| 50.066 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
