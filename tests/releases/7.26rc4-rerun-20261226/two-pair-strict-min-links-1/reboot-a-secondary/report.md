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

- Uptime before dispatch was 239 s. The switch reported 4 s at +7.10947 s.
- Full lab state was pass at +21.6757 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 212 frames (102 from 52:54:00:10:6b:01, 110 from 52:54:00:2e:b7:01), most in 10 s: 70, from 23.3804 s (Reboot switch-a2), most in 1 s: 34 · pass.
- switch-a2:eth1 · 212 frames (102 from 52:54:00:10:6b:01, 110 from 52:54:00:2e:b7:01), most in 10 s: 70, from 23.3804 s (Reboot switch-a2), most in 1 s: 34 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 242 frames (121 from 52:54:00:4c:21:01, 121 from 52:54:00:bc:63:01), most in 10 s: 54, from 1.59348 s (quiet window), most in 1 s: 14 · pass.
- switch-b2:eth1 · 242 frames (121 from 52:54:00:4c:21:01, 121 from 52:54:00:bc:63:01), most in 10 s: 54, from 1.59349 s (quiet window), most in 1 s: 14 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 46 samples, 2 unreachable, longest interval 5.00672 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00013 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00093 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.880 s; first unreachable sample: switch-a2 at 8.880 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.121 | 3.879 | 72 | 59 |
| switch-a1 | ether2 | -0.121 | 3.879 | 76 | 10 |
| switch-a1 | ether3 | -0.121 | 3.879 | 135 | 70 |
| switch-a1 | ether4 | -0.121 | 3.879 | 69 | 135 |
| switch-a1 | host2 | -0.121 | 3.879 | 69 | 135 |
| switch-a1 | inter-pair | -0.121 | 3.879 | 135 | 70 |
| switch-a1 | mgmt | -0.121 | 3.879 | 71 | 58 |
| switch-a2 | ether1 | -0.121 | 3.879 | 47 | 36 |
| switch-a2 | ether2 | -0.121 | 3.879 | 10 | 82 |
| switch-a2 | ether3 | -0.121 | 3.879 | 4 | 4 |
| switch-a2 | ether4 | -0.121 | 3.879 | 4 | 4 |
| switch-a2 | host2 | -0.121 | 3.879 | 4 | 4 |
| switch-a2 | inter-pair | -0.121 | 3.879 | 4 | 4 |
| switch-a2 | mgmt | -0.121 | 3.879 | 46 | 35 |
| switch-b1 | ether1 | -0.121 | 3.880 | 49 | 42 |
| switch-b1 | ether2 | -0.121 | 3.880 | 82 | 10 |
| switch-b1 | ether3 | -0.121 | 3.880 | 76 | 148 |
| switch-b1 | ether4 | -0.121 | 3.880 | 148 | 76 |
| switch-b1 | host1 | -0.121 | 3.880 | 148 | 76 |
| switch-b1 | inter-pair | -0.121 | 3.880 | 76 | 148 |
| switch-b1 | mgmt | -0.121 | 3.880 | 48 | 41 |
| switch-b2 | ether1 | -0.120 | 3.880 | 50 | 43 |
| switch-b2 | ether2 | -0.120 | 3.880 | 10 | 82 |
| switch-b2 | ether3 | -0.120 | 3.880 | 4 | 4 |
| switch-b2 | ether4 | -0.120 | 3.880 | 4 | 4 |
| switch-b2 | host1 | -0.120 | 3.880 | 4 | 4 |
| switch-b2 | inter-pair | -0.120 | 3.880 | 4 | 4 |
| switch-b2 | mgmt | -0.120 | 3.880 | 49 | 42 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.879 | 7.880 | 29 | 26 |
| switch-a1 | ether2 | 3.879 | 7.880 | 86 | 8 |
| switch-a1 | ether3 | 3.879 | 7.880 | 160 | 82 |
| switch-a1 | ether4 | 3.879 | 7.880 | 82 | 160 |
| switch-a1 | host2 | 3.879 | 7.880 | 82 | 160 |
| switch-a1 | inter-pair | 3.879 | 7.880 | 160 | 82 |
| switch-a1 | mgmt | 3.879 | 7.880 | 29 | 26 |
| switch-a2 | ether1 | 3.879 | 7.880 | 31 | 27 |
| switch-a2 | ether2 | 3.879 | 7.880 | 8 | 86 |
| switch-a2 | ether3 | 3.879 | 7.880 | 3 | 4 |
| switch-a2 | ether4 | 3.879 | 7.880 | 3 | 4 |
| switch-a2 | host2 | 3.879 | 7.880 | 3 | 4 |
| switch-a2 | inter-pair | 3.879 | 7.880 | 3 | 4 |
| switch-a2 | mgmt | 3.879 | 7.880 | 31 | 27 |
| switch-b1 | ether1 | 3.880 | 7.880 | 31 | 27 |
| switch-b1 | ether2 | 3.880 | 7.880 | 88 | 10 |
| switch-b1 | ether3 | 3.880 | 7.880 | 82 | 159 |
| switch-b1 | ether4 | 3.880 | 7.880 | 160 | 81 |
| switch-b1 | host1 | 3.880 | 7.880 | 160 | 81 |
| switch-b1 | inter-pair | 3.880 | 7.880 | 82 | 159 |
| switch-b1 | mgmt | 3.880 | 7.880 | 31 | 27 |
| switch-b2 | ether1 | 3.880 | 7.881 | 30 | 27 |
| switch-b2 | ether2 | 3.880 | 7.881 | 10 | 88 |
| switch-b2 | ether3 | 3.880 | 7.881 | 4 | 3 |
| switch-b2 | ether4 | 3.880 | 7.881 | 4 | 4 |
| switch-b2 | host1 | 3.880 | 7.881 | 4 | 4 |
| switch-b2 | inter-pair | 3.880 | 7.881 | 4 | 3 |
| switch-b2 | mgmt | 3.880 | 7.881 | 30 | 27 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.880 | 45.883 | 402 | 329 |
| switch-a1 | ether2 | 7.880 | 45.883 | 807 | 91 |
| switch-a1 | ether3 | 7.880 | 45.883 | 1500 | 769 |
| switch-a1 | ether4 | 7.880 | 45.883 | 774 | 1497 |
| switch-a1 | bridge | 7.880 | 45.883 | 4 | 0 |
| switch-a1 | host2 | 7.880 | 45.883 | 774 | 1497 |
| switch-a1 | inter-pair | 7.880 | 45.883 | 1500 | 769 |
| switch-a1 | lo | 7.880 | 45.883 | 1 | 1 |
| switch-a1 | mgmt | 7.880 | 45.883 | 404 | 329 |
| switch-a2 | ether1 | 7.880 | 45.893 | 433 | 371 |
| switch-a2 | ether2 | 7.880 | 45.893 | 81 | 668 |
| switch-a2 | ether3 | 7.880 | 45.893 | 61 | 36 |
| switch-a2 | ether4 | 7.880 | 45.893 | 69 | 33 |
| switch-a2 | bridge | 7.880 | 45.893 | 10 | 0 |
| switch-a2 | host2 | 7.880 | 45.893 | 69 | 33 |
| switch-a2 | inter-pair | 7.880 | 45.893 | 61 | 36 |
| switch-a2 | lo | 7.880 | 45.893 | 2 | 2 |
| switch-a2 | mgmt | 7.880 | 45.893 | 409 | 351 |
| switch-b1 | ether1 | 7.880 | 45.883 | 406 | 333 |
| switch-b1 | ether2 | 7.880 | 45.883 | 832 | 130 |
| switch-b1 | ether3 | 7.880 | 45.883 | 769 | 1501 |
| switch-b1 | ether4 | 7.880 | 45.883 | 1503 | 767 |
| switch-b1 | host1 | 7.880 | 45.883 | 1503 | 767 |
| switch-b1 | inter-pair | 7.880 | 45.883 | 769 | 1501 |
| switch-b1 | lo | 7.880 | 45.883 | 1 | 1 |
| switch-b1 | mgmt | 7.880 | 45.883 | 408 | 333 |
| switch-b2 | ether1 | 7.881 | 45.885 | 405 | 354 |
| switch-b2 | ether2 | 7.881 | 45.885 | 130 | 832 |
| switch-b2 | ether3 | 7.881 | 45.885 | 42 | 69 |
| switch-b2 | ether4 | 7.881 | 45.885 | 71 | 36 |
| switch-b2 | host1 | 7.881 | 45.885 | 71 | 36 |
| switch-b2 | inter-pair | 7.881 | 45.885 | 42 | 69 |
| switch-b2 | lo | 7.881 | 45.885 | 1 | 1 |
| switch-b2 | mgmt | 7.881 | 45.885 | 407 | 353 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.883 | 48.883 | 23 | 20 |
| switch-a1 | ether2 | 45.883 | 48.883 | 75 | 8 |
| switch-a1 | ether3 | 45.883 | 48.883 | 124 | 66 |
| switch-a1 | ether4 | 45.883 | 48.883 | 70 | 119 |
| switch-a1 | host2 | 45.883 | 48.883 | 70 | 119 |
| switch-a1 | inter-pair | 45.883 | 48.883 | 124 | 66 |
| switch-a1 | lo | 45.883 | 48.883 | 1 | 1 |
| switch-a1 | mgmt | 45.883 | 48.883 | 25 | 22 |
| switch-a2 | ether1 | 45.893 | 48.893 | 23 | 22 |
| switch-a2 | ether2 | 45.893 | 48.893 | 8 | 74 |
| switch-a2 | ether3 | 45.893 | 48.893 | 2 | 3 |
| switch-a2 | ether4 | 45.893 | 48.893 | 2 | 3 |
| switch-a2 | host2 | 45.893 | 48.893 | 2 | 3 |
| switch-a2 | inter-pair | 45.893 | 48.893 | 2 | 3 |
| switch-a2 | mgmt | 45.893 | 48.893 | 23 | 22 |
| switch-b1 | ether1 | 45.883 | 48.884 | 25 | 15 |
| switch-b1 | ether2 | 45.883 | 48.884 | 73 | 6 |
| switch-b1 | ether3 | 45.883 | 48.884 | 66 | 123 |
| switch-b1 | ether4 | 45.883 | 48.884 | 128 | 61 |
| switch-b1 | host1 | 45.883 | 48.884 | 128 | 61 |
| switch-b1 | inter-pair | 45.883 | 48.884 | 66 | 123 |
| switch-b1 | lo | 45.883 | 48.884 | 1 | 1 |
| switch-b1 | mgmt | 45.883 | 48.884 | 27 | 17 |
| switch-b2 | ether1 | 45.885 | 48.886 | 25 | 21 |
| switch-b2 | ether2 | 45.885 | 48.886 | 6 | 73 |
| switch-b2 | ether3 | 45.885 | 48.886 | 3 | 3 |
| switch-b2 | ether4 | 45.885 | 48.886 | 3 | 3 |
| switch-b2 | host1 | 45.885 | 48.886 | 3 | 3 |
| switch-b2 | inter-pair | 45.885 | 48.886 | 3 | 3 |
| switch-b2 | mgmt | 45.885 | 48.886 | 25 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00092 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00106 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.120 | 3.881 | 80 | 155 |
| host1 | eth2 | -0.120 | 3.881 | 4 | 3 |
| host2 | eth1 | -0.119 | 3.881 | 156 | 80 |
| host2 | eth2 | -0.119 | 3.881 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.881 | 7.881 | 82 | 160 |
| host1 | eth2 | 3.881 | 7.881 | 4 | 4 |
| host2 | eth1 | 3.881 | 7.881 | 160 | 81 |
| host2 | eth2 | 3.881 | 7.881 | 4 | 4 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.881 | 45.889 | 766 | 1508 |
| host1 | eth2 | 7.881 | 45.889 | 36 | 71 |
| host2 | eth1 | 7.881 | 45.887 | 1496 | 779 |
| host2 | eth2 | 7.881 | 45.887 | 39 | 76 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.889 | 48.889 | 61 | 123 |
| host1 | eth2 | 45.889 | 48.889 | 3 | 3 |
| host2 | eth1 | 45.887 | 48.887 | 119 | 66 |
| host2 | eth2 | 45.887 | 48.887 | 3 | 3 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 480 frames at one every 100 ms, 15 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 480 frames at one every 100 ms, 15 returned to the sender, 42 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.536462 to 50.4428 s, switch-a2 -0.492895 to 50.4735 s, switch-b1 -0.448031 to 50.5055 s, switch-b2 -0.399799 to 50.5432 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.124 | test | reboot-a-secondary started in lab two-pair-strict-min-links-1 |
| -0.570 | state | lab state before the test, try 1: pass |
| -0.536 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.493 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.448 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.400 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.399 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.133 | state | check before the steps: pass |
| -0.133 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.133 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.133 | state | All four switches run with spanning tree off. pass |
| -0.133 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.133 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.133 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.133 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | watching host bonds on host1, host2 |
| -0.121 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4c:21:03 |
| -0.120 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4c:21:03 |
| -0.119 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:10:6b:03 |
| -0.119 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:10:6b:03 |
| -0.108 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.057 | capture | started at host2:eth1 |
| -0.057 | capture | started at host2:eth2 |
| -0.057 | capture | started at switch-a1:eth1 |
| -0.057 | capture | started at switch-a2:eth1 |
| -0.057 | capture | started at switch-b1:eth1 |
| -0.057 | capture | started at switch-b2:eth1 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.274 | quiet window | clean |
| 4.274 | step | Baseline |
| 8.274 | step | Reboot switch-a2 |
| 8.357 | reboot | dispatching the reboot to switch-a2 |
| 8.389 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.389 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.390 | reboot | switch-a2 command returned: accepted |
| 8.391 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.391 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.880 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.880 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.882 | host2 eth2 | eligible yes → no; between 9.881 and 10.937 s |
| 11.136 | switch-b2 log | interface,info inter-pair link down |
| 13.883 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:10:6b:03 → 52:54:00:2e:b7:03; between 12.882 and 13.928 s |
| 14.887 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.086 | switch-b2 log | interface,info inter-pair link up |
| 17.006 | recovery | full lab state after reboot of switch-a2: fail |
| 19.382 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.207 | switch-a2 log | interface,info inter-pair link up |
| 23.399 | switch-a2 log | interface,info inter-pair link down |
| 23.400 | switch-a2 log | interface,info inter-pair link up |
| 23.404 | switch-a2 log | interface,info host2 link down |
| 23.405 | switch-a2 log | interface,info host2 link up |
| 23.501 | recovery | full lab state after reboot of switch-a2: fail |
| 23.881 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.884 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:2e:b7:03 → 52:54:00:10:6b:03; between 22.884 and 23.939 s |
| 23.887 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.885 | host2 eth2 | eligible no → yes; between 23.884 and 24.949 s |
| 30.033 | recovery | full lab state after reboot of switch-a2: pass |
| 46.033 | step | Reboot recovery |
| 49.034 | state | MLAG-state sampling stopped |
| 49.034 | state | host-bond sampling stopped |
| 49.034 | steps | last step ended |
| 49.898 | state | check after the steps: pass |
| 49.898 | state | All four switches run RouterOS 7.26rc4. pass |
| 49.898 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.898 | state | All four switches run with spanning tree off. pass |
| 49.898 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 49.898 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 49.898 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.898 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.898 | streams | measurement ended; captures wait for final replies |
| 50.411 | stopped | captures and streams stopped |
| 50.443 | switch-a1 log | script,info networka reboot-a-secondary end |
| 50.473 | switch-a2 log | script,info networka reboot-a-secondary end |
| 50.506 | switch-b1 log | script,info networka reboot-a-secondary end |
| 50.543 | switch-b2 log | script,info networka reboot-a-secondary end |
| 50.552 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
