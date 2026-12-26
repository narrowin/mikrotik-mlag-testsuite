# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20802 s | pass |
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

- Uptime before dispatch was 209 s. The switch reported 5 s at +8.37526 s.
- Full lab state was pass at +18.3503 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 236 frames (118 from 52:54:00:97:58:01, 118 from 52:54:00:b6:56:01), most in 10 s: 66, from 13.645 s (Reboot switch-b2), most in 1 s: 18 · pass.
- switch-a2:eth1 · 236 frames (118 from 52:54:00:97:58:01, 118 from 52:54:00:b6:56:01), most in 10 s: 66, from 13.6451 s (Reboot switch-b2), most in 1 s: 18 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 211 frames (108 from 52:54:00:67:74:01, 103 from 52:54:00:bc:8f:01), most in 10 s: 90, from 23.005 s (Reboot switch-b2), most in 1 s: 38 · pass.
- switch-b2:eth1 · 211 frames (108 from 52:54:00:67:74:01, 103 from 52:54:00:bc:8f:01), most in 10 s: 90, from 23.005 s (Reboot switch-b2), most in 1 s: 38 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 0 unreachable, longest interval 1.00014 s.
- switch-a2 · 46 samples, 0 unreachable, longest interval 1.00022 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00104 s.
- switch-b2 · 41 samples, 2 unreachable, longest interval 5.00823 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.878 s; first unreachable sample: switch-b2 at 8.879 s; traffic back: host1-to-host2 at 24.020 s, host2-to-host1 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.124 | 2.877 | 119 | 93 |
| switch-a1 | ether2 | -0.124 | 2.877 | 6 | 11 |
| switch-a1 | ether3 | -0.124 | 2.877 | 42 | 41 |
| switch-a1 | ether4 | -0.124 | 2.877 | 41 | 41 |
| switch-a1 | host2 | -0.124 | 2.877 | 41 | 41 |
| switch-a1 | inter-pair | -0.124 | 2.877 | 42 | 41 |
| switch-a1 | mgmt | -0.124 | 2.877 | 119 | 93 |
| switch-a2 | ether1 | -0.123 | 2.877 | 55 | 48 |
| switch-a2 | ether2 | -0.123 | 2.877 | 6 | 6 |
| switch-a2 | ether3 | -0.123 | 2.877 | 3 | 3 |
| switch-a2 | ether4 | -0.123 | 2.877 | 3 | 3 |
| switch-a2 | host2 | -0.123 | 2.877 | 3 | 3 |
| switch-a2 | inter-pair | -0.123 | 2.877 | 3 | 3 |
| switch-a2 | mgmt | -0.123 | 2.877 | 55 | 48 |
| switch-b1 | ether1 | -0.123 | 2.877 | 57 | 43 |
| switch-b1 | ether2 | -0.123 | 2.877 | 7 | 7 |
| switch-b1 | ether3 | -0.123 | 2.877 | 53 | 53 |
| switch-b1 | ether4 | -0.123 | 2.877 | 53 | 53 |
| switch-b1 | host1 | -0.123 | 2.877 | 53 | 53 |
| switch-b1 | inter-pair | -0.123 | 2.877 | 53 | 53 |
| switch-b1 | mgmt | -0.123 | 2.877 | 57 | 43 |
| switch-b2 | ether1 | -0.123 | 2.878 | 74 | 57 |
| switch-b2 | ether2 | -0.123 | 2.878 | 13 | 9 |
| switch-b2 | ether3 | -0.123 | 2.878 | 3 | 8 |
| switch-b2 | ether4 | -0.123 | 2.878 | 6 | 3 |
| switch-b2 | host1 | -0.123 | 2.878 | 6 | 3 |
| switch-b2 | inter-pair | -0.123 | 2.878 | 3 | 8 |
| switch-b2 | mgmt | -0.123 | 2.878 | 74 | 57 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.877 | 6.877 | 32 | 27 |
| switch-a1 | ether2 | 2.877 | 6.877 | 15 | 10 |
| switch-a1 | ether3 | 2.877 | 6.877 | 88 | 82 |
| switch-a1 | ether4 | 2.877 | 6.877 | 87 | 81 |
| switch-a1 | host2 | 2.877 | 6.877 | 87 | 81 |
| switch-a1 | inter-pair | 2.877 | 6.877 | 88 | 82 |
| switch-a1 | lo | 2.877 | 6.877 | 1 | 1 |
| switch-a1 | mgmt | 2.877 | 6.877 | 34 | 29 |
| switch-a2 | ether1 | 2.877 | 6.877 | 29 | 27 |
| switch-a2 | ether2 | 2.877 | 6.877 | 10 | 15 |
| switch-a2 | ether3 | 2.877 | 6.877 | 4 | 3 |
| switch-a2 | ether4 | 2.877 | 6.877 | 4 | 3 |
| switch-a2 | host2 | 2.877 | 6.877 | 4 | 3 |
| switch-a2 | inter-pair | 2.877 | 6.877 | 4 | 3 |
| switch-a2 | mgmt | 2.877 | 6.877 | 29 | 27 |
| switch-b1 | ether1 | 2.877 | 6.878 | 34 | 29 |
| switch-b1 | ether2 | 2.877 | 6.878 | 14 | 10 |
| switch-b1 | ether3 | 2.877 | 6.878 | 81 | 89 |
| switch-b1 | ether4 | 2.877 | 6.878 | 85 | 81 |
| switch-b1 | host1 | 2.877 | 6.878 | 85 | 81 |
| switch-b1 | inter-pair | 2.877 | 6.878 | 81 | 89 |
| switch-b1 | mgmt | 2.877 | 6.878 | 34 | 29 |
| switch-b2 | ether1 | 2.878 | 6.879 | 35 | 31 |
| switch-b2 | ether2 | 2.878 | 6.879 | 10 | 14 |
| switch-b2 | ether3 | 2.878 | 6.879 | 3 | 4 |
| switch-b2 | ether4 | 2.878 | 6.879 | 4 | 3 |
| switch-b2 | host1 | 2.878 | 6.879 | 4 | 3 |
| switch-b2 | inter-pair | 2.878 | 6.879 | 3 | 4 |
| switch-b2 | mgmt | 2.878 | 6.879 | 35 | 31 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.877 | 41.880 | 453 | 354 |
| switch-a1 | ether2 | 6.877 | 41.880 | 99 | 99 |
| switch-a1 | ether3 | 6.877 | 41.880 | 728 | 710 |
| switch-a1 | ether4 | 6.877 | 41.880 | 712 | 705 |
| switch-a1 | host2 | 6.877 | 41.880 | 712 | 705 |
| switch-a1 | inter-pair | 6.877 | 41.880 | 728 | 710 |
| switch-a1 | lo | 6.877 | 41.880 | 1 | 1 |
| switch-a1 | mgmt | 6.877 | 41.880 | 454 | 353 |
| switch-a2 | ether1 | 6.877 | 41.881 | 440 | 361 |
| switch-a2 | ether2 | 6.877 | 41.881 | 99 | 100 |
| switch-a2 | ether3 | 6.877 | 41.881 | 37 | 38 |
| switch-a2 | ether4 | 6.877 | 41.881 | 40 | 34 |
| switch-a2 | host2 | 6.877 | 41.881 | 40 | 34 |
| switch-a2 | inter-pair | 6.877 | 41.881 | 37 | 38 |
| switch-a2 | lo | 6.877 | 41.881 | 1 | 1 |
| switch-a2 | mgmt | 6.877 | 41.881 | 441 | 360 |
| switch-b1 | ether1 | 6.878 | 41.882 | 468 | 359 |
| switch-b1 | ether2 | 6.878 | 41.882 | 80 | 88 |
| switch-b1 | ether3 | 6.878 | 41.882 | 710 | 729 |
| switch-b1 | ether4 | 6.878 | 41.882 | 713 | 706 |
| switch-b1 | bridge | 6.878 | 41.882 | 4 | 0 |
| switch-b1 | host1 | 6.878 | 41.882 | 713 | 706 |
| switch-b1 | inter-pair | 6.878 | 41.882 | 710 | 729 |
| switch-b1 | lo | 6.878 | 41.882 | 1 | 1 |
| switch-b1 | mgmt | 6.878 | 41.882 | 469 | 358 |
| switch-b2 | ether1 | 6.879 | 41.950 | 509 | 382 |
| switch-b2 | ether2 | 6.879 | 41.950 | 78 | 74 |
| switch-b2 | ether3 | 6.879 | 41.950 | 31 | 30 |
| switch-b2 | ether4 | 6.879 | 41.950 | 36 | 27 |
| switch-b2 | bridge | 6.879 | 41.950 | 10 | 0 |
| switch-b2 | host1 | 6.879 | 41.950 | 36 | 27 |
| switch-b2 | inter-pair | 6.879 | 41.950 | 31 | 30 |
| switch-b2 | lo | 6.879 | 41.950 | 1 | 1 |
| switch-b2 | mgmt | 6.879 | 41.950 | 483 | 359 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.880 | 44.880 | 28 | 23 |
| switch-a1 | ether2 | 41.880 | 44.880 | 9 | 8 |
| switch-a1 | ether3 | 41.880 | 44.880 | 63 | 60 |
| switch-a1 | ether4 | 41.880 | 44.880 | 60 | 62 |
| switch-a1 | host2 | 41.880 | 44.880 | 60 | 62 |
| switch-a1 | inter-pair | 41.880 | 44.880 | 63 | 60 |
| switch-a1 | mgmt | 41.880 | 44.880 | 28 | 23 |
| switch-a2 | ether1 | 41.881 | 44.881 | 27 | 22 |
| switch-a2 | ether2 | 41.881 | 44.881 | 8 | 8 |
| switch-a2 | ether3 | 41.881 | 44.881 | 3 | 3 |
| switch-a2 | ether4 | 41.881 | 44.881 | 3 | 3 |
| switch-a2 | host2 | 41.881 | 44.881 | 3 | 3 |
| switch-a2 | inter-pair | 41.881 | 44.881 | 3 | 3 |
| switch-a2 | mgmt | 41.881 | 44.881 | 27 | 22 |
| switch-b1 | ether1 | 41.882 | 44.883 | 28 | 22 |
| switch-b1 | ether2 | 41.882 | 44.883 | 8 | 8 |
| switch-b1 | ether3 | 41.882 | 44.883 | 61 | 62 |
| switch-b1 | ether4 | 41.882 | 44.883 | 61 | 61 |
| switch-b1 | host1 | 41.882 | 44.883 | 61 | 61 |
| switch-b1 | inter-pair | 41.882 | 44.883 | 61 | 62 |
| switch-b1 | mgmt | 41.882 | 44.883 | 27 | 21 |
| switch-b2 | ether1 | 41.950 | 44.950 | 27 | 23 |
| switch-b2 | ether2 | 41.950 | 44.950 | 8 | 9 |
| switch-b2 | ether3 | 41.950 | 44.950 | 3 | 3 |
| switch-b2 | ether4 | 41.950 | 44.950 | 3 | 3 |
| switch-b2 | host1 | 41.950 | 44.950 | 3 | 3 |
| switch-b2 | inter-pair | 41.950 | 44.950 | 3 | 3 |
| switch-b2 | mgmt | 41.950 | 44.950 | 27 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.00153 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00128 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.122 | 2.879 | 61 | 61 |
| host1 | eth2 | -0.122 | 2.879 | 3 | 3 |
| host2 | eth1 | -0.119 | 2.882 | 60 | 61 |
| host2 | eth2 | -0.119 | 2.882 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.879 | 6.879 | 80 | 84 |
| host1 | eth2 | 2.879 | 6.879 | 4 | 3 |
| host2 | eth1 | 2.882 | 6.883 | 80 | 85 |
| host2 | eth2 | 2.882 | 6.883 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.879 | 41.887 | 707 | 714 |
| host1 | eth2 | 6.879 | 41.887 | 34 | 42 |
| host2 | eth1 | 6.883 | 41.890 | 708 | 714 |
| host2 | eth2 | 6.883 | 41.890 | 33 | 41 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.887 | 44.887 | 61 | 61 |
| host1 | eth2 | 41.887 | 44.887 | 3 | 2 |
| host2 | eth1 | 41.890 | 44.890 | 61 | 60 |
| host2 | eth2 | 41.890 | 44.890 | 3 | 2 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.773194 to 46.98 s, switch-a2 -0.728839 to 47.0204 s, switch-b1 -0.705576 to 47.0634 s, switch-b2 -0.652915 to 47.0986 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.635 | test | reboot-b-secondary started in lab two-pair-rstp-strict-min-links-1 |
| -0.793 | state | lab state before the test, try 1: pass |
| -0.773 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.729 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.706 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.653 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.648 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.124 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.124 | state | All four switches run RSTP. pass |
| -0.124 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.124 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.124 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.124 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.124 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.124 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | watching host bonds on host1, host2 |
| -0.124 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.123 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.122 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bc:8f:03 |
| -0.122 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bc:8f:03 |
| -0.119 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:58:03 |
| -0.119 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:58:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.933 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.933 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.933 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 0.933 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.933 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.931 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.931 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.931 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.932 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.932 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.870 | quiet window | clean |
| 3.870 | step | Baseline |
| 4.932 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.932 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.932 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.932 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.932 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.933 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.933 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.933 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.933 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.933 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.870 | step | Reboot switch-b2 |
| 7.972 | reboot | dispatching the reboot to switch-b2 |
| 8.011 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.011 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.012 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.012 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.013 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.013 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.013 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.013 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.013 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.014 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.015 | reboot | switch-b2 command returned: accepted |
| 8.878 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.879 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 8.927 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.928 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.928 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 10.880 | host1 eth2 | eligible yes → no; between 9.880 and 10.931 s |
| 10.932 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.933 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.933 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.147 | switch-a2 log | interface,info inter-pair link down |
| 12.934 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.934 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.935 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 13.880 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:bc:8f:03 → 00:00:00:00:00:00; between 12.880 and 13.945 s |
| 14.887 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.935 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.935 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.935 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.882 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:67:74:03; between 14.881 and 15.947 s |
| 16.109 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 16.109 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 16.109 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 16.109 | switch-b2 log | bridge,stp host1:0  learning |
| 16.109 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 16.109 | switch-b2 log | bridge,stp host1:0  forwarding |
| 16.109 | switch-b2 log | interface,info lo link up |
| 16.109 | switch-b2 log | interface,info mgmt link up |
| 16.109 | switch-b2 log | interface,info host1 link up |
| 16.935 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.935 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.935 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 17.637 | switch-a2 log | interface,info inter-pair link up |
| 17.640 | switch-a2 log | bridge,stp inter-pair:0  becomes Designated |
| 17.640 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 17.640 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 17.641 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.641 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 17.641 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 17.642 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 17.642 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 17.642 | switch-a2 log | bridge,stp inter-pair:0  forwarding |
| 17.642 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 17.642 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 17.642 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 17.642 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 17.642 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 17.942 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.942 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.942 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.832 | recovery | full lab state after reboot of switch-b2: fail |
| 18.943 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.943 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.943 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 19.943 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 20.524 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 20.524 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 20.773 | switch-b2 log | bridge,warning "bridge" peer link down |
| 20.943 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.943 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.943 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.935 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.935 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.935 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.006 | switch-b2 log | bridge,stp ether2:0  learning |
| 23.006 | switch-b1 log | bridge,stp ether2:0  learning |
| 23.008 | switch-b1 log | bridge,stp ether2:0  forwarding |
| 23.008 | switch-b2 log | bridge,stp ether2:0  forwarding |
| 23.008 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.008 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.010 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.010 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.010 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.010 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.012 | switch-b2 log | interface,info inter-pair link up |
| 23.015 | switch-b2 log | interface,info host1 link down |
| 23.016 | switch-b2 log | interface,info host1 link up |
| 23.019 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 23.019 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.020 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.025 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 23.025 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.025 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.025 | switch-b2 log | bridge,stp host1:0  learning |
| 23.025 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.026 | switch-b2 log | bridge,stp host1:0  forwarding |
| 23.573 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.574 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.574 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.574 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.574 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.574 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.574 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.574 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.574 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.574 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.574 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.574 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.574 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.880 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.884 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:67:74:03 → 52:54:00:bc:8f:03; between 22.883 and 23.938 s |
| 23.943 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.943 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.943 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.943 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.943 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.944 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.944 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.944 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 23.944 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.944 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.944 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 23.944 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 23.944 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 23.944 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 23.944 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 23.944 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 23.944 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 23.944 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 23.944 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.944 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.945 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.949 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.020 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 24.579 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.580 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.580 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.580 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.580 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.580 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.580 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 24.943 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.943 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.943 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.943 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.943 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.943 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.943 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.052 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.580 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.580 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.943 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.943 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.053 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.322 | recovery | full lab state after reboot of switch-b2: pass |
| 26.524 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.524 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.944 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.944 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.944 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 26.944 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.944 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.944 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.944 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.944 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.945 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.945 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.944 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.944 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.944 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.944 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.944 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.944 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.944 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.944 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.944 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.944 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.944 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.944 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.945 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.945 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.945 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.944 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.945 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.945 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.945 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.945 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.935 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.935 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.935 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.935 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.935 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.944 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.945 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.945 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.945 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.945 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.323 | step | Reboot recovery |
| 42.935 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.935 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.935 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.936 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.936 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.936 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.936 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.936 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.936 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.936 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.324 | state | MLAG-state sampling stopped |
| 45.324 | state | host-bond sampling stopped |
| 45.324 | steps | last step ended |
| 46.437 | state | check after the steps: pass |
| 46.437 | state | All four switches run RouterOS 7.26rc4. pass |
| 46.437 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.437 | state | All four switches run RSTP. pass |
| 46.437 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 46.437 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 46.437 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.437 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 46.437 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.437 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.437 | streams | measurement ended; captures wait for final replies |
| 46.940 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.940 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.940 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.941 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.941 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.950 | stopped | captures and streams stopped |
| 46.980 | switch-a1 log | script,info networka reboot-b-secondary end |
| 47.020 | switch-a2 log | script,info networka reboot-b-secondary end |
| 47.063 | switch-b1 log | script,info networka reboot-b-secondary end |
| 47.099 | switch-b2 log | script,info networka reboot-b-secondary end |
| 47.101 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
