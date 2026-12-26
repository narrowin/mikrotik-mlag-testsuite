# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.211747 s | pass |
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

- Uptime before dispatch was 245 s. The switch reported 4 s at +7.1584 s.
- Full lab state was pass at +17.1139 s, against a 60 s limit.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 224 frames (112 from 52:54:00:ae:98:01, 112 from 52:54:00:dd:28:01), most in 10 s: 60, from 13.7332 s (Reboot switch-b2), most in 1 s: 16 · pass.
- switch-a2:eth1 · 224 frames (112 from 52:54:00:ae:98:01, 112 from 52:54:00:dd:28:01), most in 10 s: 60, from 13.7332 s (Reboot switch-b2), most in 1 s: 16 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 214 frames (104 from 52:54:00:61:d1:01, 110 from 52:54:00:8e:1f:01), most in 10 s: 89, from 23.013 s (Reboot switch-b2), most in 1 s: 45 · pass.
- switch-b2:eth1 · 214 frames (104 from 52:54:00:61:d1:01, 110 from 52:54:00:8e:1f:01), most in 10 s: 89, from 23.013 s (Reboot switch-b2), most in 1 s: 45 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00073 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00079 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00038 s.
- switch-b2 · 41 samples, 2 unreachable, longest interval 5.00663 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.878 s; first unreachable sample: switch-b2 at 8.879 s; traffic back: host1-to-host2 at 23.089 s, host2-to-host1 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-a2 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.123 | 3.878 | 47 | 41 |
| switch-a1 | ether2 | -0.123 | 3.878 | 10 | 10 |
| switch-a1 | ether3 | -0.123 | 3.878 | 78 | 76 |
| switch-a1 | ether4 | -0.123 | 3.878 | 76 | 76 |
| switch-a1 | host2 | -0.123 | 3.878 | 76 | 76 |
| switch-a1 | inter-pair | -0.123 | 3.878 | 78 | 76 |
| switch-a1 | mgmt | -0.123 | 3.878 | 47 | 41 |
| switch-a2 | ether1 | -0.123 | 3.878 | 48 | 42 |
| switch-a2 | ether2 | -0.123 | 3.878 | 10 | 10 |
| switch-a2 | ether3 | -0.123 | 3.878 | 4 | 4 |
| switch-a2 | ether4 | -0.123 | 3.878 | 4 | 4 |
| switch-a2 | host2 | -0.123 | 3.878 | 4 | 4 |
| switch-a2 | inter-pair | -0.123 | 3.878 | 4 | 4 |
| switch-a2 | mgmt | -0.123 | 3.878 | 47 | 41 |
| switch-b1 | ether1 | -0.123 | 3.878 | 35 | 28 |
| switch-b1 | ether2 | -0.123 | 3.878 | 11 | 11 |
| switch-b1 | ether3 | -0.123 | 3.878 | 80 | 82 |
| switch-b1 | ether4 | -0.123 | 3.878 | 80 | 80 |
| switch-b1 | host1 | -0.123 | 3.878 | 80 | 80 |
| switch-b1 | inter-pair | -0.123 | 3.878 | 80 | 82 |
| switch-b1 | mgmt | -0.123 | 3.878 | 35 | 28 |
| switch-b2 | ether1 | -0.123 | 3.878 | 52 | 42 |
| switch-b2 | ether2 | -0.123 | 3.878 | 10 | 10 |
| switch-b2 | ether3 | -0.123 | 3.878 | 4 | 4 |
| switch-b2 | ether4 | -0.123 | 3.878 | 4 | 4 |
| switch-b2 | host1 | -0.123 | 3.878 | 4 | 4 |
| switch-b2 | inter-pair | -0.123 | 3.878 | 4 | 4 |
| switch-b2 | mgmt | -0.123 | 3.878 | 52 | 42 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.878 | 7.878 | 33 | 28 |
| switch-a1 | ether2 | 3.878 | 7.878 | 10 | 14 |
| switch-a1 | ether3 | 3.878 | 7.878 | 83 | 81 |
| switch-a1 | ether4 | 3.878 | 7.878 | 81 | 82 |
| switch-a1 | host2 | 3.878 | 7.878 | 81 | 82 |
| switch-a1 | inter-pair | 3.878 | 7.878 | 83 | 81 |
| switch-a1 | mgmt | 3.878 | 7.878 | 33 | 28 |
| switch-a2 | ether1 | 3.878 | 7.878 | 30 | 29 |
| switch-a2 | ether2 | 3.878 | 7.878 | 14 | 10 |
| switch-a2 | ether3 | 3.878 | 7.878 | 4 | 8 |
| switch-a2 | ether4 | 3.878 | 7.878 | 8 | 4 |
| switch-a2 | host2 | 3.878 | 7.878 | 8 | 4 |
| switch-a2 | inter-pair | 3.878 | 7.878 | 4 | 8 |
| switch-a2 | mgmt | 3.878 | 7.878 | 30 | 29 |
| switch-b1 | ether1 | 3.878 | 7.878 | 35 | 27 |
| switch-b1 | ether2 | 3.878 | 7.878 | 10 | 15 |
| switch-b1 | ether3 | 3.878 | 7.878 | 79 | 82 |
| switch-b1 | ether4 | 3.878 | 7.878 | 79 | 79 |
| switch-b1 | host1 | 3.878 | 7.878 | 79 | 79 |
| switch-b1 | inter-pair | 3.878 | 7.878 | 79 | 82 |
| switch-b1 | mgmt | 3.878 | 7.878 | 35 | 27 |
| switch-b2 | ether1 | 3.878 | 7.879 | 34 | 29 |
| switch-b2 | ether2 | 3.878 | 7.879 | 14 | 9 |
| switch-b2 | ether3 | 3.878 | 7.879 | 8 | 4 |
| switch-b2 | ether4 | 3.878 | 7.879 | 8 | 4 |
| switch-b2 | host1 | 3.878 | 7.879 | 8 | 4 |
| switch-b2 | inter-pair | 3.878 | 7.879 | 8 | 4 |
| switch-b2 | lo | 3.878 | 7.879 | 1 | 1 |
| switch-b2 | mgmt | 3.878 | 7.879 | 36 | 31 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.878 | 40.881 | 428 | 324 |
| switch-a1 | ether2 | 7.878 | 40.881 | 93 | 93 |
| switch-a1 | ether3 | 7.878 | 40.881 | 687 | 672 |
| switch-a1 | ether4 | 7.878 | 40.881 | 672 | 665 |
| switch-a1 | host2 | 7.878 | 40.881 | 672 | 665 |
| switch-a1 | inter-pair | 7.878 | 40.881 | 687 | 672 |
| switch-a1 | lo | 7.878 | 40.881 | 1 | 1 |
| switch-a1 | mgmt | 7.878 | 40.881 | 429 | 323 |
| switch-a2 | ether1 | 7.878 | 40.881 | 399 | 323 |
| switch-a2 | ether2 | 7.878 | 40.881 | 93 | 93 |
| switch-a2 | ether3 | 7.878 | 40.881 | 39 | 39 |
| switch-a2 | ether4 | 7.878 | 40.881 | 39 | 31 |
| switch-a2 | host2 | 7.878 | 40.881 | 39 | 31 |
| switch-a2 | inter-pair | 7.878 | 40.881 | 39 | 39 |
| switch-a2 | lo | 7.878 | 40.881 | 1 | 1 |
| switch-a2 | mgmt | 7.878 | 40.881 | 401 | 323 |
| switch-b1 | ether1 | 7.878 | 40.881 | 438 | 325 |
| switch-b1 | ether2 | 7.878 | 40.881 | 71 | 81 |
| switch-b1 | ether3 | 7.878 | 40.881 | 672 | 686 |
| switch-b1 | ether4 | 7.878 | 40.881 | 673 | 666 |
| switch-b1 | bridge | 7.878 | 40.881 | 4 | 0 |
| switch-b1 | host1 | 7.878 | 40.881 | 673 | 666 |
| switch-b1 | inter-pair | 7.878 | 40.881 | 672 | 686 |
| switch-b1 | lo | 7.878 | 40.881 | 1 | 1 |
| switch-b1 | mgmt | 7.878 | 40.881 | 439 | 324 |
| switch-b2 | ether1 | 7.879 | 40.887 | 509 | 371 |
| switch-b2 | ether2 | 7.879 | 40.887 | 73 | 67 |
| switch-b2 | ether3 | 7.879 | 40.887 | 32 | 32 |
| switch-b2 | ether4 | 7.879 | 40.887 | 31 | 26 |
| switch-b2 | bridge | 7.879 | 40.887 | 13 | 0 |
| switch-b2 | host1 | 7.879 | 40.887 | 31 | 26 |
| switch-b2 | inter-pair | 7.879 | 40.887 | 32 | 32 |
| switch-b2 | lo | 7.879 | 40.887 | 1 | 1 |
| switch-b2 | mgmt | 7.879 | 40.887 | 481 | 349 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.881 | 43.881 | 24 | 21 |
| switch-a1 | ether2 | 40.881 | 43.881 | 6 | 10 |
| switch-a1 | ether3 | 40.881 | 43.881 | 62 | 61 |
| switch-a1 | ether4 | 40.881 | 43.881 | 61 | 60 |
| switch-a1 | host2 | 40.881 | 43.881 | 61 | 60 |
| switch-a1 | inter-pair | 40.881 | 43.881 | 62 | 61 |
| switch-a1 | mgmt | 40.881 | 43.881 | 24 | 21 |
| switch-a2 | ether1 | 40.881 | 43.882 | 24 | 21 |
| switch-a2 | ether2 | 40.881 | 43.882 | 10 | 6 |
| switch-a2 | ether3 | 40.881 | 43.882 | 2 | 8 |
| switch-a2 | ether4 | 40.881 | 43.882 | 6 | 3 |
| switch-a2 | host2 | 40.881 | 43.882 | 6 | 3 |
| switch-a2 | inter-pair | 40.881 | 43.882 | 2 | 8 |
| switch-a2 | mgmt | 40.881 | 43.882 | 24 | 21 |
| switch-b1 | ether1 | 40.881 | 43.882 | 25 | 21 |
| switch-b1 | ether2 | 40.881 | 43.882 | 9 | 14 |
| switch-b1 | ether3 | 40.881 | 43.882 | 61 | 62 |
| switch-b1 | ether4 | 40.881 | 43.882 | 61 | 61 |
| switch-b1 | host1 | 40.881 | 43.882 | 61 | 61 |
| switch-b1 | inter-pair | 40.881 | 43.882 | 61 | 62 |
| switch-b1 | mgmt | 40.881 | 43.882 | 25 | 21 |
| switch-b2 | ether1 | 40.887 | 43.888 | 29 | 23 |
| switch-b2 | ether2 | 40.887 | 43.888 | 14 | 9 |
| switch-b2 | ether3 | 40.887 | 43.888 | 8 | 3 |
| switch-b2 | ether4 | 40.887 | 43.888 | 8 | 3 |
| switch-b2 | host1 | 40.887 | 43.888 | 8 | 3 |
| switch-b2 | inter-pair | 40.887 | 43.888 | 8 | 3 |
| switch-b2 | lo | 40.887 | 43.888 | 1 | 1 |
| switch-b2 | mgmt | 40.887 | 43.888 | 30 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00192 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.0018 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.122 | 3.879 | 80 | 80 |
| host1 | eth2 | -0.122 | 3.879 | 3 | 3 |
| host2 | eth1 | -0.122 | 3.879 | 80 | 80 |
| host2 | eth2 | -0.122 | 3.879 | 4 | 4 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.879 | 7.879 | 81 | 81 |
| host1 | eth2 | 3.879 | 7.879 | 4 | 9 |
| host2 | eth1 | 3.879 | 7.880 | 82 | 82 |
| host2 | eth2 | 3.879 | 7.880 | 4 | 8 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.879 | 40.887 | 666 | 673 |
| host1 | eth2 | 7.879 | 40.887 | 34 | 37 |
| host2 | eth1 | 7.880 | 40.887 | 665 | 672 |
| host2 | eth2 | 7.880 | 40.887 | 32 | 39 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.887 | 43.887 | 61 | 61 |
| host1 | eth2 | 40.887 | 43.887 | 3 | 7 |
| host2 | eth1 | 40.887 | 43.887 | 61 | 60 |
| host2 | eth2 | 40.887 | 43.887 | 2 | 7 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.760643 to 45.7386 s, switch-a2 -0.722043 to 45.7807 s, switch-b1 -0.682853 to 45.8172 s, switch-b2 -0.644019 to 45.8667 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.558 | test | reboot-b-secondary started in lab two-pair-rstp-strict |
| -0.793 | state | lab state before the test, try 1: pass |
| -0.761 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.722 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.683 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.644 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.642 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.124 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.124 | state | All four switches run RSTP. pass |
| -0.124 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.124 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.124 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.124 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.124 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.124 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | watching host bonds on host1, host2 |
| -0.123 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.123 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.122 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:61:d1:03 |
| -0.122 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:61:d1:03 |
| -0.122 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:dd:28:03 |
| -0.122 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:dd:28:03 |
| -0.110 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.009 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.009 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.009 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.008 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.008 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 2.001 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.001 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.001 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.001 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.001 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.879 | quiet window | clean |
| 3.879 | step | Baseline |
| 4.003 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.003 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.003 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.003 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.003 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.002 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.002 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.002 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.002 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.002 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.880 | step | Reboot switch-b2 |
| 7.966 | reboot | dispatching the reboot to switch-b2 |
| 8.002 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.002 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.002 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.003 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.003 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.009 | reboot | switch-b2 command returned: accepted |
| 8.010 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.010 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.012 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.012 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.012 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.012 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.013 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.013 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.013 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.013 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.878 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.879 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.005 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.005 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.005 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 10.881 | host1 eth2 | eligible yes → no; between 9.880 and 10.928 s |
| 12.003 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.003 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.003 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.002 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.002 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.002 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.883 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:61:d1:03 → 52:54:00:8e:1f:03; between 13.882 and 14.948 s |
| 14.885 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.002 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.002 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.002 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 16.028 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.034 | switch-b2 log | bridge,stp,debug inter-pair becomes edge port |
| 17.034 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 17.034 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 17.034 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 17.035 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 17.597 | recovery | full lab state after reboot of switch-b2: fail |
| 18.002 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.003 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.003 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.029 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.049 | switch-b2 log | bridge,warning "bridge" peer link down |
| 20.003 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.003 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.003 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.029 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.003 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.003 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.003 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.029 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x4000:020000210013 cistEpc: 0 cistRegionalRootId: 0x4000:020000210013 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.014 | switch-b2 log | bridge,stp ether2:0  learning |
| 23.014 | switch-b1 log | bridge,stp ether2:0  learning |
| 23.014 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.014 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.014 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 23.015 | switch-b1 log | bridge,stp ether2:0  forwarding |
| 23.016 | switch-a2 log | bridge,stp inter-pair:0  discarding |
| 23.017 | switch-b2 log | bridge,stp ether2:0  forwarding |
| 23.017 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.017 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.017 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.017 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.017 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.017 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.017 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 23.018 | switch-a1 log | bridge,stp inter-pair:0  discarding |
| 23.018 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.018 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.019 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.019 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.019 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.019 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.019 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.019 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.019 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.019 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.019 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.019 | switch-b2 log | interface,info inter-pair link down |
| 23.019 | switch-b2 log | interface,info inter-pair link up |
| 23.019 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.019 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.019 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.019 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 23.019 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.019 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.020 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.020 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.020 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 23.020 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.020 | switch-a1 log | bridge,stp inter-pair:0  forwarding |
| 23.020 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.020 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.020 | switch-a2 log | bridge,stp inter-pair:0  forwarding |
| 23.020 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.020 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.020 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.020 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.020 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.020 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.023 | switch-b2 log | interface,info host1 link down |
| 23.024 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 23.024 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.024 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.024 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.024 | switch-b2 log | interface,info host1 link up |
| 23.025 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.025 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 23.025 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.025 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_PROPOSED |
| 23.025 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.025 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.025 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.025 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 23.025 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 23.025 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 23.025 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 23.025 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 23.025 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 23.025 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 23.025 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 23.025 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.025 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.028 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.030 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 23.030 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.030 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.030 | switch-b2 log | bridge,stp host1:0  learning |
| 23.030 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.030 | switch-b2 log | bridge,stp host1:0  forwarding |
| 23.089 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, request absent at destination |
| 23.880 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.885 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:8e:1f:03 → 52:54:00:61:d1:03; between 22.884 and 23.949 s |
| 23.886 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.890 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.890 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.890 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.890 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.890 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.890 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.890 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.890 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.890 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.890 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.890 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.890 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.890 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.890 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 24.010 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.010 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.010 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.010 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.011 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.011 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.011 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.027 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.027 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.080 | recovery | full lab state after reboot of switch-b2: pass |
| 25.893 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.893 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.893 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.893 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.893 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 25.893 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.893 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 25.964 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.964 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.004 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.004 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.004 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.004 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.004 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 26.004 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.004 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.004 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.004 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.004 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.004 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.004 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.004 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.004 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.004 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.004 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.004 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.004 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.004 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.004 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.005 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.005 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.004 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.004 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.004 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.005 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.005 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.004 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.004 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.004 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.004 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.004 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.005 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.005 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.005 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.005 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.005 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.005 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.005 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.005 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.005 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.005 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.080 | step | Reboot recovery |
| 42.005 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.006 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.006 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.006 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.006 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.006 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.007 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.007 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.007 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.007 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.081 | state | MLAG-state sampling stopped |
| 44.081 | state | host-bond sampling stopped |
| 44.082 | steps | last step ended |
| 45.199 | state | check after the steps: pass |
| 45.199 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.199 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.199 | state | All four switches run RSTP. pass |
| 45.199 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 45.199 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 45.199 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.199 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 45.199 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.199 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.199 | streams | measurement ended; captures wait for final replies |
| 45.714 | stopped | captures and streams stopped |
| 45.739 | switch-a1 log | script,info networka reboot-b-secondary end |
| 45.781 | switch-a2 log | script,info networka reboot-b-secondary end |
| 45.817 | switch-b1 log | script,info networka reboot-b-secondary end |
| 45.867 | switch-b2 log | script,info networka reboot-b-secondary end |
| 45.870 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
