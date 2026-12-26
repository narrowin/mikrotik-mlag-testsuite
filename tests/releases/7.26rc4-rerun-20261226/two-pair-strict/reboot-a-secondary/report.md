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

- Uptime before dispatch was 249 s. The switch reported 5 s at +8.15742 s.
- Full lab state was pass at +22.7326 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 212 frames (103 from 52:54:00:38:a0:01, 109 from 52:54:00:9c:9e:01), most in 10 s: 70, from 22.6434 s (Reboot switch-a2), most in 1 s: 34 · pass.
- switch-a2:eth1 · 212 frames (103 from 52:54:00:38:a0:01, 109 from 52:54:00:9c:9e:01), most in 10 s: 70, from 22.6434 s (Reboot switch-a2), most in 1 s: 34 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 244 frames (122 from 52:54:00:51:9d:01, 122 from 52:54:00:e1:7d:01), most in 10 s: 54, from 13.743 s (Reboot switch-a2), most in 1 s: 12 · pass.
- switch-b2:eth1 · 244 frames (122 from 52:54:00:51:9d:01, 122 from 52:54:00:e1:7d:01), most in 10 s: 54, from 13.743 s (Reboot switch-a2), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 51 samples, 0 unreachable, longest interval 1.00018 s.
- switch-a2 · 46 samples, 2 unreachable, longest interval 5.00932 s.
- switch-b1 · 51 samples, 0 unreachable, longest interval 1.00032 s.
- switch-b2 · 51 samples, 0 unreachable, longest interval 1.00138 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.875 s; first unreachable sample: switch-a2 at 8.875 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.126 | 3.874 | 132 | 99 |
| switch-a1 | ether2 | -0.126 | 3.874 | 70 | 15 |
| switch-a1 | ether3 | -0.126 | 3.874 | 123 | 63 |
| switch-a1 | ether4 | -0.126 | 3.874 | 63 | 123 |
| switch-a1 | host2 | -0.126 | 3.874 | 63 | 123 |
| switch-a1 | inter-pair | -0.126 | 3.874 | 123 | 63 |
| switch-a1 | mgmt | -0.126 | 3.874 | 131 | 98 |
| switch-a2 | ether1 | -0.126 | 3.874 | 79 | 67 |
| switch-a2 | ether2 | -0.126 | 3.874 | 15 | 76 |
| switch-a2 | ether3 | -0.126 | 3.874 | 9 | 3 |
| switch-a2 | ether4 | -0.126 | 3.874 | 8 | 4 |
| switch-a2 | host2 | -0.126 | 3.874 | 8 | 4 |
| switch-a2 | inter-pair | -0.126 | 3.874 | 9 | 3 |
| switch-a2 | lo | -0.126 | 3.874 | 1 | 1 |
| switch-a2 | mgmt | -0.126 | 3.874 | 80 | 68 |
| switch-b1 | ether1 | -0.126 | 3.875 | 70 | 58 |
| switch-b1 | ether2 | -0.126 | 3.875 | 74 | 12 |
| switch-b1 | ether3 | -0.126 | 3.875 | 69 | 136 |
| switch-b1 | ether4 | -0.126 | 3.875 | 135 | 70 |
| switch-b1 | host1 | -0.126 | 3.875 | 135 | 70 |
| switch-b1 | inter-pair | -0.126 | 3.875 | 69 | 136 |
| switch-b1 | mgmt | -0.126 | 3.875 | 69 | 57 |
| switch-b2 | ether1 | -0.125 | 3.875 | 77 | 66 |
| switch-b2 | ether2 | -0.125 | 3.875 | 12 | 74 |
| switch-b2 | ether3 | -0.125 | 3.875 | 3 | 9 |
| switch-b2 | ether4 | -0.125 | 3.875 | 7 | 4 |
| switch-b2 | host1 | -0.125 | 3.875 | 7 | 4 |
| switch-b2 | inter-pair | -0.125 | 3.875 | 3 | 9 |
| switch-b2 | mgmt | -0.125 | 3.875 | 76 | 65 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.874 | 7.875 | 32 | 28 |
| switch-a1 | ether2 | 3.874 | 7.875 | 88 | 10 |
| switch-a1 | ether3 | 3.874 | 7.875 | 160 | 82 |
| switch-a1 | ether4 | 3.874 | 7.875 | 82 | 160 |
| switch-a1 | host2 | 3.874 | 7.875 | 82 | 160 |
| switch-a1 | inter-pair | 3.874 | 7.875 | 160 | 82 |
| switch-a1 | mgmt | 3.874 | 7.875 | 32 | 28 |
| switch-a2 | ether1 | 3.874 | 7.875 | 29 | 28 |
| switch-a2 | ether2 | 3.874 | 7.875 | 10 | 86 |
| switch-a2 | ether3 | 3.874 | 7.875 | 3 | 4 |
| switch-a2 | ether4 | 3.874 | 7.875 | 4 | 4 |
| switch-a2 | host2 | 3.874 | 7.875 | 4 | 4 |
| switch-a2 | inter-pair | 3.874 | 7.875 | 3 | 4 |
| switch-a2 | mgmt | 3.874 | 7.875 | 29 | 28 |
| switch-b1 | ether1 | 3.875 | 7.875 | 32 | 29 |
| switch-b1 | ether2 | 3.875 | 7.875 | 85 | 9 |
| switch-b1 | ether3 | 3.875 | 7.875 | 80 | 155 |
| switch-b1 | ether4 | 3.875 | 7.875 | 156 | 80 |
| switch-b1 | host1 | 3.875 | 7.875 | 156 | 80 |
| switch-b1 | inter-pair | 3.875 | 7.875 | 80 | 155 |
| switch-b1 | mgmt | 3.875 | 7.875 | 32 | 29 |
| switch-b2 | ether1 | 3.875 | 7.876 | 30 | 28 |
| switch-b2 | ether2 | 3.875 | 7.876 | 9 | 85 |
| switch-b2 | ether3 | 3.875 | 7.876 | 4 | 3 |
| switch-b2 | ether4 | 3.875 | 7.876 | 4 | 4 |
| switch-b2 | host1 | 3.875 | 7.876 | 4 | 4 |
| switch-b2 | inter-pair | 3.875 | 7.876 | 4 | 3 |
| switch-b2 | mgmt | 3.875 | 7.876 | 30 | 28 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.875 | 46.879 | 411 | 349 |
| switch-a1 | ether2 | 7.875 | 46.879 | 826 | 91 |
| switch-a1 | ether3 | 7.875 | 46.879 | 1542 | 791 |
| switch-a1 | ether4 | 7.875 | 46.879 | 797 | 1538 |
| switch-a1 | bridge | 7.875 | 46.879 | 4 | 0 |
| switch-a1 | host2 | 7.875 | 46.879 | 797 | 1538 |
| switch-a1 | inter-pair | 7.875 | 46.879 | 1542 | 791 |
| switch-a1 | lo | 7.875 | 46.879 | 1 | 1 |
| switch-a1 | mgmt | 7.875 | 46.879 | 413 | 349 |
| switch-a2 | ether1 | 7.875 | 46.131 | 447 | 375 |
| switch-a2 | ether2 | 7.875 | 46.131 | 82 | 651 |
| switch-a2 | ether3 | 7.875 | 46.131 | 73 | 33 |
| switch-a2 | ether4 | 7.875 | 46.131 | 74 | 31 |
| switch-a2 | bridge | 7.875 | 46.131 | 10 | 0 |
| switch-a2 | host2 | 7.875 | 46.131 | 74 | 31 |
| switch-a2 | inter-pair | 7.875 | 46.131 | 73 | 33 |
| switch-a2 | lo | 7.875 | 46.131 | 2 | 2 |
| switch-a2 | mgmt | 7.875 | 46.131 | 424 | 357 |
| switch-b1 | ether1 | 7.875 | 46.879 | 423 | 356 |
| switch-b1 | ether2 | 7.875 | 46.879 | 854 | 143 |
| switch-b1 | ether3 | 7.875 | 46.879 | 792 | 1542 |
| switch-b1 | ether4 | 7.875 | 46.879 | 1544 | 789 |
| switch-b1 | host1 | 7.875 | 46.879 | 1544 | 789 |
| switch-b1 | inter-pair | 7.875 | 46.879 | 792 | 1542 |
| switch-b1 | lo | 7.875 | 46.879 | 1 | 1 |
| switch-b1 | mgmt | 7.875 | 46.879 | 425 | 356 |
| switch-b2 | ether1 | 7.876 | 46.883 | 414 | 375 |
| switch-b2 | ether2 | 7.876 | 46.883 | 143 | 854 |
| switch-b2 | ether3 | 7.876 | 46.883 | 42 | 82 |
| switch-b2 | ether4 | 7.876 | 46.883 | 84 | 37 |
| switch-b2 | host1 | 7.876 | 46.883 | 84 | 37 |
| switch-b2 | inter-pair | 7.876 | 46.883 | 42 | 82 |
| switch-b2 | lo | 7.876 | 46.883 | 1 | 1 |
| switch-b2 | mgmt | 7.876 | 46.883 | 416 | 374 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.879 | 49.879 | 24 | 23 |
| switch-a1 | ether2 | 46.879 | 49.879 | 71 | 9 |
| switch-a1 | ether3 | 46.879 | 49.879 | 123 | 61 |
| switch-a1 | ether4 | 46.879 | 49.879 | 65 | 119 |
| switch-a1 | host2 | 46.879 | 49.879 | 65 | 119 |
| switch-a1 | inter-pair | 46.879 | 49.879 | 123 | 61 |
| switch-a1 | lo | 46.879 | 49.879 | 1 | 1 |
| switch-a1 | mgmt | 46.879 | 49.879 | 26 | 25 |
| switch-a2 | ether1 | 46.131 | 49.131 | 23 | 23 |
| switch-a2 | ether2 | 46.131 | 49.131 | 9 | 71 |
| switch-a2 | ether3 | 46.131 | 49.131 | 2 | 3 |
| switch-a2 | ether4 | 46.131 | 49.131 | 2 | 3 |
| switch-a2 | host2 | 46.131 | 49.131 | 2 | 3 |
| switch-a2 | inter-pair | 46.131 | 49.131 | 2 | 3 |
| switch-a2 | mgmt | 46.131 | 49.131 | 23 | 23 |
| switch-b1 | ether1 | 46.879 | 49.879 | 24 | 19 |
| switch-b1 | ether2 | 46.879 | 49.879 | 71 | 9 |
| switch-b1 | ether3 | 46.879 | 49.879 | 60 | 123 |
| switch-b1 | ether4 | 46.879 | 49.879 | 123 | 61 |
| switch-b1 | host1 | 46.879 | 49.879 | 123 | 61 |
| switch-b1 | inter-pair | 46.879 | 49.879 | 60 | 123 |
| switch-b1 | mgmt | 46.879 | 49.879 | 24 | 19 |
| switch-b2 | ether1 | 46.883 | 49.883 | 26 | 22 |
| switch-b2 | ether2 | 46.883 | 49.883 | 9 | 71 |
| switch-b2 | ether3 | 46.883 | 49.883 | 3 | 3 |
| switch-b2 | ether4 | 46.883 | 49.883 | 3 | 3 |
| switch-b2 | host1 | 46.883 | 49.883 | 3 | 3 |
| switch-b2 | inter-pair | 46.883 | 49.883 | 3 | 3 |
| switch-b2 | mgmt | 46.883 | 49.883 | 26 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00105 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00081 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.125 | 3.876 | 80 | 155 |
| host1 | eth2 | -0.125 | 3.876 | 4 | 8 |
| host2 | eth1 | -0.124 | 3.876 | 156 | 79 |
| host2 | eth2 | -0.124 | 3.876 | 4 | 9 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.876 | 7.877 | 82 | 160 |
| host1 | eth2 | 3.876 | 7.877 | 3 | 3 |
| host2 | eth1 | 3.876 | 7.877 | 160 | 82 |
| host2 | eth2 | 3.876 | 7.877 | 3 | 3 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.877 | 46.882 | 788 | 1545 |
| host1 | eth2 | 7.877 | 46.882 | 38 | 85 |
| host2 | eth1 | 7.877 | 46.883 | 1538 | 796 |
| host2 | eth2 | 7.877 | 46.883 | 40 | 83 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.882 | 49.883 | 61 | 122 |
| host1 | eth2 | 46.882 | 49.883 | 3 | 2 |
| host2 | eth1 | 46.883 | 49.883 | 118 | 66 |
| host2 | eth2 | 46.883 | 49.883 | 3 | 2 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 490 frames at one every 100 ms, 16 returned to the sender, 41 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 491 frames at one every 100 ms, 16 returned to the sender, 42 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.508126 to 51.5261 s, switch-a2 -0.469142 to 51.5693 s, switch-b1 -0.441341 to 51.6009 s, switch-b2 -0.416092 to 51.6363 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.106 | test | reboot-a-secondary started in lab two-pair-strict |
| -0.530 | state | lab state before the test, try 1: pass |
| -0.508 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.469 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.441 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.416 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.413 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.137 | state | check before the steps: pass |
| -0.137 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.137 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.137 | state | All four switches run with spanning tree off. pass |
| -0.137 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.137 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.137 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.137 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.127 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.127 | state | watching host bonds on host1, host2 |
| -0.126 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.126 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.126 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e1:7d:03 |
| -0.125 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e1:7d:03 |
| -0.124 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:a0:03 |
| -0.124 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:a0:03 |
| -0.109 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at host2:eth1 |
| -0.058 | capture | started at host2:eth2 |
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.304 | quiet window | clean |
| 4.304 | step | Baseline |
| 8.305 | step | Reboot switch-a2 |
| 8.397 | reboot | dispatching the reboot to switch-a2 |
| 8.436 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.436 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.437 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.437 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.440 | reboot | switch-a2 command returned: accepted |
| 8.875 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.875 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 11.879 | host2 eth2 | eligible yes → no; between 10.878 and 11.944 s |
| 14.879 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:38:a0:03 → 00:00:00:00:00:00; between 13.879 and 14.934 s |
| 14.884 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.880 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:9c:9e:03; between 14.879 and 15.944 s |
| 15.915 | switch-a2 log | interface,info lo link up |
| 15.915 | switch-a2 log | interface,info mgmt link up |
| 15.915 | switch-a2 log | interface,info inter-pair link up |
| 15.915 | switch-a2 log | interface,info host2 link up |
| 18.129 | recovery | full lab state after reboot of switch-a2: fail |
| 20.635 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.443 | switch-a2 log | interface,info inter-pair link down |
| 23.443 | switch-a2 log | interface,info inter-pair link up |
| 23.447 | switch-a2 log | interface,info host2 link down |
| 23.449 | switch-a2 log | interface,info host2 link up |
| 23.877 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.881 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:9c:9e:03 → 52:54:00:38:a0:03; between 22.880 and 23.932 s |
| 24.129 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.624 | recovery | full lab state after reboot of switch-a2: error |
| 24.881 | host2 eth2 | eligible no → yes; between 23.880 and 24.936 s |
| 31.130 | recovery | full lab state after reboot of switch-a2: pass |
| 47.130 | step | Reboot recovery |
| 50.131 | state | MLAG-state sampling stopped |
| 50.131 | state | host-bond sampling stopped |
| 50.131 | steps | last step ended |
| 50.990 | state | check after the steps: pass |
| 50.990 | state | All four switches run RouterOS 7.26rc4. pass |
| 50.990 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.990 | state | All four switches run with spanning tree off. pass |
| 50.990 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.990 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.990 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.990 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.991 | streams | measurement ended; captures wait for final replies |
| 51.505 | stopped | captures and streams stopped |
| 51.526 | switch-a1 log | script,info networka reboot-a-secondary end |
| 51.569 | switch-a2 log | script,info networka reboot-a-secondary end |
| 51.601 | switch-b1 log | script,info networka reboot-a-secondary end |
| 51.636 | switch-b2 log | script,info networka reboot-a-secondary end |
| 51.646 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
