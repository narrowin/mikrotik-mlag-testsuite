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

- Uptime before dispatch was 216 s. The switch reported 14 s at +17.176 s.
- Full lab state was pass at +25.1663 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 256 frames (128 from 52:54:00:38:a0:01, 128 from 52:54:00:9c:9e:01), most in 10 s: 56, from 1.23412 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 256 frames (128 from 52:54:00:38:a0:01, 128 from 52:54:00:9c:9e:01), most in 10 s: 56, from 1.23412 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 204 frames (101 from 52:54:00:51:9d:01, 103 from 52:54:00:e1:7d:01), most in 10 s: 71, from 24.1031 s (Reboot switch-b2), most in 1 s: 28 · pass.
- switch-b2:eth1 · 204 frames (101 from 52:54:00:51:9d:01, 103 from 52:54:00:e1:7d:01), most in 10 s: 71, from 24.1031 s (Reboot switch-b2), most in 1 s: 28 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 53 samples, 0 unreachable, longest interval 1.00013 s.
- switch-a2 · 53 samples, 0 unreachable, longest interval 1.00025 s.
- switch-b1 · 53 samples, 0 unreachable, longest interval 1.00146 s.
- switch-b2 · 41 samples, 4 unreachable, longest interval 5.00711 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.883 s; first unreachable sample: switch-b2 at 8.880 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.122 | 2.878 | 169 | 118 |
| switch-a1 | ether2 | -0.122 | 2.878 | 8 | 8 |
| switch-a1 | ether3 | -0.122 | 2.878 | 40 | 40 |
| switch-a1 | ether4 | -0.122 | 2.878 | 40 | 41 |
| switch-a1 | host2 | -0.122 | 2.878 | 40 | 41 |
| switch-a1 | inter-pair | -0.122 | 2.878 | 40 | 40 |
| switch-a1 | mgmt | -0.122 | 2.878 | 168 | 117 |
| switch-a2 | ether1 | -0.122 | 2.879 | 56 | 44 |
| switch-a2 | ether2 | -0.122 | 2.879 | 8 | 8 |
| switch-a2 | ether3 | -0.122 | 2.879 | 2 | 3 |
| switch-a2 | ether4 | -0.122 | 2.879 | 2 | 3 |
| switch-a2 | host2 | -0.122 | 2.879 | 2 | 3 |
| switch-a2 | inter-pair | -0.122 | 2.879 | 2 | 3 |
| switch-a2 | mgmt | -0.122 | 2.879 | 55 | 43 |
| switch-b1 | ether1 | -0.121 | 2.881 | 27 | 22 |
| switch-b1 | ether2 | -0.121 | 2.881 | 8 | 8 |
| switch-b1 | ether3 | -0.121 | 2.881 | 58 | 59 |
| switch-b1 | ether4 | -0.121 | 2.881 | 58 | 58 |
| switch-b1 | host1 | -0.121 | 2.881 | 58 | 58 |
| switch-b1 | inter-pair | -0.121 | 2.881 | 58 | 59 |
| switch-b1 | mgmt | -0.121 | 2.881 | 27 | 22 |
| switch-b2 | ether1 | -0.121 | 2.880 | 104 | 79 |
| switch-b2 | ether2 | -0.121 | 2.880 | 6 | 6 |
| switch-b2 | ether3 | -0.121 | 2.880 | 3 | 3 |
| switch-b2 | ether4 | -0.121 | 2.880 | 3 | 3 |
| switch-b2 | host1 | -0.121 | 2.880 | 3 | 3 |
| switch-b2 | inter-pair | -0.121 | 2.880 | 3 | 3 |
| switch-b2 | mgmt | -0.121 | 2.880 | 103 | 78 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.878 | 6.879 | 31 | 28 |
| switch-a1 | ether2 | 2.878 | 6.879 | 8 | 12 |
| switch-a1 | ether3 | 2.878 | 6.879 | 80 | 80 |
| switch-a1 | ether4 | 2.878 | 6.879 | 80 | 80 |
| switch-a1 | host2 | 2.878 | 6.879 | 80 | 80 |
| switch-a1 | inter-pair | 2.878 | 6.879 | 80 | 80 |
| switch-a1 | mgmt | 2.878 | 6.879 | 31 | 28 |
| switch-a2 | ether1 | 2.879 | 6.879 | 29 | 29 |
| switch-a2 | ether2 | 2.879 | 6.879 | 14 | 10 |
| switch-a2 | ether3 | 2.879 | 6.879 | 4 | 9 |
| switch-a2 | ether4 | 2.879 | 6.879 | 8 | 4 |
| switch-a2 | host2 | 2.879 | 6.879 | 8 | 4 |
| switch-a2 | inter-pair | 2.879 | 6.879 | 4 | 9 |
| switch-a2 | mgmt | 2.879 | 6.879 | 29 | 29 |
| switch-b1 | ether1 | 2.881 | 6.882 | 32 | 31 |
| switch-b1 | ether2 | 2.881 | 6.882 | 8 | 13 |
| switch-b1 | ether3 | 2.881 | 6.882 | 80 | 80 |
| switch-b1 | ether4 | 2.881 | 6.882 | 80 | 80 |
| switch-b1 | host1 | 2.881 | 6.882 | 80 | 80 |
| switch-b1 | inter-pair | 2.881 | 6.882 | 80 | 80 |
| switch-b1 | mgmt | 2.881 | 6.882 | 31 | 30 |
| switch-b2 | ether1 | 2.880 | 6.880 | 29 | 29 |
| switch-b2 | ether2 | 2.880 | 6.880 | 15 | 10 |
| switch-b2 | ether3 | 2.880 | 6.880 | 8 | 3 |
| switch-b2 | ether4 | 2.880 | 6.880 | 9 | 4 |
| switch-b2 | host1 | 2.880 | 6.880 | 9 | 4 |
| switch-b2 | inter-pair | 2.880 | 6.880 | 8 | 3 |
| switch-b2 | lo | 2.880 | 6.880 | 1 | 1 |
| switch-b2 | mgmt | 2.880 | 6.880 | 31 | 31 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.879 | 48.883 | 406 | 365 |
| switch-a1 | ether2 | 6.879 | 48.883 | 109 | 117 |
| switch-a1 | ether3 | 6.879 | 48.883 | 851 | 852 |
| switch-a1 | ether4 | 6.879 | 48.883 | 855 | 848 |
| switch-a1 | host2 | 6.879 | 48.883 | 855 | 848 |
| switch-a1 | inter-pair | 6.879 | 48.883 | 851 | 852 |
| switch-a1 | lo | 6.879 | 48.883 | 1 | 1 |
| switch-a1 | mgmt | 6.879 | 48.883 | 408 | 365 |
| switch-a2 | ether1 | 6.879 | 48.883 | 405 | 361 |
| switch-a2 | ether2 | 6.879 | 48.883 | 115 | 107 |
| switch-a2 | ether3 | 6.879 | 48.883 | 36 | 39 |
| switch-a2 | ether4 | 6.879 | 48.883 | 55 | 41 |
| switch-a2 | host2 | 6.879 | 48.883 | 55 | 41 |
| switch-a2 | inter-pair | 6.879 | 48.883 | 36 | 39 |
| switch-a2 | lo | 6.879 | 48.883 | 1 | 1 |
| switch-a2 | mgmt | 6.879 | 48.883 | 407 | 361 |
| switch-b1 | ether1 | 6.882 | 48.889 | 408 | 371 |
| switch-b1 | ether2 | 6.882 | 48.889 | 84 | 87 |
| switch-b1 | ether3 | 6.882 | 48.889 | 857 | 851 |
| switch-b1 | ether4 | 6.882 | 48.889 | 861 | 849 |
| switch-b1 | bridge | 6.882 | 48.889 | 4 | 0 |
| switch-b1 | host1 | 6.882 | 48.889 | 861 | 849 |
| switch-b1 | inter-pair | 6.882 | 48.889 | 857 | 851 |
| switch-b1 | lo | 6.882 | 48.889 | 2 | 2 |
| switch-b1 | mgmt | 6.882 | 48.889 | 412 | 372 |
| switch-b2 | ether1 | 6.880 | 48.899 | 379 | 320 |
| switch-b2 | ether2 | 6.880 | 48.899 | 79 | 73 |
| switch-b2 | ether3 | 6.880 | 48.899 | 33 | 25 |
| switch-b2 | ether4 | 6.880 | 48.899 | 33 | 25 |
| switch-b2 | bridge | 6.880 | 48.899 | 2 | 0 |
| switch-b2 | host1 | 6.880 | 48.899 | 33 | 25 |
| switch-b2 | inter-pair | 6.880 | 48.899 | 33 | 25 |
| switch-b2 | lo | 6.880 | 48.899 | 2 | 2 |
| switch-b2 | mgmt | 6.880 | 48.899 | 356 | 301 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 48.883 | 51.883 | 23 | 23 |
| switch-a1 | ether2 | 48.883 | 51.883 | 10 | 6 |
| switch-a1 | ether3 | 48.883 | 51.883 | 61 | 66 |
| switch-a1 | ether4 | 48.883 | 51.883 | 65 | 61 |
| switch-a1 | host2 | 48.883 | 51.883 | 65 | 61 |
| switch-a1 | inter-pair | 48.883 | 51.883 | 61 | 66 |
| switch-a1 | mgmt | 48.883 | 51.883 | 23 | 23 |
| switch-a2 | ether1 | 48.883 | 51.883 | 24 | 22 |
| switch-a2 | ether2 | 48.883 | 51.883 | 8 | 12 |
| switch-a2 | ether3 | 48.883 | 51.883 | 3 | 2 |
| switch-a2 | ether4 | 48.883 | 51.883 | 3 | 2 |
| switch-a2 | host2 | 48.883 | 51.883 | 3 | 2 |
| switch-a2 | inter-pair | 48.883 | 51.883 | 3 | 2 |
| switch-a2 | mgmt | 48.883 | 51.883 | 24 | 22 |
| switch-b1 | ether1 | 48.889 | 51.889 | 24 | 24 |
| switch-b1 | ether2 | 48.889 | 51.889 | 8 | 11 |
| switch-b1 | ether3 | 48.889 | 51.889 | 61 | 61 |
| switch-b1 | ether4 | 48.889 | 51.889 | 61 | 61 |
| switch-b1 | host1 | 48.889 | 51.889 | 61 | 61 |
| switch-b1 | inter-pair | 48.889 | 51.889 | 61 | 61 |
| switch-b1 | mgmt | 48.889 | 51.889 | 24 | 24 |
| switch-b2 | ether1 | 48.899 | 51.899 | 24 | 21 |
| switch-b2 | ether2 | 48.899 | 51.899 | 10 | 13 |
| switch-b2 | ether3 | 48.899 | 51.899 | 3 | 3 |
| switch-b2 | ether4 | 48.899 | 51.899 | 3 | 3 |
| switch-b2 | host1 | 48.899 | 51.899 | 3 | 3 |
| switch-b2 | inter-pair | 48.899 | 51.899 | 3 | 3 |
| switch-b2 | mgmt | 48.899 | 51.899 | 24 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 53 samples, 0 unreachable, longest interval 1.00205 s.
- host2 · 53 samples, 0 unreachable, longest interval 1.00071 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.120 | 2.880 | 61 | 60 |
| host1 | eth2 | -0.120 | 2.880 | 2 | 3 |
| host2 | eth1 | -0.119 | 2.881 | 61 | 60 |
| host2 | eth2 | -0.119 | 2.881 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.880 | 6.883 | 79 | 80 |
| host1 | eth2 | 2.880 | 6.883 | 4 | 8 |
| host2 | eth1 | 2.881 | 6.881 | 80 | 80 |
| host2 | eth2 | 2.881 | 6.881 | 3 | 7 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.883 | 48.891 | 849 | 861 |
| host1 | eth2 | 6.883 | 48.891 | 33 | 40 |
| host2 | eth1 | 6.881 | 48.887 | 848 | 859 |
| host2 | eth2 | 6.881 | 48.887 | 41 | 55 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 48.891 | 51.891 | 61 | 61 |
| host1 | eth2 | 48.891 | 51.891 | 3 | 3 |
| host2 | eth1 | 48.887 | 51.887 | 61 | 61 |
| host2 | eth2 | 48.887 | 51.887 | 3 | 3 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.486543 to 53.5392 s, switch-a2 -0.455963 to 53.5772 s, switch-b1 -0.425486 to 53.609 s, switch-b2 -0.393327 to 53.6475 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.102 | test | reboot-b-secondary started in lab two-pair-strict |
| -0.520 | state | lab state before the test, try 1: pass |
| -0.487 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.456 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.425 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.393 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.389 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.123 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.122 | state | watching host bonds on host1, host2 |
| -0.122 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.121 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e1:7d:03 |
| -0.120 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e1:7d:03 |
| -0.119 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:a0:03 |
| -0.119 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:a0:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.057 | capture | started at switch-b2:eth1 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.846 | quiet window | clean |
| 3.846 | step | Baseline |
| 7.846 | step | Reboot switch-b2 |
| 7.950 | reboot | dispatching the reboot to switch-b2 |
| 7.986 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.986 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.987 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.987 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.993 | reboot | switch-b2 command returned: accepted |
| 8.880 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 8.883 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 11.885 | host1 eth2 | eligible yes → no; between 10.885 and 11.935 s |
| 14.886 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:e1:7d:03 → 00:00:00:00:00:00; between 13.885 and 14.931 s |
| 24.885 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.887 | host1 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:e1:7d:03; between 23.886 and 24.942 s |
| 24.897 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.128 | switch-b2 log | interface,info lo link up |
| 25.128 | switch-b2 log | interface,info mgmt link up |
| 25.128 | switch-b2 log | interface,info inter-pair link up |
| 25.128 | switch-b2 log | interface,info host1 link up |
| 25.235 | switch-b2 log | script,error collector logging could not find the active management route |
| 26.582 | recovery | full lab state after reboot of switch-b2: fail |
| 26.887 | host1 eth2 | eligible no → yes; between 25.887 and 26.932 s |
| 33.116 | recovery | full lab state after reboot of switch-b2: pass |
| 49.117 | step | Reboot recovery |
| 52.117 | state | MLAG-state sampling stopped |
| 52.117 | state | host-bond sampling stopped |
| 52.118 | steps | last step ended |
| 52.985 | state | check after the steps: pass |
| 52.985 | state | All four switches run RouterOS 7.26rc4. pass |
| 52.985 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.985 | state | All four switches run with spanning tree off. pass |
| 52.985 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 52.985 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 52.985 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.985 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.985 | streams | measurement ended; captures wait for final replies |
| 53.499 | stopped | captures and streams stopped |
| 53.539 | switch-a1 log | script,info networka reboot-b-secondary end |
| 53.577 | switch-a2 log | script,info networka reboot-b-secondary end |
| 53.609 | switch-b1 log | script,info networka reboot-b-secondary end |
| 53.647 | switch-b2 log | script,info networka reboot-b-secondary end |
| 53.655 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
