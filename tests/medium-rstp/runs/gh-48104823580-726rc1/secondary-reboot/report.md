# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2.

- Step Reboot switch2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 58 at one ping every 100 ms | 5.71999 to 5.92465 s | fail |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 58 at one ping every 100 ms | 5.72 to 5.92489 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 109 s. The switch reported 4 s at +6.30407 s.
- Full lab state was pass at +19.9704 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 48 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 44 samples, 2 unreachable, longest interval 5.00694 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00026 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.881 s; first unreachable sample: switch2 at 8.882 s; traffic back: host1-to-host2 at 14.032 s, host2-to-host1 at 14.032 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.120 | 3.881 | 34 | 29 |
| switch1 | ether2 | -0.120 | 3.881 | 70 | 11 |
| switch1 | ether3 | -0.120 | 3.881 | 125 | 4 |
| switch1 | ether4 | -0.120 | 3.881 | 3 | 124 |
| switch1 | access-switch | -0.120 | 3.881 | 125 | 4 |
| switch1 | host2 | -0.120 | 3.881 | 3 | 124 |
| switch1 | mgmt | -0.120 | 3.881 | 34 | 29 |
| switch2 | ether1 | -0.119 | 3.881 | 44 | 40 |
| switch2 | ether2 | -0.119 | 3.881 | 11 | 74 |
| switch2 | ether3 | -0.119 | 3.881 | 3 | 68 |
| switch2 | ether4 | -0.119 | 3.881 | 68 | 4 |
| switch2 | access-switch | -0.119 | 3.881 | 3 | 68 |
| switch2 | host2 | -0.119 | 3.881 | 68 | 4 |
| switch2 | mgmt | -0.119 | 3.881 | 43 | 39 |
| access-switch | ether1 | -0.120 | 3.881 | 85 | 66 |
| access-switch | ether2 | -0.120 | 3.881 | 3 | 132 |
| access-switch | ether3 | -0.120 | 3.881 | 68 | 3 |
| access-switch | ether4 | -0.120 | 3.881 | 126 | 65 |
| access-switch | mgmt | -0.120 | 3.881 | 85 | 66 |
| access-switch | uplink | -0.120 | 3.881 | 71 | 135 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.881 | 7.881 | 33 | 29 |
| switch1 | ether2 | 3.881 | 7.881 | 89 | 17 |
| switch1 | ether3 | 3.881 | 7.881 | 158 | 8 |
| switch1 | ether4 | 3.881 | 7.881 | 7 | 156 |
| switch1 | access-switch | 3.881 | 7.881 | 158 | 8 |
| switch1 | host2 | 3.881 | 7.881 | 7 | 156 |
| switch1 | mgmt | 3.881 | 7.881 | 33 | 29 |
| switch2 | ether1 | 3.881 | 7.881 | 27 | 27 |
| switch2 | ether2 | 3.881 | 7.881 | 17 | 89 |
| switch2 | ether3 | 3.881 | 7.881 | 9 | 85 |
| switch2 | ether4 | 3.881 | 7.881 | 89 | 5 |
| switch2 | access-switch | 3.881 | 7.881 | 9 | 85 |
| switch2 | host2 | 3.881 | 7.881 | 89 | 5 |
| switch2 | lo | 3.881 | 7.881 | 1 | 1 |
| switch2 | mgmt | 3.881 | 7.881 | 29 | 29 |
| access-switch | ether1 | 3.881 | 7.881 | 41 | 28 |
| access-switch | ether2 | 3.881 | 7.881 | 8 | 159 |
| access-switch | ether3 | 3.881 | 7.881 | 85 | 9 |
| access-switch | ether4 | 3.881 | 7.881 | 163 | 77 |
| access-switch | lo | 3.881 | 7.881 | 1 | 1 |
| access-switch | mgmt | 3.881 | 7.881 | 43 | 29 |
| access-switch | uplink | 3.881 | 7.881 | 93 | 168 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.881 | 43.884 | 447 | 368 |
| switch1 | ether2 | 7.881 | 43.884 | 474 | 84 |
| switch1 | ether3 | 7.881 | 43.884 | 1391 | 219 |
| switch1 | ether4 | 7.881 | 43.884 | 225 | 1368 |
| switch1 | access-switch | 7.881 | 43.884 | 1391 | 219 |
| switch1 | bridge | 7.881 | 43.884 | 4 | 0 |
| switch1 | host2 | 7.881 | 43.884 | 225 | 1368 |
| switch1 | lo | 7.881 | 43.884 | 1 | 1 |
| switch1 | mgmt | 7.881 | 43.884 | 448 | 365 |
| switch2 | ether1 | 7.881 | 43.890 | 523 | 399 |
| switch2 | ether2 | 7.881 | 43.890 | 76 | 443 |
| switch2 | ether3 | 7.881 | 43.890 | 43 | 407 |
| switch2 | ether4 | 7.881 | 43.890 | 414 | 31 |
| switch2 | access-switch | 7.881 | 43.890 | 43 | 407 |
| switch2 | bridge | 7.881 | 43.890 | 11 | 0 |
| switch2 | host2 | 7.881 | 43.890 | 414 | 31 |
| switch2 | lo | 7.881 | 43.890 | 2 | 2 |
| switch2 | mgmt | 7.881 | 43.890 | 499 | 380 |
| access-switch | ether1 | 7.881 | 43.884 | 468 | 359 |
| access-switch | ether2 | 7.881 | 43.884 | 219 | 1387 |
| access-switch | ether3 | 7.881 | 43.884 | 437 | 51 |
| access-switch | ether4 | 7.881 | 43.884 | 1176 | 638 |
| access-switch | lo | 7.881 | 43.884 | 1 | 1 |
| access-switch | mgmt | 7.881 | 43.884 | 468 | 356 |
| access-switch | uplink | 7.881 | 43.884 | 656 | 1438 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.884 | 46.884 | 29 | 24 |
| switch1 | ether2 | 43.884 | 46.884 | 64 | 8 |
| switch1 | ether3 | 43.884 | 46.884 | 118 | 3 |
| switch1 | ether4 | 43.884 | 46.884 | 2 | 117 |
| switch1 | access-switch | 43.884 | 46.884 | 118 | 3 |
| switch1 | host2 | 43.884 | 46.884 | 2 | 117 |
| switch1 | mgmt | 43.884 | 46.884 | 29 | 24 |
| switch2 | ether1 | 43.890 | 46.891 | 23 | 23 |
| switch2 | ether2 | 43.890 | 46.891 | 8 | 66 |
| switch2 | ether3 | 43.890 | 46.891 | 2 | 61 |
| switch2 | ether4 | 43.890 | 46.891 | 60 | 3 |
| switch2 | access-switch | 43.890 | 46.891 | 2 | 61 |
| switch2 | host2 | 43.890 | 46.891 | 60 | 3 |
| switch2 | mgmt | 43.890 | 46.891 | 23 | 23 |
| access-switch | ether1 | 43.884 | 46.884 | 27 | 20 |
| access-switch | ether2 | 43.884 | 46.884 | 3 | 121 |
| access-switch | ether3 | 43.884 | 46.884 | 61 | 2 |
| access-switch | ether4 | 43.884 | 46.884 | 116 | 58 |
| access-switch | mgmt | 43.884 | 46.884 | 27 | 20 |
| access-switch | uplink | 43.884 | 46.884 | 64 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00103 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00029 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.116 | 3.884 | 156 | 3 |
| host2 | eth2 | -0.116 | 3.884 | 4 | 80 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.884 | 7.884 | 160 | 7 |
| host2 | eth2 | 3.884 | 7.884 | 5 | 91 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.884 | 43.887 | 1364 | 225 |
| host2 | eth2 | 7.884 | 43.887 | 38 | 445 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.887 | 46.888 | 119 | 2 |
| host2 | eth2 | 43.887 | 46.888 | 4 | 61 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 471 frames at one every 100 ms, 0 returned to the sender, 39 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 472 frames at one every 100 ms, 0 returned to the sender, 40 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.967 | test | secondary-reboot started in lab medium-mlag-rstp |
| -1.435 | state | lab state before the test, try 1: pass |
| -1.416 | access-switch log | script,info networka secondary-reboot start |
| -1.387 | switch1 log | script,info networka secondary-reboot start |
| -1.359 | switch2 log | script,info networka secondary-reboot start |
| -1.358 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.130 | state | All three switches run RSTP. pass |
| -0.130 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.130 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.130 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.130 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.120 | state | watching host bonds on host1, host2 |
| -0.120 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.119 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.116 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:58:93:03 |
| -0.116 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:58:93:03 |
| -0.107 | capture | started at host1:eth1 |
| -0.057 | capture | started at host2:bond0 |
| -0.057 | capture | started at host2:eth1 |
| -0.057 | capture | started at host2:eth2 |
| -0.004 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.051 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.051 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.051 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.053 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.053 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.053 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.044 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.044 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.044 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.150 | quiet window | clean |
| 4.150 | step | Baseline |
| 6.044 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.044 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.044 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.044 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.044 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.044 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.150 | step | Reboot switch2 |
| 8.216 | reboot | dispatching the reboot to switch2 |
| 8.246 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.247 | switch1 log | bridge,warning "bridge" peer link down |
| 8.247 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.248 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 8.248 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.248 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.248 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.248 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 8.248 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.248 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.248 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.249 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.249 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.249 | switch2 log | bridge,warning "bridge" peer link down |
| 8.249 | reboot | switch2 command returned: accepted |
| 8.249 | access-switch log | bridge,stp uplink:0  discarding |
| 8.312 | host2-to-host1 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.925 s, request absent at destination |
| 8.312 | host1-to-host2 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.925 s, request absent at destination |
| 8.881 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.882 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.884 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:58:93:03 → 52:54:00:f4:1b:03 |
| 10.044 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.044 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.044 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 12.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.045 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 14.045 | access-switch log | bridge,stp uplink:0  learning |
| 14.045 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 14.045 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 14.046 | access-switch log | bridge,stp uplink:0  forwarding |
| 14.046 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 14.889 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.970 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 14.970 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 14.970 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 14.970 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.970 | switch2 log | bridge,stp host2:0  becomes Designated |
| 14.970 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.970 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 14.970 | switch2 log | bridge,stp host2:0  learning |
| 14.970 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 14.970 | switch2 log | bridge,stp host2:0  forwarding |
| 14.970 | switch2 log | interface,info lo link up |
| 14.970 | switch2 log | interface,info mgmt link up |
| 14.970 | switch2 log | interface,info access-switch link up |
| 14.970 | switch2 log | interface,info host2 link up |
| 14.970 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.716 | recovery | full lab state after reboot of switch2: fail |
| 16.044 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.044 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.044 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.971 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.044 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.044 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.044 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.871 | switch2 log | bridge,warning "bridge" peer link down |
| 18.971 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.044 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.044 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.044 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.971 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.937 | recovery | full lab state after reboot of switch2: fail |
| 22.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.971 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.245 | switch2 log | bridge,stp ether2:0  learning |
| 23.245 | switch1 log | bridge,stp ether2:0  learning |
| 23.245 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.245 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.245 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.245 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.245 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.245 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.246 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.247 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.247 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.247 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.247 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.248 | switch2 log | interface,info access-switch link down |
| 23.248 | switch2 log | interface,info access-switch link up |
| 23.249 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.249 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.251 | switch2 log | interface,info host2 link down |
| 23.251 | switch2 log | interface,info host2 link up |
| 23.253 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.253 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.253 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.254 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.254 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.255 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.255 | switch2 log | bridge,stp host2:0  learning |
| 23.255 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.255 | switch2 log | bridge,stp host2:0  forwarding |
| 23.256 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.256 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.256 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.257 | switch2 log | bridge,stp access-switch:0  learning |
| 23.257 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.257 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.257 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.257 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.257 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.257 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.258 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.592 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 23.592 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 23.882 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.886 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:f4:1b:03 → 52:54:00:58:93:03 |
| 23.889 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.971 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.971 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.045 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.045 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.186 | recovery | full lab state after reboot of switch2: pass |
| 30.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.046 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.046 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.046 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.045 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.045 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.045 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.046 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.046 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.046 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.046 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.046 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.046 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.046 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.046 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.046 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.047 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.047 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.047 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.186 | step | Reboot recovery |
| 46.046 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.046 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.046 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.186 | state | MLAG-state sampling stopped |
| 47.187 | state | host-bond sampling stopped |
| 47.187 | steps | last step ended |
| 48.049 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.049 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.049 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.047 | state | check after the steps: pass |
| 49.047 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.047 | state | All three switches run RSTP. pass |
| 49.047 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 49.047 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.047 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.047 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.047 | streams | measurement ended; captures wait for final replies |
| 49.555 | stopped | captures and streams stopped |
| 49.582 | access-switch log | script,info networka secondary-reboot end |
| 49.613 | switch1 log | script,info networka secondary-reboot end |
| 49.639 | switch2 log | script,info networka secondary-reboot end |
| 49.639 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
