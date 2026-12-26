# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 121 at one ping every 100 ms | 6.96701 to 7.17601 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 121 at one ping every 100 ms | 6.96799 to 7.17601 s | fail |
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

- Uptime before dispatch was 264 s. The switch reported 5 s at +8.1738 s.
- Full lab state was pass at +22.6423 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 206 frames (105 from 52:54:00:38:a0:01, 101 from 52:54:00:9c:9e:01), most in 10 s: 70, from 23.4043 s (Reboot switch-a1), most in 1 s: 31 · pass.
- switch-a2:eth1 · 206 frames (105 from 52:54:00:38:a0:01, 101 from 52:54:00:9c:9e:01), most in 10 s: 70, from 23.4043 s (Reboot switch-a1), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 252 frames (126 from 52:54:00:51:9d:01, 126 from 52:54:00:e1:7d:01), most in 10 s: 56, from 0.264954 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 252 frames (126 from 52:54:00:51:9d:01, 126 from 52:54:00:e1:7d:01), most in 10 s: 56, from 0.264946 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 2 unreachable, longest interval 5.00684 s.
- switch-a2 · 51 samples, 0 unreachable, longest interval 1.0013 s.
- switch-b1 · 51 samples, 0 unreachable, longest interval 1.00127 s.
- switch-b2 · 51 samples, 0 unreachable, longest interval 1.00024 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.875 s; first unreachable sample: switch-a1 at 8.874 s; traffic back: host1-to-host2 at 15.597 s, host2-to-host1 at 15.598 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.126 | 3.874 | 186 | 146 |
| switch-a1 | ether2 | -0.126 | 3.874 | 101 | 34 |
| switch-a1 | ether3 | -0.126 | 3.874 | 201 | 125 |
| switch-a1 | ether4 | -0.126 | 3.874 | 125 | 201 |
| switch-a1 | host2 | -0.126 | 3.874 | 125 | 201 |
| switch-a1 | inter-pair | -0.126 | 3.874 | 201 | 125 |
| switch-a1 | mgmt | -0.126 | 3.874 | 185 | 145 |
| switch-a2 | ether1 | -0.126 | 3.874 | 166 | 119 |
| switch-a2 | ether2 | -0.126 | 3.874 | 17 | 88 |
| switch-a2 | ether3 | -0.126 | 3.874 | 9 | 4 |
| switch-a2 | ether4 | -0.126 | 3.874 | 9 | 4 |
| switch-a2 | host2 | -0.126 | 3.874 | 9 | 4 |
| switch-a2 | inter-pair | -0.126 | 3.874 | 9 | 4 |
| switch-a2 | lo | -0.126 | 3.874 | 1 | 1 |
| switch-a2 | mgmt | -0.126 | 3.874 | 167 | 120 |
| switch-b1 | ether1 | -0.125 | 3.877 | 167 | 127 |
| switch-b1 | ether2 | -0.125 | 3.877 | 94 | 22 |
| switch-b1 | ether3 | -0.125 | 3.877 | 83 | 160 |
| switch-b1 | ether4 | -0.125 | 3.877 | 159 | 83 |
| switch-b1 | host1 | -0.125 | 3.877 | 159 | 83 |
| switch-b1 | inter-pair | -0.125 | 3.877 | 83 | 160 |
| switch-b1 | mgmt | -0.125 | 3.877 | 166 | 125 |
| switch-b2 | ether1 | -0.125 | 3.875 | 155 | 110 |
| switch-b2 | ether2 | -0.125 | 3.875 | 20 | 92 |
| switch-b2 | ether3 | -0.125 | 3.875 | 6 | 12 |
| switch-b2 | ether4 | -0.125 | 3.875 | 10 | 7 |
| switch-b2 | host1 | -0.125 | 3.875 | 10 | 7 |
| switch-b2 | inter-pair | -0.125 | 3.875 | 6 | 12 |
| switch-b2 | mgmt | -0.125 | 3.875 | 155 | 110 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.874 | 7.874 | 35 | 27 |
| switch-a1 | ether2 | 3.874 | 7.874 | 86 | 10 |
| switch-a1 | ether3 | 3.874 | 7.874 | 155 | 80 |
| switch-a1 | ether4 | 3.874 | 7.874 | 80 | 156 |
| switch-a1 | host2 | 3.874 | 7.874 | 80 | 156 |
| switch-a1 | inter-pair | 3.874 | 7.874 | 155 | 80 |
| switch-a1 | mgmt | 3.874 | 7.874 | 35 | 27 |
| switch-a2 | ether1 | 3.874 | 7.875 | 31 | 25 |
| switch-a2 | ether2 | 3.874 | 7.875 | 10 | 86 |
| switch-a2 | ether3 | 3.874 | 7.875 | 4 | 4 |
| switch-a2 | ether4 | 3.874 | 7.875 | 4 | 4 |
| switch-a2 | host2 | 3.874 | 7.875 | 4 | 4 |
| switch-a2 | inter-pair | 3.874 | 7.875 | 4 | 4 |
| switch-a2 | mgmt | 3.874 | 7.875 | 31 | 25 |
| switch-b1 | ether1 | 3.877 | 7.877 | 34 | 28 |
| switch-b1 | ether2 | 3.877 | 7.877 | 86 | 10 |
| switch-b1 | ether3 | 3.877 | 7.877 | 80 | 155 |
| switch-b1 | ether4 | 3.877 | 7.877 | 156 | 80 |
| switch-b1 | host1 | 3.877 | 7.877 | 156 | 80 |
| switch-b1 | inter-pair | 3.877 | 7.877 | 80 | 155 |
| switch-b1 | mgmt | 3.877 | 7.877 | 34 | 28 |
| switch-b2 | ether1 | 3.875 | 7.876 | 34 | 29 |
| switch-b2 | ether2 | 3.875 | 7.876 | 10 | 86 |
| switch-b2 | ether3 | 3.875 | 7.876 | 4 | 4 |
| switch-b2 | ether4 | 3.875 | 7.876 | 4 | 4 |
| switch-b2 | host1 | 3.875 | 7.876 | 4 | 4 |
| switch-b2 | inter-pair | 3.875 | 7.876 | 4 | 4 |
| switch-b2 | mgmt | 3.875 | 7.876 | 34 | 29 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.874 | 46.135 | 441 | 374 |
| switch-a1 | ether2 | 7.874 | 46.135 | 550 | 171 |
| switch-a1 | ether3 | 7.874 | 46.135 | 977 | 555 |
| switch-a1 | ether4 | 7.874 | 46.135 | 552 | 1032 |
| switch-a1 | bridge | 7.874 | 46.135 | 8 | 0 |
| switch-a1 | host2 | 7.874 | 46.135 | 552 | 1032 |
| switch-a1 | inter-pair | 7.874 | 46.135 | 977 | 555 |
| switch-a1 | lo | 7.874 | 46.135 | 2 | 2 |
| switch-a1 | mgmt | 7.874 | 46.135 | 415 | 353 |
| switch-a2 | ether1 | 7.875 | 46.880 | 409 | 356 |
| switch-a2 | ether2 | 7.875 | 46.880 | 272 | 599 |
| switch-a2 | ether3 | 7.875 | 46.880 | 237 | 40 |
| switch-a2 | ether4 | 7.875 | 46.880 | 93 | 276 |
| switch-a2 | bridge | 7.875 | 46.880 | 4 | 0 |
| switch-a2 | host2 | 7.875 | 46.880 | 93 | 276 |
| switch-a2 | inter-pair | 7.875 | 46.880 | 237 | 40 |
| switch-a2 | lo | 7.875 | 46.880 | 1 | 1 |
| switch-a2 | mgmt | 7.875 | 46.880 | 411 | 356 |
| switch-b1 | ether1 | 7.877 | 46.882 | 409 | 368 |
| switch-b1 | ether2 | 7.877 | 46.882 | 619 | 251 |
| switch-b1 | ether3 | 7.877 | 46.882 | 653 | 1060 |
| switch-b1 | ether4 | 7.877 | 46.882 | 1067 | 714 |
| switch-b1 | host1 | 7.877 | 46.882 | 1067 | 714 |
| switch-b1 | inter-pair | 7.877 | 46.882 | 653 | 1060 |
| switch-b1 | lo | 7.877 | 46.882 | 1 | 1 |
| switch-b1 | mgmt | 7.877 | 46.882 | 411 | 367 |
| switch-b2 | ether1 | 7.876 | 46.880 | 407 | 361 |
| switch-b2 | ether2 | 7.876 | 46.880 | 251 | 619 |
| switch-b2 | ether3 | 7.876 | 46.880 | 40 | 237 |
| switch-b2 | ether4 | 7.876 | 46.880 | 240 | 38 |
| switch-b2 | host1 | 7.876 | 46.880 | 240 | 38 |
| switch-b2 | inter-pair | 7.876 | 46.880 | 40 | 237 |
| switch-b2 | lo | 7.876 | 46.880 | 1 | 1 |
| switch-b2 | mgmt | 7.876 | 46.880 | 409 | 360 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.135 | 49.136 | 24 | 23 |
| switch-a1 | ether2 | 46.135 | 49.136 | 70 | 8 |
| switch-a1 | ether3 | 46.135 | 49.136 | 118 | 66 |
| switch-a1 | ether4 | 46.135 | 49.136 | 64 | 119 |
| switch-a1 | host2 | 46.135 | 49.136 | 64 | 119 |
| switch-a1 | inter-pair | 46.135 | 49.136 | 118 | 66 |
| switch-a1 | mgmt | 46.135 | 49.136 | 24 | 23 |
| switch-a2 | ether1 | 46.880 | 49.880 | 27 | 24 |
| switch-a2 | ether2 | 46.880 | 49.880 | 8 | 70 |
| switch-a2 | ether3 | 46.880 | 49.880 | 3 | 3 |
| switch-a2 | ether4 | 46.880 | 49.880 | 3 | 2 |
| switch-a2 | host2 | 46.880 | 49.880 | 3 | 2 |
| switch-a2 | inter-pair | 46.880 | 49.880 | 3 | 3 |
| switch-a2 | mgmt | 46.880 | 49.880 | 27 | 24 |
| switch-b1 | ether1 | 46.882 | 49.882 | 22 | 22 |
| switch-b1 | ether2 | 46.882 | 49.882 | 69 | 6 |
| switch-b1 | ether3 | 46.882 | 49.882 | 65 | 119 |
| switch-b1 | ether4 | 46.882 | 49.882 | 124 | 61 |
| switch-b1 | host1 | 46.882 | 49.882 | 124 | 61 |
| switch-b1 | inter-pair | 46.882 | 49.882 | 65 | 119 |
| switch-b1 | lo | 46.882 | 49.882 | 1 | 1 |
| switch-b1 | mgmt | 46.882 | 49.882 | 24 | 24 |
| switch-b2 | ether1 | 46.880 | 49.880 | 24 | 21 |
| switch-b2 | ether2 | 46.880 | 49.880 | 6 | 69 |
| switch-b2 | ether3 | 46.880 | 49.880 | 3 | 3 |
| switch-b2 | ether4 | 46.880 | 49.880 | 3 | 2 |
| switch-b2 | host1 | 46.880 | 49.880 | 3 | 2 |
| switch-b2 | inter-pair | 46.880 | 49.880 | 3 | 3 |
| switch-b2 | mgmt | 46.880 | 49.880 | 24 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00053 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00347 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.125 | 3.876 | 80 | 155 |
| host1 | eth2 | -0.125 | 3.876 | 4 | 3 |
| host2 | eth1 | -0.124 | 3.877 | 156 | 80 |
| host2 | eth2 | -0.124 | 3.877 | 4 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.876 | 7.876 | 81 | 160 |
| host1 | eth2 | 3.876 | 7.876 | 4 | 4 |
| host2 | eth1 | 3.877 | 7.877 | 160 | 82 |
| host2 | eth2 | 3.877 | 7.877 | 4 | 4 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.876 | 46.881 | 714 | 1067 |
| host1 | eth2 | 7.876 | 46.881 | 38 | 240 |
| host2 | eth1 | 7.877 | 46.888 | 1179 | 596 |
| host2 | eth2 | 7.877 | 46.888 | 276 | 93 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.881 | 49.882 | 61 | 124 |
| host1 | eth2 | 46.881 | 49.882 | 2 | 3 |
| host2 | eth1 | 46.888 | 49.888 | 119 | 65 |
| host2 | eth2 | 46.888 | 49.888 | 3 | 3 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 489 frames at one every 100 ms, 24 returned to the sender, 41 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 490 frames at one every 100 ms, 24 returned to the sender, 42 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.492454 to 51.4268 s, switch-a2 -0.46127 to 51.4534 s, switch-b1 -0.436829 to 51.4784 s, switch-b2 -0.392873 to 51.5158 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.105 | test | reboot-a-primary started in lab two-pair-strict |
| -0.527 | state | lab state before the test, try 1: pass |
| -0.492 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.461 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.437 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.393 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.389 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.138 | state | check before the steps: pass |
| -0.138 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.138 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.138 | state | All four switches run with spanning tree off. pass |
| -0.138 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.138 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.138 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.138 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.127 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.127 | state | watching host bonds on host1, host2 |
| -0.126 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.126 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e1:7d:03 |
| -0.125 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e1:7d:03 |
| -0.124 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:a0:03 |
| -0.124 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:a0:03 |
| -0.109 | capture | started at host1:bond0 |
| -0.109 | capture | started at host2:bond0 |
| -0.109 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at host2:eth1 |
| -0.058 | capture | started at host2:eth2 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.297 | quiet window | clean |
| 4.297 | step | Baseline |
| 8.297 | step | Reboot switch-a1 |
| 8.372 | reboot | dispatching the reboot to switch-a1 |
| 8.411 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.411 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.412 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.412 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.415 | reboot | switch-a1 command returned: accepted |
| 8.630 | host2-to-host1 | 68 pings lost at one ping every 100 ms, traffic stopped for 6.968 to 7.176 s, reply absent at source, request absent at destination |
| 8.630 | host1-to-host2 | 68 pings lost at one ping every 100 ms, traffic stopped for 6.967 to 7.176 s, request absent at destination |
| 8.874 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.875 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.878 | host2 eth1 | eligible yes → no; between 9.877 and 10.934 s |
| 13.878 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:38:a0:03 → 00:00:00:00:00:00; between 12.878 and 13.927 s |
| 14.881 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.879 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:38:a0:03; between 14.878 and 15.944 s |
| 16.879 | host2 eth1 | aggregator 2 → 1; between 15.879 and 16.934 s |
| 17.970 | host2-to-host1 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.411 to 5.616 s, request absent at destination |
| 17.977 | host1-to-host2 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.412 to 5.616 s, request absent at destination |
| 18.044 | recovery | full lab state after reboot of switch-a1: fail |
| 20.647 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.411 | switch-a1 log | interface,info inter-pair link down |
| 23.411 | switch-a1 log | interface,info inter-pair link up |
| 23.415 | switch-a1 log | interface,info host2 link down |
| 23.418 | switch-a1 log | interface,info host2 link up |
| 23.878 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.882 | host2 eth1 | eligible no → yes; between 22.881 and 23.946 s |
| 24.133 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.500 | recovery | full lab state after reboot of switch-a1: fail |
| 31.014 | recovery | full lab state after reboot of switch-a1: pass |
| 47.014 | step | Reboot recovery |
| 50.015 | state | MLAG-state sampling stopped |
| 50.015 | state | host-bond sampling stopped |
| 50.016 | steps | last step ended |
| 50.874 | state | check after the steps: pass |
| 50.874 | state | All four switches run RouterOS 7.26rc4. pass |
| 50.874 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.874 | state | All four switches run with spanning tree off. pass |
| 50.874 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.874 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.874 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.874 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.874 | streams | measurement ended; captures wait for final replies |
| 51.388 | stopped | captures and streams stopped |
| 51.427 | switch-a1 log | script,info networka reboot-a-primary end |
| 51.453 | switch-a2 log | script,info networka reboot-a-primary end |
| 51.478 | switch-b1 log | script,info networka reboot-a-primary end |
| 51.516 | switch-b2 log | script,info networka reboot-a-primary end |
| 51.525 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
