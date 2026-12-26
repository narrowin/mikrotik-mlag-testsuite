# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208033 s | pass |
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

- Uptime before dispatch was 269 s. The switch reported 6 s at +9.23681 s.
- Full lab state was pass at +18.5687 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 232 frames (116 from 52:54:00:55:aa:01, 116 from 52:54:00:6b:6e:01), most in 10 s: 60, from 14.5191 s (Reboot switch-b2), most in 1 s: 16 · pass.
- switch-a2:eth1 · 232 frames (116 from 52:54:00:55:aa:01, 116 from 52:54:00:6b:6e:01), most in 10 s: 60, from 14.5191 s (Reboot switch-b2), most in 1 s: 16 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 209 frames (102 from 52:54:00:52:de:01, 107 from 52:54:00:95:ac:01), most in 10 s: 82, from 22.7702 s (Reboot switch-b2), most in 1 s: 40 · pass.
- switch-b2:eth1 · 209 frames (102 from 52:54:00:52:de:01, 107 from 52:54:00:95:ac:01), most in 10 s: 82, from 22.7702 s (Reboot switch-b2), most in 1 s: 40 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 0 unreachable, longest interval 1.00014 s.
- switch-a2 · 46 samples, 0 unreachable, longest interval 1.00038 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00222 s.
- switch-b2 · 41 samples, 2 unreachable, longest interval 5.00751 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.879 s; first unreachable sample: switch-b2 at 8.880 s; traffic back: host1-to-host2 at 23.708 s, host2-to-host1 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.123 | 2.877 | 50 | 39 |
| switch-a1 | ether2 | -0.123 | 2.877 | 8 | 8 |
| switch-a1 | ether3 | -0.123 | 2.877 | 56 | 55 |
| switch-a1 | ether4 | -0.123 | 2.877 | 55 | 55 |
| switch-a1 | host2 | -0.123 | 2.877 | 55 | 55 |
| switch-a1 | inter-pair | -0.123 | 2.877 | 56 | 55 |
| switch-a1 | mgmt | -0.123 | 2.877 | 50 | 39 |
| switch-a2 | ether1 | -0.123 | 2.877 | 66 | 53 |
| switch-a2 | ether2 | -0.123 | 2.877 | 8 | 8 |
| switch-a2 | ether3 | -0.123 | 2.877 | 3 | 2 |
| switch-a2 | ether4 | -0.123 | 2.877 | 3 | 3 |
| switch-a2 | host2 | -0.123 | 2.877 | 3 | 3 |
| switch-a2 | inter-pair | -0.123 | 2.877 | 3 | 2 |
| switch-a2 | mgmt | -0.123 | 2.877 | 65 | 52 |
| switch-b1 | ether1 | -0.123 | 2.878 | 63 | 46 |
| switch-b1 | ether2 | -0.123 | 2.878 | 9 | 9 |
| switch-b1 | ether3 | -0.123 | 2.878 | 53 | 55 |
| switch-b1 | ether4 | -0.123 | 2.878 | 53 | 52 |
| switch-b1 | host1 | -0.123 | 2.878 | 53 | 52 |
| switch-b1 | inter-pair | -0.123 | 2.878 | 53 | 55 |
| switch-b1 | mgmt | -0.123 | 2.878 | 63 | 46 |
| switch-b2 | ether1 | -0.122 | 2.878 | 101 | 79 |
| switch-b2 | ether2 | -0.122 | 2.878 | 9 | 9 |
| switch-b2 | ether3 | -0.122 | 2.878 | 3 | 3 |
| switch-b2 | ether4 | -0.122 | 2.878 | 3 | 3 |
| switch-b2 | host1 | -0.122 | 2.878 | 3 | 3 |
| switch-b2 | inter-pair | -0.122 | 2.878 | 3 | 3 |
| switch-b2 | mgmt | -0.122 | 2.878 | 101 | 79 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.877 | 6.877 | 31 | 27 |
| switch-a1 | ether2 | 2.877 | 6.877 | 10 | 10 |
| switch-a1 | ether3 | 2.877 | 6.877 | 82 | 80 |
| switch-a1 | ether4 | 2.877 | 6.877 | 80 | 80 |
| switch-a1 | host2 | 2.877 | 6.877 | 80 | 80 |
| switch-a1 | inter-pair | 2.877 | 6.877 | 82 | 80 |
| switch-a1 | mgmt | 2.877 | 6.877 | 31 | 27 |
| switch-a2 | ether1 | 2.877 | 6.878 | 30 | 29 |
| switch-a2 | ether2 | 2.877 | 6.878 | 10 | 10 |
| switch-a2 | ether3 | 2.877 | 6.878 | 3 | 4 |
| switch-a2 | ether4 | 2.877 | 6.878 | 3 | 3 |
| switch-a2 | host2 | 2.877 | 6.878 | 3 | 3 |
| switch-a2 | inter-pair | 2.877 | 6.878 | 3 | 4 |
| switch-a2 | mgmt | 2.877 | 6.878 | 30 | 28 |
| switch-b1 | ether1 | 2.878 | 6.878 | 34 | 27 |
| switch-b1 | ether2 | 2.878 | 6.878 | 10 | 10 |
| switch-b1 | ether3 | 2.878 | 6.878 | 81 | 82 |
| switch-b1 | ether4 | 2.878 | 6.878 | 81 | 81 |
| switch-b1 | host1 | 2.878 | 6.878 | 81 | 81 |
| switch-b1 | inter-pair | 2.878 | 6.878 | 81 | 82 |
| switch-b1 | mgmt | 2.878 | 6.878 | 34 | 27 |
| switch-b2 | ether1 | 2.878 | 6.879 | 31 | 26 |
| switch-b2 | ether2 | 2.878 | 6.879 | 10 | 10 |
| switch-b2 | ether3 | 2.878 | 6.879 | 4 | 4 |
| switch-b2 | ether4 | 2.878 | 6.879 | 4 | 4 |
| switch-b2 | host1 | 2.878 | 6.879 | 4 | 4 |
| switch-b2 | inter-pair | 2.878 | 6.879 | 4 | 4 |
| switch-b2 | mgmt | 2.878 | 6.879 | 31 | 26 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.877 | 41.881 | 414 | 332 |
| switch-a1 | ether2 | 6.877 | 41.881 | 95 | 95 |
| switch-a1 | ether3 | 6.877 | 41.881 | 727 | 713 |
| switch-a1 | ether4 | 6.877 | 41.881 | 713 | 707 |
| switch-a1 | host2 | 6.877 | 41.881 | 713 | 707 |
| switch-a1 | inter-pair | 6.877 | 41.881 | 727 | 713 |
| switch-a1 | lo | 6.877 | 41.881 | 1 | 1 |
| switch-a1 | mgmt | 6.877 | 41.881 | 415 | 331 |
| switch-a2 | ether1 | 6.878 | 41.881 | 399 | 323 |
| switch-a2 | ether2 | 6.878 | 41.881 | 95 | 95 |
| switch-a2 | ether3 | 6.878 | 41.881 | 37 | 35 |
| switch-a2 | ether4 | 6.878 | 41.881 | 41 | 34 |
| switch-a2 | host2 | 6.878 | 41.881 | 41 | 34 |
| switch-a2 | inter-pair | 6.878 | 41.881 | 37 | 35 |
| switch-a2 | lo | 6.878 | 41.881 | 1 | 1 |
| switch-a2 | mgmt | 6.878 | 41.881 | 400 | 322 |
| switch-b1 | ether1 | 6.878 | 41.886 | 434 | 327 |
| switch-b1 | ether2 | 6.878 | 41.886 | 77 | 82 |
| switch-b1 | ether3 | 6.878 | 41.886 | 712 | 727 |
| switch-b1 | ether4 | 6.878 | 41.886 | 714 | 707 |
| switch-b1 | bridge | 6.878 | 41.886 | 4 | 0 |
| switch-b1 | host1 | 6.878 | 41.886 | 714 | 707 |
| switch-b1 | inter-pair | 6.878 | 41.886 | 712 | 727 |
| switch-b1 | lo | 6.878 | 41.886 | 1 | 1 |
| switch-b1 | mgmt | 6.878 | 41.886 | 435 | 326 |
| switch-b2 | ether1 | 6.879 | 42.128 | 500 | 353 |
| switch-b2 | ether2 | 6.879 | 42.128 | 75 | 74 |
| switch-b2 | ether3 | 6.879 | 42.128 | 30 | 31 |
| switch-b2 | ether4 | 6.879 | 42.128 | 33 | 28 |
| switch-b2 | bridge | 6.879 | 42.128 | 10 | 0 |
| switch-b2 | host1 | 6.879 | 42.128 | 33 | 28 |
| switch-b2 | inter-pair | 6.879 | 42.128 | 30 | 31 |
| switch-b2 | lo | 6.879 | 42.128 | 1 | 1 |
| switch-b2 | mgmt | 6.879 | 42.128 | 475 | 332 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.881 | 44.881 | 26 | 23 |
| switch-a1 | ether2 | 41.881 | 44.881 | 6 | 6 |
| switch-a1 | ether3 | 41.881 | 44.881 | 62 | 61 |
| switch-a1 | ether4 | 41.881 | 44.881 | 61 | 60 |
| switch-a1 | host2 | 41.881 | 44.881 | 61 | 60 |
| switch-a1 | inter-pair | 41.881 | 44.881 | 62 | 61 |
| switch-a1 | mgmt | 41.881 | 44.881 | 26 | 23 |
| switch-a2 | ether1 | 41.881 | 44.882 | 24 | 22 |
| switch-a2 | ether2 | 41.881 | 44.882 | 4 | 4 |
| switch-a2 | ether3 | 41.881 | 44.882 | 3 | 3 |
| switch-a2 | ether4 | 41.881 | 44.882 | 3 | 3 |
| switch-a2 | host2 | 41.881 | 44.882 | 3 | 3 |
| switch-a2 | inter-pair | 41.881 | 44.882 | 3 | 3 |
| switch-a2 | mgmt | 41.881 | 44.882 | 24 | 22 |
| switch-b1 | ether1 | 41.886 | 44.886 | 28 | 20 |
| switch-b1 | ether2 | 41.886 | 44.886 | 9 | 9 |
| switch-b1 | ether3 | 41.886 | 44.886 | 60 | 62 |
| switch-b1 | ether4 | 41.886 | 44.886 | 60 | 61 |
| switch-b1 | host1 | 41.886 | 44.886 | 60 | 61 |
| switch-b1 | inter-pair | 41.886 | 44.886 | 60 | 62 |
| switch-b1 | mgmt | 41.886 | 44.886 | 28 | 20 |
| switch-b2 | ether1 | 42.128 | 45.128 | 26 | 20 |
| switch-b2 | ether2 | 42.128 | 45.128 | 13 | 8 |
| switch-b2 | ether3 | 42.128 | 45.128 | 8 | 3 |
| switch-b2 | ether4 | 42.128 | 45.128 | 8 | 3 |
| switch-b2 | host1 | 42.128 | 45.128 | 8 | 3 |
| switch-b2 | inter-pair | 42.128 | 45.128 | 8 | 3 |
| switch-b2 | lo | 42.128 | 45.128 | 1 | 1 |
| switch-b2 | mgmt | 42.128 | 45.128 | 28 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.00248 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00354 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.121 | 2.880 | 61 | 60 |
| host1 | eth2 | -0.121 | 2.880 | 3 | 3 |
| host2 | eth1 | -0.121 | 2.879 | 61 | 61 |
| host2 | eth2 | -0.121 | 2.879 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.880 | 6.883 | 80 | 80 |
| host1 | eth2 | 2.880 | 6.883 | 4 | 4 |
| host2 | eth1 | 2.879 | 6.880 | 80 | 80 |
| host2 | eth2 | 2.879 | 6.880 | 4 | 4 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.883 | 41.889 | 707 | 715 |
| host1 | eth2 | 6.883 | 41.889 | 35 | 38 |
| host2 | eth1 | 6.880 | 41.890 | 707 | 714 |
| host2 | eth2 | 6.880 | 41.890 | 33 | 40 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.889 | 44.889 | 61 | 61 |
| host1 | eth2 | 41.889 | 44.889 | 3 | 2 |
| host2 | eth1 | 41.890 | 44.890 | 61 | 60 |
| host2 | eth2 | 41.890 | 44.890 | 3 | 3 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.672588 to 47.0792 s, switch-a2 -0.633543 to 47.1091 s, switch-b1 -0.601995 to 47.1508 s, switch-b2 -0.565661 to 47.188 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.413 | test | reboot-b-secondary started in lab two-pair-rstp |
| -0.711 | state | lab state before the test, try 1: pass |
| -0.673 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.634 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.602 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.566 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.564 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.368 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.368 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.368 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.367 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.367 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.124 | state | All four switches run RSTP. pass |
| -0.124 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.124 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.124 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.124 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.124 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | watching host bonds on host1, host2 |
| -0.123 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.123 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:6b:6e:03 |
| -0.121 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:6b:6e:03 |
| -0.121 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:52:de:03 |
| -0.121 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:52:de:03 |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.634 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.634 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.634 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 1.635 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.635 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.633 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.634 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.634 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.634 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.634 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.845 | quiet window | clean |
| 3.845 | step | Baseline |
| 5.633 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.634 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.634 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 5.634 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.634 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.634 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.634 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.634 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.634 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.634 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.845 | step | Reboot switch-b2 |
| 7.931 | reboot | dispatching the reboot to switch-b2 |
| 7.971 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.971 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.973 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.973 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 7.974 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.974 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 7.975 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 7.975 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.975 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 7.975 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.975 | reboot | switch-b2 command returned: accepted |
| 8.879 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.880 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 9.630 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.631 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.631 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.634 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.634 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.634 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.883 | host1 eth2 | eligible yes → no; between 10.883 and 11.939 s |
| 13.635 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.635 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.635 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.884 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:52:de:03 → 00:00:00:00:00:00; between 13.883 and 14.938 s |
| 14.887 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.066 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.066 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 15.066 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.066 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 15.628 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.628 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.628 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.884 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:95:ac:03; between 14.883 and 15.950 s |
| 16.068 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 16.068 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 16.068 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 16.068 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.068 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 16.068 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 16.068 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 16.068 | switch-b2 log | bridge,stp host1:0  learning |
| 16.068 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 16.068 | switch-b2 log | bridge,stp host1:0  forwarding |
| 16.068 | switch-b2 log | interface,info lo link up |
| 16.068 | switch-b2 log | interface,info mgmt link up |
| 16.068 | switch-b2 log | interface,info inter-pair link up |
| 16.068 | switch-b2 log | interface,info host1 link up |
| 16.991 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.991 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.991 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 16.991 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.991 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 17.628 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.629 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.629 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 17.992 | switch-b2 log | bridge,stp,debug inter-pair becomes edge port |
| 17.992 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 17.992 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 17.992 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 17.992 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 18.992 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.378 | recovery | full lab state after reboot of switch-b2: fail |
| 19.636 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.636 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.636 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.771 | switch-b2 log | bridge,warning "bridge" peer link down |
| 20.994 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.646 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.646 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.646 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.978 | switch-b1 log | bridge,stp ether2:0  learning |
| 22.978 | switch-b2 log | bridge,stp ether2:0  learning |
| 22.978 | switch-b2 log | bridge,stp ether2:0  forwarding |
| 22.978 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 22.978 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 22.978 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.980 | switch-b1 log | bridge,stp ether2:0  forwarding |
| 22.982 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 22.982 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 22.982 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 22.982 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 22.983 | switch-b2 log | interface,info inter-pair link down |
| 22.983 | switch-b2 log | interface,info inter-pair link up |
| 22.988 | switch-b2 log | interface,info host1 link down |
| 22.990 | switch-b2 log | interface,info host1 link up |
| 22.990 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 22.991 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 22.991 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 22.997 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 22.997 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 22.997 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 22.997 | switch-b2 log | bridge,stp host1:0  learning |
| 22.997 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 22.998 | switch-b2 log | bridge,stp host1:0  forwarding |
| 23.126 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.572 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.573 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.573 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.573 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.573 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.573 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.573 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.573 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.573 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.573 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.573 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.573 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.573 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.655 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.655 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.655 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.655 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.655 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.656 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.656 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.656 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 23.656 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.656 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.656 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 23.656 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 23.656 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 23.656 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 23.656 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 23.656 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 23.656 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 23.656 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 23.656 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.656 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.659 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.708 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 23.881 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.887 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:95:ac:03 → 52:54:00:52:de:03; between 22.887 and 23.942 s |
| 24.577 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.578 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.578 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.578 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.578 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.578 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.578 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 24.991 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.579 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.579 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.654 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.654 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.654 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.654 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.654 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.654 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.654 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.724 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.724 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.988 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.500 | recovery | full lab state after reboot of switch-b2: pass |
| 27.656 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.656 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.656 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 27.656 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.656 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.656 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.656 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.656 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.656 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.656 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.656 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.656 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.656 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.656 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.656 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.666 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.666 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.666 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.667 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.667 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.666 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.667 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.667 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.667 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.667 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.667 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.667 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.667 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.667 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.667 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.668 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.669 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.669 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.669 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.669 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.668 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.668 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.668 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.669 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.669 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.500 | step | Reboot recovery |
| 43.667 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.667 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.667 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.668 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.668 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.502 | state | MLAG-state sampling stopped |
| 45.502 | state | host-bond sampling stopped |
| 45.502 | steps | last step ended |
| 45.676 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.676 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.676 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.677 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.677 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.540 | state | check after the steps: pass |
| 46.540 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.540 | state | All four switches run RSTP. pass |
| 46.540 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 46.540 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 46.540 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 46.540 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.540 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.540 | streams | measurement ended; captures wait for final replies |
| 47.055 | stopped | captures and streams stopped |
| 47.079 | switch-a1 log | script,info networka reboot-b-secondary end |
| 47.109 | switch-a2 log | script,info networka reboot-b-secondary end |
| 47.151 | switch-b1 log | script,info networka reboot-b-secondary end |
| 47.188 | switch-b2 log | script,info networka reboot-b-secondary end |
| 47.192 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
