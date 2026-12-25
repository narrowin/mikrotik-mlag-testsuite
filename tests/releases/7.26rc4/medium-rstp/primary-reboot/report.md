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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 94 at one ping every 100 ms | 7.073 to 7.28001 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 94 at one ping every 100 ms | 7.07203 to 7.28001 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 97 at one ping every 100 ms | 7.17599 to 7.384 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 4 s at +7.12504 s.
- Full lab state was pass at +20.8923 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 45 samples, 2 unreachable, longest interval 5.00685 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.00026 s.
- access-switch · 49 samples, 0 unreachable, longest interval 1.00052 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.864 s; first unreachable sample: switch1 at 8.863 s; traffic back: host1-to-host2 at 23.081 s, host2-to-host1 at 23.080 s, host1-via-switch1-to-host2 at 23.088 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.137 | 3.863 | 142 | 113 |
| switch1 | ether2 | -0.137 | 3.863 | 13 | 18 |
| switch1 | ether3 | -0.137 | 3.863 | 93 | 38 |
| switch1 | ether4 | -0.137 | 3.863 | 37 | 91 |
| switch1 | access-switch | -0.137 | 3.863 | 93 | 38 |
| switch1 | host2 | -0.137 | 3.863 | 37 | 91 |
| switch1 | mgmt | -0.137 | 3.863 | 142 | 112 |
| switch2 | ether1 | -0.137 | 3.863 | 65 | 55 |
| switch2 | ether2 | -0.137 | 3.863 | 18 | 13 |
| switch2 | ether3 | -0.137 | 3.863 | 43 | 113 |
| switch2 | ether4 | -0.137 | 3.863 | 118 | 39 |
| switch2 | access-switch | -0.137 | 3.863 | 43 | 113 |
| switch2 | host2 | -0.137 | 3.863 | 118 | 39 |
| switch2 | lo | -0.137 | 3.863 | 1 | 1 |
| switch2 | mgmt | -0.137 | 3.863 | 67 | 56 |
| access-switch | ether1 | -0.137 | 3.864 | 68 | 50 |
| access-switch | ether2 | -0.137 | 3.864 | 43 | 111 |
| access-switch | ether3 | -0.137 | 3.864 | 113 | 43 |
| access-switch | ether4 | -0.137 | 3.864 | 149 | 140 |
| access-switch | lo | -0.137 | 3.864 | 1 | 1 |
| access-switch | mgmt | -0.137 | 3.864 | 70 | 51 |
| access-switch | uplink | -0.137 | 3.864 | 156 | 154 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.863 | 7.863 | 32 | 28 |
| switch1 | ether2 | 3.863 | 7.863 | 9 | 9 |
| switch1 | ether3 | 3.863 | 7.863 | 124 | 44 |
| switch1 | ether4 | 3.863 | 7.863 | 44 | 122 |
| switch1 | access-switch | 3.863 | 7.863 | 124 | 44 |
| switch1 | host2 | 3.863 | 7.863 | 44 | 122 |
| switch1 | mgmt | 3.863 | 7.863 | 32 | 28 |
| switch2 | ether1 | 3.863 | 7.864 | 31 | 29 |
| switch2 | ether2 | 3.863 | 7.864 | 9 | 9 |
| switch2 | ether3 | 3.863 | 7.864 | 42 | 118 |
| switch2 | ether4 | 3.863 | 7.864 | 117 | 42 |
| switch2 | access-switch | 3.863 | 7.864 | 42 | 118 |
| switch2 | host2 | 3.863 | 7.864 | 117 | 42 |
| switch2 | mgmt | 3.863 | 7.864 | 31 | 29 |
| access-switch | ether1 | 3.864 | 7.865 | 43 | 30 |
| access-switch | ether2 | 3.864 | 7.865 | 43 | 120 |
| access-switch | ether3 | 3.864 | 7.865 | 118 | 42 |
| access-switch | ether4 | 3.864 | 7.865 | 153 | 153 |
| access-switch | mgmt | 3.864 | 7.865 | 42 | 29 |
| access-switch | uplink | 3.864 | 7.865 | 161 | 162 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.863 | 44.876 | 515 | 402 |
| switch1 | ether2 | 7.863 | 44.876 | 90 | 80 |
| switch1 | ether3 | 7.863 | 44.876 | 664 | 308 |
| switch1 | ether4 | 7.863 | 44.876 | 247 | 783 |
| switch1 | access-switch | 7.863 | 44.876 | 664 | 308 |
| switch1 | bridge | 7.863 | 44.876 | 10 | 0 |
| switch1 | host2 | 7.863 | 44.876 | 247 | 783 |
| switch1 | lo | 7.863 | 44.876 | 2 | 2 |
| switch1 | mgmt | 7.863 | 44.876 | 491 | 383 |
| switch2 | ether1 | 7.864 | 44.868 | 460 | 382 |
| switch2 | ether2 | 7.864 | 44.868 | 85 | 99 |
| switch2 | ether3 | 7.864 | 44.868 | 556 | 1069 |
| switch2 | ether4 | 7.864 | 44.868 | 1073 | 542 |
| switch2 | access-switch | 7.864 | 44.868 | 556 | 1069 |
| switch2 | bridge | 7.864 | 44.868 | 4 | 0 |
| switch2 | host2 | 7.864 | 44.868 | 1073 | 542 |
| switch2 | lo | 7.864 | 44.868 | 1 | 1 |
| switch2 | mgmt | 7.864 | 44.868 | 461 | 381 |
| access-switch | ether1 | 7.865 | 44.868 | 472 | 369 |
| access-switch | ether2 | 7.865 | 44.868 | 350 | 701 |
| access-switch | ether3 | 7.865 | 44.868 | 1069 | 556 |
| access-switch | ether4 | 7.865 | 44.868 | 1164 | 1339 |
| access-switch | lo | 7.865 | 44.868 | 1 | 1 |
| access-switch | mgmt | 7.865 | 44.868 | 474 | 369 |
| access-switch | uplink | 7.865 | 44.868 | 1419 | 1257 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.876 | 47.876 | 24 | 23 |
| switch1 | ether2 | 44.876 | 47.876 | 6 | 6 |
| switch1 | ether3 | 44.876 | 47.876 | 90 | 31 |
| switch1 | ether4 | 44.876 | 47.876 | 31 | 90 |
| switch1 | access-switch | 44.876 | 47.876 | 90 | 31 |
| switch1 | host2 | 44.876 | 47.876 | 31 | 90 |
| switch1 | mgmt | 44.876 | 47.876 | 24 | 23 |
| switch2 | ether1 | 44.868 | 47.868 | 24 | 23 |
| switch2 | ether2 | 44.868 | 47.868 | 6 | 6 |
| switch2 | ether3 | 44.868 | 47.868 | 32 | 91 |
| switch2 | ether4 | 44.868 | 47.868 | 91 | 33 |
| switch2 | access-switch | 44.868 | 47.868 | 32 | 91 |
| switch2 | host2 | 44.868 | 47.868 | 91 | 33 |
| switch2 | mgmt | 44.868 | 47.868 | 24 | 23 |
| access-switch | ether1 | 44.868 | 47.869 | 26 | 24 |
| access-switch | ether2 | 44.868 | 47.869 | 32 | 91 |
| access-switch | ether3 | 44.868 | 47.869 | 91 | 32 |
| access-switch | ether4 | 44.868 | 47.869 | 117 | 117 |
| access-switch | mgmt | 44.868 | 47.869 | 26 | 24 |
| access-switch | uplink | 44.868 | 47.869 | 123 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00048 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00115 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.136 | 3.864 | 118 | 46 |
| host2 | eth2 | -0.136 | 3.864 | 42 | 126 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.864 | 7.865 | 122 | 44 |
| host2 | eth2 | 3.864 | 7.865 | 43 | 121 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.865 | 44.870 | 868 | 261 |
| host2 | eth2 | 7.865 | 44.870 | 542 | 1072 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 44.870 | 47.871 | 88 | 32 |
| host2 | eth2 | 44.870 | 47.871 | 32 | 88 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.182 | test | primary-reboot started in lab medium-mlag-rstp |
| -0.617 | state | lab state before the test, try 1: pass |
| -0.584 | access-switch log | script,info networka primary-reboot start |
| -0.536 | switch1 log | script,info networka primary-reboot start |
| -0.490 | switch2 log | script,info networka primary-reboot start |
| -0.483 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.138 | state | check before the steps: pass |
| -0.138 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.138 | state | All three switches run RSTP. pass |
| -0.138 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.138 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.138 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.138 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.138 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.138 | state | watching host bonds on host1, host2 |
| -0.137 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.137 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.137 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.137 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.136 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e2:8c:03 |
| -0.136 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e2:8c:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.039 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.039 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.039 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.047 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.048 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.048 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.028 | quiet window | clean |
| 4.028 | step | Baseline |
| 4.039 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.039 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.039 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.047 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.048 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.048 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.029 | step | Reboot switch1 |
| 8.048 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.048 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.048 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.109 | reboot | dispatching the reboot to switch1 |
| 8.140 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.140 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.140 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.140 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.140 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.140 | switch2 log | bridge,warning "bridge" peer link down |
| 8.142 | reboot | switch1 command returned: accepted |
| 8.142 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.142 | switch1 log | bridge,warning "bridge" peer link down |
| 8.312 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25 |
| 8.312 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 25 of 25; lost replies seen at access-switch:eth1 0 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25 |
| 8.320 | host1-via-switch1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at access-switch:eth1 27 of 27, access-switch:eth2 0 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.863 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.864 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.908 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.908 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.908 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 10.866 | host2 eth1 | eligible yes → no; between 9.865 and 10.922 s |
| 10.901 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.901 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.901 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 12.908 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.908 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.908 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.870 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.908 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.908 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.908 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.238 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.912 | host1-via-switch1-to-host2 | 70 pings lost at one ping every 100 ms, traffic stopped for 7.176 to 7.384 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 69 of 70, access-switch:eth2 1 of 70, host2:eth1 0 of 70, host2:eth2 1 of 70; lost replies seen at access-switch:eth1 0 of 70, access-switch:eth2 0 of 70, host2:eth1 1 of 70, host2:eth2 0 of 70 |
| 16.008 | host1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.073 to 7.28 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 69 of 69, host2:eth1 0 of 69, host2:eth2 69 of 69; lost replies seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 69 of 69, host2:eth2 0 of 69 |
| 16.008 | host2-to-host1 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 69 of 69, host2:eth2 0 of 69 |
| 16.452 | recovery | full lab state after reboot of switch1: fail |
| 16.908 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.908 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.908 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.234 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.908 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.909 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.909 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.144 | switch1 log | bridge,warning "bridge" peer link down |
| 19.235 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.909 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.909 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.909 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.234 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.729 | recovery | full lab state after reboot of switch1: fail |
| 22.867 | host2 eth1 | eligible no → yes; between 21.867 and 22.921 s |
| 22.909 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.909 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.909 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.150 | switch1 log | bridge,stp ether2:0  learning |
| 23.150 | switch2 log | bridge,stp ether2:0  learning |
| 23.150 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.150 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.150 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.152 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.152 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.152 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.152 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.152 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.152 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.154 | switch1 log | interface,info access-switch link down |
| 23.154 | switch1 log | interface,info access-switch link up |
| 23.157 | switch1 log | interface,info host2 link down |
| 23.157 | switch1 log | interface,info host2 link up |
| 23.159 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.160 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.161 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.161 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.161 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.161 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.161 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.161 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.161 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.163 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.163 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.163 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.163 | switch1 log | bridge,stp host2:0  learning |
| 23.163 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.163 | switch1 log | bridge,stp host2:0  forwarding |
| 23.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.164 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.164 | switch1 log | bridge,stp access-switch:0  learning |
| 23.164 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.164 | switch1 log | bridge,stp access-switch:0  forwarding |
| 23.164 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.164 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.164 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.165 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.165 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.166 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.866 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.871 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.235 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.235 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.235 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.234 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.234 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.909 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.909 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.235 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.235 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.235 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.232 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.001 | recovery | full lab state after reboot of switch1: pass |
| 30.235 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.235 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.235 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.235 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.235 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.235 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.236 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.236 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.236 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.236 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.236 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.236 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.239 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.239 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.239 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.239 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.239 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.239 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.232 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.232 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.001 | step | Reboot recovery |
| 46.232 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.002 | state | MLAG-state sampling stopped |
| 48.002 | state | host-bond sampling stopped |
| 48.002 | steps | last step ended |
| 48.232 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.233 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.233 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.933 | state | check after the steps: pass |
| 48.933 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.933 | state | All three switches run RSTP. pass |
| 48.933 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 48.933 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 48.933 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.933 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.933 | streams | measurement ended; captures wait for final replies |
| 49.444 | stopped | captures and streams stopped |
| 49.467 | access-switch log | script,info networka primary-reboot end |
| 49.491 | switch1 log | script,info networka primary-reboot end |
| 49.525 | switch2 log | script,info networka primary-reboot end |
| 49.535 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
