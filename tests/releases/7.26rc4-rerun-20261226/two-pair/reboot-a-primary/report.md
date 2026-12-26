# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 137 at one ping every 100 ms | 14.143 to 14.353 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 138 at one ping every 100 ms | 14.1477 to 14.352 s | fail. 1 duplicated ping |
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

- Uptime before dispatch was 282 s. The switch reported 4 s at +7.37746 s.
- Full lab state was pass at +20.9632 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 197 frames (101 from 52:54:00:28:ee:01, 96 from 52:54:00:5e:fa:01), most in 10 s: 72, from 23.5006 s (Reboot switch-a1), most in 1 s: 31 · pass.
- switch-a2:eth1 · 197 frames (101 from 52:54:00:28:ee:01, 96 from 52:54:00:5e:fa:01), most in 10 s: 72, from 23.5006 s (Reboot switch-a1), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 236 frames (118 from 52:54:00:0b:75:01, 118 from 52:54:00:31:19:01), most in 10 s: 50, from 1.04763 s (quiet window), most in 1 s: 10 · pass.
- switch-b2:eth1 · 236 frames (118 from 52:54:00:0b:75:01, 118 from 52:54:00:31:19:01), most in 10 s: 50, from 1.04763 s (quiet window), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 2 unreachable, longest interval 5.00769 s.
- switch-a2 · 49 samples, 0 unreachable, longest interval 1.00015 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00177 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00073 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.873 s; first unreachable sample: switch-a1 at 8.872 s; traffic back: host1-to-host2 at 22.775 s, host2-to-host1 at 22.775 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.128 | 3.872 | 163 | 122 |
| switch-a1 | ether2 | -0.128 | 3.872 | 105 | 33 |
| switch-a1 | ether3 | -0.128 | 3.872 | 192 | 111 |
| switch-a1 | ether4 | -0.128 | 3.872 | 116 | 188 |
| switch-a1 | host2 | -0.128 | 3.872 | 116 | 188 |
| switch-a1 | inter-pair | -0.128 | 3.872 | 192 | 111 |
| switch-a1 | lo | -0.128 | 3.872 | 1 | 1 |
| switch-a1 | mgmt | -0.128 | 3.872 | 164 | 123 |
| switch-a2 | ether1 | -0.128 | 3.872 | 156 | 118 |
| switch-a2 | ether2 | -0.128 | 3.872 | 29 | 101 |
| switch-a2 | ether3 | -0.128 | 3.872 | 13 | 13 |
| switch-a2 | ether4 | -0.128 | 3.872 | 16 | 8 |
| switch-a2 | host2 | -0.128 | 3.872 | 16 | 8 |
| switch-a2 | inter-pair | -0.128 | 3.872 | 13 | 13 |
| switch-a2 | lo | -0.128 | 3.872 | 1 | 1 |
| switch-a2 | mgmt | -0.128 | 3.872 | 157 | 119 |
| switch-b1 | ether1 | -0.128 | 3.873 | 169 | 126 |
| switch-b1 | ether2 | -0.128 | 3.873 | 87 | 32 |
| switch-b1 | ether3 | -0.128 | 3.873 | 130 | 191 |
| switch-b1 | ether4 | -0.128 | 3.873 | 190 | 130 |
| switch-b1 | host1 | -0.128 | 3.873 | 190 | 130 |
| switch-b1 | inter-pair | -0.128 | 3.873 | 130 | 191 |
| switch-b1 | mgmt | -0.128 | 3.873 | 168 | 125 |
| switch-b2 | ether1 | -0.127 | 3.873 | 177 | 131 |
| switch-b2 | ether2 | -0.127 | 3.873 | 36 | 107 |
| switch-b2 | ether3 | -0.127 | 3.873 | 16 | 16 |
| switch-b2 | ether4 | -0.127 | 3.873 | 20 | 12 |
| switch-b2 | host1 | -0.127 | 3.873 | 20 | 12 |
| switch-b2 | inter-pair | -0.127 | 3.873 | 16 | 16 |
| switch-b2 | lo | -0.127 | 3.873 | 1 | 1 |
| switch-b2 | mgmt | -0.127 | 3.873 | 179 | 132 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.872 | 7.872 | 29 | 26 |
| switch-a1 | ether2 | 3.872 | 7.872 | 86 | 10 |
| switch-a1 | ether3 | 3.872 | 7.872 | 155 | 80 |
| switch-a1 | ether4 | 3.872 | 7.872 | 80 | 156 |
| switch-a1 | host2 | 3.872 | 7.872 | 80 | 156 |
| switch-a1 | inter-pair | 3.872 | 7.872 | 155 | 80 |
| switch-a1 | mgmt | 3.872 | 7.872 | 29 | 26 |
| switch-a2 | ether1 | 3.872 | 7.873 | 31 | 30 |
| switch-a2 | ether2 | 3.872 | 7.873 | 10 | 86 |
| switch-a2 | ether3 | 3.872 | 7.873 | 4 | 4 |
| switch-a2 | ether4 | 3.872 | 7.873 | 4 | 4 |
| switch-a2 | host2 | 3.872 | 7.873 | 4 | 4 |
| switch-a2 | inter-pair | 3.872 | 7.873 | 4 | 4 |
| switch-a2 | mgmt | 3.872 | 7.873 | 31 | 30 |
| switch-b1 | ether1 | 3.873 | 7.873 | 27 | 26 |
| switch-b1 | ether2 | 3.873 | 7.873 | 87 | 13 |
| switch-b1 | ether3 | 3.873 | 7.873 | 82 | 160 |
| switch-b1 | ether4 | 3.873 | 7.873 | 160 | 82 |
| switch-b1 | host1 | 3.873 | 7.873 | 160 | 82 |
| switch-b1 | inter-pair | 3.873 | 7.873 | 82 | 160 |
| switch-b1 | mgmt | 3.873 | 7.873 | 27 | 26 |
| switch-b2 | ether1 | 3.873 | 7.874 | 31 | 31 |
| switch-b2 | ether2 | 3.873 | 7.874 | 9 | 85 |
| switch-b2 | ether3 | 3.873 | 7.874 | 4 | 4 |
| switch-b2 | ether4 | 3.873 | 7.874 | 4 | 3 |
| switch-b2 | host1 | 3.873 | 7.874 | 4 | 3 |
| switch-b2 | inter-pair | 3.873 | 7.874 | 4 | 4 |
| switch-b2 | mgmt | 3.873 | 7.874 | 31 | 31 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.872 | 44.938 | 425 | 337 |
| switch-a1 | ether2 | 7.872 | 44.938 | 487 | 108 |
| switch-a1 | ether3 | 7.872 | 44.938 | 892 | 503 |
| switch-a1 | ether4 | 7.872 | 44.938 | 481 | 1024 |
| switch-a1 | bridge | 7.872 | 44.938 | 10 | 0 |
| switch-a1 | host2 | 7.872 | 44.938 | 481 | 1024 |
| switch-a1 | inter-pair | 7.872 | 44.938 | 892 | 503 |
| switch-a1 | lo | 7.872 | 44.938 | 2 | 2 |
| switch-a1 | mgmt | 7.872 | 44.938 | 401 | 320 |
| switch-a2 | ether1 | 7.873 | 44.876 | 370 | 315 |
| switch-a2 | ether2 | 7.873 | 44.876 | 181 | 524 |
| switch-a2 | ether3 | 7.873 | 44.876 | 213 | 38 |
| switch-a2 | ether4 | 7.873 | 44.876 | 57 | 195 |
| switch-a2 | bridge | 7.873 | 44.876 | 4 | 0 |
| switch-a2 | host2 | 7.873 | 44.876 | 57 | 195 |
| switch-a2 | inter-pair | 7.873 | 44.876 | 213 | 38 |
| switch-a2 | lo | 7.873 | 44.876 | 1 | 1 |
| switch-a2 | mgmt | 7.873 | 44.876 | 372 | 314 |
| switch-b1 | ether1 | 7.873 | 44.879 | 381 | 340 |
| switch-b1 | ether2 | 7.873 | 44.879 | 558 | 218 |
| switch-b1 | ether3 | 7.873 | 44.879 | 586 | 990 |
| switch-b1 | ether4 | 7.873 | 44.879 | 959 | 684 |
| switch-b1 | host1 | 7.873 | 44.879 | 959 | 684 |
| switch-b1 | inter-pair | 7.873 | 44.879 | 586 | 990 |
| switch-b1 | lo | 7.873 | 44.879 | 1 | 1 |
| switch-b1 | mgmt | 7.873 | 44.879 | 383 | 339 |
| switch-b2 | ether1 | 7.874 | 44.877 | 371 | 329 |
| switch-b2 | ether2 | 7.874 | 44.877 | 216 | 538 |
| switch-b2 | ether3 | 7.874 | 44.877 | 38 | 213 |
| switch-b2 | ether4 | 7.874 | 44.877 | 216 | 36 |
| switch-b2 | host1 | 7.874 | 44.877 | 216 | 36 |
| switch-b2 | inter-pair | 7.874 | 44.877 | 38 | 213 |
| switch-b2 | lo | 7.874 | 44.877 | 1 | 1 |
| switch-b2 | mgmt | 7.874 | 44.877 | 373 | 328 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.938 | 47.938 | 23 | 23 |
| switch-a1 | ether2 | 44.938 | 47.938 | 64 | 6 |
| switch-a1 | ether3 | 44.938 | 47.938 | 118 | 60 |
| switch-a1 | ether4 | 44.938 | 47.938 | 60 | 119 |
| switch-a1 | host2 | 44.938 | 47.938 | 60 | 119 |
| switch-a1 | inter-pair | 44.938 | 47.938 | 118 | 60 |
| switch-a1 | mgmt | 44.938 | 47.938 | 23 | 23 |
| switch-a2 | ether1 | 44.876 | 47.876 | 27 | 20 |
| switch-a2 | ether2 | 44.876 | 47.876 | 6 | 64 |
| switch-a2 | ether3 | 44.876 | 47.876 | 3 | 3 |
| switch-a2 | ether4 | 44.876 | 47.876 | 2 | 2 |
| switch-a2 | host2 | 44.876 | 47.876 | 2 | 2 |
| switch-a2 | inter-pair | 44.876 | 47.876 | 3 | 3 |
| switch-a2 | mgmt | 44.876 | 47.876 | 27 | 20 |
| switch-b1 | ether1 | 44.879 | 47.880 | 26 | 21 |
| switch-b1 | ether2 | 44.879 | 47.880 | 66 | 8 |
| switch-b1 | ether3 | 44.879 | 47.880 | 61 | 119 |
| switch-b1 | ether4 | 44.879 | 47.880 | 119 | 61 |
| switch-b1 | host1 | 44.879 | 47.880 | 119 | 61 |
| switch-b1 | inter-pair | 44.879 | 47.880 | 61 | 119 |
| switch-b1 | mgmt | 44.879 | 47.880 | 26 | 21 |
| switch-b2 | ether1 | 44.877 | 47.878 | 24 | 22 |
| switch-b2 | ether2 | 44.877 | 47.878 | 8 | 66 |
| switch-b2 | ether3 | 44.877 | 47.878 | 3 | 3 |
| switch-b2 | ether4 | 44.877 | 47.878 | 3 | 3 |
| switch-b2 | host1 | 44.877 | 47.878 | 3 | 3 |
| switch-b2 | inter-pair | 44.877 | 47.878 | 3 | 3 |
| switch-b2 | mgmt | 44.877 | 47.878 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00069 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00171 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.126 | 3.874 | 80 | 156 |
| host1 | eth2 | -0.126 | 3.874 | 4 | 13 |
| host2 | eth1 | -0.127 | 3.874 | 156 | 80 |
| host2 | eth2 | -0.127 | 3.874 | 4 | 13 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.874 | 7.875 | 82 | 160 |
| host1 | eth2 | 3.874 | 7.875 | 3 | 4 |
| host2 | eth1 | 3.874 | 7.876 | 160 | 81 |
| host2 | eth2 | 3.874 | 7.876 | 4 | 3 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.875 | 44.879 | 665 | 922 |
| host1 | eth2 | 7.875 | 44.879 | 36 | 216 |
| host2 | eth1 | 7.876 | 44.881 | 1166 | 515 |
| host2 | eth2 | 7.876 | 44.881 | 195 | 57 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.879 | 47.879 | 59 | 115 |
| host1 | eth2 | 44.879 | 47.879 | 3 | 3 |
| host2 | eth1 | 44.881 | 47.882 | 115 | 59 |
| host2 | eth2 | 44.881 | 47.882 | 3 | 2 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 473 frames at one every 100 ms, 23 returned to the sender, 41 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 473 frames at one every 100 ms, 23 returned to the sender, 41 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.504052 to 49.8251 s, switch-a2 -0.461953 to 49.867 s, switch-b1 -0.423126 to 49.91 s, switch-b2 -0.395804 to 49.9415 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.095 | test | reboot-a-primary started in lab two-pair |
| -0.538 | state | lab state before the test, try 1: pass |
| -0.504 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.462 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.423 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.396 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.395 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.142 | state | check before the steps: pass |
| -0.142 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.142 | state | All four switches run with spanning tree off. pass |
| -0.142 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.142 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.142 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.129 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.129 | state | watching host bonds on host1, host2 |
| -0.128 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.128 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.127 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:ee:03 |
| -0.127 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:ee:03 |
| -0.126 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0b:75:03 |
| -0.126 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0b:75:03 |
| -0.111 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.364 | quiet window | clean |
| 4.364 | step | Baseline |
| 8.364 | step | Reboot switch-a1 |
| 8.462 | reboot | dispatching the reboot to switch-a1 |
| 8.497 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.497 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.498 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.498 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.505 | reboot | switch-a1 command returned: accepted |
| 8.627 | host2-to-host1 | 137 pings lost at one ping every 100 ms, traffic stopped for 14.148 to 14.352 s, reply absent at source, request absent at destination |
| 8.632 | host1-to-host2 | 137 pings lost at one ping every 100 ms, traffic stopped for 14.143 to 14.353 s, request absent at destination |
| 8.872 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.873 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.877 | host2 eth1 | eligible yes → no; between 10.876 and 11.943 s |
| 14.880 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.182 | switch-a1 log | interface,info lo link up |
| 15.182 | switch-a1 log | interface,info mgmt link up |
| 15.182 | switch-a1 log | interface,info inter-pair link up |
| 15.182 | switch-a1 log | interface,info host2 link up |
| 17.059 | recovery | full lab state after reboot of switch-a1: fail |
| 19.860 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.264 | recovery | full lab state after reboot of switch-a1: fail |
| 23.503 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 23.506 | switch-a1 log | interface,info inter-pair link down |
| 23.506 | switch-a1 log | interface,info inter-pair link up |
| 23.511 | switch-a1 log | interface,info host2 link down |
| 23.514 | switch-a1 log | interface,info host2 link up |
| 23.874 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.878 | host2 eth1 | eligible no → yes; between 22.877 and 23.932 s |
| 23.936 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.425 | recovery | full lab state after reboot of switch-a1: pass |
| 45.425 | step | Reboot recovery |
| 48.426 | state | MLAG-state sampling stopped |
| 48.426 | state | host-bond sampling stopped |
| 48.426 | steps | last step ended |
| 49.278 | state | check after the steps: pass |
| 49.278 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.278 | state | All four switches run with spanning tree off. pass |
| 49.278 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.278 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.278 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.278 | streams | measurement ended; captures wait for final replies |
| 49.789 | stopped | captures and streams stopped |
| 49.825 | switch-a1 log | script,info networka reboot-a-primary end |
| 49.867 | switch-a2 log | script,info networka reboot-a-primary end |
| 49.910 | switch-b1 log | script,info networka reboot-a-primary end |
| 49.942 | switch-b2 log | script,info networka reboot-a-primary end |
| 49.945 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
