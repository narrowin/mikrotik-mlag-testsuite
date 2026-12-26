# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 79 at one ping every 100 ms | 5.51102 to 5.72002 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 79 at one ping every 100 ms | 5.51201 to 5.72001 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 231 s. The switch reported 5 s at +8.16987 s.
- Full lab state was pass at +17.9622 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 230 frames (115 from 52:54:00:97:58:01, 115 from 52:54:00:b6:56:01), most in 10 s: 63, from 15.792 s (Reboot switch-b1), most in 1 s: 18 · pass.
- switch-a2:eth1 · 230 frames (115 from 52:54:00:97:58:01, 115 from 52:54:00:b6:56:01), most in 10 s: 63, from 15.792 s (Reboot switch-b1), most in 1 s: 18 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 206 frames (101 from 52:54:00:67:74:01, 105 from 52:54:00:bc:8f:01), most in 10 s: 79, from 22.5074 s (Reboot switch-b1), most in 1 s: 37 · pass.
- switch-b2:eth1 · 206 frames (101 from 52:54:00:67:74:01, 105 from 52:54:00:bc:8f:01), most in 10 s: 79, from 22.5074 s (Reboot switch-b1), most in 1 s: 37 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 46 samples, 0 unreachable, longest interval 1.00016 s.
- switch-b1 · 41 samples, 2 unreachable, longest interval 5.00754 s.
- switch-b2 · 46 samples, 0 unreachable, longest interval 1.00168 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.878 s; first unreachable sample: switch-b1 at 8.877 s; traffic back: host1-to-host2 at 22.973 s, host2-to-host1 at 22.973 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.125 | 2.875 | 103 | 82 |
| switch-a1 | ether2 | -0.125 | 2.875 | 8 | 10 |
| switch-a1 | ether3 | -0.125 | 2.875 | 46 | 45 |
| switch-a1 | ether4 | -0.125 | 2.875 | 45 | 45 |
| switch-a1 | host2 | -0.125 | 2.875 | 45 | 45 |
| switch-a1 | inter-pair | -0.125 | 2.875 | 46 | 45 |
| switch-a1 | mgmt | -0.125 | 2.875 | 103 | 82 |
| switch-a2 | ether1 | -0.125 | 2.875 | 40 | 35 |
| switch-a2 | ether2 | -0.125 | 2.875 | 9 | 8 |
| switch-a2 | ether3 | -0.125 | 2.875 | 3 | 2 |
| switch-a2 | ether4 | -0.125 | 2.875 | 3 | 3 |
| switch-a2 | host2 | -0.125 | 2.875 | 3 | 3 |
| switch-a2 | inter-pair | -0.125 | 2.875 | 3 | 2 |
| switch-a2 | mgmt | -0.125 | 2.875 | 40 | 35 |
| switch-b1 | ether1 | -0.125 | 2.876 | 57 | 48 |
| switch-b1 | ether2 | -0.125 | 2.876 | 7 | 7 |
| switch-b1 | ether3 | -0.125 | 2.876 | 53 | 53 |
| switch-b1 | ether4 | -0.125 | 2.876 | 53 | 53 |
| switch-b1 | host1 | -0.125 | 2.876 | 53 | 53 |
| switch-b1 | inter-pair | -0.125 | 2.876 | 53 | 53 |
| switch-b1 | mgmt | -0.125 | 2.876 | 57 | 48 |
| switch-b2 | ether1 | -0.124 | 2.876 | 58 | 48 |
| switch-b2 | ether2 | -0.124 | 2.876 | 7 | 7 |
| switch-b2 | ether3 | -0.124 | 2.876 | 3 | 3 |
| switch-b2 | ether4 | -0.124 | 2.876 | 3 | 3 |
| switch-b2 | host1 | -0.124 | 2.876 | 3 | 3 |
| switch-b2 | inter-pair | -0.124 | 2.876 | 3 | 3 |
| switch-b2 | mgmt | -0.124 | 2.876 | 58 | 48 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 2.875 | 6.875 | 34 | 31 |
| switch-a1 | ether2 | 2.875 | 6.875 | 10 | 14 |
| switch-a1 | ether3 | 2.875 | 6.875 | 82 | 79 |
| switch-a1 | ether4 | 2.875 | 6.875 | 80 | 79 |
| switch-a1 | host2 | 2.875 | 6.875 | 80 | 79 |
| switch-a1 | inter-pair | 2.875 | 6.875 | 82 | 79 |
| switch-a1 | mgmt | 2.875 | 6.875 | 34 | 31 |
| switch-a2 | ether1 | 2.875 | 6.876 | 31 | 31 |
| switch-a2 | ether2 | 2.875 | 6.876 | 14 | 10 |
| switch-a2 | ether3 | 2.875 | 6.876 | 3 | 9 |
| switch-a2 | ether4 | 2.875 | 6.876 | 7 | 3 |
| switch-a2 | host2 | 2.875 | 6.876 | 7 | 3 |
| switch-a2 | inter-pair | 2.875 | 6.876 | 3 | 9 |
| switch-a2 | mgmt | 2.875 | 6.876 | 31 | 31 |
| switch-b1 | ether1 | 2.876 | 6.876 | 34 | 29 |
| switch-b1 | ether2 | 2.876 | 6.876 | 11 | 16 |
| switch-b1 | ether3 | 2.876 | 6.876 | 81 | 84 |
| switch-b1 | ether4 | 2.876 | 6.876 | 81 | 82 |
| switch-b1 | host1 | 2.876 | 6.876 | 81 | 82 |
| switch-b1 | inter-pair | 2.876 | 6.876 | 81 | 84 |
| switch-b1 | mgmt | 2.876 | 6.876 | 34 | 29 |
| switch-b2 | ether1 | 2.876 | 6.878 | 35 | 31 |
| switch-b2 | ether2 | 2.876 | 6.878 | 16 | 11 |
| switch-b2 | ether3 | 2.876 | 6.878 | 9 | 3 |
| switch-b2 | ether4 | 2.876 | 6.878 | 9 | 3 |
| switch-b2 | host1 | 2.876 | 6.878 | 9 | 3 |
| switch-b2 | inter-pair | 2.876 | 6.878 | 9 | 3 |
| switch-b2 | lo | 2.876 | 6.878 | 1 | 1 |
| switch-b2 | mgmt | 2.876 | 6.878 | 37 | 33 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 6.875 | 41.878 | 471 | 348 |
| switch-a1 | ether2 | 6.875 | 41.878 | 226 | 98 |
| switch-a1 | ether3 | 6.875 | 41.878 | 482 | 428 |
| switch-a1 | ether4 | 6.875 | 41.878 | 428 | 630 |
| switch-a1 | host2 | 6.875 | 41.878 | 428 | 630 |
| switch-a1 | inter-pair | 6.875 | 41.878 | 482 | 428 |
| switch-a1 | lo | 6.875 | 41.878 | 1 | 1 |
| switch-a1 | mgmt | 6.875 | 41.878 | 471 | 346 |
| switch-a2 | ether1 | 6.876 | 41.879 | 445 | 359 |
| switch-a2 | ether2 | 6.876 | 41.879 | 98 | 226 |
| switch-a2 | ether3 | 6.876 | 41.879 | 163 | 170 |
| switch-a2 | ether4 | 6.876 | 41.879 | 170 | 34 |
| switch-a2 | host2 | 6.876 | 41.879 | 170 | 34 |
| switch-a2 | inter-pair | 6.876 | 41.879 | 163 | 170 |
| switch-a2 | lo | 6.876 | 41.879 | 1 | 1 |
| switch-a2 | mgmt | 6.876 | 41.879 | 446 | 358 |
| switch-b1 | ether1 | 6.876 | 41.105 | 517 | 374 |
| switch-b1 | ether2 | 6.876 | 41.105 | 78 | 69 |
| switch-b1 | ether3 | 6.876 | 41.105 | 392 | 417 |
| switch-b1 | ether4 | 6.876 | 41.105 | 393 | 439 |
| switch-b1 | bridge | 6.876 | 41.105 | 10 | 0 |
| switch-b1 | host1 | 6.876 | 41.105 | 393 | 439 |
| switch-b1 | inter-pair | 6.876 | 41.105 | 392 | 417 |
| switch-b1 | lo | 6.876 | 41.105 | 1 | 1 |
| switch-b1 | mgmt | 6.876 | 41.105 | 491 | 354 |
| switch-b2 | ether1 | 6.878 | 41.886 | 469 | 365 |
| switch-b2 | ether2 | 6.878 | 41.886 | 75 | 88 |
| switch-b2 | ether3 | 6.878 | 41.886 | 170 | 163 |
| switch-b2 | ether4 | 6.878 | 41.886 | 165 | 163 |
| switch-b2 | bridge | 6.878 | 41.886 | 4 | 0 |
| switch-b2 | host1 | 6.878 | 41.886 | 165 | 163 |
| switch-b2 | inter-pair | 6.878 | 41.886 | 170 | 163 |
| switch-b2 | lo | 6.878 | 41.886 | 1 | 1 |
| switch-b2 | mgmt | 6.878 | 41.886 | 470 | 364 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.878 | 44.879 | 26 | 23 |
| switch-a1 | ether2 | 41.878 | 44.879 | 6 | 6 |
| switch-a1 | ether3 | 41.878 | 44.879 | 62 | 61 |
| switch-a1 | ether4 | 41.878 | 44.879 | 61 | 61 |
| switch-a1 | host2 | 41.878 | 44.879 | 61 | 61 |
| switch-a1 | inter-pair | 41.878 | 44.879 | 62 | 61 |
| switch-a1 | mgmt | 41.878 | 44.879 | 26 | 23 |
| switch-a2 | ether1 | 41.879 | 44.879 | 27 | 23 |
| switch-a2 | ether2 | 41.879 | 44.879 | 6 | 10 |
| switch-a2 | ether3 | 41.879 | 44.879 | 3 | 3 |
| switch-a2 | ether4 | 41.879 | 44.879 | 3 | 3 |
| switch-a2 | host2 | 41.879 | 44.879 | 3 | 3 |
| switch-a2 | inter-pair | 41.879 | 44.879 | 3 | 3 |
| switch-a2 | mgmt | 41.879 | 44.879 | 27 | 23 |
| switch-b1 | ether1 | 41.105 | 44.105 | 29 | 24 |
| switch-b1 | ether2 | 41.105 | 44.105 | 9 | 9 |
| switch-b1 | ether3 | 41.105 | 44.105 | 61 | 63 |
| switch-b1 | ether4 | 41.105 | 44.105 | 61 | 61 |
| switch-b1 | host1 | 41.105 | 44.105 | 61 | 61 |
| switch-b1 | inter-pair | 41.105 | 44.105 | 61 | 63 |
| switch-b1 | mgmt | 41.105 | 44.105 | 29 | 24 |
| switch-b2 | ether1 | 41.886 | 44.886 | 29 | 22 |
| switch-b2 | ether2 | 41.886 | 44.886 | 8 | 8 |
| switch-b2 | ether3 | 41.886 | 44.886 | 3 | 3 |
| switch-b2 | ether4 | 41.886 | 44.886 | 2 | 3 |
| switch-b2 | host1 | 41.886 | 44.886 | 2 | 3 |
| switch-b2 | inter-pair | 41.886 | 44.886 | 3 | 3 |
| switch-b2 | mgmt | 41.886 | 44.886 | 29 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.0019 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00163 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.124 | 2.877 | 61 | 61 |
| host1 | eth2 | -0.124 | 2.877 | 3 | 3 |
| host2 | eth1 | -0.123 | 2.878 | 61 | 61 |
| host2 | eth2 | -0.123 | 2.878 | 3 | 3 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.877 | 6.877 | 79 | 80 |
| host1 | eth2 | 2.877 | 6.877 | 4 | 9 |
| host2 | eth1 | 2.878 | 6.878 | 80 | 79 |
| host2 | eth2 | 2.878 | 6.878 | 4 | 8 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.877 | 41.883 | 501 | 429 |
| host1 | eth2 | 6.877 | 41.883 | 162 | 165 |
| host2 | eth1 | 6.878 | 41.885 | 630 | 429 |
| host2 | eth2 | 6.878 | 41.885 | 33 | 169 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.883 | 44.883 | 61 | 66 |
| host1 | eth2 | 41.883 | 44.883 | 3 | 3 |
| host2 | eth1 | 41.885 | 44.886 | 61 | 65 |
| host2 | eth2 | 41.885 | 44.886 | 3 | 3 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.728039 to 46.5884 s, switch-a2 -0.698533 to 46.6291 s, switch-b1 -0.674092 to 46.6597 s, switch-b2 -0.643074 to 46.6999 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.617 | test | reboot-b-primary started in lab two-pair-rstp-strict-min-links-1 |
| -0.767 | state | lab state before the test, try 1: pass |
| -0.728 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.699 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.674 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.643 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.641 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.126 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.126 | state | All four switches run RSTP. pass |
| -0.126 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.126 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.126 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.126 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.126 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.126 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.126 | state | watching host bonds on host1, host2 |
| -0.125 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bc:8f:03 |
| -0.124 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:bc:8f:03 |
| -0.123 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:58:03 |
| -0.123 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:58:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.070 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.071 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.071 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 1.071 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.071 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.071 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.071 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.071 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.071 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.071 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.860 | quiet window | clean |
| 3.860 | step | Baseline |
| 5.073 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 5.073 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.073 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.071 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.071 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.071 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.071 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.071 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.861 | step | Reboot switch-b1 |
| 7.966 | reboot | dispatching the reboot to switch-b1 |
| 8.005 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.005 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.007 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.007 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.008 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.008 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.008 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.008 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.009 | reboot | switch-b1 command returned: accepted |
| 8.010 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.010 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.213 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, request absent at destination |
| 8.213 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.707 s, reply absent at source, request absent at destination |
| 8.877 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.878 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.072 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.808 | switch-a1 log | interface,info inter-pair link down |
| 10.812 | switch-a1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 10.880 | host1 eth1 | eligible yes → no; between 9.879 and 10.930 s |
| 11.662 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.662 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.662 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 13.662 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.662 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.662 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 13.880 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:bc:8f:03 → 00:00:00:00:00:00; between 12.880 and 13.930 s |
| 14.885 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.663 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.663 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.663 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.777 | switch-b1 log | bridge,stp host1:0  becomes Designated |
| 15.777 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 15.777 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 15.777 | switch-b1 log | bridge,stp host1:0  learning |
| 15.777 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 15.777 | switch-b1 log | bridge,stp host1:0  forwarding |
| 15.777 | switch-b1 log | interface,info lo link up |
| 15.777 | switch-b1 log | interface,info mgmt link up |
| 15.777 | switch-b1 log | interface,info host1 link up |
| 15.880 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:bc:8f:03; between 14.880 and 15.945 s |
| 17.408 | switch-a1 log | interface,info inter-pair link up |
| 17.411 | switch-a1 log | bridge,stp inter-pair:0  becomes Designated |
| 17.411 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 17.411 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 17.411 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.411 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.411 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 17.461 | host2-to-host1 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.512 to 5.72 s, request absent at destination |
| 17.462 | host1-to-host2 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.511 to 5.72 s, request absent at destination |
| 18.558 | recovery | full lab state after reboot of switch-b1: fail |
| 19.071 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.071 | switch-a1 log | bridge,stp,debug inter-pair becomes edge port |
| 20.071 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 20.072 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 20.072 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 20.072 | switch-a1 log | bridge,stp inter-pair:0  forwarding |
| 20.508 | switch-b1 log | bridge,warning "bridge" peer link down |
| 21.071 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.557 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 21.557 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.557 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.557 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.557 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 21.557 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 21.557 | switch-a2 log | bridge,stp inter-pair:0  discarding |
| 21.557 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 21.558 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.558 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 21.558 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 21.558 | switch-a1 log | bridge,stp inter-pair:0  discarding |
| 22.662 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 23.008 | switch-b1 log | bridge,stp ether2:0  learning |
| 23.008 | switch-b2 log | bridge,stp ether2:0  learning |
| 23.009 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.009 | switch-b1 log | bridge,stp ether2:0  forwarding |
| 23.009 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.009 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 23.009 | switch-a2 log | bridge,stp inter-pair:0  discarding |
| 23.009 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.009 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.010 | switch-b2 log | bridge,stp ether2:0  forwarding |
| 23.010 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.010 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.010 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.010 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.010 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.014 | switch-b1 log | interface,info inter-pair link up |
| 23.019 | switch-b1 log | interface,info host1 link down |
| 23.019 | switch-b1 log | interface,info host1 link up |
| 23.023 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.023 | switch-b1 log | bridge,stp inter-pair:0  becomes Designated |
| 23.023 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.023 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.023 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.023 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.024 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.024 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.024 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.024 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.030 | switch-b1 log | bridge,stp host1:0  becomes Designated |
| 23.030 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.030 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.030 | switch-b1 log | bridge,stp host1:0  learning |
| 23.030 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.030 | switch-b1 log | bridge,stp host1:0  forwarding |
| 23.074 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 23.074 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.074 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.074 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.074 | switch-b1 log | bridge,stp inter-pair:0  becomes Root |
| 23.074 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.074 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_PROPOSED |
| 23.074 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.074 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.074 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.074 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 23.075 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 23.075 | switch-b1 log | bridge,stp inter-pair:0  learning |
| 23.075 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 23.075 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 23.075 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 23.075 | switch-b1 log | bridge,stp inter-pair:0  forwarding |
| 23.075 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 23.075 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.075 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.075 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.076 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.076 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.076 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 23.076 | switch-a1 log | bridge,stp inter-pair:0  discarding |
| 23.076 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.076 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 23.076 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.076 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.077 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.077 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.077 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.077 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.077 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.077 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.077 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.077 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 23.077 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.078 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 23.078 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.078 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.078 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_PROPOSED |
| 23.078 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.078 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.078 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.079 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.079 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.079 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.079 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.079 | switch-a2 log | bridge,stp inter-pair:0  forwarding |
| 23.079 | switch-a1 log | bridge,stp inter-pair:0  forwarding |
| 23.079 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.079 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.079 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.079 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.080 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.080 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.080 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.080 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.080 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.103 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.881 | host1 eth1 | eligible no → yes; between 22.881 and 23.935 s |
| 23.882 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.702 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.702 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.702 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.702 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.702 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.702 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.702 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.073 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.073 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.073 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.073 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.073 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.562 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.562 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.662 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.662 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.698 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.698 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.928 | recovery | full lab state after reboot of switch-b1: pass |
| 26.072 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.072 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 27.072 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.072 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.072 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 27.072 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.072 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.074 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.074 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.074 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.074 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.074 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.073 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.073 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.073 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.072 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.073 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.073 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.073 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.073 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.073 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.072 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.073 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.073 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.073 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.073 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.073 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.073 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.074 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.074 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.928 | step | Reboot recovery |
| 43.073 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.073 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.073 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.073 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.073 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.929 | state | MLAG-state sampling stopped |
| 44.940 | state | host-bond sampling stopped |
| 44.940 | steps | last step ended |
| 45.074 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.074 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.074 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.074 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.074 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.043 | state | check after the steps: pass |
| 46.043 | state | All four switches run RouterOS 7.26rc4. pass |
| 46.043 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.043 | state | All four switches run RSTP. pass |
| 46.043 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 46.043 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 46.043 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.043 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 46.043 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.043 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.043 | streams | measurement ended; captures wait for final replies |
| 46.553 | stopped | captures and streams stopped |
| 46.588 | switch-a1 log | script,info networka reboot-b-primary end |
| 46.629 | switch-a2 log | script,info networka reboot-b-primary end |
| 46.660 | switch-b1 log | script,info networka reboot-b-primary end |
| 46.700 | switch-b2 log | script,info networka reboot-b-primary end |
| 46.705 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
