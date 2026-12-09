# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 90 at one ping every 100 ms | 7.38403 to 7.59201 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 91 at one ping every 100 ms | 7.36804 to 7.57603 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 58 s. The switch reported 5 s at +8.32488 s.
- Full lab state was pass at +22.0829 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 45 samples, 2 unreachable, longest interval 5.0244 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00012 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00321 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.707 s; first unreachable sample: switch1 at 8.707 s; traffic back: host1-to-host2 at 15.496 s, host2-to-host1 at 15.480 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.294 | 3.706 | 134 | 106 |
| switch1 | ether2 | -0.294 | 3.706 | 30 | 30 |
| switch1 | ether3 | -0.294 | 3.706 | 96 | 13 |
| switch1 | ether4 | -0.294 | 3.706 | 18 | 82 |
| switch1 | access-switch | -0.294 | 3.706 | 96 | 13 |
| switch1 | host2 | -0.294 | 3.706 | 18 | 82 |
| switch1 | lo | -0.294 | 3.706 | 1 | 1 |
| switch1 | mgmt | -0.294 | 3.706 | 136 | 107 |
| switch2 | ether1 | -0.294 | 3.707 | 129 | 107 |
| switch2 | ether2 | -0.294 | 3.707 | 29 | 29 |
| switch2 | ether3 | -0.294 | 3.707 | 14 | 68 |
| switch2 | ether4 | -0.294 | 3.707 | 72 | 11 |
| switch2 | access-switch | -0.294 | 3.707 | 14 | 68 |
| switch2 | host2 | -0.294 | 3.707 | 72 | 11 |
| switch2 | lo | -0.294 | 3.707 | 1 | 1 |
| switch2 | mgmt | -0.294 | 3.707 | 131 | 107 |
| access-switch | ether1 | -0.293 | 3.707 | 140 | 99 |
| access-switch | ether2 | -0.293 | 3.707 | 14 | 96 |
| access-switch | ether3 | -0.293 | 3.707 | 87 | 15 |
| access-switch | ether4 | -0.293 | 3.707 | 87 | 75 |
| access-switch | lo | -0.293 | 3.707 | 1 | 1 |
| access-switch | mgmt | -0.293 | 3.707 | 142 | 100 |
| access-switch | uplink | -0.293 | 3.707 | 101 | 111 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.706 | 7.706 | 35 | 32 |
| switch1 | ether2 | 3.706 | 7.706 | 9 | 9 |
| switch1 | ether3 | 3.706 | 7.706 | 84 | 4 |
| switch1 | ether4 | 3.706 | 7.706 | 3 | 82 |
| switch1 | access-switch | 3.706 | 7.706 | 84 | 4 |
| switch1 | host2 | 3.706 | 7.706 | 3 | 82 |
| switch1 | mgmt | 3.706 | 7.706 | 35 | 32 |
| switch2 | ether1 | 3.707 | 7.707 | 32 | 28 |
| switch2 | ether2 | 3.707 | 7.707 | 10 | 10 |
| switch2 | ether3 | 3.707 | 7.707 | 4 | 81 |
| switch2 | ether4 | 3.707 | 7.707 | 80 | 3 |
| switch2 | access-switch | 3.707 | 7.707 | 4 | 81 |
| switch2 | host2 | 3.707 | 7.707 | 80 | 3 |
| switch2 | mgmt | 3.707 | 7.707 | 32 | 28 |
| access-switch | ether1 | 3.707 | 7.707 | 33 | 25 |
| access-switch | ether2 | 3.707 | 7.707 | 4 | 84 |
| access-switch | ether3 | 3.707 | 7.707 | 83 | 4 |
| access-switch | ether4 | 3.707 | 7.707 | 79 | 79 |
| access-switch | mgmt | 3.707 | 7.707 | 33 | 25 |
| access-switch | uplink | 3.707 | 7.707 | 87 | 88 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.706 | 45.784 | 519 | 393 |
| switch1 | ether2 | 7.706 | 45.784 | 91 | 81 |
| switch1 | ether3 | 7.706 | 45.784 | 440 | 32 |
| switch1 | ether4 | 7.706 | 45.784 | 43 | 445 |
| switch1 | access-switch | 7.706 | 45.784 | 440 | 32 |
| switch1 | bridge | 7.706 | 45.784 | 11 | 0 |
| switch1 | host2 | 7.706 | 45.784 | 43 | 445 |
| switch1 | lo | 7.706 | 45.784 | 2 | 2 |
| switch1 | mgmt | 7.706 | 45.784 | 494 | 375 |
| switch2 | ether1 | 7.707 | 45.711 | 486 | 404 |
| switch2 | ether2 | 7.707 | 45.711 | 88 | 101 |
| switch2 | ether3 | 7.707 | 45.711 | 205 | 636 |
| switch2 | ether4 | 7.707 | 45.711 | 634 | 202 |
| switch2 | access-switch | 7.707 | 45.711 | 205 | 636 |
| switch2 | bridge | 7.707 | 45.711 | 4 | 0 |
| switch2 | host2 | 7.707 | 45.711 | 634 | 202 |
| switch2 | lo | 7.707 | 45.711 | 1 | 1 |
| switch2 | mgmt | 7.707 | 45.711 | 487 | 402 |
| access-switch | ether1 | 7.707 | 45.715 | 499 | 377 |
| access-switch | ether2 | 7.707 | 45.715 | 40 | 468 |
| access-switch | ether3 | 7.707 | 45.715 | 615 | 204 |
| access-switch | ether4 | 7.707 | 45.715 | 569 | 644 |
| access-switch | lo | 7.707 | 45.715 | 1 | 1 |
| access-switch | mgmt | 7.707 | 45.715 | 500 | 374 |
| access-switch | uplink | 7.707 | 45.715 | 655 | 672 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.784 | 48.784 | 25 | 24 |
| switch1 | ether2 | 45.784 | 48.784 | 6 | 6 |
| switch1 | ether3 | 45.784 | 48.784 | 61 | 3 |
| switch1 | ether4 | 45.784 | 48.784 | 2 | 61 |
| switch1 | access-switch | 45.784 | 48.784 | 61 | 3 |
| switch1 | host2 | 45.784 | 48.784 | 2 | 61 |
| switch1 | mgmt | 45.784 | 48.784 | 25 | 24 |
| switch2 | ether1 | 45.711 | 48.711 | 22 | 21 |
| switch2 | ether2 | 45.711 | 48.711 | 8 | 8 |
| switch2 | ether3 | 45.711 | 48.711 | 3 | 61 |
| switch2 | ether4 | 45.711 | 48.711 | 61 | 3 |
| switch2 | access-switch | 45.711 | 48.711 | 3 | 61 |
| switch2 | host2 | 45.711 | 48.711 | 61 | 3 |
| switch2 | mgmt | 45.711 | 48.711 | 22 | 21 |
| access-switch | ether1 | 45.715 | 48.715 | 26 | 23 |
| access-switch | ether2 | 45.715 | 48.715 | 3 | 62 |
| access-switch | ether3 | 45.715 | 48.715 | 61 | 3 |
| access-switch | ether4 | 45.715 | 48.715 | 58 | 58 |
| access-switch | mgmt | 45.715 | 48.715 | 26 | 23 |
| access-switch | uplink | 45.715 | 48.715 | 64 | 65 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00263 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00182 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.292 | 3.709 | 78 | 5 |
| host2 | eth2 | -0.292 | 3.709 | 6 | 79 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.709 | 7.709 | 80 | 3 |
| host2 | eth2 | 3.709 | 7.709 | 3 | 80 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.709 | 45.714 | 506 | 49 |
| host2 | eth2 | 7.709 | 45.714 | 201 | 615 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.714 | 48.715 | 60 | 3 |
| host2 | eth2 | 45.714 | 48.715 | 3 | 60 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.692 | test | primary-reboot started in lab medium-mlag-rstp |
| -6.961 | state | lab state before the test, try 1: fail |
| -1.621 | state | lab state before the test, try 2: pass |
| -1.587 | access-switch log | script,info networka primary-reboot start |
| -1.551 | switch1 log | script,info networka primary-reboot start |
| -1.520 | switch2 log | script,info networka primary-reboot start |
| -1.518 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -1.103 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.103 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.103 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.295 | state | check before the steps: pass |
| -0.295 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.295 | state | All three switches run RSTP. pass |
| -0.295 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.295 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.295 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.295 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.295 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.295 | state | watching host bonds on host1, host2 |
| -0.294 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.294 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.293 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.293 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.292 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f6:ba:03 |
| -0.292 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f6:ba:03 |
| -0.071 | capture | started at host1:eth1 |
| -0.071 | capture | started at host2:bond0 |
| -0.016 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.902 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.902 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.902 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.901 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.902 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.902 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.890 | quiet window | clean |
| 3.891 | step | Baseline |
| 4.901 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.901 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.901 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.903 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.903 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.903 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.891 | step | Reboot switch1 |
| 7.978 | reboot | dispatching the reboot to switch1 |
| 8.016 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.016 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.016 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.016 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.016 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.016 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.017 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.017 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.017 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.017 | switch2 log | bridge,warning "bridge" peer link down |
| 8.018 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_AGREE |
| 8.018 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.019 | access-switch log | bridge,stp uplink:0  discarding |
| 8.019 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.019 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.019 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.019 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.020 | switch1 log | bridge,warning "bridge" peer link down |
| 8.022 | reboot | switch1 command returned: accepted |
| 8.112 | host1-to-host2 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.384 to 7.592 s, request absent at destination |
| 8.112 | host2-to-host1 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.368 to 7.576 s, request absent at destination |
| 8.707 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.707 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.709 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:f6:ba:03 → 52:54:00:5b:c4:03 |
| 9.474 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.482 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.711 | host2 eth1 | eligible yes → no |
| 13.287 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 13.287 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 13.287 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.287 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 13.287 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.493 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.712 | host2 eth1 | partner system 52:54:00:f6:ba:03 → 00:00:00:00:00:00 |
| 14.712 | host2 eth2 | eligible no → yes |
| 14.731 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.289 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.290 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.290 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.500 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.500 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.500 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.500 | access-switch log | bridge,stp uplink:0  becomes Root |
| 15.500 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.500 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 15.500 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 15.500 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 15.500 | access-switch log | bridge,stp uplink:0  learning |
| 15.500 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 15.500 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 15.501 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.501 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.502 | access-switch log | bridge,stp uplink:0  forwarding |
| 15.502 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 15.502 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.712 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:f6:ba:03 |
| 16.007 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 16.007 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 16.007 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 16.007 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.007 | switch1 log | bridge,stp host2:0  becomes Designated |
| 16.007 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.007 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 16.007 | switch1 log | bridge,stp host2:0  learning |
| 16.007 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 16.007 | switch1 log | bridge,stp host2:0  forwarding |
| 16.007 | switch1 log | interface,info lo link up |
| 16.007 | switch1 log | interface,info mgmt link up |
| 16.008 | switch1 log | interface,info access-switch link up |
| 16.008 | switch1 log | interface,info host2 link up |
| 16.915 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.498 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.498 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.498 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.541 | recovery | full lab state after reboot of switch1: fail |
| 18.916 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.503 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.503 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.503 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.737 | switch1 log | bridge,warning "bridge" peer link down |
| 20.916 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.513 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.513 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.513 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.918 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.020 | switch2 log | bridge,stp ether2:0  learning |
| 23.020 | switch1 log | bridge,stp ether2:0  learning |
| 23.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.021 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.021 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.021 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.023 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.023 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.023 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.023 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.023 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.025 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.028 | switch1 log | interface,info access-switch link down |
| 23.028 | switch1 log | interface,info access-switch link up |
| 23.033 | switch1 log | interface,info host2 link down |
| 23.035 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.035 | switch1 log | interface,info host2 link up |
| 23.037 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.039 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.039 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.039 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.039 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.043 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.043 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.043 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.043 | switch1 log | bridge,stp host2:0  learning |
| 23.043 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.043 | switch1 log | bridge,stp host2:0  forwarding |
| 23.072 | host2-to-host1 | 18 pings lost at one ping every 100 ms, traffic stopped for 1.768 to 1.976 s, reply absent at source, request absent at destination |
| 23.088 | host1-to-host2 | 18 pings lost at one ping every 100 ms, traffic stopped for 1.768 to 1.976 s, reply absent at source, request absent at destination |
| 23.708 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.712 | host2 eth1 | eligible no → yes |
| 23.712 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:5b:c4:03 → 52:54:00:f6:ba:03 |
| 23.782 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.839 | recovery | full lab state after reboot of switch1: fail |
| 24.916 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.917 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.917 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.917 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 24.917 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.917 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.917 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.917 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.917 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.917 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 24.917 | switch1 log | bridge,stp access-switch:0  learning |
| 24.917 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 24.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.918 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.918 | switch1 log | bridge,stp access-switch:0  forwarding |
| 24.918 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 24.918 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.918 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.525 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.525 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.916 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.917 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.917 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.917 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.917 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 28.914 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.915 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.915 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.061 | recovery | full lab state after reboot of switch1: pass |
| 30.917 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.917 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.917 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.917 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.917 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.917 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.917 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.917 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.917 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.917 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.918 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.918 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.062 | step | Reboot recovery |
| 46.918 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.918 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.918 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.918 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.062 | state | MLAG-state sampling stopped |
| 49.062 | state | host-bond sampling stopped |
| 49.063 | steps | last step ended |
| 50.897 | state | check after the steps: pass |
| 50.897 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.897 | state | All three switches run RSTP. pass |
| 50.897 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.897 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.897 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.897 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.897 | streams | measurement ended; captures wait for final replies |
| 50.920 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.920 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.920 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.408 | stopped | captures and streams stopped |
| 51.442 | access-switch log | script,info networka primary-reboot end |
| 51.482 | switch1 log | script,info networka primary-reboot end |
| 51.505 | switch2 log | script,info networka primary-reboot end |
| 51.507 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
