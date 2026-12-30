# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 108 at one ping every 100 ms | 8.73601 to 8.94401 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 108 at one ping every 100 ms | 8.73601 to 8.94401 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 112 at one ping every 100 ms | 8.737 to 8.94302 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 109 s. The switch reported 5 s at +7.38095 s.
- Full lab state was pass at +21.1133 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 240 frames (117 from 52:54:00:0e:22:01, 123 from 52:54:00:cc:a1:01), most in 10 s: 89, from 23.1651 s (Reboot switch1), most in 1 s: 32 · pass.
- switch2:eth1 · 240 frames (117 from 52:54:00:0e:22:01, 123 from 52:54:00:cc:a1:01), most in 10 s: 89, from 23.1651 s (Reboot switch1), most in 1 s: 32 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 44 samples, 2 unreachable, longest interval 6.00004 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.00026 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.863 s; first unreachable sample: switch1 at 8.863 s; traffic back: host1-to-host2 at 25.090 s, host2-to-host1 at 25.090 s, host1-via-switch1-to-host2 at 25.091 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.137 | 3.863 | 45 | 35 |
| switch1 | ether2 | -0.137 | 3.863 | 11 | 11 |
| switch1 | ether3 | -0.137 | 3.863 | 116 | 41 |
| switch1 | ether4 | -0.137 | 3.863 | 40 | 116 |
| switch1 | access-switch | -0.137 | 3.863 | 116 | 41 |
| switch1 | host2 | -0.137 | 3.863 | 40 | 116 |
| switch1 | mgmt | -0.137 | 3.863 | 45 | 34 |
| switch2 | ether1 | -0.137 | 3.863 | 42 | 35 |
| switch2 | ether2 | -0.137 | 3.863 | 11 | 11 |
| switch2 | ether3 | -0.137 | 3.863 | 41 | 118 |
| switch2 | ether4 | -0.137 | 3.863 | 115 | 41 |
| switch2 | access-switch | -0.137 | 3.863 | 41 | 118 |
| switch2 | host2 | -0.137 | 3.863 | 115 | 41 |
| switch2 | mgmt | -0.137 | 3.863 | 42 | 34 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.863 | 7.863 | 36 | 29 |
| switch1 | ether2 | 3.863 | 7.863 | 15 | 15 |
| switch1 | ether3 | 3.863 | 7.863 | 122 | 42 |
| switch1 | ether4 | 3.863 | 7.863 | 47 | 118 |
| switch1 | access-switch | 3.863 | 7.863 | 122 | 42 |
| switch1 | host2 | 3.863 | 7.863 | 47 | 118 |
| switch1 | lo | 3.863 | 7.863 | 1 | 1 |
| switch1 | mgmt | 3.863 | 7.863 | 38 | 31 |
| switch2 | ether1 | 3.863 | 7.863 | 35 | 28 |
| switch2 | ether2 | 3.863 | 7.863 | 15 | 15 |
| switch2 | ether3 | 3.863 | 7.863 | 45 | 120 |
| switch2 | ether4 | 3.863 | 7.863 | 123 | 42 |
| switch2 | access-switch | 3.863 | 7.863 | 45 | 120 |
| switch2 | host2 | 3.863 | 7.863 | 123 | 42 |
| switch2 | lo | 3.863 | 7.863 | 1 | 1 |
| switch2 | mgmt | 3.863 | 7.863 | 37 | 30 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.863 | 44.863 | 544 | 389 |
| switch1 | ether2 | 7.863 | 44.863 | 92 | 81 |
| switch1 | ether3 | 7.863 | 44.863 | 607 | 308 |
| switch1 | ether4 | 7.863 | 44.863 | 230 | 770 |
| switch1 | access-switch | 7.863 | 44.863 | 607 | 308 |
| switch1 | bridge | 7.863 | 44.863 | 10 | 0 |
| switch1 | host2 | 7.863 | 44.863 | 230 | 770 |
| switch1 | lo | 7.863 | 44.863 | 2 | 2 |
| switch1 | mgmt | 7.863 | 44.863 | 520 | 371 |
| switch2 | ether1 | 7.863 | 44.863 | 490 | 385 |
| switch2 | ether2 | 7.863 | 44.863 | 87 | 100 |
| switch2 | ether3 | 7.863 | 44.863 | 563 | 1075 |
| switch2 | ether4 | 7.863 | 44.863 | 1062 | 558 |
| switch2 | access-switch | 7.863 | 44.863 | 563 | 1075 |
| switch2 | bridge | 7.863 | 44.863 | 4 | 0 |
| switch2 | host2 | 7.863 | 44.863 | 1062 | 558 |
| switch2 | lo | 7.863 | 44.863 | 1 | 1 |
| switch2 | mgmt | 7.863 | 44.863 | 491 | 383 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.863 | 47.863 | 28 | 23 |
| switch1 | ether2 | 44.863 | 47.863 | 8 | 8 |
| switch1 | ether3 | 44.863 | 47.863 | 89 | 32 |
| switch1 | ether4 | 44.863 | 47.863 | 31 | 90 |
| switch1 | access-switch | 44.863 | 47.863 | 89 | 32 |
| switch1 | host2 | 44.863 | 47.863 | 31 | 90 |
| switch1 | mgmt | 44.863 | 47.863 | 28 | 23 |
| switch2 | ether1 | 44.863 | 47.863 | 28 | 23 |
| switch2 | ether2 | 44.863 | 47.863 | 8 | 8 |
| switch2 | ether3 | 44.863 | 47.863 | 32 | 92 |
| switch2 | ether4 | 44.863 | 47.863 | 90 | 32 |
| switch2 | access-switch | 44.863 | 47.863 | 32 | 92 |
| switch2 | host2 | 44.863 | 47.863 | 90 | 32 |
| switch2 | mgmt | 44.863 | 47.863 | 28 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00021 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00023 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.136 | 3.864 | 119 | 41 |
| host2 | eth2 | -0.136 | 3.864 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.864 | 7.865 | 121 | 48 |
| host2 | eth2 | 3.864 | 7.865 | 43 | 126 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.865 | 44.868 | 836 | 240 |
| host2 | eth2 | 7.865 | 44.868 | 557 | 1060 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 44.868 | 47.868 | 90 | 31 |
| host2 | eth2 | 44.868 | 47.868 | 32 | 89 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.53996 to 49.744 s, switch1 -0.506489 to 49.7794 s, switch2 -0.482122 to 49.8071 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.53996 to 49.744 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.53996 to 49.744 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.482122 to 49.8071 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.145 | test | primary-reboot started in lab medium-mlag-rstp-access-root |
| -0.575 | state | lab state before the test, try 1: pass |
| -0.540 | access-switch log | script,info networka primary-reboot start |
| -0.506 | switch1 log | script,info networka primary-reboot start |
| -0.482 | switch2 log | script,info networka primary-reboot start |
| -0.480 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.138 | state | check before the steps: pass |
| -0.138 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.138 | state | All three switches run RSTP. pass |
| -0.138 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.138 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.138 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.138 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.138 | state | watching MLAG state on switch1, switch2 |
| -0.138 | state | watching host bonds on host1, host2 |
| -0.137 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.137 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.136 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.136 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cc:a1:03 |
| -0.136 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cc:a1:03 |
| -0.114 | capture | started at access-switch:eth1 |
| -0.114 | capture | started at access-switch:eth2 |
| -0.114 | capture | started at host1:eth1 |
| -0.114 | capture | started at host1:via-switch1 |
| -0.114 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.141 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.141 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.141 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.142 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.142 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.143 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.144 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.144 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.144 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.144 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.049 | quiet window | clean |
| 4.049 | step | Baseline |
| 5.145 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.145 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.145 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.145 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.145 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.146 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.146 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.146 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.147 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.147 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.050 | step | Reboot switch1 |
| 8.141 | reboot | dispatching the reboot to switch1 |
| 8.171 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.172 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 8.172 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.172 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.172 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.172 | switch2 log | bridge,warning "bridge" peer link down |
| 8.173 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.173 | switch1 log | bridge,warning "bridge" peer link down |
| 8.174 | reboot | switch1 command returned: accepted |
| 8.314 | host2-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.328 to 2.536 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 23, access-switch:eth2 0 of 23, host2:eth1 23 of 23, host2:eth2 0 of 23 |
| 8.314 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.328 to 2.536 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 23, access-switch:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 23 of 23; lost replies seen at access-switch:eth1 0 of 23, access-switch:eth2 0 of 23, host2:eth1 23 of 23, host2:eth2 0 of 23 |
| 8.314 | host1-via-switch1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.745 to 2.952 s, request absent at destination; lost requests seen at access-switch:eth1 27 of 27, access-switch:eth2 0 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.863 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.863 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.153 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.153 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.153 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.865 | host2 eth1 | eligible yes → no; between 9.864 and 10.920 s |
| 11.155 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.155 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.155 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.156 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.156 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.156 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.865 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:cc:a1:03 → 00:00:00:00:00:00; between 12.864 and 13.919 s |
| 14.778 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 14.778 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 14.778 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 14.778 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.778 | switch1 log | bridge,stp host2:0  becomes Designated |
| 14.778 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.778 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 14.778 | switch1 log | bridge,stp host2:0  learning |
| 14.778 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 14.778 | switch1 log | bridge,stp host2:0  forwarding |
| 14.778 | switch1 log | interface,info lo link up |
| 14.778 | switch1 log | interface,info mgmt link up |
| 14.778 | switch1 log | interface,info access-switch link up |
| 14.778 | switch1 log | interface,info host2 link up |
| 14.865 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:cc:a1:03; between 13.865 and 14.930 s |
| 15.149 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.149 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.149 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.671 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.863 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.354 | host1-to-host2 | 85 pings lost at one ping every 100 ms, traffic stopped for 8.736 to 8.944 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 85, access-switch:eth2 85 of 85, host2:eth1 0 of 85, host2:eth2 85 of 85; lost replies seen at access-switch:eth1 0 of 85, access-switch:eth2 0 of 85, host2:eth1 85 of 85, host2:eth2 0 of 85 |
| 16.354 | host1-via-switch1-to-host2 | 85 pings lost at one ping every 100 ms, traffic stopped for 8.737 to 8.943 s, request absent at destination; lost requests seen at access-switch:eth1 85 of 85, access-switch:eth2 0 of 85, host2:eth1 0 of 85, host2:eth2 0 of 85 |
| 16.354 | host2-to-host1 | 85 pings lost at one ping every 100 ms, traffic stopped for 8.736 to 8.944 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 85, access-switch:eth2 0 of 85, host2:eth1 85 of 85, host2:eth2 0 of 85 |
| 16.750 | recovery | full lab state after reboot of switch1: fail |
| 17.149 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.149 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.149 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.677 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.151 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.151 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.151 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.547 | switch1 log | bridge,warning "bridge" peer link down |
| 19.679 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.153 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.153 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.153 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.677 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.866 | host2 eth1 | eligible no → yes; between 21.865 and 22.923 s |
| 23.043 | recovery | full lab state after reboot of switch1: fail |
| 23.155 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.155 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.155 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.166 | switch2 log | bridge,stp ether2:0  learning |
| 23.167 | switch1 log | bridge,stp ether2:0  learning |
| 23.167 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.167 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.167 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.167 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.168 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.168 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.168 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.168 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 23.170 | switch1 log | interface,info access-switch link down |
| 23.170 | switch1 log | interface,info access-switch link up |
| 23.173 | switch1 log | interface,info host2 link down |
| 23.173 | switch1 log | interface,info host2 link up |
| 23.177 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.177 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.179 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.179 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.179 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.179 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.180 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.180 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.182 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.182 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.182 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.182 | switch1 log | bridge,stp host2:0  learning |
| 23.182 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.182 | switch1 log | bridge,stp host2:0  forwarding |
| 23.863 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.863 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.677 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.677 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.677 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 25.148 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.148 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.148 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.149 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.149 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.149 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 25.149 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 25.149 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 25.149 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 25.149 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 25.149 | switch1 log | bridge,stp access-switch:0  learning |
| 25.149 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 25.149 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 25.149 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 25.149 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.149 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 25.149 | switch1 log | bridge,stp access-switch:0  forwarding |
| 25.149 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 25.149 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 25.149 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.149 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.149 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 25.671 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.898 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.898 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.677 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.677 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.677 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 27.148 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.148 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.148 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.148 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.148 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.679 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.155 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.156 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.156 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.156 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.156 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.255 | recovery | full lab state after reboot of switch1: pass |
| 31.157 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.158 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.158 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.158 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.158 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.159 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.159 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.162 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.162 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.164 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.164 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.166 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.166 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.166 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.166 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.166 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.168 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.168 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.168 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.168 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.168 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.170 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.170 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.170 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.170 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.170 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.172 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.172 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.172 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.172 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.172 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.255 | step | Reboot recovery |
| 47.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.256 | state | MLAG-state sampling stopped |
| 48.256 | state | host-bond sampling stopped |
| 48.256 | steps | last step ended |
| 49.169 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.169 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.169 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.169 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.169 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.199 | state | check after the steps: pass |
| 49.199 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.199 | state | All three switches run RSTP. pass |
| 49.199 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 49.199 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.199 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.199 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.199 | streams | measurement ended; captures wait for final replies |
| 49.711 | stopped | captures and streams stopped |
| 49.744 | access-switch log | script,info networka primary-reboot end |
| 49.779 | switch1 log | script,info networka primary-reboot end |
| 49.807 | switch2 log | script,info networka primary-reboot end |
| 49.809 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
