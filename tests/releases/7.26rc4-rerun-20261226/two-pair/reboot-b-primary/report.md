# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 138 at one ping every 100 ms | 14.143 to 14.352 s | fail. 1 duplicated ping |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 137 at one ping every 100 ms | 14.144 to 14.353 s | fail |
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

- Uptime before dispatch was 222 s. The switch reported 4 s at +7.19264 s.
- Full lab state was pass at +20.7104 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 236 frames (118 from 52:54:00:28:ee:01, 118 from 52:54:00:5e:fa:01), most in 10 s: 56, from 3.56365 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 236 frames (118 from 52:54:00:28:ee:01, 118 from 52:54:00:5e:fa:01), most in 10 s: 56, from 3.56366 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 202 frames (104 from 52:54:00:0b:75:01, 98 from 52:54:00:31:19:01), most in 10 s: 67, from 22.3711 s (Reboot switch-b1), most in 1 s: 31 · pass.
- switch-b2:eth1 · 202 frames (104 from 52:54:00:0b:75:01, 98 from 52:54:00:31:19:01), most in 10 s: 67, from 22.3711 s (Reboot switch-b1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00012 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00131 s.
- switch-b1 · 44 samples, 2 unreachable, longest interval 5.00701 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00452 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.881 s; first unreachable sample: switch-b1 at 8.879 s; traffic back: host1-to-host2 at 22.249 s, host2-to-host1 at 22.257 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-a2 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 2.878 | 122 | 82 |
| switch-a1 | ether2 | -0.122 | 2.878 | 7 | 6 |
| switch-a1 | ether3 | -0.122 | 2.878 | 48 | 46 |
| switch-a1 | ether4 | -0.122 | 2.878 | 47 | 47 |
| switch-a1 | host2 | -0.122 | 2.878 | 47 | 47 |
| switch-a1 | inter-pair | -0.122 | 2.878 | 48 | 46 |
| switch-a1 | mgmt | -0.122 | 2.878 | 121 | 81 |
| switch-a2 | ether1 | -0.121 | 2.879 | 73 | 57 |
| switch-a2 | ether2 | -0.121 | 2.879 | 6 | 7 |
| switch-a2 | ether3 | -0.121 | 2.879 | 3 | 2 |
| switch-a2 | ether4 | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | host2 | -0.121 | 2.879 | 3 | 3 |
| switch-a2 | inter-pair | -0.121 | 2.879 | 3 | 2 |
| switch-a2 | mgmt | -0.121 | 2.879 | 73 | 57 |
| switch-b1 | ether1 | -0.122 | 2.879 | 122 | 93 |
| switch-b1 | ether2 | -0.122 | 2.879 | 14 | 8 |
| switch-b1 | ether3 | -0.122 | 2.879 | 46 | 41 |
| switch-b1 | ether4 | -0.122 | 2.879 | 47 | 41 |
| switch-b1 | host1 | -0.122 | 2.879 | 47 | 41 |
| switch-b1 | inter-pair | -0.122 | 2.879 | 46 | 41 |
| switch-b1 | lo | -0.122 | 2.879 | 1 | 1 |
| switch-b1 | mgmt | -0.122 | 2.879 | 123 | 94 |
| switch-b2 | ether1 | -0.121 | 2.879 | 136 | 93 |
| switch-b2 | ether2 | -0.121 | 2.879 | 8 | 14 |
| switch-b2 | ether3 | -0.121 | 2.879 | 3 | 2 |
| switch-b2 | ether4 | -0.121 | 2.879 | 3 | 2 |
| switch-b2 | host1 | -0.121 | 2.879 | 3 | 2 |
| switch-b2 | inter-pair | -0.121 | 2.879 | 3 | 2 |
| switch-b2 | mgmt | -0.121 | 2.879 | 135 | 92 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.878 | 6.879 | 31 | 28 |
| switch-a1 | ether2 | 2.878 | 6.879 | 10 | 10 |
| switch-a1 | ether3 | 2.878 | 6.879 | 79 | 80 |
| switch-a1 | ether4 | 2.878 | 6.879 | 79 | 80 |
| switch-a1 | host2 | 2.878 | 6.879 | 79 | 80 |
| switch-a1 | inter-pair | 2.878 | 6.879 | 79 | 80 |
| switch-a1 | mgmt | 2.878 | 6.879 | 31 | 28 |
| switch-a2 | ether1 | 2.879 | 6.880 | 31 | 31 |
| switch-a2 | ether2 | 2.879 | 6.880 | 10 | 10 |
| switch-a2 | ether3 | 2.879 | 6.880 | 3 | 4 |
| switch-a2 | ether4 | 2.879 | 6.880 | 3 | 3 |
| switch-a2 | host2 | 2.879 | 6.880 | 3 | 3 |
| switch-a2 | inter-pair | 2.879 | 6.880 | 3 | 4 |
| switch-a2 | mgmt | 2.879 | 6.880 | 30 | 30 |
| switch-b1 | ether1 | 2.879 | 6.879 | 30 | 28 |
| switch-b1 | ether2 | 2.879 | 6.879 | 8 | 8 |
| switch-b1 | ether3 | 2.879 | 6.879 | 82 | 82 |
| switch-b1 | ether4 | 2.879 | 6.879 | 82 | 82 |
| switch-b1 | host1 | 2.879 | 6.879 | 82 | 82 |
| switch-b1 | inter-pair | 2.879 | 6.879 | 82 | 82 |
| switch-b1 | mgmt | 2.879 | 6.879 | 30 | 28 |
| switch-b2 | ether1 | 2.879 | 6.881 | 28 | 27 |
| switch-b2 | ether2 | 2.879 | 6.881 | 8 | 8 |
| switch-b2 | ether3 | 2.879 | 6.881 | 4 | 4 |
| switch-b2 | ether4 | 2.879 | 6.881 | 4 | 4 |
| switch-b2 | host1 | 2.879 | 6.881 | 4 | 4 |
| switch-b2 | inter-pair | 2.879 | 6.881 | 4 | 4 |
| switch-b2 | mgmt | 2.879 | 6.881 | 28 | 27 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.879 | 43.882 | 378 | 329 |
| switch-a1 | ether2 | 6.879 | 43.882 | 97 | 101 |
| switch-a1 | ether3 | 6.879 | 43.882 | 573 | 481 |
| switch-a1 | ether4 | 6.879 | 43.882 | 480 | 661 |
| switch-a1 | host2 | 6.879 | 43.882 | 480 | 661 |
| switch-a1 | inter-pair | 6.879 | 43.882 | 573 | 481 |
| switch-a1 | lo | 6.879 | 43.882 | 1 | 1 |
| switch-a1 | mgmt | 6.879 | 43.882 | 380 | 329 |
| switch-a2 | ether1 | 6.880 | 43.884 | 379 | 327 |
| switch-a2 | ether2 | 6.880 | 43.884 | 101 | 97 |
| switch-a2 | ether3 | 6.880 | 43.884 | 39 | 95 |
| switch-a2 | ether4 | 6.880 | 43.884 | 98 | 36 |
| switch-a2 | host2 | 6.880 | 43.884 | 98 | 36 |
| switch-a2 | inter-pair | 6.880 | 43.884 | 39 | 95 |
| switch-a2 | lo | 6.880 | 43.884 | 1 | 1 |
| switch-a2 | mgmt | 6.880 | 43.884 | 381 | 327 |
| switch-b1 | ether1 | 6.879 | 43.892 | 430 | 343 |
| switch-b1 | ether2 | 6.879 | 43.892 | 86 | 74 |
| switch-b1 | ether3 | 6.879 | 43.892 | 472 | 524 |
| switch-b1 | ether4 | 6.879 | 43.892 | 473 | 518 |
| switch-b1 | bridge | 6.879 | 43.892 | 10 | 0 |
| switch-b1 | host1 | 6.879 | 43.892 | 473 | 518 |
| switch-b1 | inter-pair | 6.879 | 43.892 | 472 | 524 |
| switch-b1 | lo | 6.879 | 43.892 | 2 | 2 |
| switch-b1 | mgmt | 6.879 | 43.892 | 406 | 327 |
| switch-b2 | ether1 | 6.881 | 43.892 | 374 | 327 |
| switch-b2 | ether2 | 6.881 | 43.892 | 76 | 87 |
| switch-b2 | ether3 | 6.881 | 43.892 | 95 | 39 |
| switch-b2 | ether4 | 6.881 | 43.892 | 48 | 86 |
| switch-b2 | bridge | 6.881 | 43.892 | 4 | 0 |
| switch-b2 | host1 | 6.881 | 43.892 | 48 | 86 |
| switch-b2 | inter-pair | 6.881 | 43.892 | 95 | 39 |
| switch-b2 | lo | 6.881 | 43.892 | 2 | 2 |
| switch-b2 | mgmt | 6.881 | 43.892 | 378 | 329 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.882 | 46.883 | 24 | 22 |
| switch-a1 | ether2 | 43.882 | 46.883 | 12 | 8 |
| switch-a1 | ether3 | 43.882 | 46.883 | 60 | 66 |
| switch-a1 | ether4 | 43.882 | 46.883 | 64 | 61 |
| switch-a1 | host2 | 43.882 | 46.883 | 64 | 61 |
| switch-a1 | inter-pair | 43.882 | 46.883 | 60 | 66 |
| switch-a1 | mgmt | 43.882 | 46.883 | 24 | 22 |
| switch-a2 | ether1 | 43.884 | 46.884 | 24 | 24 |
| switch-a2 | ether2 | 43.884 | 46.884 | 8 | 12 |
| switch-a2 | ether3 | 43.884 | 46.884 | 2 | 2 |
| switch-a2 | ether4 | 43.884 | 46.884 | 2 | 3 |
| switch-a2 | host2 | 43.884 | 46.884 | 2 | 3 |
| switch-a2 | inter-pair | 43.884 | 46.884 | 2 | 2 |
| switch-a2 | mgmt | 43.884 | 46.884 | 24 | 24 |
| switch-b1 | ether1 | 43.892 | 46.892 | 23 | 22 |
| switch-b1 | ether2 | 43.892 | 46.892 | 6 | 6 |
| switch-b1 | ether3 | 43.892 | 46.892 | 60 | 61 |
| switch-b1 | ether4 | 43.892 | 46.892 | 60 | 61 |
| switch-b1 | host1 | 43.892 | 46.892 | 60 | 61 |
| switch-b1 | inter-pair | 43.892 | 46.892 | 60 | 61 |
| switch-b1 | mgmt | 43.892 | 46.892 | 23 | 21 |
| switch-b2 | ether1 | 43.892 | 46.892 | 24 | 22 |
| switch-b2 | ether2 | 43.892 | 46.892 | 7 | 12 |
| switch-b2 | ether3 | 43.892 | 46.892 | 2 | 2 |
| switch-b2 | ether4 | 43.892 | 46.892 | 2 | 3 |
| switch-b2 | host1 | 43.892 | 46.892 | 2 | 3 |
| switch-b2 | inter-pair | 43.892 | 46.892 | 2 | 2 |
| switch-b2 | mgmt | 43.892 | 46.892 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00417 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00196 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.121 | 2.880 | 61 | 62 |
| host1 | eth2 | -0.121 | 2.880 | 3 | 3 |
| host2 | eth1 | -0.120 | 2.880 | 62 | 61 |
| host2 | eth2 | -0.120 | 2.880 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.880 | 6.883 | 80 | 80 |
| host1 | eth2 | 2.880 | 6.883 | 4 | 4 |
| host2 | eth1 | 2.880 | 6.883 | 80 | 80 |
| host2 | eth2 | 2.880 | 6.883 | 4 | 4 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.883 | 43.892 | 562 | 487 |
| host1 | eth2 | 6.883 | 43.892 | 86 | 48 |
| host2 | eth1 | 6.883 | 43.893 | 661 | 483 |
| host2 | eth2 | 6.883 | 43.893 | 36 | 98 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.892 | 46.892 | 61 | 61 |
| host1 | eth2 | 43.892 | 46.892 | 3 | 2 |
| host2 | eth1 | 43.893 | 46.893 | 60 | 61 |
| host2 | eth2 | 43.893 | 46.893 | 3 | 2 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.463404 to 49.03 s, switch-a2 -0.425934 to 49.0665 s, switch-b1 -0.394491 to 49.0973 s, switch-b2 -0.368602 to 49.1284 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.096 | test | reboot-b-primary started in lab two-pair |
| -0.500 | state | lab state before the test, try 1: pass |
| -0.463 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.426 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.394 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.369 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.365 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0b:75:03 |
| -0.121 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0b:75:03 |
| -0.120 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:ee:03 |
| -0.120 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:ee:03 |
| -0.109 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.845 | quiet window | clean |
| 3.845 | step | Baseline |
| 7.845 | step | Reboot switch-b1 |
| 7.925 | reboot | dispatching the reboot to switch-b1 |
| 7.965 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.965 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.967 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.967 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.968 | reboot | switch-b1 command returned: accepted |
| 8.106 | host1-to-host2 | 137 pings lost at one ping every 100 ms, traffic stopped for 14.143 to 14.352 s, reply absent at source, request absent at destination |
| 8.113 | host2-to-host1 | 137 pings lost at one ping every 100 ms, traffic stopped for 14.144 to 14.353 s, request absent at destination |
| 8.879 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.881 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.887 | host1 eth1 | eligible yes → no; between 10.887 and 11.941 s |
| 14.659 | switch-b1 log | interface,info lo link up |
| 14.659 | switch-b1 log | interface,info mgmt link up |
| 14.659 | switch-b1 log | interface,info inter-pair link up |
| 14.659 | switch-b1 log | interface,info host1 link up |
| 14.886 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.315 | recovery | full lab state after reboot of switch-b1: fail |
| 19.371 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.480 | recovery | full lab state after reboot of switch-b1: fail |
| 22.888 | host1 eth1 | eligible no → yes; between 21.888 and 22.943 s |
| 22.973 | switch-b1 log | interface,info inter-pair link down |
| 22.973 | switch-b1 log | interface,info inter-pair link up |
| 22.977 | switch-b1 log | interface,info host1 link down |
| 22.978 | switch-b1 log | interface,info host1 link up |
| 22.978 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 23.884 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.888 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.636 | recovery | full lab state after reboot of switch-b1: pass |
| 44.636 | step | Reboot recovery |
| 47.637 | state | MLAG-state sampling stopped |
| 47.637 | state | host-bond sampling stopped |
| 47.637 | steps | last step ended |
| 48.479 | state | check after the steps: pass |
| 48.479 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.479 | state | All four switches run with spanning tree off. pass |
| 48.479 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.479 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.479 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.480 | streams | measurement ended; captures wait for final replies |
| 48.994 | stopped | captures and streams stopped |
| 49.030 | switch-a1 log | script,info networka reboot-b-primary end |
| 49.067 | switch-a2 log | script,info networka reboot-b-primary end |
| 49.097 | switch-b1 log | script,info networka reboot-b-primary end |
| 49.128 | switch-b2 log | script,info networka reboot-b-primary end |
| 49.134 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
