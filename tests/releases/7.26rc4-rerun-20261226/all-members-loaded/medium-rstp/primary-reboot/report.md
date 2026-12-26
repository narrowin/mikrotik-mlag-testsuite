# PASS — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 64 at one ping every 100 ms | 4.36803 to 4.57602 s | pass |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 64 at one ping every 100 ms | 4.36801 to 4.577 s | pass |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 66 at one ping every 100 ms | 4.472 to 4.67903 s | pass |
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

- Uptime before dispatch was 52 s. The switch reported 6 s at +9.16411 s.
- Full lab state was pass at +16.6053 s, against a 60 s limit.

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
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 191 frames (98 from 52:54:00:5e:92:01, 93 from 52:54:00:7b:07:01), most in 10 s: 83, from 23.2394 s (Reboot switch1), most in 1 s: 40 · pass.
- switch2:eth1 · 191 frames (98 from 52:54:00:5e:92:01, 93 from 52:54:00:7b:07:01), most in 10 s: 83, from 23.2393 s (Reboot switch1), most in 1 s: 40 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 2 unreachable, longest interval 5.00806 s.
- switch2 · 44 samples, 0 unreachable, longest interval 1.00032 s.
- access-switch · 44 samples, 0 unreachable, longest interval 1.00134 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.853 s; first unreachable sample: switch1 at 8.853 s; traffic back: host1-to-host2 at 23.178 s, host2-to-host1 at 23.186 s, host1-via-switch1-to-host2 at 23.186 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.148 | 3.853 | 53 | 45 |
| switch1 | ether2 | -0.148 | 3.853 | 10 | 10 |
| switch1 | ether3 | -0.148 | 3.853 | 113 | 40 |
| switch1 | ether4 | -0.148 | 3.853 | 39 | 112 |
| switch1 | access-switch | -0.148 | 3.853 | 113 | 40 |
| switch1 | host2 | -0.148 | 3.853 | 39 | 112 |
| switch1 | mgmt | -0.148 | 3.853 | 53 | 44 |
| switch2 | ether1 | -0.147 | 3.853 | 110 | 88 |
| switch2 | ether2 | -0.147 | 3.853 | 14 | 14 |
| switch2 | ether3 | -0.147 | 3.853 | 35 | 101 |
| switch2 | ether4 | -0.147 | 3.853 | 101 | 35 |
| switch2 | access-switch | -0.147 | 3.853 | 35 | 101 |
| switch2 | host2 | -0.147 | 3.853 | 101 | 35 |
| switch2 | mgmt | -0.147 | 3.853 | 110 | 87 |
| access-switch | ether1 | -0.147 | 3.854 | 111 | 90 |
| access-switch | ether2 | -0.147 | 3.854 | 40 | 99 |
| access-switch | ether3 | -0.147 | 3.854 | 101 | 35 |
| access-switch | ether4 | -0.147 | 3.854 | 129 | 124 |
| access-switch | lo | -0.147 | 3.854 | 1 | 1 |
| access-switch | mgmt | -0.147 | 3.854 | 113 | 91 |
| access-switch | uplink | -0.147 | 3.854 | 141 | 134 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.853 | 7.853 | 34 | 31 |
| switch1 | ether2 | 3.853 | 7.853 | 10 | 10 |
| switch1 | ether3 | 3.853 | 7.853 | 121 | 42 |
| switch1 | ether4 | 3.853 | 7.853 | 42 | 119 |
| switch1 | access-switch | 3.853 | 7.853 | 121 | 42 |
| switch1 | host2 | 3.853 | 7.853 | 42 | 119 |
| switch1 | mgmt | 3.853 | 7.853 | 34 | 31 |
| switch2 | ether1 | 3.853 | 7.853 | 32 | 30 |
| switch2 | ether2 | 3.853 | 7.853 | 8 | 8 |
| switch2 | ether3 | 3.853 | 7.853 | 43 | 121 |
| switch2 | ether4 | 3.853 | 7.853 | 121 | 43 |
| switch2 | access-switch | 3.853 | 7.853 | 43 | 121 |
| switch2 | host2 | 3.853 | 7.853 | 121 | 43 |
| switch2 | mgmt | 3.853 | 7.853 | 32 | 30 |
| access-switch | ether1 | 3.854 | 7.854 | 42 | 29 |
| access-switch | ether2 | 3.854 | 7.854 | 42 | 122 |
| access-switch | ether3 | 3.854 | 7.854 | 121 | 43 |
| access-switch | ether4 | 3.854 | 7.854 | 156 | 156 |
| access-switch | mgmt | 3.854 | 7.854 | 41 | 28 |
| access-switch | uplink | 3.854 | 7.854 | 163 | 165 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.853 | 40.139 | 441 | 336 |
| switch1 | ether2 | 7.853 | 40.139 | 66 | 60 |
| switch1 | ether3 | 7.853 | 40.139 | 526 | 233 |
| switch1 | ether4 | 7.853 | 40.139 | 194 | 597 |
| switch1 | access-switch | 7.853 | 40.139 | 526 | 233 |
| switch1 | bridge | 7.853 | 40.139 | 8 | 0 |
| switch1 | host2 | 7.853 | 40.139 | 194 | 597 |
| switch1 | lo | 7.853 | 40.139 | 1 | 1 |
| switch1 | mgmt | 7.853 | 40.139 | 412 | 312 |
| switch2 | ether1 | 7.853 | 39.857 | 380 | 305 |
| switch2 | ether2 | 7.853 | 39.857 | 65 | 75 |
| switch2 | ether3 | 7.853 | 39.857 | 593 | 977 |
| switch2 | ether4 | 7.853 | 39.857 | 980 | 580 |
| switch2 | access-switch | 7.853 | 39.857 | 593 | 977 |
| switch2 | bridge | 7.853 | 39.857 | 4 | 0 |
| switch2 | host2 | 7.853 | 39.857 | 980 | 580 |
| switch2 | lo | 7.853 | 39.857 | 1 | 1 |
| switch2 | mgmt | 7.853 | 39.857 | 382 | 305 |
| access-switch | ether1 | 7.854 | 39.858 | 387 | 319 |
| access-switch | ether2 | 7.854 | 39.858 | 262 | 537 |
| access-switch | ether3 | 7.854 | 39.858 | 977 | 593 |
| access-switch | ether4 | 7.854 | 39.858 | 1054 | 1171 |
| access-switch | lo | 7.854 | 39.858 | 1 | 1 |
| access-switch | mgmt | 7.854 | 39.858 | 389 | 319 |
| access-switch | uplink | 7.854 | 39.858 | 1239 | 1130 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 40.139 | 43.139 | 26 | 24 |
| switch1 | ether2 | 40.139 | 43.139 | 6 | 6 |
| switch1 | ether3 | 40.139 | 43.139 | 93 | 33 |
| switch1 | ether4 | 40.139 | 43.139 | 33 | 91 |
| switch1 | access-switch | 40.139 | 43.139 | 93 | 33 |
| switch1 | host2 | 40.139 | 43.139 | 33 | 91 |
| switch1 | mgmt | 40.139 | 43.139 | 26 | 24 |
| switch2 | ether1 | 39.857 | 42.857 | 24 | 23 |
| switch2 | ether2 | 39.857 | 42.857 | 6 | 6 |
| switch2 | ether3 | 39.857 | 42.857 | 32 | 90 |
| switch2 | ether4 | 39.857 | 42.857 | 90 | 31 |
| switch2 | access-switch | 39.857 | 42.857 | 32 | 90 |
| switch2 | host2 | 39.857 | 42.857 | 90 | 31 |
| switch2 | mgmt | 39.857 | 42.857 | 24 | 23 |
| access-switch | ether1 | 39.858 | 42.859 | 26 | 24 |
| access-switch | ether2 | 39.858 | 42.859 | 32 | 91 |
| access-switch | ether3 | 39.858 | 42.859 | 90 | 32 |
| access-switch | ether4 | 39.858 | 42.859 | 116 | 116 |
| access-switch | mgmt | 39.858 | 42.859 | 26 | 24 |
| access-switch | uplink | 39.858 | 42.859 | 122 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.0016 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.0014 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.146 | 3.854 | 118 | 41 |
| host2 | eth2 | -0.146 | 3.854 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.854 | 7.855 | 121 | 43 |
| host2 | eth2 | 3.854 | 7.855 | 43 | 121 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.855 | 39.859 | 651 | 201 |
| host2 | eth2 | 7.855 | 39.859 | 579 | 980 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 39.859 | 42.860 | 91 | 33 |
| host2 | eth2 | 39.859 | 42.860 | 34 | 91 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.567601 to 45.2825 s, switch1 -0.527991 to 45.3244 s, switch2 -0.497742 to 45.3612 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.567601 to 45.2825 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.567601 to 45.2825 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.497742 to 45.3612 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.207 | test | primary-reboot started in lab medium-mlag-rstp |
| -0.594 | state | lab state before the test, try 1: pass |
| -0.568 | access-switch log | script,info networka primary-reboot start |
| -0.528 | switch1 log | script,info networka primary-reboot start |
| -0.498 | switch2 log | script,info networka primary-reboot start |
| -0.495 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.148 | state | check before the steps: pass |
| -0.148 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.148 | state | All three switches run RSTP. pass |
| -0.148 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.148 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.148 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.148 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.148 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.148 | state | watching host bonds on host1, host2 |
| -0.148 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.147 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.147 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.146 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:92:03 |
| -0.146 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:92:03 |
| -0.146 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.119 | capture | started at access-switch:eth1 |
| -0.119 | capture | started at access-switch:eth2 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host1:via-switch1 |
| -0.068 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.068 | capture | started at switch1:eth1 |
| -0.068 | capture | started at switch2:eth1 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.670 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.670 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.670 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.670 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.670 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.670 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.126 | quiet window | clean |
| 4.126 | step | Baseline |
| 4.669 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.669 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.669 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.669 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.669 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.669 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.127 | step | Reboot switch1 |
| 8.201 | reboot | dispatching the reboot to switch1 |
| 8.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.242 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.242 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.242 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.242 | switch2 log | bridge,warning "bridge" peer link down |
| 8.243 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.243 | switch1 log | bridge,warning "bridge" peer link down |
| 8.245 | reboot | switch1 command returned: accepted |
| 8.410 | host1-to-host2 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.081 to 2.289 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 21, access-switch:eth2 21 of 21, host2:eth1 0 of 21, host2:eth2 21 of 21; lost replies seen at access-switch:eth1 0 of 21, access-switch:eth2 0 of 21, host2:eth1 21 of 21, host2:eth2 0 of 21 |
| 8.418 | host1-via-switch1-to-host2 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.393 s, request absent at destination; lost requests seen at access-switch:eth1 22 of 22, access-switch:eth2 0 of 22, host2:eth1 0 of 22, host2:eth2 0 of 22 |
| 8.418 | host2-to-host1 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.081 to 2.289 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 21, access-switch:eth2 0 of 21, host2:eth1 21 of 21, host2:eth2 0 of 21 |
| 8.853 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.853 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.821 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.821 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.821 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 10.856 | host2 eth1 | eligible yes → no; between 9.856 and 10.911 s |
| 11.820 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.820 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.820 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.820 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.820 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.820 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.857 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:5e:92:03 → 00:00:00:00:00:00; between 12.856 and 13.905 s |
| 14.861 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.820 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.821 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.821 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.857 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:5e:92:03; between 15.856 and 16.911 s |
| 17.817 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.817 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.817 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.071 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.586 | recovery | full lab state after reboot of switch1: fail |
| 18.714 | host1-via-switch1-to-host2 | 44 pings lost at one ping every 100 ms, traffic stopped for 4.472 to 4.679 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 43 of 44, access-switch:eth2 1 of 44, host2:eth1 0 of 44, host2:eth2 1 of 44; lost replies seen at access-switch:eth1 0 of 44, access-switch:eth2 0 of 44, host2:eth1 1 of 44, host2:eth2 0 of 44 |
| 18.810 | host1-to-host2 | 43 pings lost at one ping every 100 ms, traffic stopped for 4.368 to 4.576 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 43, access-switch:eth2 43 of 43, host2:eth1 0 of 43, host2:eth2 43 of 43; lost replies seen at access-switch:eth1 0 of 43, access-switch:eth2 0 of 43, host2:eth1 43 of 43, host2:eth2 0 of 43 |
| 18.818 | host2-to-host1 | 43 pings lost at one ping every 100 ms, traffic stopped for 4.368 to 4.577 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 43, access-switch:eth2 0 of 43, host2:eth1 43 of 43, host2:eth2 0 of 43 |
| 19.819 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.820 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.820 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.072 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.122 | switch1 log | bridge,warning "bridge" peer link down |
| 21.820 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.820 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.820 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.073 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.240 | switch2 log | bridge,stp ether2:0  learning |
| 23.240 | switch1 log | bridge,stp ether2:0  learning |
| 23.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.241 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.241 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.241 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.241 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.241 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.241 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.245 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.246 | switch1 log | interface,info access-switch link down |
| 23.246 | switch1 log | interface,info access-switch link up |
| 23.251 | switch1 log | interface,info host2 link down |
| 23.251 | switch1 log | interface,info host2 link up |
| 23.253 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.256 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.258 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.258 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.258 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.258 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.259 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.259 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.259 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.259 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.259 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.259 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.261 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.261 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.261 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.262 | switch1 log | bridge,stp host2:0  learning |
| 23.262 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.262 | switch1 log | bridge,stp host2:0  forwarding |
| 23.265 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.265 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.265 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.265 | switch1 log | bridge,stp access-switch:0  learning |
| 23.265 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.265 | switch1 log | bridge,stp access-switch:0  forwarding |
| 23.265 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.265 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.265 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.265 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.265 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.267 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.855 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.858 | host2 eth1 | eligible no → yes; between 22.857 and 23.907 s |
| 24.138 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.806 | recovery | full lab state after reboot of switch1: pass |
| 25.073 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.073 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.073 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.821 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.821 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.071 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.071 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 27.071 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.071 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.071 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.072 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.072 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.072 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.071 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.072 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.072 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.072 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.072 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.072 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.072 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.072 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.072 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.072 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.072 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.072 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.072 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.072 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.072 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.807 | step | Reboot recovery |
| 41.072 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.072 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.072 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.072 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.072 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.072 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.808 | state | MLAG-state sampling stopped |
| 43.808 | state | host-bond sampling stopped |
| 43.808 | steps | last step ended |
| 44.744 | state | check after the steps: pass |
| 44.744 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 44.744 | state | All three switches run RSTP. pass |
| 44.744 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 44.744 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 44.744 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 44.744 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 44.744 | streams | measurement ended; captures wait for final replies |
| 45.071 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.071 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.071 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.257 | stopped | captures and streams stopped |
| 45.283 | access-switch log | script,info networka primary-reboot end |
| 45.324 | switch1 log | script,info networka primary-reboot end |
| 45.361 | switch2 log | script,info networka primary-reboot end |
| 45.365 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
