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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 78 at one ping every 100 ms | 7.07203 to 8.27268 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 84 at one ping every 100 ms | 7.68003 to 7.88805 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 83 at one ping every 100 ms | 7.69603 to 7.90403 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 78 at one ping every 100 ms | 7.69605 to 7.90503 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 13 s at +16.2832 s.
- Full lab state was pass at +23.8149 s, against a 60 s limit.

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

- switch1 · 40 samples, 4 unreachable, longest interval 5.00502 s.
- switch2 · 52 samples, 0 unreachable, longest interval 1.00406 s.
- access-switch · 52 samples, 0 unreachable, longest interval 1.00379 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.864 s; first unreachable sample: switch1 at 8.859 s; traffic back: host1-to-host2 at 15.382 s, host2-to-host1 at 15.998 s, host1-via-switch1-to-host2 at 16.006 s, host1-via-switch2-to-host2 at 16.014 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.142 | 3.858 | 34 | 29 |
| switch1 | ether2 | -0.142 | 3.858 | 10 | 10 |
| switch1 | ether3 | -0.142 | 3.858 | 92 | 32 |
| switch1 | ether4 | -0.142 | 3.858 | 32 | 91 |
| switch1 | access-switch | -0.142 | 3.858 | 92 | 32 |
| switch1 | host2 | -0.142 | 3.858 | 32 | 91 |
| switch1 | mgmt | -0.142 | 3.858 | 34 | 28 |
| switch2 | ether1 | -0.141 | 3.863 | 31 | 28 |
| switch2 | ether2 | -0.141 | 3.863 | 10 | 10 |
| switch2 | ether3 | -0.141 | 3.863 | 39 | 109 |
| switch2 | ether4 | -0.141 | 3.863 | 108 | 39 |
| switch2 | access-switch | -0.141 | 3.863 | 39 | 109 |
| switch2 | host2 | -0.141 | 3.863 | 108 | 39 |
| switch2 | mgmt | -0.141 | 3.863 | 31 | 27 |
| access-switch | ether1 | -0.140 | 3.864 | 35 | 28 |
| access-switch | ether2 | -0.140 | 3.864 | 39 | 111 |
| access-switch | ether3 | -0.140 | 3.864 | 109 | 39 |
| access-switch | ether4 | -0.140 | 3.864 | 140 | 140 |
| access-switch | mgmt | -0.140 | 3.864 | 34 | 26 |
| access-switch | uplink | -0.140 | 3.864 | 148 | 150 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.858 | 7.858 | 33 | 28 |
| switch1 | ether2 | 3.858 | 7.858 | 10 | 10 |
| switch1 | ether3 | 3.858 | 7.858 | 123 | 43 |
| switch1 | ether4 | 3.858 | 7.858 | 43 | 121 |
| switch1 | access-switch | 3.858 | 7.858 | 123 | 43 |
| switch1 | host2 | 3.858 | 7.858 | 43 | 121 |
| switch1 | mgmt | 3.858 | 7.858 | 33 | 28 |
| switch2 | ether1 | 3.863 | 7.864 | 32 | 31 |
| switch2 | ether2 | 3.863 | 7.864 | 10 | 11 |
| switch2 | ether3 | 3.863 | 7.864 | 42 | 120 |
| switch2 | ether4 | 3.863 | 7.864 | 121 | 43 |
| switch2 | access-switch | 3.863 | 7.864 | 42 | 120 |
| switch2 | host2 | 3.863 | 7.864 | 121 | 43 |
| switch2 | mgmt | 3.863 | 7.864 | 31 | 30 |
| access-switch | ether1 | 3.864 | 7.865 | 40 | 28 |
| access-switch | ether2 | 3.864 | 7.865 | 42 | 124 |
| access-switch | ether3 | 3.864 | 7.865 | 120 | 42 |
| access-switch | ether4 | 3.864 | 7.865 | 157 | 156 |
| access-switch | mgmt | 3.864 | 7.865 | 40 | 28 |
| access-switch | uplink | 3.864 | 7.865 | 162 | 166 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.858 | 47.877 | 421 | 313 |
| switch1 | ether2 | 7.858 | 47.877 | 87 | 78 |
| switch1 | ether3 | 7.858 | 47.877 | 613 | 219 |
| switch1 | ether4 | 7.858 | 47.877 | 223 | 608 |
| switch1 | access-switch | 7.858 | 47.877 | 613 | 219 |
| switch1 | bridge | 7.858 | 47.877 | 2 | 0 |
| switch1 | host2 | 7.858 | 47.877 | 223 | 608 |
| switch1 | lo | 7.858 | 47.877 | 2 | 2 |
| switch1 | mgmt | 7.858 | 47.877 | 397 | 296 |
| switch2 | ether1 | 7.864 | 47.868 | 441 | 370 |
| switch2 | ether2 | 7.864 | 47.868 | 84 | 96 |
| switch2 | ether3 | 7.864 | 47.868 | 674 | 1077 |
| switch2 | ether4 | 7.864 | 47.868 | 1070 | 667 |
| switch2 | access-switch | 7.864 | 47.868 | 674 | 1077 |
| switch2 | bridge | 7.864 | 47.868 | 4 | 0 |
| switch2 | host2 | 7.864 | 47.868 | 1070 | 667 |
| switch2 | lo | 7.864 | 47.868 | 1 | 1 |
| switch2 | mgmt | 7.864 | 47.868 | 442 | 368 |
| access-switch | ether1 | 7.865 | 47.869 | 481 | 367 |
| access-switch | ether2 | 7.865 | 47.869 | 240 | 660 |
| access-switch | ether3 | 7.865 | 47.869 | 1077 | 674 |
| access-switch | ether4 | 7.865 | 47.869 | 1236 | 1462 |
| access-switch | lo | 7.865 | 47.869 | 1 | 1 |
| access-switch | mgmt | 7.865 | 47.869 | 482 | 365 |
| access-switch | uplink | 7.865 | 47.869 | 1317 | 1334 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.877 | 50.877 | 26 | 24 |
| switch1 | ether2 | 47.877 | 50.877 | 8 | 13 |
| switch1 | ether3 | 47.877 | 50.877 | 92 | 32 |
| switch1 | ether4 | 47.877 | 50.877 | 32 | 90 |
| switch1 | access-switch | 47.877 | 50.877 | 92 | 32 |
| switch1 | host2 | 47.877 | 50.877 | 32 | 90 |
| switch1 | mgmt | 47.877 | 50.877 | 26 | 24 |
| switch2 | ether1 | 47.868 | 50.868 | 24 | 24 |
| switch2 | ether2 | 47.868 | 50.868 | 13 | 8 |
| switch2 | ether3 | 47.868 | 50.868 | 37 | 90 |
| switch2 | ether4 | 47.868 | 50.868 | 94 | 32 |
| switch2 | access-switch | 47.868 | 50.868 | 37 | 90 |
| switch2 | host2 | 47.868 | 50.868 | 94 | 32 |
| switch2 | lo | 47.868 | 50.868 | 1 | 1 |
| switch2 | mgmt | 47.868 | 50.868 | 26 | 26 |
| access-switch | ether1 | 47.869 | 50.869 | 25 | 23 |
| access-switch | ether2 | 47.869 | 50.869 | 31 | 91 |
| access-switch | ether3 | 47.869 | 50.869 | 90 | 37 |
| access-switch | ether4 | 47.869 | 50.869 | 120 | 116 |
| access-switch | mgmt | 47.869 | 50.869 | 25 | 23 |
| access-switch | uplink | 47.869 | 50.869 | 121 | 128 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 52 samples, 0 unreachable, longest interval 1.0029 s.
- host2 · 52 samples, 0 unreachable, longest interval 1.00236 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.139 | 3.864 | 118 | 41 |
| host2 | eth2 | -0.139 | 3.864 | 41 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.864 | 7.864 | 121 | 43 |
| host2 | eth2 | 3.864 | 7.864 | 44 | 121 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.864 | 47.869 | 685 | 242 |
| host2 | eth2 | 7.864 | 47.869 | 667 | 1070 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 47.869 | 50.869 | 89 | 36 |
| host2 | eth2 | 47.869 | 50.869 | 32 | 98 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.046 | test | primary-reboot started in lab medium-mlag-rstp |
| -1.460 | state | lab state before the test, try 1: pass |
| -1.427 | access-switch log | script,info networka primary-reboot start |
| -1.397 | switch1 log | script,info networka primary-reboot start |
| -1.369 | switch2 log | script,info networka primary-reboot start |
| -1.362 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.143 | state | check before the steps: pass |
| -0.143 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.143 | state | All three switches run RSTP. pass |
| -0.143 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.143 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.143 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.143 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.143 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.143 | state | watching host bonds on host1, host2 |
| -0.142 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.141 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.140 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.140 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.139 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:7e:59:03 |
| -0.139 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:7e:59:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.115 | capture | started at host1:via-switch2 |
| -0.087 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.087 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.087 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.914 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.914 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.914 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.912 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.912 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.912 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.143 | quiet window | clean |
| 4.143 | step | Baseline |
| 5.912 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.913 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.913 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.912 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.912 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.912 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.143 | step | Reboot switch1 |
| 8.236 | reboot | dispatching the reboot to switch1 |
| 8.268 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.268 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.268 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.268 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.268 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 8.268 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.268 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.268 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.269 | reboot | switch1 command returned: accepted |
| 8.270 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.270 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.270 | switch2 log | bridge,warning "bridge" peer link down |
| 8.270 | access-switch log | bridge,stp uplink:0  discarding |
| 8.271 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.272 | switch1 log | bridge,warning "bridge" peer link down |
| 8.310 | host1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 8.273 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69 |
| 8.310 | host1-via-switch1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 75, access-switch:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75 |
| 8.318 | host2-to-host1 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.68 to 7.888 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 76, access-switch:eth2 11 of 76, host2:eth1 30 of 76, host2:eth2 15 of 76 |
| 8.318 | host1-via-switch2-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.905 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 75, access-switch:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75 |
| 8.859 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.864 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.865 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:7e:59:03 → 52:54:00:c6:16:03; between 7.864 and 8.930 s |
| 10.029 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.865 | host2 eth1 | eligible yes → no; between 10.864 and 11.919 s |
| 12.039 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.040 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.071 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.071 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 14.071 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 14.071 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 14.071 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.865 | host2 eth1 | partner system 52:54:00:7e:59:03 → 00:00:00:00:00:00; between 13.865 and 14.930 s |
| 14.865 | host2 eth2 | eligible no → yes; between 13.865 and 14.930 s |
| 15.070 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.070 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.070 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 16.040 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.041 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.041 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.041 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.041 | access-switch log | bridge,stp uplink:0  becomes Root |
| 16.041 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 16.041 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 16.041 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 16.041 | access-switch log | bridge,stp uplink:0  learning |
| 16.041 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 16.041 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 16.041 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.041 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.041 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 16.043 | access-switch log | bridge,stp uplink:0  forwarding |
| 16.043 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 16.043 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.039 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.039 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.039 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.040 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.040 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.040 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.040 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.041 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.041 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.913 | switch2 log | bridge,stp ether2:0  learning |
| 23.914 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.914 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.914 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.914 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.914 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.914 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.914 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.914 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.914 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.914 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.916 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.916 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.917 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.917 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.941 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.146 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.212 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.214 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3 |
| 24.222 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.230 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.865 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.866 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:7e:59:03; between 23.865 and 24.931 s |
| 24.866 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:c6:16:03 → 52:54:00:7e:59:03; between 23.865 and 24.931 s |
| 24.873 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.944 | switch1 log | interface,info lo link up |
| 24.944 | switch1 log | interface,info mgmt link up |
| 24.944 | switch1 log | bridge,stp ether2:0  learning |
| 24.944 | switch1 log | bridge,stp ether2:0  forwarding |
| 24.944 | switch1 log | interface,info access-switch link up |
| 24.944 | switch1 log | interface,info host2 link up |
| 24.944 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 24.944 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 24.944 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 24.944 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 24.944 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 24.944 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.944 | switch1 log | bridge,stp host2:0  becomes Designated |
| 24.944 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.944 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 24.944 | switch1 log | bridge,stp host2:0  learning |
| 24.944 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 24.944 | switch1 log | bridge,stp host2:0  forwarding |
| 24.959 | switch1 log | script,error collector logging could not find the active management route |
| 25.079 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.746 | recovery | full lab state after reboot of switch1: fail |
| 26.039 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.039 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.079 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.542 | host1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.727 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 6, access-switch:eth2 6 of 6, host2:eth1 0 of 6, host2:eth2 6 of 6; lost replies seen at access-switch:eth1 0 of 6, access-switch:eth2 0 of 6, host2:eth1 6 of 6, host2:eth2 0 of 6 |
| 26.606 | host2-to-host1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 5, access-switch:eth2 0 of 5, host2:eth1 5 of 5, host2:eth2 0 of 5 |
| 26.614 | host1-via-switch1-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination; lost requests seen at access-switch:eth1 5 of 5, access-switch:eth2 0 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5 |
| 26.867 | host2 eth1 | eligible no → yes; between 25.866 and 26.921 s |
| 27.079 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.079 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.079 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.079 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 27.079 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.079 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.079 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 27.080 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.080 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 27.080 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 27.080 | switch1 log | bridge,stp access-switch:0  learning |
| 27.080 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 27.080 | switch1 log | bridge,stp access-switch:0  forwarding |
| 27.080 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 27.080 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 27.080 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 27.080 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.080 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 27.080 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 27.080 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.080 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.078 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.078 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.078 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.058 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 30.078 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 30.078 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 31.085 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.085 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.085 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.051 | recovery | full lab state after reboot of switch1: pass |
| 33.080 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.080 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.080 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.079 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.080 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.080 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.080 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.080 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.080 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.080 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.081 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.081 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.080 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.081 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.081 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.081 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.081 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.081 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.081 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.081 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.081 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.081 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.082 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.082 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.051 | step | Reboot recovery |
| 49.082 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.082 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.082 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.052 | state | MLAG-state sampling stopped |
| 51.052 | state | host-bond sampling stopped |
| 51.053 | steps | last step ended |
| 51.081 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.082 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.082 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 52.880 | state | check after the steps: pass |
| 52.880 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 52.880 | state | All three switches run RSTP. pass |
| 52.880 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 52.880 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 52.880 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 52.880 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 52.880 | streams | measurement ended; captures wait for final replies |
| 53.086 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.087 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.087 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.394 | stopped | captures and streams stopped |
| 53.418 | access-switch log | script,info networka primary-reboot end |
| 53.441 | switch1 log | script,info networka primary-reboot end |
| 53.471 | switch2 log | script,info networka primary-reboot end |
| 53.475 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
