# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 219 s. The switch reported 14 s at +16.3173 s.
- Full lab state was pass at +24.2674 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 248 frames (124 from 52:54:00:10:6b:01, 124 from 52:54:00:2e:b7:01), most in 10 s: 56, from 1.56967 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 248 frames (124 from 52:54:00:10:6b:01, 124 from 52:54:00:2e:b7:01), most in 10 s: 56, from 1.56968 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 209 frames (105 from 52:54:00:4c:21:01, 104 from 52:54:00:bc:63:01), most in 10 s: 79, from 22.9428 s (Reboot switch-b2), most in 1 s: 34 · pass.
- switch-b2:eth1 · 209 frames (105 from 52:54:00:4c:21:01, 104 from 52:54:00:bc:63:01), most in 10 s: 79, from 22.9428 s (Reboot switch-b2), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 52 samples, 0 unreachable, longest interval 1.0002 s.
- switch-a2 · 52 samples, 0 unreachable, longest interval 1.00047 s.
- switch-b1 · 52 samples, 0 unreachable, longest interval 1.00025 s.
- switch-b2 · 40 samples, 3 unreachable, longest interval 5.00444 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.877 s; first unreachable sample: switch-b2 at 8.879 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.125 | 2.876 | 60 | 50 |
| switch-a1 | ether2 | -0.125 | 2.876 | 5 | 9 |
| switch-a1 | ether3 | -0.125 | 2.876 | 52 | 53 |
| switch-a1 | ether4 | -0.125 | 2.876 | 52 | 53 |
| switch-a1 | host2 | -0.125 | 2.876 | 52 | 53 |
| switch-a1 | inter-pair | -0.125 | 2.876 | 52 | 53 |
| switch-a1 | mgmt | -0.125 | 2.876 | 59 | 49 |
| switch-a2 | ether1 | -0.124 | 2.876 | 52 | 45 |
| switch-a2 | ether2 | -0.124 | 2.876 | 10 | 6 |
| switch-a2 | ether3 | -0.124 | 2.876 | 2 | 8 |
| switch-a2 | ether4 | -0.124 | 2.876 | 6 | 3 |
| switch-a2 | host2 | -0.124 | 2.876 | 6 | 3 |
| switch-a2 | inter-pair | -0.124 | 2.876 | 2 | 8 |
| switch-a2 | mgmt | -0.124 | 2.876 | 51 | 44 |
| switch-b1 | ether1 | -0.124 | 2.877 | 71 | 54 |
| switch-b1 | ether2 | -0.124 | 2.877 | 6 | 11 |
| switch-b1 | ether3 | -0.124 | 2.877 | 48 | 48 |
| switch-b1 | ether4 | -0.124 | 2.877 | 48 | 49 |
| switch-b1 | host1 | -0.124 | 2.877 | 48 | 49 |
| switch-b1 | inter-pair | -0.124 | 2.877 | 48 | 48 |
| switch-b1 | mgmt | -0.124 | 2.877 | 70 | 53 |
| switch-b2 | ether1 | -0.123 | 2.878 | 138 | 100 |
| switch-b2 | ether2 | -0.123 | 2.878 | 11 | 6 |
| switch-b2 | ether3 | -0.123 | 2.878 | 8 | 3 |
| switch-b2 | ether4 | -0.123 | 2.878 | 8 | 3 |
| switch-b2 | host1 | -0.123 | 2.878 | 8 | 3 |
| switch-b2 | inter-pair | -0.123 | 2.878 | 8 | 3 |
| switch-b2 | lo | -0.123 | 2.878 | 1 | 1 |
| switch-b2 | mgmt | -0.123 | 2.878 | 139 | 101 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.876 | 6.876 | 31 | 30 |
| switch-a1 | ether2 | 2.876 | 6.876 | 10 | 10 |
| switch-a1 | ether3 | 2.876 | 6.876 | 82 | 81 |
| switch-a1 | ether4 | 2.876 | 6.876 | 82 | 82 |
| switch-a1 | host2 | 2.876 | 6.876 | 82 | 82 |
| switch-a1 | inter-pair | 2.876 | 6.876 | 82 | 81 |
| switch-a1 | mgmt | 2.876 | 6.876 | 31 | 30 |
| switch-a2 | ether1 | 2.876 | 6.876 | 31 | 28 |
| switch-a2 | ether2 | 2.876 | 6.876 | 10 | 10 |
| switch-a2 | ether3 | 2.876 | 6.876 | 4 | 4 |
| switch-a2 | ether4 | 2.876 | 6.876 | 4 | 4 |
| switch-a2 | host2 | 2.876 | 6.876 | 4 | 4 |
| switch-a2 | inter-pair | 2.876 | 6.876 | 4 | 4 |
| switch-a2 | mgmt | 2.876 | 6.876 | 31 | 28 |
| switch-b1 | ether1 | 2.877 | 6.877 | 30 | 27 |
| switch-b1 | ether2 | 2.877 | 6.877 | 10 | 10 |
| switch-b1 | ether3 | 2.877 | 6.877 | 82 | 82 |
| switch-b1 | ether4 | 2.877 | 6.877 | 82 | 82 |
| switch-b1 | host1 | 2.877 | 6.877 | 82 | 82 |
| switch-b1 | inter-pair | 2.877 | 6.877 | 82 | 82 |
| switch-b1 | mgmt | 2.877 | 6.877 | 30 | 27 |
| switch-b2 | ether1 | 2.878 | 6.879 | 31 | 29 |
| switch-b2 | ether2 | 2.878 | 6.879 | 10 | 10 |
| switch-b2 | ether3 | 2.878 | 6.879 | 4 | 3 |
| switch-b2 | ether4 | 2.878 | 6.879 | 4 | 4 |
| switch-b2 | host1 | 2.878 | 6.879 | 4 | 4 |
| switch-b2 | inter-pair | 2.878 | 6.879 | 4 | 3 |
| switch-b2 | mgmt | 2.878 | 6.879 | 31 | 29 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.876 | 47.880 | 401 | 331 |
| switch-a1 | ether2 | 6.876 | 47.880 | 107 | 111 |
| switch-a1 | ether3 | 6.876 | 47.880 | 830 | 830 |
| switch-a1 | ether4 | 6.876 | 47.880 | 834 | 827 |
| switch-a1 | host2 | 6.876 | 47.880 | 834 | 827 |
| switch-a1 | inter-pair | 6.876 | 47.880 | 830 | 830 |
| switch-a1 | lo | 6.876 | 47.880 | 1 | 1 |
| switch-a1 | mgmt | 6.876 | 47.880 | 403 | 331 |
| switch-a2 | ether1 | 6.876 | 47.880 | 391 | 334 |
| switch-a2 | ether2 | 6.876 | 47.880 | 111 | 107 |
| switch-a2 | ether3 | 6.876 | 47.880 | 37 | 38 |
| switch-a2 | ether4 | 6.876 | 47.880 | 50 | 40 |
| switch-a2 | host2 | 6.876 | 47.880 | 50 | 40 |
| switch-a2 | inter-pair | 6.876 | 47.880 | 37 | 38 |
| switch-a2 | lo | 6.876 | 47.880 | 1 | 1 |
| switch-a2 | mgmt | 6.876 | 47.880 | 393 | 334 |
| switch-b1 | ether1 | 6.877 | 47.881 | 402 | 347 |
| switch-b1 | ether2 | 6.877 | 47.881 | 83 | 90 |
| switch-b1 | ether3 | 6.877 | 47.881 | 830 | 830 |
| switch-b1 | ether4 | 6.877 | 47.881 | 834 | 827 |
| switch-b1 | bridge | 6.877 | 47.881 | 4 | 0 |
| switch-b1 | host1 | 6.877 | 47.881 | 834 | 827 |
| switch-b1 | inter-pair | 6.877 | 47.881 | 830 | 830 |
| switch-b1 | lo | 6.877 | 47.881 | 1 | 1 |
| switch-b1 | mgmt | 6.877 | 47.881 | 404 | 346 |
| switch-b2 | ether1 | 6.879 | 47.220 | 376 | 314 |
| switch-b2 | ether2 | 6.879 | 47.220 | 81 | 78 |
| switch-b2 | ether3 | 6.879 | 47.220 | 33 | 30 |
| switch-b2 | ether4 | 6.879 | 47.220 | 34 | 25 |
| switch-b2 | bridge | 6.879 | 47.220 | 2 | 0 |
| switch-b2 | host1 | 6.879 | 47.220 | 34 | 25 |
| switch-b2 | inter-pair | 6.879 | 47.220 | 33 | 30 |
| switch-b2 | lo | 6.879 | 47.220 | 2 | 2 |
| switch-b2 | mgmt | 6.879 | 47.220 | 353 | 297 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 47.880 | 50.880 | 28 | 18 |
| switch-a1 | ether2 | 47.880 | 50.880 | 12 | 8 |
| switch-a1 | ether3 | 47.880 | 50.880 | 61 | 66 |
| switch-a1 | ether4 | 47.880 | 50.880 | 65 | 61 |
| switch-a1 | host2 | 47.880 | 50.880 | 65 | 61 |
| switch-a1 | inter-pair | 47.880 | 50.880 | 61 | 66 |
| switch-a1 | mgmt | 47.880 | 50.880 | 28 | 18 |
| switch-a2 | ether1 | 47.880 | 50.881 | 28 | 20 |
| switch-a2 | ether2 | 47.880 | 50.881 | 8 | 12 |
| switch-a2 | ether3 | 47.880 | 50.881 | 2 | 3 |
| switch-a2 | ether4 | 47.880 | 50.881 | 3 | 2 |
| switch-a2 | host2 | 47.880 | 50.881 | 3 | 2 |
| switch-a2 | inter-pair | 47.880 | 50.881 | 2 | 3 |
| switch-a2 | mgmt | 47.880 | 50.881 | 28 | 20 |
| switch-b1 | ether1 | 47.881 | 50.881 | 27 | 21 |
| switch-b1 | ether2 | 47.881 | 50.881 | 13 | 9 |
| switch-b1 | ether3 | 47.881 | 50.881 | 66 | 61 |
| switch-b1 | ether4 | 47.881 | 50.881 | 66 | 61 |
| switch-b1 | host1 | 47.881 | 50.881 | 66 | 61 |
| switch-b1 | inter-pair | 47.881 | 50.881 | 66 | 61 |
| switch-b1 | lo | 47.881 | 50.881 | 1 | 1 |
| switch-b1 | mgmt | 47.881 | 50.881 | 29 | 23 |
| switch-b2 | ether1 | 47.220 | 50.220 | 26 | 23 |
| switch-b2 | ether2 | 47.220 | 50.220 | 9 | 13 |
| switch-b2 | ether3 | 47.220 | 50.220 | 3 | 3 |
| switch-b2 | ether4 | 47.220 | 50.220 | 3 | 3 |
| switch-b2 | host1 | 47.220 | 50.220 | 3 | 3 |
| switch-b2 | inter-pair | 47.220 | 50.220 | 3 | 3 |
| switch-b2 | mgmt | 47.220 | 50.220 | 26 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 52 samples, 0 unreachable, longest interval 1.0028 s.
- host2 · 52 samples, 0 unreachable, longest interval 1.00391 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.123 | 2.879 | 60 | 61 |
| host1 | eth2 | -0.123 | 2.879 | 3 | 8 |
| host2 | eth1 | -0.122 | 2.878 | 61 | 61 |
| host2 | eth2 | -0.122 | 2.878 | 3 | 7 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.879 | 6.880 | 80 | 80 |
| host1 | eth2 | 2.879 | 6.880 | 3 | 4 |
| host2 | eth1 | 2.878 | 6.879 | 79 | 79 |
| host2 | eth2 | 2.878 | 6.879 | 3 | 3 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.880 | 47.889 | 830 | 836 |
| host1 | eth2 | 6.880 | 47.889 | 33 | 39 |
| host2 | eth1 | 6.879 | 47.889 | 830 | 837 |
| host2 | eth2 | 6.879 | 47.889 | 40 | 51 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 47.889 | 50.890 | 59 | 63 |
| host1 | eth2 | 47.889 | 50.890 | 3 | 3 |
| host2 | eth1 | 47.889 | 50.889 | 59 | 62 |
| host2 | eth2 | 47.889 | 50.889 | 3 | 2 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.485486 to 52.5654 s, switch-a2 -0.447509 to 52.5938 s, switch-b1 -0.41548 to 52.6249 s, switch-b2 -0.393391 to 52.6525 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.069 | test | reboot-b-secondary started in lab two-pair-strict-min-links-1 |
| -0.515 | state | lab state before the test, try 1: pass |
| -0.485 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.448 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.415 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.393 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.391 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.125 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.125 | state | All four switches run with spanning tree off. pass |
| -0.125 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.125 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.125 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.125 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.125 | state | watching host bonds on host1, host2 |
| -0.125 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.123 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4c:21:03 |
| -0.123 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4c:21:03 |
| -0.122 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:10:6b:03 |
| -0.122 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:10:6b:03 |
| -0.110 | capture | started at host2:bond0 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.830 | quiet window | clean |
| 3.830 | step | Baseline |
| 7.830 | step | Reboot switch-b2 |
| 7.896 | reboot | dispatching the reboot to switch-b2 |
| 7.938 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.938 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.941 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.941 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.943 | reboot | switch-b2 command returned: accepted |
| 8.877 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.879 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.818 | switch-a2 log | interface,info inter-pair link down |
| 10.883 | host1 eth2 | eligible yes → no; between 9.883 and 10.937 s |
| 13.884 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:4c:21:03 → 00:00:00:00:00:00; between 12.884 and 13.938 s |
| 19.888 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.879 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.885 | host1 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:4c:21:03; between 22.884 and 23.949 s |
| 23.951 | switch-b2 log | interface,info lo link up |
| 23.951 | switch-b2 log | interface,info mgmt link up |
| 23.951 | switch-b2 log | interface,info host1 link up |
| 23.951 | switch-b2 log | interface,info host1 link down |
| 23.951 | switch-b2 log | interface,info host1 link up |
| 23.964 | switch-b2 log | script,error collector logging could not find the active management route |
| 25.248 | switch-b2 log | interface,info inter-pair link up |
| 25.447 | switch-a2 log | interface,info inter-pair link up |
| 25.705 | recovery | full lab state after reboot of switch-b2: fail |
| 25.885 | host1 eth2 | eligible no → yes; between 24.885 and 25.939 s |
| 32.163 | recovery | full lab state after reboot of switch-b2: pass |
| 48.164 | step | Reboot recovery |
| 51.164 | state | MLAG-state sampling stopped |
| 51.164 | state | host-bond sampling stopped |
| 51.165 | steps | last step ended |
| 52.027 | state | check after the steps: pass |
| 52.027 | state | All four switches run RouterOS 7.26rc4. pass |
| 52.027 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.027 | state | All four switches run with spanning tree off. pass |
| 52.027 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 52.027 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 52.027 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.027 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.027 | streams | measurement ended; captures wait for final replies |
| 52.543 | stopped | captures and streams stopped |
| 52.565 | switch-a1 log | script,info networka reboot-b-secondary end |
| 52.594 | switch-a2 log | script,info networka reboot-b-secondary end |
| 52.625 | switch-b1 log | script,info networka reboot-b-secondary end |
| 52.653 | switch-b2 log | script,info networka reboot-b-secondary end |
| 52.654 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
