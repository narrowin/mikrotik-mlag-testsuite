# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 128 at one ping every 100 ms | 11.127 to 11.3353 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 128 at one ping every 100 ms | 11.128 to 11.335 s | fail |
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

- Uptime before dispatch was 57 s. The switch reported 5 s at +9.19125 s.
- Full lab state was pass at +16.6957 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 2 unreachable, longest interval 5.01646 s.
- switch2 · 44 samples, 0 unreachable, longest interval 1.00025 s.
- access-switch · 44 samples, 0 unreachable, longest interval 1.00017 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 8.739 s; first unreachable sample: switch1 at 8.739 s; traffic back: host1-to-host2 at 23.582 s, host2-to-host1 at 23.598 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.262 | 3.738 | 132 | 109 |
| switch1 | ether2 | -0.262 | 3.738 | 27 | 26 |
| switch1 | ether3 | -0.262 | 3.738 | 88 | 12 |
| switch1 | ether4 | -0.262 | 3.738 | 16 | 81 |
| switch1 | access-switch | -0.262 | 3.738 | 88 | 12 |
| switch1 | host2 | -0.262 | 3.738 | 16 | 81 |
| switch1 | lo | -0.262 | 3.738 | 1 | 1 |
| switch1 | mgmt | -0.262 | 3.738 | 134 | 110 |
| switch2 | ether1 | -0.262 | 3.739 | 129 | 110 |
| switch2 | ether2 | -0.262 | 3.739 | 26 | 27 |
| switch2 | ether3 | -0.262 | 3.739 | 15 | 85 |
| switch2 | ether4 | -0.262 | 3.739 | 88 | 9 |
| switch2 | access-switch | -0.262 | 3.739 | 15 | 85 |
| switch2 | host2 | -0.262 | 3.739 | 88 | 9 |
| switch2 | lo | -0.262 | 3.739 | 1 | 1 |
| switch2 | mgmt | -0.262 | 3.739 | 131 | 110 |
| access-switch | ether1 | -0.262 | 3.738 | 134 | 101 |
| access-switch | ether2 | -0.262 | 3.738 | 12 | 87 |
| access-switch | ether3 | -0.262 | 3.738 | 84 | 14 |
| access-switch | ether4 | -0.262 | 3.738 | 86 | 74 |
| access-switch | lo | -0.262 | 3.738 | 1 | 1 |
| access-switch | mgmt | -0.262 | 3.738 | 136 | 102 |
| access-switch | uplink | -0.262 | 3.738 | 96 | 101 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.738 | 7.739 | 33 | 30 |
| switch1 | ether2 | 3.738 | 7.739 | 9 | 9 |
| switch1 | ether3 | 3.738 | 7.739 | 85 | 4 |
| switch1 | ether4 | 3.738 | 7.739 | 4 | 83 |
| switch1 | access-switch | 3.738 | 7.739 | 85 | 4 |
| switch1 | host2 | 3.738 | 7.739 | 4 | 83 |
| switch1 | mgmt | 3.738 | 7.739 | 33 | 30 |
| switch2 | ether1 | 3.739 | 7.739 | 31 | 30 |
| switch2 | ether2 | 3.739 | 7.739 | 9 | 9 |
| switch2 | ether3 | 3.739 | 7.739 | 7 | 84 |
| switch2 | ether4 | 3.739 | 7.739 | 84 | 5 |
| switch2 | access-switch | 3.739 | 7.739 | 7 | 84 |
| switch2 | host2 | 3.739 | 7.739 | 84 | 5 |
| switch2 | mgmt | 3.739 | 7.739 | 31 | 30 |
| access-switch | ether1 | 3.738 | 7.739 | 32 | 25 |
| access-switch | ether2 | 3.738 | 7.739 | 4 | 85 |
| access-switch | ether3 | 3.738 | 7.739 | 84 | 7 |
| access-switch | ether4 | 3.738 | 7.739 | 80 | 80 |
| access-switch | mgmt | 3.738 | 7.739 | 32 | 25 |
| access-switch | uplink | 3.738 | 7.739 | 88 | 92 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.739 | 39.990 | 453 | 321 |
| switch1 | ether2 | 7.739 | 39.990 | 85 | 82 |
| switch1 | ether3 | 7.739 | 39.990 | 390 | 26 |
| switch1 | ether4 | 7.739 | 39.990 | 31 | 384 |
| switch1 | access-switch | 7.739 | 39.990 | 390 | 26 |
| switch1 | bridge | 7.739 | 39.990 | 9 | 0 |
| switch1 | host2 | 7.739 | 39.990 | 31 | 384 |
| switch1 | lo | 7.739 | 39.990 | 1 | 1 |
| switch1 | mgmt | 7.739 | 39.990 | 425 | 302 |
| switch2 | ether1 | 7.739 | 39.743 | 382 | 298 |
| switch2 | ether2 | 7.739 | 39.743 | 112 | 91 |
| switch2 | ether3 | 7.739 | 39.743 | 101 | 459 |
| switch2 | ether4 | 7.739 | 39.743 | 435 | 148 |
| switch2 | access-switch | 7.739 | 39.743 | 101 | 459 |
| switch2 | bridge | 7.739 | 39.743 | 2 | 0 |
| switch2 | host2 | 7.739 | 39.743 | 435 | 148 |
| switch2 | lo | 7.739 | 39.743 | 1 | 1 |
| switch2 | mgmt | 7.739 | 39.743 | 383 | 296 |
| access-switch | ether1 | 7.739 | 39.742 | 385 | 301 |
| access-switch | ether2 | 7.739 | 39.742 | 32 | 402 |
| access-switch | ether3 | 7.739 | 39.742 | 459 | 101 |
| access-switch | ether4 | 7.739 | 39.742 | 373 | 490 |
| access-switch | lo | 7.739 | 39.742 | 1 | 1 |
| access-switch | mgmt | 7.739 | 39.742 | 386 | 298 |
| access-switch | uplink | 7.739 | 39.742 | 491 | 503 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 39.990 | 42.990 | 24 | 23 |
| switch1 | ether2 | 39.990 | 42.990 | 8 | 8 |
| switch1 | ether3 | 39.990 | 42.990 | 62 | 3 |
| switch1 | ether4 | 39.990 | 42.990 | 3 | 61 |
| switch1 | access-switch | 39.990 | 42.990 | 62 | 3 |
| switch1 | host2 | 39.990 | 42.990 | 3 | 61 |
| switch1 | mgmt | 39.990 | 42.990 | 24 | 23 |
| switch2 | ether1 | 39.743 | 42.743 | 29 | 22 |
| switch2 | ether2 | 39.743 | 42.743 | 8 | 8 |
| switch2 | ether3 | 39.743 | 42.743 | 4 | 61 |
| switch2 | ether4 | 39.743 | 42.743 | 62 | 4 |
| switch2 | access-switch | 39.743 | 42.743 | 4 | 61 |
| switch2 | host2 | 39.743 | 42.743 | 62 | 4 |
| switch2 | mgmt | 39.743 | 42.743 | 29 | 22 |
| access-switch | ether1 | 39.742 | 42.743 | 26 | 24 |
| access-switch | ether2 | 39.742 | 42.743 | 3 | 62 |
| access-switch | ether3 | 39.742 | 42.743 | 61 | 4 |
| access-switch | ether4 | 39.742 | 42.743 | 59 | 59 |
| access-switch | mgmt | 39.742 | 42.743 | 26 | 24 |
| access-switch | uplink | 39.742 | 42.743 | 64 | 66 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00211 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.0017 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.261 | 3.740 | 77 | 13 |
| host2 | eth2 | -0.261 | 3.740 | 4 | 81 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.740 | 7.740 | 83 | 3 |
| host2 | eth2 | 3.740 | 7.740 | 5 | 83 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.740 | 39.745 | 437 | 36 |
| host2 | eth2 | 7.740 | 39.745 | 148 | 434 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 39.745 | 42.746 | 61 | 3 |
| host2 | eth2 | 39.745 | 42.746 | 4 | 62 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.627 | test | primary-reboot started in lab medium-mlag-rstp |
| -6.930 | state | lab state before the test, try 1: fail |
| -1.586 | state | lab state before the test, try 2: pass |
| -1.554 | access-switch log | script,info networka primary-reboot start |
| -1.523 | switch1 log | script,info networka primary-reboot start |
| -1.484 | switch2 log | script,info networka primary-reboot start |
| -1.477 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -1.160 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.160 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.160 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.263 | state | check before the steps: pass |
| -0.263 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.263 | state | All three switches run RSTP. pass |
| -0.263 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.263 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.263 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.263 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.263 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.263 | state | watching host bonds on host1, host2 |
| -0.262 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.262 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.262 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.261 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.261 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ca:52:03 |
| -0.261 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ca:52:03 |
| -0.058 | capture | started at host1:eth1 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.843 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.843 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.843 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.842 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.842 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.842 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.822 | quiet window | clean |
| 3.822 | step | Baseline |
| 4.843 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.844 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.844 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.843 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.843 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.843 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.823 | step | Reboot switch1 |
| 7.904 | reboot | dispatching the reboot to switch1 |
| 7.947 | reboot | switch1 command returned: accepted |
| 8.086 | host1-to-host2 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.184 s, reply absent at source |
| 8.102 | host2-to-host1 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.977 to 2.184 s, request absent at destination |
| 8.739 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.742 | host2 eth1 | eligible yes → no |
| 12.454 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 12.454 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 12.454 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.454 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.454 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 12.454 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 12.454 | switch2 log | bridge,stp access-switch:0  discarding |
| 12.454 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 12.455 | host1-to-host2 | 108 pings lost at one ping every 100 ms, traffic stopped for 11.127 to 11.335 s, reply absent at source, request absent at destination |
| 12.470 | host2-to-host1 | 108 pings lost at one ping every 100 ms, traffic stopped for 11.128 to 11.335 s, request absent at destination |
| 13.455 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.455 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.455 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 13.743 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:ca:52:03 → 00:00:00:00:00:00 |
| 13.864 | switch2 log | bridge,stp access-switch:0  learning |
| 14.755 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.455 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.455 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.455 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.455 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 15.455 | switch2 log | bridge,stp access-switch:0  discarding |
| 16.490 | switch2 log | bridge,warning "bridge" peer disconnected |
| 16.490 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.491 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.491 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.491 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.491 | access-switch log | bridge,stp uplink:0  becomes Root |
| 16.491 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 16.491 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.491 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 16.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.491 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.491 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 16.491 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 16.491 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 16.491 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.491 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.491 | switch2 log | bridge,warning "bridge" peer link down |
| 16.492 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.492 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.492 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 16.493 | switch2 log | bridge,stp access-switch:0  learning |
| 16.493 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 16.494 | switch2 log | bridge,stp access-switch:0  forwarding |
| 16.495 | switch2 log | bridge,stp ether2:0  learning |
| 16.495 | switch2 log | bridge,stp ether2:0  forwarding |
| 16.495 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 16.495 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.495 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.495 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.495 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.495 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.495 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 16.495 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 16.497 | access-switch log | bridge,stp uplink:0  discarding |
| 16.497 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.743 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:ca:52:03 |
| 17.516 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 17.516 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 17.516 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 17.516 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.516 | switch1 log | bridge,stp host2:0  becomes Designated |
| 17.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 17.516 | switch1 log | bridge,stp host2:0  learning |
| 17.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 17.516 | switch1 log | bridge,stp host2:0  forwarding |
| 17.516 | switch1 log | bridge,stp ether2:0  learning |
| 17.516 | switch1 log | bridge,stp ether2:0  forwarding |
| 17.516 | switch1 log | interface,info lo link up |
| 17.516 | switch1 log | interface,info mgmt link up |
| 17.516 | switch1 log | interface,info access-switch link up |
| 17.516 | switch1 log | interface,info host2 link up |
| 17.516 | switch1 log | interface,info access-switch link down |
| 17.516 | switch1 log | interface,info access-switch link up |
| 17.516 | switch1 log | interface,info host2 link down |
| 17.516 | switch1 log | interface,info host2 link up |
| 17.516 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 17.516 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 17.516 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 17.516 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 17.516 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 17.516 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.516 | switch1 log | bridge,stp host2:0  becomes Designated |
| 17.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 17.516 | switch1 log | bridge,stp host2:0  learning |
| 17.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 17.516 | switch1 log | bridge,stp host2:0  forwarding |
| 17.657 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.308 | recovery | full lab state after reboot of switch1: fail |
| 18.653 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.743 | host2 eth1 | eligible no → yes |
| 18.864 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.864 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 19.651 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.651 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.651 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.651 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 19.651 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.652 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.652 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 19.652 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.652 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 19.652 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 19.652 | switch1 log | bridge,stp access-switch:0  learning |
| 19.652 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 19.652 | switch1 log | bridge,stp access-switch:0  forwarding |
| 19.652 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 19.652 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 19.652 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 19.652 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.652 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.652 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.652 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 19.652 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 21.652 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.652 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.652 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.865 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 22.653 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 22.653 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 23.659 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.660 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.660 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.660 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 23.660 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 23.660 | access-switch log | bridge,stp uplink:0  learning |
| 23.660 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 23.660 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.660 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 24.600 | recovery | full lab state after reboot of switch1: pass |
| 25.663 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.663 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.663 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.663 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.663 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.663 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.663 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.663 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.663 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.667 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.667 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.667 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.663 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.663 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.663 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.664 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.664 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.664 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.665 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.665 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.665 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.664 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.665 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.665 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.600 | step | Reboot recovery |
| 41.664 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.664 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.664 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.601 | state | MLAG-state sampling stopped |
| 43.601 | state | host-bond sampling stopped |
| 43.601 | steps | last step ended |
| 43.665 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.665 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.665 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.385 | state | check after the steps: pass |
| 45.385 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 45.385 | state | All three switches run RSTP. pass |
| 45.385 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 45.385 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 45.385 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 45.385 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 45.385 | streams | measurement ended; captures wait for final replies |
| 45.668 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.668 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.668 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.900 | stopped | captures and streams stopped |
| 45.922 | access-switch log | script,info networka primary-reboot end |
| 45.956 | switch1 log | script,info networka primary-reboot end |
| 45.978 | switch2 log | script,info networka primary-reboot end |
| 45.981 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
