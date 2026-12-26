# PASS — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208041 s | pass |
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

- Uptime before dispatch was 251 s. The switch reported 5 s at +8.37757 s.
- Full lab state was pass at +18.2641 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 197 frames (96 from 52:54:00:97:58:01, 101 from 52:54:00:b6:56:01), most in 10 s: 78, from 23.1162 s (Reboot switch-a2), most in 1 s: 42 · pass.
- switch-a2:eth1 · 197 frames (96 from 52:54:00:97:58:01, 101 from 52:54:00:b6:56:01), most in 10 s: 78, from 23.1161 s (Reboot switch-a2), most in 1 s: 42 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 262 frames (131 from 52:54:00:67:74:01, 131 from 52:54:00:bc:8f:01), most in 10 s: 66, from 13.786 s (Reboot switch-a2), most in 1 s: 12 · pass.
- switch-b2:eth1 · 262 frames (131 from 52:54:00:67:74:01, 131 from 52:54:00:bc:8f:01), most in 10 s: 66, from 13.786 s (Reboot switch-a2), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 0 unreachable, longest interval 1.00025 s.
- switch-a2 · 41 samples, 2 unreachable, longest interval 5.00834 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00028 s.
- switch-b2 · 46 samples, 0 unreachable, longest interval 1.00023 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.868 s; first unreachable sample: switch-a2 at 8.868 s; traffic back: host1-to-host2 no outage, host2-to-host1 at 23.598 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.133 | 3.867 | 32 | 31 |
| switch-a1 | ether2 | -0.133 | 3.867 | 82 | 13 |
| switch-a1 | ether3 | -0.133 | 3.867 | 154 | 77 |
| switch-a1 | ether4 | -0.133 | 3.867 | 78 | 152 |
| switch-a1 | host2 | -0.133 | 3.867 | 78 | 152 |
| switch-a1 | inter-pair | -0.133 | 3.867 | 154 | 77 |
| switch-a1 | mgmt | -0.133 | 3.867 | 32 | 31 |
| switch-a2 | ether1 | -0.133 | 3.868 | 92 | 76 |
| switch-a2 | ether2 | -0.133 | 3.868 | 13 | 72 |
| switch-a2 | ether3 | -0.133 | 3.868 | 8 | 4 |
| switch-a2 | ether4 | -0.133 | 3.868 | 9 | 4 |
| switch-a2 | host2 | -0.133 | 3.868 | 9 | 4 |
| switch-a2 | inter-pair | -0.133 | 3.868 | 8 | 4 |
| switch-a2 | lo | -0.133 | 3.868 | 1 | 1 |
| switch-a2 | mgmt | -0.133 | 3.868 | 94 | 78 |
| switch-b1 | ether1 | -0.132 | 3.868 | 96 | 78 |
| switch-b1 | ether2 | -0.132 | 3.868 | 73 | 13 |
| switch-b1 | ether3 | -0.132 | 3.868 | 68 | 134 |
| switch-b1 | ether4 | -0.132 | 3.868 | 132 | 68 |
| switch-b1 | host1 | -0.132 | 3.868 | 132 | 68 |
| switch-b1 | inter-pair | -0.132 | 3.868 | 68 | 134 |
| switch-b1 | mgmt | -0.132 | 3.868 | 96 | 78 |
| switch-b2 | ether1 | -0.132 | 3.868 | 98 | 79 |
| switch-b2 | ether2 | -0.132 | 3.868 | 13 | 73 |
| switch-b2 | ether3 | -0.132 | 3.868 | 4 | 8 |
| switch-b2 | ether4 | -0.132 | 3.868 | 8 | 4 |
| switch-b2 | host1 | -0.132 | 3.868 | 8 | 4 |
| switch-b2 | inter-pair | -0.132 | 3.868 | 4 | 8 |
| switch-b2 | mgmt | -0.132 | 3.868 | 98 | 79 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.867 | 7.868 | 30 | 27 |
| switch-a1 | ether2 | 3.867 | 7.868 | 88 | 10 |
| switch-a1 | ether3 | 3.867 | 7.868 | 161 | 82 |
| switch-a1 | ether4 | 3.867 | 7.868 | 81 | 159 |
| switch-a1 | host2 | 3.867 | 7.868 | 81 | 159 |
| switch-a1 | inter-pair | 3.867 | 7.868 | 161 | 82 |
| switch-a1 | mgmt | 3.867 | 7.868 | 30 | 27 |
| switch-a2 | ether1 | 3.868 | 7.868 | 29 | 29 |
| switch-a2 | ether2 | 3.868 | 7.868 | 10 | 88 |
| switch-a2 | ether3 | 3.868 | 7.868 | 4 | 3 |
| switch-a2 | ether4 | 3.868 | 7.868 | 3 | 4 |
| switch-a2 | host2 | 3.868 | 7.868 | 3 | 4 |
| switch-a2 | inter-pair | 3.868 | 7.868 | 4 | 3 |
| switch-a2 | mgmt | 3.868 | 7.868 | 29 | 29 |
| switch-b1 | ether1 | 3.868 | 7.869 | 35 | 30 |
| switch-b1 | ether2 | 3.868 | 7.869 | 89 | 11 |
| switch-b1 | ether3 | 3.868 | 7.869 | 81 | 162 |
| switch-b1 | ether4 | 3.868 | 7.869 | 159 | 82 |
| switch-b1 | host1 | 3.868 | 7.869 | 159 | 82 |
| switch-b1 | inter-pair | 3.868 | 7.869 | 81 | 162 |
| switch-b1 | mgmt | 3.868 | 7.869 | 35 | 30 |
| switch-b2 | ether1 | 3.868 | 7.868 | 35 | 31 |
| switch-b2 | ether2 | 3.868 | 7.868 | 11 | 89 |
| switch-b2 | ether3 | 3.868 | 7.868 | 3 | 4 |
| switch-b2 | ether4 | 3.868 | 7.868 | 3 | 3 |
| switch-b2 | host1 | 3.868 | 7.868 | 3 | 3 |
| switch-b2 | inter-pair | 3.868 | 7.868 | 3 | 4 |
| switch-b2 | mgmt | 3.868 | 7.868 | 35 | 31 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.868 | 41.871 | 431 | 346 |
| switch-a1 | ether2 | 7.868 | 41.871 | 431 | 80 |
| switch-a1 | ether3 | 7.868 | 41.871 | 1362 | 691 |
| switch-a1 | ether4 | 7.868 | 41.871 | 694 | 1341 |
| switch-a1 | bridge | 7.868 | 41.871 | 4 | 0 |
| switch-a1 | host2 | 7.868 | 41.871 | 694 | 1341 |
| switch-a1 | inter-pair | 7.868 | 41.871 | 1362 | 691 |
| switch-a1 | lo | 7.868 | 41.871 | 1 | 1 |
| switch-a1 | mgmt | 7.868 | 41.871 | 432 | 345 |
| switch-a2 | ether1 | 7.868 | 41.953 | 437 | 353 |
| switch-a2 | ether2 | 7.868 | 41.953 | 69 | 404 |
| switch-a2 | ether3 | 7.868 | 41.953 | 30 | 29 |
| switch-a2 | ether4 | 7.868 | 41.953 | 35 | 26 |
| switch-a2 | bridge | 7.868 | 41.953 | 10 | 0 |
| switch-a2 | host2 | 7.868 | 41.953 | 35 | 26 |
| switch-a2 | inter-pair | 7.868 | 41.953 | 30 | 29 |
| switch-a2 | lo | 7.868 | 41.953 | 1 | 1 |
| switch-a2 | mgmt | 7.868 | 41.953 | 410 | 330 |
| switch-b1 | ether1 | 7.869 | 41.872 | 447 | 344 |
| switch-b1 | ether2 | 7.869 | 41.872 | 759 | 105 |
| switch-b1 | ether3 | 7.869 | 41.872 | 691 | 1361 |
| switch-b1 | ether4 | 7.869 | 41.872 | 1347 | 686 |
| switch-b1 | host1 | 7.869 | 41.872 | 1347 | 686 |
| switch-b1 | inter-pair | 7.869 | 41.872 | 691 | 1361 |
| switch-b1 | lo | 7.869 | 41.872 | 1 | 1 |
| switch-b1 | mgmt | 7.869 | 41.872 | 449 | 344 |
| switch-b2 | ether1 | 7.868 | 41.871 | 479 | 349 |
| switch-b2 | ether2 | 7.868 | 41.871 | 105 | 757 |
| switch-b2 | ether3 | 7.868 | 41.871 | 38 | 38 |
| switch-b2 | ether4 | 7.868 | 41.871 | 40 | 33 |
| switch-b2 | host1 | 7.868 | 41.871 | 40 | 33 |
| switch-b2 | inter-pair | 7.868 | 41.871 | 38 | 38 |
| switch-b2 | lo | 7.868 | 41.871 | 1 | 1 |
| switch-b2 | mgmt | 7.868 | 41.871 | 481 | 348 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.871 | 44.871 | 29 | 19 |
| switch-a1 | ether2 | 41.871 | 44.871 | 68 | 8 |
| switch-a1 | ether3 | 41.871 | 44.871 | 118 | 65 |
| switch-a1 | ether4 | 41.871 | 44.871 | 64 | 116 |
| switch-a1 | host2 | 41.871 | 44.871 | 64 | 116 |
| switch-a1 | inter-pair | 41.871 | 44.871 | 118 | 65 |
| switch-a1 | mgmt | 41.871 | 44.871 | 29 | 19 |
| switch-a2 | ether1 | 41.953 | 44.954 | 25 | 24 |
| switch-a2 | ether2 | 41.953 | 44.954 | 8 | 66 |
| switch-a2 | ether3 | 41.953 | 44.954 | 3 | 3 |
| switch-a2 | ether4 | 41.953 | 44.954 | 3 | 3 |
| switch-a2 | host2 | 41.953 | 44.954 | 3 | 3 |
| switch-a2 | inter-pair | 41.953 | 44.954 | 3 | 3 |
| switch-a2 | mgmt | 41.953 | 44.954 | 25 | 24 |
| switch-b1 | ether1 | 41.872 | 44.873 | 30 | 22 |
| switch-b1 | ether2 | 41.872 | 44.873 | 64 | 8 |
| switch-b1 | ether3 | 41.872 | 44.873 | 59 | 116 |
| switch-b1 | ether4 | 41.872 | 44.873 | 115 | 59 |
| switch-b1 | host1 | 41.872 | 44.873 | 115 | 59 |
| switch-b1 | inter-pair | 41.872 | 44.873 | 59 | 116 |
| switch-b1 | mgmt | 41.872 | 44.873 | 29 | 21 |
| switch-b2 | ether1 | 41.871 | 44.872 | 30 | 24 |
| switch-b2 | ether2 | 41.871 | 44.872 | 8 | 66 |
| switch-b2 | ether3 | 41.871 | 44.872 | 2 | 3 |
| switch-b2 | ether4 | 41.871 | 44.872 | 3 | 3 |
| switch-b2 | host1 | 41.871 | 44.872 | 3 | 3 |
| switch-b2 | inter-pair | 41.871 | 44.872 | 2 | 3 |
| switch-b2 | mgmt | 41.871 | 44.872 | 29 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.00199 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00117 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.132 | 3.869 | 80 | 155 |
| host1 | eth2 | -0.132 | 3.869 | 4 | 7 |
| host2 | eth1 | -0.131 | 3.871 | 156 | 80 |
| host2 | eth2 | -0.131 | 3.871 | 4 | 8 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.869 | 7.869 | 82 | 160 |
| host1 | eth2 | 3.869 | 7.869 | 4 | 4 |
| host2 | eth1 | 3.871 | 7.873 | 159 | 81 |
| host2 | eth2 | 3.871 | 7.873 | 4 | 4 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.869 | 41.877 | 685 | 1347 |
| host1 | eth2 | 7.869 | 41.877 | 33 | 40 |
| host2 | eth1 | 7.873 | 41.879 | 1341 | 694 |
| host2 | eth2 | 7.873 | 41.879 | 34 | 41 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.877 | 44.878 | 61 | 124 |
| host1 | eth2 | 41.877 | 44.878 | 3 | 3 |
| host2 | eth1 | 41.879 | 44.880 | 119 | 65 |
| host2 | eth2 | 41.879 | 44.880 | 3 | 3 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 450 frames at one every 100 ms, 0 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 451 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.790137 to 47.4012 s, switch-a2 -0.745995 to 47.45 s, switch-b1 -0.707984 to 47.4796 s, switch-b2 -0.673958 to 47.52 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.644 | test | reboot-a-secondary started in lab two-pair-rstp-strict-min-links-1 |
| -0.817 | state | lab state before the test, try 1: pass |
| -0.790 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.746 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.708 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.674 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.671 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.147 | state | check before the steps: pass |
| -0.147 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.147 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.147 | state | All four switches run RSTP. pass |
| -0.147 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.147 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.147 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.147 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.147 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.147 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.134 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.133 | state | watching host bonds on host1, host2 |
| -0.133 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.132 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.132 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.132 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bc:8f:03 |
| -0.132 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bc:8f:03 |
| -0.131 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:58:03 |
| -0.131 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:58:03 |
| -0.112 | capture | started at host1:bond0 |
| -0.111 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.786 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.786 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.786 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 0.787 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.787 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.792 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.792 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.792 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.792 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.792 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.371 | quiet window | clean |
| 4.371 | step | Baseline |
| 4.784 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.784 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.784 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.784 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.784 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.784 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.784 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.784 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.784 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.784 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.372 | step | Reboot switch-a2 |
| 8.476 | reboot | dispatching the reboot to switch-a2 |
| 8.510 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.510 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.512 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.512 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.512 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.513 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.513 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.513 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.513 | switch-a2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.513 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.524 | reboot | switch-a2 command returned: accepted |
| 8.786 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.787 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.787 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.787 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.787 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.868 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.868 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 10.784 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.785 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.785 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 10.785 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.785 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.847 | switch-b2 log | interface,info inter-pair link down |
| 11.848 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 11.848 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 11.873 | host2 eth2 | eligible yes → no; between 10.873 and 11.923 s |
| 12.784 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.784 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.784 | switch-b2 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.784 | switch-b2 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 12.784 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 12.784 | switch-b2 log | bridge,stp ether2:0  becomes Root |
| 12.785 | switch-b2 log | bridge,stp,debug ether2:0  role transition ROOT\_AGREED |
| 12.785 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.786 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.786 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.786 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.786 | switch-b2 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.786 | switch-b2 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 14.874 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:97:58:03 → 00:00:00:00:00:00; between 13.874 and 14.925 s |
| 14.877 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.875 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:b6:56:03; between 14.874 and 15.923 s |
| 16.512 | switch-a2 log | bridge,stp host2:0  becomes Designated |
| 16.512 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.512 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 16.512 | switch-a2 log | bridge,stp host2:0  learning |
| 16.512 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 16.512 | switch-a2 log | bridge,stp host2:0  forwarding |
| 16.512 | switch-a2 log | interface,info lo link up |
| 16.512 | switch-a2 log | interface,info mgmt link up |
| 16.512 | switch-a2 log | interface,info host2 link up |
| 16.784 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.784 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.784 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 16.785 | switch-b2 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.785 | switch-b2 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 18.006 | switch-b2 log | interface,info inter-pair link up |
| 18.009 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 18.009 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 18.009 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 18.784 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.784 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.784 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.784 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.784 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.784 | switch-b2 log | bridge,stp inter-pair:0  becomes Alternate |
| 18.784 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ALTERNATE\_AGREED |
| 19.318 | recovery | full lab state after reboot of switch-a2: fail |
| 20.786 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.786 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.786 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.786 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.786 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.786 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ALTERNATE\_PORT |
| 21.116 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.226 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 22.226 | switch-b2 log | bridge,stp ether2:0  becomes Designated |
| 22.226 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 22.226 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 22.226 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.226 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 22.226 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 22.226 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 22.227 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 22.227 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 22.229 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 22.229 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 22.229 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 22.229 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 22.229 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 22.229 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 22.229 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 22.720 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.720 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.720 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 22.790 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.790 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.791 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.791 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.791 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.506 | switch-a2 log | bridge,stp ether2:0  learning |
| 23.507 | switch-a1 log | bridge,stp ether2:0  learning |
| 23.508 | switch-a2 log | bridge,stp ether2:0  forwarding |
| 23.508 | switch-a2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.508 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.509 | switch-a1 log | bridge,stp ether2:0  forwarding |
| 23.511 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.511 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.511 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.511 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.513 | switch-a2 log | interface,info inter-pair link up |
| 23.518 | switch-a2 log | interface,info host2 link down |
| 23.520 | switch-a2 log | bridge,stp inter-pair:0  becomes Designated |
| 23.520 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.520 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.520 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.521 | switch-a2 log | interface,info host2 link up |
| 23.521 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.522 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.522 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 23.522 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.522 | switch-a2 log | bridge,stp inter-pair:0  forwarding |
| 23.522 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.523 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.526 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.529 | switch-a2 log | bridge,stp host2:0  becomes Designated |
| 23.529 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.530 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.530 | switch-a2 log | bridge,stp host2:0  learning |
| 23.530 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.530 | switch-a2 log | bridge,stp host2:0  forwarding |
| 23.598 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 23.717 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.718 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.718 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.718 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.718 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.718 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.718 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.718 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.718 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.718 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.718 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.718 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.718 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.718 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.718 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.718 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.869 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.877 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:b6:56:03 → 52:54:00:97:58:03; between 22.876 and 23.941 s |
| 23.952 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.718 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 24.789 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.789 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.789 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.789 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.789 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.789 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.789 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 24.877 | host2 eth2 | eligible no → yes; between 23.876 and 24.931 s |
| 25.218 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.218 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.788 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.788 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.376 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.376 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.722 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.740 | recovery | full lab state after reboot of switch-a2: pass |
| 26.787 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.788 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.788 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 26.788 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.788 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.787 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.787 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.787 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.787 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.787 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.786 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.786 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.786 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.786 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.786 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.786 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.787 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.787 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.787 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.787 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.787 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.787 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.787 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.787 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.787 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.787 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.787 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.787 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.787 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.787 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.788 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.788 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.788 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.788 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.788 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.787 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.787 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.787 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.787 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.787 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.740 | step | Reboot recovery |
| 42.787 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.787 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.787 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.788 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.788 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.788 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.788 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.788 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.788 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.788 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.741 | state | MLAG-state sampling stopped |
| 45.741 | state | host-bond sampling stopped |
| 45.741 | steps | last step ended |
| 46.789 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.789 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.789 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.789 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.789 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.851 | state | check after the steps: pass |
| 46.851 | state | All four switches run RouterOS 7.26rc4. pass |
| 46.851 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.851 | state | All four switches run RSTP. pass |
| 46.851 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 46.851 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 46.851 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.851 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 46.851 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.851 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.851 | streams | measurement ended; captures wait for final replies |
| 47.366 | stopped | captures and streams stopped |
| 47.401 | switch-a1 log | script,info networka reboot-a-secondary end |
| 47.450 | switch-a2 log | script,info networka reboot-a-secondary end |
| 47.480 | switch-b1 log | script,info networka reboot-a-secondary end |
| 47.520 | switch-b2 log | script,info networka reboot-a-secondary end |
| 47.527 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
