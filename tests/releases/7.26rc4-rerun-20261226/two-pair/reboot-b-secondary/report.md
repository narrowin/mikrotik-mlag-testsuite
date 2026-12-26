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

- Uptime before dispatch was 204 s. The switch reported 4 s at +7.20859 s.
- Full lab state was pass at +20.7097 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 230 frames (115 from 52:54:00:28:ee:01, 115 from 52:54:00:5e:fa:01), most in 10 s: 56, from 0.159838 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 230 frames (115 from 52:54:00:28:ee:01, 115 from 52:54:00:5e:fa:01), most in 10 s: 56, from 0.159827 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 201 frames (97 from 52:54:00:0b:75:01, 104 from 52:54:00:31:19:01), most in 10 s: 73, from 22.9425 s (Reboot switch-b2), most in 1 s: 34 · pass.
- switch-b2:eth1 · 201 frames (97 from 52:54:00:0b:75:01, 104 from 52:54:00:31:19:01), most in 10 s: 73, from 22.9425 s (Reboot switch-b2), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00023 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00012 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00026 s.
- switch-b2 · 44 samples, 2 unreachable, longest interval 5.00776 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.876 s; first unreachable sample: switch-b2 at 8.877 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.125 | 2.876 | 23 | 18 |
| switch-a1 | ether2 | -0.125 | 2.876 | 13 | 8 |
| switch-a1 | ether3 | -0.125 | 2.876 | 63 | 59 |
| switch-a1 | ether4 | -0.125 | 2.876 | 63 | 59 |
| switch-a1 | host2 | -0.125 | 2.876 | 63 | 59 |
| switch-a1 | inter-pair | -0.125 | 2.876 | 63 | 59 |
| switch-a1 | lo | -0.125 | 2.876 | 1 | 1 |
| switch-a1 | mgmt | -0.125 | 2.876 | 24 | 19 |
| switch-a2 | ether1 | -0.125 | 2.875 | 28 | 25 |
| switch-a2 | ether2 | -0.125 | 2.875 | 8 | 13 |
| switch-a2 | ether3 | -0.125 | 2.875 | 3 | 3 |
| switch-a2 | ether4 | -0.125 | 2.875 | 3 | 3 |
| switch-a2 | host2 | -0.125 | 2.875 | 3 | 3 |
| switch-a2 | inter-pair | -0.125 | 2.875 | 3 | 3 |
| switch-a2 | mgmt | -0.125 | 2.875 | 27 | 24 |
| switch-b1 | ether1 | -0.124 | 2.876 | 100 | 70 |
| switch-b1 | ether2 | -0.124 | 2.876 | 13 | 9 |
| switch-b1 | ether3 | -0.124 | 2.876 | 47 | 52 |
| switch-b1 | ether4 | -0.124 | 2.876 | 51 | 47 |
| switch-b1 | host1 | -0.124 | 2.876 | 51 | 47 |
| switch-b1 | inter-pair | -0.124 | 2.876 | 47 | 52 |
| switch-b1 | mgmt | -0.124 | 2.876 | 100 | 70 |
| switch-b2 | ether1 | -0.124 | 2.877 | 54 | 44 |
| switch-b2 | ether2 | -0.124 | 2.877 | 9 | 13 |
| switch-b2 | ether3 | -0.124 | 2.877 | 2 | 2 |
| switch-b2 | ether4 | -0.124 | 2.877 | 2 | 3 |
| switch-b2 | host1 | -0.124 | 2.877 | 2 | 3 |
| switch-b2 | inter-pair | -0.124 | 2.877 | 2 | 2 |
| switch-b2 | mgmt | -0.124 | 2.877 | 53 | 43 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.876 | 6.876 | 30 | 27 |
| switch-a1 | ether2 | 2.876 | 6.876 | 10 | 10 |
| switch-a1 | ether3 | 2.876 | 6.876 | 80 | 80 |
| switch-a1 | ether4 | 2.876 | 6.876 | 80 | 80 |
| switch-a1 | host2 | 2.876 | 6.876 | 80 | 80 |
| switch-a1 | inter-pair | 2.876 | 6.876 | 80 | 80 |
| switch-a1 | mgmt | 2.876 | 6.876 | 30 | 27 |
| switch-a2 | ether1 | 2.875 | 6.876 | 29 | 28 |
| switch-a2 | ether2 | 2.875 | 6.876 | 10 | 10 |
| switch-a2 | ether3 | 2.875 | 6.876 | 3 | 3 |
| switch-a2 | ether4 | 2.875 | 6.876 | 3 | 3 |
| switch-a2 | host2 | 2.875 | 6.876 | 3 | 3 |
| switch-a2 | inter-pair | 2.875 | 6.876 | 3 | 3 |
| switch-a2 | mgmt | 2.875 | 6.876 | 29 | 28 |
| switch-b1 | ether1 | 2.876 | 6.876 | 29 | 27 |
| switch-b1 | ether2 | 2.876 | 6.876 | 9 | 9 |
| switch-b1 | ether3 | 2.876 | 6.876 | 79 | 80 |
| switch-b1 | ether4 | 2.876 | 6.876 | 79 | 79 |
| switch-b1 | host1 | 2.876 | 6.876 | 79 | 79 |
| switch-b1 | inter-pair | 2.876 | 6.876 | 79 | 80 |
| switch-b1 | mgmt | 2.876 | 6.876 | 29 | 27 |
| switch-b2 | ether1 | 2.877 | 6.877 | 31 | 31 |
| switch-b2 | ether2 | 2.877 | 6.877 | 9 | 9 |
| switch-b2 | ether3 | 2.877 | 6.877 | 4 | 4 |
| switch-b2 | ether4 | 2.877 | 6.877 | 4 | 4 |
| switch-b2 | host1 | 2.877 | 6.877 | 4 | 4 |
| switch-b2 | inter-pair | 2.877 | 6.877 | 4 | 4 |
| switch-b2 | mgmt | 2.877 | 6.877 | 31 | 31 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.876 | 43.879 | 373 | 322 |
| switch-a1 | ether2 | 6.876 | 43.879 | 96 | 100 |
| switch-a1 | ether3 | 6.876 | 43.879 | 751 | 750 |
| switch-a1 | ether4 | 6.876 | 43.879 | 755 | 748 |
| switch-a1 | host2 | 6.876 | 43.879 | 755 | 748 |
| switch-a1 | inter-pair | 6.876 | 43.879 | 751 | 750 |
| switch-a1 | lo | 6.876 | 43.879 | 1 | 1 |
| switch-a1 | mgmt | 6.876 | 43.879 | 375 | 322 |
| switch-a2 | ether1 | 6.876 | 43.879 | 370 | 321 |
| switch-a2 | ether2 | 6.876 | 43.879 | 100 | 96 |
| switch-a2 | ether3 | 6.876 | 43.879 | 42 | 49 |
| switch-a2 | ether4 | 6.876 | 43.879 | 47 | 36 |
| switch-a2 | host2 | 6.876 | 43.879 | 47 | 36 |
| switch-a2 | inter-pair | 6.876 | 43.879 | 42 | 49 |
| switch-a2 | lo | 6.876 | 43.879 | 1 | 1 |
| switch-a2 | mgmt | 6.876 | 43.879 | 372 | 321 |
| switch-b1 | ether1 | 6.876 | 43.880 | 372 | 308 |
| switch-b1 | ether2 | 6.876 | 43.880 | 74 | 86 |
| switch-b1 | ether3 | 6.876 | 43.880 | 751 | 750 |
| switch-b1 | ether4 | 6.876 | 43.880 | 755 | 748 |
| switch-b1 | bridge | 6.876 | 43.880 | 4 | 0 |
| switch-b1 | host1 | 6.876 | 43.880 | 755 | 748 |
| switch-b1 | inter-pair | 6.876 | 43.880 | 751 | 750 |
| switch-b1 | lo | 6.876 | 43.880 | 1 | 1 |
| switch-b1 | mgmt | 6.876 | 43.880 | 373 | 307 |
| switch-b2 | ether1 | 6.877 | 43.890 | 424 | 346 |
| switch-b2 | ether2 | 6.877 | 43.890 | 82 | 69 |
| switch-b2 | ether3 | 6.877 | 43.890 | 44 | 35 |
| switch-b2 | ether4 | 6.877 | 43.890 | 45 | 31 |
| switch-b2 | bridge | 6.877 | 43.890 | 10 | 0 |
| switch-b2 | host1 | 6.877 | 43.890 | 45 | 31 |
| switch-b2 | inter-pair | 6.877 | 43.890 | 44 | 35 |
| switch-b2 | lo | 6.877 | 43.890 | 2 | 2 |
| switch-b2 | mgmt | 6.877 | 43.890 | 400 | 330 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.879 | 46.880 | 24 | 22 |
| switch-a1 | ether2 | 43.879 | 46.880 | 6 | 6 |
| switch-a1 | ether3 | 43.879 | 46.880 | 61 | 61 |
| switch-a1 | ether4 | 43.879 | 46.880 | 61 | 61 |
| switch-a1 | host2 | 43.879 | 46.880 | 61 | 61 |
| switch-a1 | inter-pair | 43.879 | 46.880 | 61 | 61 |
| switch-a1 | mgmt | 43.879 | 46.880 | 24 | 22 |
| switch-a2 | ether1 | 43.879 | 46.879 | 23 | 20 |
| switch-a2 | ether2 | 43.879 | 46.879 | 6 | 6 |
| switch-a2 | ether3 | 43.879 | 46.879 | 3 | 2 |
| switch-a2 | ether4 | 43.879 | 46.879 | 3 | 3 |
| switch-a2 | host2 | 43.879 | 46.879 | 3 | 3 |
| switch-a2 | inter-pair | 43.879 | 46.879 | 3 | 2 |
| switch-a2 | mgmt | 43.879 | 46.879 | 23 | 20 |
| switch-b1 | ether1 | 43.880 | 46.880 | 23 | 22 |
| switch-b1 | ether2 | 43.880 | 46.880 | 6 | 11 |
| switch-b1 | ether3 | 43.880 | 46.880 | 60 | 61 |
| switch-b1 | ether4 | 43.880 | 46.880 | 60 | 61 |
| switch-b1 | host1 | 43.880 | 46.880 | 60 | 61 |
| switch-b1 | inter-pair | 43.880 | 46.880 | 60 | 61 |
| switch-b1 | mgmt | 43.880 | 46.880 | 23 | 22 |
| switch-b2 | ether1 | 43.890 | 46.890 | 24 | 24 |
| switch-b2 | ether2 | 43.890 | 46.890 | 6 | 6 |
| switch-b2 | ether3 | 43.890 | 46.890 | 2 | 2 |
| switch-b2 | ether4 | 43.890 | 46.890 | 2 | 3 |
| switch-b2 | host1 | 43.890 | 46.890 | 2 | 3 |
| switch-b2 | inter-pair | 43.890 | 46.890 | 2 | 2 |
| switch-b2 | mgmt | 43.890 | 46.890 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00506 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00033 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.123 | 2.880 | 61 | 65 |
| host1 | eth2 | -0.123 | 2.880 | 3 | 3 |
| host2 | eth1 | -0.124 | 2.877 | 60 | 66 |
| host2 | eth2 | -0.124 | 2.877 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.880 | 6.881 | 80 | 80 |
| host1 | eth2 | 2.880 | 6.881 | 4 | 3 |
| host2 | eth1 | 2.877 | 6.877 | 80 | 79 |
| host2 | eth2 | 2.877 | 6.877 | 3 | 3 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.881 | 43.890 | 748 | 755 |
| host1 | eth2 | 6.881 | 43.890 | 37 | 50 |
| host2 | eth1 | 6.877 | 43.881 | 748 | 755 |
| host2 | eth2 | 6.877 | 43.881 | 36 | 47 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.890 | 46.890 | 61 | 60 |
| host1 | eth2 | 43.890 | 46.890 | 3 | 3 |
| host2 | eth1 | 43.881 | 46.882 | 61 | 61 |
| host2 | eth2 | 43.881 | 46.882 | 3 | 3 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.470504 to 49.0021 s, switch-a2 -0.433239 to 49.0475 s, switch-b1 -0.391331 to 49.0893 s, switch-b2 -0.365113 to 49.1182 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.045 | test | reboot-b-secondary started in lab two-pair |
| -0.496 | state | lab state before the test, try 1: pass |
| -0.471 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.433 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.391 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.365 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.365 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.126 | state | All four switches run with spanning tree off. pass |
| -0.126 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.126 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.125 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.125 | state | watching host bonds on host1, host2 |
| -0.125 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:ee:03 |
| -0.124 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:ee:03 |
| -0.123 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0b:75:03 |
| -0.123 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0b:75:03 |
| -0.109 | capture | started at host2:bond0 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.826 | quiet window | clean |
| 3.826 | step | Baseline |
| 7.826 | step | Reboot switch-b2 |
| 7.907 | reboot | dispatching the reboot to switch-b2 |
| 7.948 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.948 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.950 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.950 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.953 | reboot | switch-b2 command returned: accepted |
| 8.876 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.877 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.881 | host1 eth2 | eligible yes → no; between 9.881 and 10.946 s |
| 13.882 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:0b:75:03 → 52:54:00:31:19:03; between 12.881 and 13.936 s |
| 14.609 | switch-b2 log | interface,info lo link up |
| 14.609 | switch-b2 log | interface,info mgmt link up |
| 14.609 | switch-b2 log | interface,info inter-pair link up |
| 14.609 | switch-b2 log | interface,info host1 link up |
| 14.885 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.312 | recovery | full lab state after reboot of switch-b2: fail |
| 19.339 | switch-b2 log | bridge,warning "bridge" peer link down |
| 22.470 | recovery | full lab state after reboot of switch-b2: fail |
| 22.948 | switch-b2 log | interface,info inter-pair link down |
| 22.948 | switch-b2 log | interface,info inter-pair link up |
| 22.952 | switch-b2 log | interface,info host1 link down |
| 22.953 | switch-b2 log | interface,info host1 link up |
| 23.878 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.883 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:31:19:03 → 52:54:00:0b:75:03; between 22.882 and 23.938 s |
| 23.886 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.617 | recovery | full lab state after reboot of switch-b2: pass |
| 44.617 | step | Reboot recovery |
| 47.618 | state | MLAG-state sampling stopped |
| 47.618 | state | host-bond sampling stopped |
| 47.618 | steps | last step ended |
| 48.462 | state | check after the steps: pass |
| 48.462 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.462 | state | All four switches run with spanning tree off. pass |
| 48.462 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.462 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.462 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.462 | streams | measurement ended; captures wait for final replies |
| 48.975 | stopped | captures and streams stopped |
| 49.002 | switch-a1 log | script,info networka reboot-b-secondary end |
| 49.048 | switch-a2 log | script,info networka reboot-b-secondary end |
| 49.089 | switch-b1 log | script,info networka reboot-b-secondary end |
| 49.118 | switch-b2 log | script,info networka reboot-b-secondary end |
| 49.120 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
