# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 83 at one ping every 100 ms | 5.92802 to 6.13602 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 83 at one ping every 100 ms | 5.92802 to 6.13603 s | fail. 1 duplicated ping |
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

- Uptime before dispatch was 250 s. The switch reported 4 s at +7.14231 s.
- Full lab state was pass at +21.6965 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 206 frames (106 from 52:54:00:10:6b:01, 100 from 52:54:00:2e:b7:01), most in 10 s: 67, from 22.4267 s (Reboot switch-a1), most in 1 s: 31 · pass.
- switch-a2:eth1 · 206 frames (106 from 52:54:00:10:6b:01, 100 from 52:54:00:2e:b7:01), most in 10 s: 67, from 22.4267 s (Reboot switch-a1), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 236 frames (118 from 52:54:00:4c:21:01, 118 from 52:54:00:bc:63:01), most in 10 s: 56, from 5.75175 s (Baseline), most in 1 s: 12 · pass.
- switch-b2:eth1 · 236 frames (118 from 52:54:00:4c:21:01, 118 from 52:54:00:bc:63:01), most in 10 s: 56, from 5.75175 s (Baseline), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 2 unreachable, longest interval 5.00761 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00046 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.001 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00072 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.877 s; first unreachable sample: switch-a1 at 8.876 s; traffic back: host1-to-host2 at 22.251 s, host2-to-host1 at 22.251 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.125 | 3.876 | 174 | 118 |
| switch-a1 | ether2 | -0.125 | 3.876 | 99 | 18 |
| switch-a1 | ether3 | -0.125 | 3.876 | 164 | 82 |
| switch-a1 | ether4 | -0.125 | 3.876 | 87 | 159 |
| switch-a1 | host2 | -0.125 | 3.876 | 87 | 159 |
| switch-a1 | inter-pair | -0.125 | 3.876 | 164 | 82 |
| switch-a1 | lo | -0.125 | 3.876 | 1 | 1 |
| switch-a1 | mgmt | -0.125 | 3.876 | 175 | 119 |
| switch-a2 | ether1 | -0.124 | 3.876 | 202 | 145 |
| switch-a2 | ether2 | -0.124 | 3.876 | 27 | 88 |
| switch-a2 | ether3 | -0.124 | 3.876 | 10 | 10 |
| switch-a2 | ether4 | -0.124 | 3.876 | 10 | 11 |
| switch-a2 | host2 | -0.124 | 3.876 | 11 | 12 |
| switch-a2 | inter-pair | -0.124 | 3.876 | 11 | 11 |
| switch-a2 | mgmt | -0.124 | 3.876 | 206 | 149 |
| switch-b1 | ether1 | -0.124 | 3.877 | 168 | 117 |
| switch-b1 | ether2 | -0.124 | 3.877 | 95 | 15 |
| switch-b1 | ether3 | -0.124 | 3.877 | 82 | 164 |
| switch-b1 | ether4 | -0.124 | 3.877 | 162 | 83 |
| switch-b1 | host1 | -0.124 | 3.877 | 162 | 83 |
| switch-b1 | inter-pair | -0.124 | 3.877 | 82 | 164 |
| switch-b1 | mgmt | -0.124 | 3.877 | 167 | 116 |
| switch-b2 | ether1 | -0.124 | 3.877 | 178 | 131 |
| switch-b2 | ether2 | -0.124 | 3.877 | 15 | 95 |
| switch-b2 | ether3 | -0.124 | 3.877 | 6 | 7 |
| switch-b2 | ether4 | -0.124 | 3.877 | 6 | 7 |
| switch-b2 | host1 | -0.124 | 3.877 | 6 | 7 |
| switch-b2 | inter-pair | -0.124 | 3.877 | 6 | 7 |
| switch-b2 | mgmt | -0.124 | 3.877 | 178 | 131 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.876 | 7.876 | 31 | 29 |
| switch-a1 | ether2 | 3.876 | 7.876 | 86 | 14 |
| switch-a1 | ether3 | 3.876 | 7.876 | 157 | 80 |
| switch-a1 | ether4 | 3.876 | 7.876 | 80 | 157 |
| switch-a1 | host2 | 3.876 | 7.876 | 80 | 157 |
| switch-a1 | inter-pair | 3.876 | 7.876 | 157 | 80 |
| switch-a1 | mgmt | 3.876 | 7.876 | 31 | 29 |
| switch-a2 | ether1 | 3.876 | 7.876 | 30 | 27 |
| switch-a2 | ether2 | 3.876 | 7.876 | 13 | 87 |
| switch-a2 | ether3 | 3.876 | 7.876 | 8 | 4 |
| switch-a2 | ether4 | 3.876 | 7.876 | 8 | 4 |
| switch-a2 | host2 | 3.876 | 7.876 | 7 | 3 |
| switch-a2 | inter-pair | 3.876 | 7.876 | 7 | 3 |
| switch-a2 | lo | 3.876 | 7.876 | 1 | 1 |
| switch-a2 | mgmt | 3.876 | 7.876 | 27 | 24 |
| switch-b1 | ether1 | 3.877 | 7.878 | 29 | 24 |
| switch-b1 | ether2 | 3.877 | 7.878 | 87 | 14 |
| switch-b1 | ether3 | 3.877 | 7.878 | 80 | 157 |
| switch-b1 | ether4 | 3.877 | 7.878 | 157 | 80 |
| switch-b1 | host1 | 3.877 | 7.878 | 157 | 80 |
| switch-b1 | inter-pair | 3.877 | 7.878 | 80 | 157 |
| switch-b1 | mgmt | 3.877 | 7.878 | 29 | 24 |
| switch-b2 | ether1 | 3.877 | 7.877 | 34 | 29 |
| switch-b2 | ether2 | 3.877 | 7.877 | 14 | 87 |
| switch-b2 | ether3 | 3.877 | 7.877 | 4 | 8 |
| switch-b2 | ether4 | 3.877 | 7.877 | 8 | 4 |
| switch-b2 | host1 | 3.877 | 7.877 | 8 | 4 |
| switch-b2 | inter-pair | 3.877 | 7.877 | 4 | 8 |
| switch-b2 | mgmt | 3.877 | 7.877 | 34 | 28 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.876 | 45.890 | 443 | 374 |
| switch-a1 | ether2 | 7.876 | 45.890 | 535 | 111 |
| switch-a1 | ether3 | 7.876 | 45.890 | 936 | 543 |
| switch-a1 | ether4 | 7.876 | 45.890 | 528 | 1102 |
| switch-a1 | bridge | 7.876 | 45.890 | 10 | 0 |
| switch-a1 | host2 | 7.876 | 45.890 | 528 | 1102 |
| switch-a1 | inter-pair | 7.876 | 45.890 | 936 | 543 |
| switch-a1 | lo | 7.876 | 45.890 | 2 | 2 |
| switch-a1 | mgmt | 7.876 | 45.890 | 419 | 358 |
| switch-a2 | ether1 | 7.876 | 45.881 | 408 | 353 |
| switch-a2 | ether2 | 7.876 | 45.881 | 199 | 581 |
| switch-a2 | ether3 | 7.876 | 45.881 | 285 | 145 |
| switch-a2 | ether4 | 7.876 | 45.881 | 171 | 258 |
| switch-a2 | bridge | 7.876 | 45.881 | 4 | 0 |
| switch-a2 | host2 | 7.876 | 45.881 | 171 | 258 |
| switch-a2 | inter-pair | 7.876 | 45.881 | 285 | 145 |
| switch-a2 | lo | 7.876 | 45.881 | 1 | 1 |
| switch-a2 | mgmt | 7.876 | 45.881 | 410 | 353 |
| switch-b1 | ether1 | 7.878 | 45.883 | 408 | 365 |
| switch-b1 | ether2 | 7.878 | 45.883 | 676 | 241 |
| switch-b1 | ether3 | 7.878 | 45.883 | 603 | 977 |
| switch-b1 | ether4 | 7.878 | 45.883 | 984 | 694 |
| switch-b1 | host1 | 7.878 | 45.883 | 984 | 694 |
| switch-b1 | inter-pair | 7.878 | 45.883 | 603 | 977 |
| switch-b1 | lo | 7.878 | 45.883 | 2 | 2 |
| switch-b1 | mgmt | 7.878 | 45.883 | 412 | 366 |
| switch-b2 | ether1 | 7.877 | 45.881 | 412 | 360 |
| switch-b2 | ether2 | 7.877 | 45.881 | 241 | 676 |
| switch-b2 | ether3 | 7.877 | 45.881 | 144 | 284 |
| switch-b2 | ether4 | 7.877 | 45.881 | 292 | 36 |
| switch-b2 | host1 | 7.877 | 45.881 | 292 | 36 |
| switch-b2 | inter-pair | 7.877 | 45.881 | 144 | 284 |
| switch-b2 | lo | 7.877 | 45.881 | 2 | 2 |
| switch-b2 | mgmt | 7.877 | 45.881 | 416 | 362 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.890 | 48.890 | 23 | 22 |
| switch-a1 | ether2 | 45.890 | 48.890 | 64 | 12 |
| switch-a1 | ether3 | 45.890 | 48.890 | 114 | 59 |
| switch-a1 | ether4 | 45.890 | 48.890 | 58 | 115 |
| switch-a1 | host2 | 45.890 | 48.890 | 58 | 115 |
| switch-a1 | inter-pair | 45.890 | 48.890 | 114 | 59 |
| switch-a1 | mgmt | 45.890 | 48.890 | 23 | 22 |
| switch-a2 | ether1 | 45.881 | 48.881 | 24 | 23 |
| switch-a2 | ether2 | 45.881 | 48.881 | 8 | 64 |
| switch-a2 | ether3 | 45.881 | 48.881 | 3 | 3 |
| switch-a2 | ether4 | 45.881 | 48.881 | 3 | 3 |
| switch-a2 | host2 | 45.881 | 48.881 | 3 | 3 |
| switch-a2 | inter-pair | 45.881 | 48.881 | 3 | 3 |
| switch-a2 | mgmt | 45.881 | 48.881 | 24 | 23 |
| switch-b1 | ether1 | 45.883 | 48.884 | 24 | 22 |
| switch-b1 | ether2 | 45.883 | 48.884 | 62 | 6 |
| switch-b1 | ether3 | 45.883 | 48.884 | 61 | 117 |
| switch-b1 | ether4 | 45.883 | 48.884 | 117 | 61 |
| switch-b1 | host1 | 45.883 | 48.884 | 117 | 61 |
| switch-b1 | inter-pair | 45.883 | 48.884 | 61 | 117 |
| switch-b1 | mgmt | 45.883 | 48.884 | 24 | 22 |
| switch-b2 | ether1 | 45.881 | 48.881 | 28 | 20 |
| switch-b2 | ether2 | 45.881 | 48.881 | 6 | 62 |
| switch-b2 | ether3 | 45.881 | 48.881 | 3 | 3 |
| switch-b2 | ether4 | 45.881 | 48.881 | 3 | 3 |
| switch-b2 | host1 | 45.881 | 48.881 | 3 | 3 |
| switch-b2 | inter-pair | 45.881 | 48.881 | 3 | 3 |
| switch-b2 | mgmt | 45.881 | 48.881 | 28 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00123 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00133 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.124 | 3.877 | 80 | 159 |
| host1 | eth2 | -0.124 | 3.877 | 4 | 4 |
| host2 | eth1 | -0.123 | 3.878 | 156 | 85 |
| host2 | eth2 | -0.123 | 3.878 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.877 | 7.877 | 82 | 161 |
| host1 | eth2 | 3.877 | 7.877 | 4 | 8 |
| host2 | eth1 | 3.878 | 7.879 | 161 | 81 |
| host2 | eth2 | 3.878 | 7.879 | 4 | 9 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.877 | 45.883 | 692 | 980 |
| host1 | eth2 | 7.877 | 45.883 | 36 | 292 |
| host2 | eth1 | 7.879 | 45.884 | 1194 | 549 |
| host2 | eth2 | 7.879 | 45.884 | 257 | 169 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.883 | 48.884 | 61 | 119 |
| host1 | eth2 | 45.883 | 48.884 | 3 | 3 |
| host2 | eth1 | 45.884 | 48.885 | 119 | 61 |
| host2 | eth2 | 45.884 | 48.885 | 3 | 3 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 479 frames at one every 100 ms, 26 returned to the sender, 40 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 479 frames at one every 100 ms, 26 returned to the sender, 40 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.496438 to 50.4268 s, switch-a2 -0.45855 to 50.4694 s, switch-b1 -0.419919 to 50.4947 s, switch-b2 -0.393361 to 50.5257 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.036 | test | reboot-a-primary started in lab two-pair-strict-min-links-1 |
| -0.521 | state | lab state before the test, try 1: pass |
| -0.496 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.459 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.420 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.393 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.392 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.136 | state | check before the steps: pass |
| -0.136 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.136 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.136 | state | All four switches run with spanning tree off. pass |
| -0.136 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.136 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.136 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.136 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.125 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.125 | state | watching host bonds on host1, host2 |
| -0.125 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4c:21:03 |
| -0.124 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4c:21:03 |
| -0.123 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:10:6b:03 |
| -0.123 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:10:6b:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.247 | quiet window | clean |
| 4.247 | step | Baseline |
| 8.248 | step | Reboot switch-a1 |
| 8.312 | reboot | dispatching the reboot to switch-a1 |
| 8.353 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.353 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.354 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.354 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.355 | reboot | switch-a1 command returned: accepted |
| 8.524 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, reply absent at source, request absent at destination |
| 8.524 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, request absent at destination |
| 8.876 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.877 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.879 | host2 eth1 | eligible yes → no; between 9.879 and 10.944 s |
| 11.073 | switch-b1 log | interface,info inter-pair link down |
| 13.881 | host2 eth1 | aggregator 1 → 2; between 12.879 and 13.936 s |
| 14.640 | switch-a1 log | interface,info lo link up |
| 14.640 | switch-a1 log | interface,info mgmt link up |
| 14.640 | switch-a1 log | interface,info host2 link up |
| 14.881 | host2 eth1 | aggregator 2 → 1; between 13.880 and 14.935 s |
| 14.884 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.243 | switch-b1 log | interface,info inter-pair link up |
| 16.323 | host1-to-host2 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination |
| 16.323 | host2-to-host1 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination |
| 17.018 | recovery | full lab state after reboot of switch-a1: fail |
| 19.422 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.324 | switch-a1 log | interface,info inter-pair link up |
| 22.882 | host2 eth1 | eligible no → yes; between 21.881 and 22.947 s |
| 23.366 | switch-a1 log | interface,info inter-pair link down |
| 23.366 | switch-a1 log | interface,info inter-pair link up |
| 23.370 | switch-a1 log | interface,info host2 link down |
| 23.371 | switch-a1 log | interface,info host2 link up |
| 23.492 | recovery | full lab state after reboot of switch-a1: fail |
| 23.879 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.885 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 30.009 | recovery | full lab state after reboot of switch-a1: pass |
| 46.009 | step | Reboot recovery |
| 49.010 | state | MLAG-state sampling stopped |
| 49.010 | state | host-bond sampling stopped |
| 49.010 | steps | last step ended |
| 49.874 | state | check after the steps: pass |
| 49.874 | state | All four switches run RouterOS 7.26rc4. pass |
| 49.874 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.874 | state | All four switches run with spanning tree off. pass |
| 49.874 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 49.874 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 49.874 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.874 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.874 | streams | measurement ended; captures wait for final replies |
| 50.386 | stopped | captures and streams stopped |
| 50.427 | switch-a1 log | script,info networka reboot-a-primary end |
| 50.469 | switch-a2 log | script,info networka reboot-a-primary end |
| 50.495 | switch-b1 log | script,info networka reboot-a-primary end |
| 50.526 | switch-b2 log | script,info networka reboot-a-primary end |
| 50.527 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
