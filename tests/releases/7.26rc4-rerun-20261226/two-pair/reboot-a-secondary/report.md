# FAIL — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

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

- Uptime before dispatch was 272 s. The switch reported 4 s at +7.32539 s.
- Full lab state was pass at +20.9578 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 205 frames (99 from 52:54:00:28:ee:01, 106 from 52:54:00:5e:fa:01), most in 10 s: 72, from 23.1193 s (Reboot switch-a2), most in 1 s: 36 · pass.
- switch-a2:eth1 · 205 frames (99 from 52:54:00:28:ee:01, 106 from 52:54:00:5e:fa:01), most in 10 s: 72, from 23.1193 s (Reboot switch-a2), most in 1 s: 36 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 240 frames (120 from 52:54:00:0b:75:01, 120 from 52:54:00:31:19:01), most in 10 s: 54, from 11.0223 s (Reboot switch-a2), most in 1 s: 12 · pass.
- switch-b2:eth1 · 240 frames (120 from 52:54:00:0b:75:01, 120 from 52:54:00:31:19:01), most in 10 s: 54, from 11.0223 s (Reboot switch-a2), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 45 samples, 2 unreachable, longest interval 5.00733 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00105 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00124 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.872 s; first unreachable sample: switch-a2 at 8.872 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.129 | 3.871 | 127 | 89 |
| switch-a1 | ether2 | -0.129 | 3.871 | 68 | 8 |
| switch-a1 | ether3 | -0.129 | 3.871 | 123 | 63 |
| switch-a1 | ether4 | -0.129 | 3.871 | 63 | 123 |
| switch-a1 | host2 | -0.129 | 3.871 | 63 | 123 |
| switch-a1 | inter-pair | -0.129 | 3.871 | 123 | 63 |
| switch-a1 | mgmt | -0.129 | 3.871 | 127 | 89 |
| switch-a2 | ether1 | -0.129 | 3.872 | 30 | 25 |
| switch-a2 | ether2 | -0.129 | 3.872 | 10 | 86 |
| switch-a2 | ether3 | -0.129 | 3.872 | 4 | 3 |
| switch-a2 | ether4 | -0.129 | 3.872 | 3 | 4 |
| switch-a2 | host2 | -0.129 | 3.872 | 3 | 4 |
| switch-a2 | inter-pair | -0.129 | 3.872 | 4 | 3 |
| switch-a2 | mgmt | -0.129 | 3.872 | 30 | 25 |
| switch-b1 | ether1 | -0.127 | 3.873 | 32 | 30 |
| switch-b1 | ether2 | -0.127 | 3.873 | 86 | 10 |
| switch-b1 | ether3 | -0.127 | 3.873 | 80 | 156 |
| switch-b1 | ether4 | -0.127 | 3.873 | 156 | 80 |
| switch-b1 | host1 | -0.127 | 3.873 | 156 | 80 |
| switch-b1 | inter-pair | -0.127 | 3.873 | 80 | 156 |
| switch-b1 | mgmt | -0.127 | 3.873 | 31 | 29 |
| switch-b2 | ether1 | -0.127 | 3.874 | 32 | 31 |
| switch-b2 | ether2 | -0.127 | 3.874 | 10 | 86 |
| switch-b2 | ether3 | -0.127 | 3.874 | 3 | 4 |
| switch-b2 | ether4 | -0.127 | 3.874 | 3 | 3 |
| switch-b2 | host1 | -0.127 | 3.874 | 3 | 3 |
| switch-b2 | inter-pair | -0.127 | 3.874 | 3 | 4 |
| switch-b2 | mgmt | -0.127 | 3.874 | 31 | 30 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.871 | 7.872 | 31 | 29 |
| switch-a1 | ether2 | 3.871 | 7.872 | 88 | 14 |
| switch-a1 | ether3 | 3.871 | 7.872 | 160 | 82 |
| switch-a1 | ether4 | 3.871 | 7.872 | 82 | 160 |
| switch-a1 | host2 | 3.871 | 7.872 | 82 | 160 |
| switch-a1 | inter-pair | 3.871 | 7.872 | 160 | 82 |
| switch-a1 | mgmt | 3.871 | 7.872 | 30 | 28 |
| switch-a2 | ether1 | 3.872 | 7.872 | 30 | 29 |
| switch-a2 | ether2 | 3.872 | 7.872 | 12 | 84 |
| switch-a2 | ether3 | 3.872 | 7.872 | 3 | 9 |
| switch-a2 | ether4 | 3.872 | 7.872 | 8 | 4 |
| switch-a2 | host2 | 3.872 | 7.872 | 8 | 4 |
| switch-a2 | inter-pair | 3.872 | 7.872 | 3 | 9 |
| switch-a2 | mgmt | 3.872 | 7.872 | 30 | 29 |
| switch-b1 | ether1 | 3.873 | 7.873 | 31 | 30 |
| switch-b1 | ether2 | 3.873 | 7.873 | 86 | 15 |
| switch-b1 | ether3 | 3.873 | 7.873 | 80 | 156 |
| switch-b1 | ether4 | 3.873 | 7.873 | 156 | 80 |
| switch-b1 | host1 | 3.873 | 7.873 | 156 | 80 |
| switch-b1 | inter-pair | 3.873 | 7.873 | 80 | 156 |
| switch-b1 | mgmt | 3.873 | 7.873 | 31 | 30 |
| switch-b2 | ether1 | 3.874 | 7.874 | 28 | 28 |
| switch-b2 | ether2 | 3.874 | 7.874 | 15 | 86 |
| switch-b2 | ether3 | 3.874 | 7.874 | 9 | 3 |
| switch-b2 | ether4 | 3.874 | 7.874 | 9 | 4 |
| switch-b2 | host1 | 3.874 | 7.874 | 9 | 4 |
| switch-b2 | inter-pair | 3.874 | 7.874 | 9 | 3 |
| switch-b2 | lo | 3.874 | 7.874 | 1 | 1 |
| switch-b2 | mgmt | 3.874 | 7.874 | 30 | 30 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.872 | 44.875 | 377 | 318 |
| switch-a1 | ether2 | 7.872 | 44.875 | 786 | 90 |
| switch-a1 | ether3 | 7.872 | 44.875 | 1464 | 751 |
| switch-a1 | ether4 | 7.872 | 44.875 | 757 | 1460 |
| switch-a1 | bridge | 7.872 | 44.875 | 4 | 0 |
| switch-a1 | host2 | 7.872 | 44.875 | 757 | 1460 |
| switch-a1 | inter-pair | 7.872 | 44.875 | 1464 | 751 |
| switch-a1 | lo | 7.872 | 44.875 | 1 | 1 |
| switch-a1 | mgmt | 7.872 | 44.875 | 379 | 318 |
| switch-a2 | ether1 | 7.872 | 44.918 | 422 | 341 |
| switch-a2 | ether2 | 7.872 | 44.918 | 81 | 627 |
| switch-a2 | ether3 | 7.872 | 44.918 | 86 | 32 |
| switch-a2 | ether4 | 7.872 | 44.918 | 86 | 29 |
| switch-a2 | bridge | 7.872 | 44.918 | 8 | 0 |
| switch-a2 | host2 | 7.872 | 44.918 | 86 | 29 |
| switch-a2 | inter-pair | 7.872 | 44.918 | 86 | 32 |
| switch-a2 | lo | 7.872 | 44.918 | 2 | 2 |
| switch-a2 | mgmt | 7.872 | 44.918 | 396 | 323 |
| switch-b1 | ether1 | 7.873 | 44.878 | 375 | 322 |
| switch-b1 | ether2 | 7.873 | 44.878 | 810 | 151 |
| switch-b1 | ether3 | 7.873 | 44.878 | 751 | 1463 |
| switch-b1 | ether4 | 7.873 | 44.878 | 1466 | 749 |
| switch-b1 | host1 | 7.873 | 44.878 | 1466 | 749 |
| switch-b1 | inter-pair | 7.873 | 44.878 | 751 | 1463 |
| switch-b1 | lo | 7.873 | 44.878 | 1 | 1 |
| switch-b1 | mgmt | 7.873 | 44.878 | 377 | 322 |
| switch-b2 | ether1 | 7.874 | 44.879 | 378 | 331 |
| switch-b2 | ether2 | 7.874 | 44.879 | 151 | 810 |
| switch-b2 | ether3 | 7.874 | 44.879 | 39 | 94 |
| switch-b2 | ether4 | 7.874 | 44.879 | 96 | 36 |
| switch-b2 | host1 | 7.874 | 44.879 | 96 | 36 |
| switch-b2 | inter-pair | 7.874 | 44.879 | 39 | 94 |
| switch-b2 | lo | 7.874 | 44.879 | 1 | 1 |
| switch-b2 | mgmt | 7.874 | 44.879 | 380 | 330 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.875 | 47.876 | 24 | 22 |
| switch-a1 | ether2 | 44.875 | 47.876 | 64 | 6 |
| switch-a1 | ether3 | 44.875 | 47.876 | 118 | 61 |
| switch-a1 | ether4 | 44.875 | 47.876 | 60 | 119 |
| switch-a1 | host2 | 44.875 | 47.876 | 60 | 119 |
| switch-a1 | inter-pair | 44.875 | 47.876 | 118 | 61 |
| switch-a1 | mgmt | 44.875 | 47.876 | 24 | 22 |
| switch-a2 | ether1 | 44.918 | 47.918 | 22 | 21 |
| switch-a2 | ether2 | 44.918 | 47.918 | 6 | 62 |
| switch-a2 | ether3 | 44.918 | 47.918 | 3 | 2 |
| switch-a2 | ether4 | 44.918 | 47.918 | 3 | 3 |
| switch-a2 | host2 | 44.918 | 47.918 | 3 | 3 |
| switch-a2 | inter-pair | 44.918 | 47.918 | 3 | 2 |
| switch-a2 | mgmt | 44.918 | 47.918 | 22 | 21 |
| switch-b1 | ether1 | 44.878 | 47.878 | 25 | 21 |
| switch-b1 | ether2 | 44.878 | 47.878 | 66 | 8 |
| switch-b1 | ether3 | 44.878 | 47.878 | 61 | 119 |
| switch-b1 | ether4 | 44.878 | 47.878 | 119 | 60 |
| switch-b1 | host1 | 44.878 | 47.878 | 119 | 60 |
| switch-b1 | inter-pair | 44.878 | 47.878 | 61 | 119 |
| switch-b1 | mgmt | 44.878 | 47.878 | 25 | 21 |
| switch-b2 | ether1 | 44.879 | 47.880 | 25 | 22 |
| switch-b2 | ether2 | 44.879 | 47.880 | 8 | 66 |
| switch-b2 | ether3 | 44.879 | 47.880 | 3 | 3 |
| switch-b2 | ether4 | 44.879 | 47.880 | 3 | 3 |
| switch-b2 | host1 | 44.879 | 47.880 | 3 | 3 |
| switch-b2 | inter-pair | 44.879 | 47.880 | 3 | 3 |
| switch-b2 | mgmt | 44.879 | 47.880 | 25 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.0034 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.0027 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.127 | 3.876 | 80 | 156 |
| host1 | eth2 | -0.127 | 3.876 | 4 | 3 |
| host2 | eth1 | -0.124 | 3.879 | 156 | 80 |
| host2 | eth2 | -0.124 | 3.879 | 4 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.876 | 7.877 | 82 | 160 |
| host1 | eth2 | 3.876 | 7.877 | 3 | 9 |
| host2 | eth1 | 3.879 | 7.880 | 160 | 82 |
| host2 | eth2 | 3.879 | 7.880 | 4 | 8 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.877 | 44.884 | 749 | 1466 |
| host1 | eth2 | 7.877 | 44.884 | 36 | 96 |
| host2 | eth1 | 7.880 | 44.884 | 1460 | 756 |
| host2 | eth2 | 7.880 | 44.884 | 37 | 94 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.884 | 47.885 | 60 | 119 |
| host1 | eth2 | 44.884 | 47.885 | 3 | 3 |
| host2 | eth1 | 44.884 | 47.884 | 119 | 61 |
| host2 | eth2 | 44.884 | 47.884 | 3 | 3 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 474 frames at one every 100 ms, 23 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 474 frames at one every 100 ms, 23 returned to the sender, 42 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.497411 to 49.767 s, switch-a2 -0.466388 to 49.7961 s, switch-b1 -0.430969 to 49.834 s, switch-b2 -0.388437 to 49.8729 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.082 | test | reboot-a-secondary started in lab two-pair |
| -0.521 | state | lab state before the test, try 1: pass |
| -0.497 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.466 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.431 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.388 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.387 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.144 | state | check before the steps: pass |
| -0.144 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.144 | state | All four switches run with spanning tree off. pass |
| -0.144 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.144 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.144 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.129 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.129 | state | watching host bonds on host1, host2 |
| -0.129 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.129 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.127 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0b:75:03 |
| -0.127 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0b:75:03 |
| -0.124 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:ee:03 |
| -0.124 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:ee:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.341 | quiet window | clean |
| 4.341 | step | Baseline |
| 8.342 | step | Reboot switch-a2 |
| 8.423 | reboot | dispatching the reboot to switch-a2 |
| 8.460 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.460 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.462 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.462 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.466 | reboot | switch-a2 command returned: accepted |
| 8.872 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.872 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.880 | host2 eth2 | eligible yes → no; between 10.880 and 11.945 s |
| 14.880 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.881 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:28:ee:03 → 00:00:00:00:00:00; between 13.880 and 14.935 s |
| 15.881 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:5e:fa:03; between 14.880 and 15.945 s |
| 16.925 | recovery | full lab state after reboot of switch-a2: fail |
| 20.119 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.172 | recovery | full lab state after reboot of switch-a2: fail |
| 23.463 | switch-a2 log | interface,info inter-pair link down |
| 23.463 | switch-a2 log | interface,info inter-pair link up |
| 23.468 | switch-a2 log | interface,info host2 link down |
| 23.471 | switch-a2 log | interface,info host2 link up |
| 23.873 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.882 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:5e:fa:03 → 52:54:00:28:ee:03; between 22.881 and 23.946 s |
| 23.916 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 29.381 | recovery | full lab state after reboot of switch-a2: pass |
| 45.381 | step | Reboot recovery |
| 48.382 | state | MLAG-state sampling stopped |
| 48.382 | state | host-bond sampling stopped |
| 48.382 | steps | last step ended |
| 49.225 | state | check after the steps: pass |
| 49.225 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.225 | state | All four switches run with spanning tree off. pass |
| 49.225 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.225 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.225 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.225 | streams | measurement ended; captures wait for final replies |
| 49.738 | stopped | captures and streams stopped |
| 49.767 | switch-a1 log | script,info networka reboot-a-secondary end |
| 49.796 | switch-a2 log | script,info networka reboot-a-secondary end |
| 49.834 | switch-b1 log | script,info networka reboot-a-secondary end |
| 49.873 | switch-b2 log | script,info networka reboot-a-secondary end |
| 49.874 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
