# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 119 at one ping every 100 ms | 9.25503 to 9.464 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 119 at one ping every 100 ms | 9.25601 to 9.46301 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 4 s at +7.13664 s.
- Full lab state was pass at +14.682 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 2 unreachable, longest interval 5.01669 s.
- switch2 · 43 samples, 0 unreachable, longest interval 1.00018 s.
- access-switch · 43 samples, 0 unreachable, longest interval 1.00288 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 8.327 s; first unreachable sample: switch1 at 8.326 s; traffic back: host1-to-host2 at 21.200 s, host2-to-host1 at 21.216 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.675 | 3.326 | 135 | 111 |
| switch1 | ether2 | -0.675 | 3.326 | 27 | 27 |
| switch1 | ether3 | -0.675 | 3.326 | 81 | 12 |
| switch1 | ether4 | -0.675 | 3.326 | 16 | 73 |
| switch1 | access-switch | -0.675 | 3.326 | 81 | 12 |
| switch1 | host2 | -0.675 | 3.326 | 16 | 73 |
| switch1 | lo | -0.675 | 3.326 | 1 | 1 |
| switch1 | mgmt | -0.675 | 3.326 | 137 | 112 |
| switch2 | ether1 | -0.674 | 3.326 | 130 | 113 |
| switch2 | ether2 | -0.674 | 3.326 | 25 | 25 |
| switch2 | ether3 | -0.674 | 3.326 | 16 | 78 |
| switch2 | ether4 | -0.674 | 3.326 | 81 | 9 |
| switch2 | access-switch | -0.674 | 3.326 | 16 | 78 |
| switch2 | host2 | -0.674 | 3.326 | 81 | 9 |
| switch2 | lo | -0.674 | 3.326 | 1 | 1 |
| switch2 | mgmt | -0.674 | 3.326 | 133 | 113 |
| access-switch | ether1 | -0.674 | 3.326 | 141 | 106 |
| access-switch | ether2 | -0.674 | 3.326 | 12 | 81 |
| access-switch | ether3 | -0.674 | 3.326 | 78 | 17 |
| access-switch | ether4 | -0.674 | 3.326 | 80 | 68 |
| access-switch | lo | -0.674 | 3.326 | 1 | 1 |
| access-switch | mgmt | -0.674 | 3.326 | 143 | 107 |
| access-switch | uplink | -0.674 | 3.326 | 90 | 98 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.326 | 7.326 | 34 | 32 |
| switch1 | ether2 | 3.326 | 7.326 | 11 | 11 |
| switch1 | ether3 | 3.326 | 7.326 | 84 | 4 |
| switch1 | ether4 | 3.326 | 7.326 | 4 | 82 |
| switch1 | access-switch | 3.326 | 7.326 | 84 | 4 |
| switch1 | host2 | 3.326 | 7.326 | 4 | 82 |
| switch1 | mgmt | 3.326 | 7.326 | 34 | 31 |
| switch2 | ether1 | 3.326 | 7.326 | 31 | 29 |
| switch2 | ether2 | 3.326 | 7.326 | 11 | 11 |
| switch2 | ether3 | 3.326 | 7.326 | 5 | 82 |
| switch2 | ether4 | 3.326 | 7.326 | 82 | 4 |
| switch2 | access-switch | 3.326 | 7.326 | 5 | 82 |
| switch2 | host2 | 3.326 | 7.326 | 82 | 4 |
| switch2 | mgmt | 3.326 | 7.326 | 30 | 29 |
| access-switch | ether1 | 3.326 | 7.327 | 35 | 29 |
| access-switch | ether2 | 3.326 | 7.327 | 4 | 84 |
| access-switch | ether3 | 3.326 | 7.327 | 82 | 5 |
| access-switch | ether4 | 3.326 | 7.327 | 78 | 78 |
| access-switch | mgmt | 3.326 | 7.327 | 35 | 29 |
| access-switch | uplink | 3.326 | 7.327 | 86 | 89 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.326 | 38.345 | 430 | 303 |
| switch1 | ether2 | 7.326 | 38.345 | 87 | 84 |
| switch1 | ether3 | 7.326 | 38.345 | 411 | 29 |
| switch1 | ether4 | 7.326 | 38.345 | 32 | 405 |
| switch1 | access-switch | 7.326 | 38.345 | 411 | 29 |
| switch1 | bridge | 7.326 | 38.345 | 7 | 0 |
| switch1 | host2 | 7.326 | 38.345 | 32 | 405 |
| switch1 | lo | 7.326 | 38.345 | 1 | 1 |
| switch1 | mgmt | 7.326 | 38.345 | 403 | 285 |
| switch2 | ether1 | 7.326 | 38.329 | 386 | 301 |
| switch2 | ether2 | 7.326 | 38.329 | 102 | 93 |
| switch2 | ether3 | 7.326 | 38.329 | 72 | 446 |
| switch2 | ether4 | 7.326 | 38.329 | 435 | 95 |
| switch2 | access-switch | 7.326 | 38.329 | 72 | 446 |
| switch2 | bridge | 7.326 | 38.329 | 2 | 0 |
| switch2 | host2 | 7.326 | 38.329 | 435 | 95 |
| switch2 | lo | 7.326 | 38.329 | 1 | 1 |
| switch2 | mgmt | 7.326 | 38.329 | 387 | 299 |
| access-switch | ether1 | 7.327 | 38.332 | 389 | 296 |
| access-switch | ether2 | 7.327 | 38.332 | 34 | 430 |
| access-switch | ether3 | 7.327 | 38.332 | 446 | 72 |
| access-switch | ether4 | 7.327 | 38.332 | 372 | 479 |
| access-switch | lo | 7.327 | 38.332 | 1 | 1 |
| access-switch | mgmt | 7.327 | 38.332 | 390 | 293 |
| access-switch | uplink | 7.327 | 38.332 | 480 | 502 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.345 | 41.345 | 25 | 23 |
| switch1 | ether2 | 38.345 | 41.345 | 8 | 8 |
| switch1 | ether3 | 38.345 | 41.345 | 62 | 3 |
| switch1 | ether4 | 38.345 | 41.345 | 3 | 60 |
| switch1 | access-switch | 38.345 | 41.345 | 62 | 3 |
| switch1 | host2 | 38.345 | 41.345 | 3 | 60 |
| switch1 | mgmt | 38.345 | 41.345 | 25 | 23 |
| switch2 | ether1 | 38.329 | 41.329 | 26 | 21 |
| switch2 | ether2 | 38.329 | 41.329 | 8 | 8 |
| switch2 | ether3 | 38.329 | 41.329 | 3 | 61 |
| switch2 | ether4 | 38.329 | 41.329 | 61 | 3 |
| switch2 | access-switch | 38.329 | 41.329 | 3 | 61 |
| switch2 | host2 | 38.329 | 41.329 | 61 | 3 |
| switch2 | mgmt | 38.329 | 41.329 | 26 | 21 |
| access-switch | ether1 | 38.332 | 41.332 | 32 | 21 |
| access-switch | ether2 | 38.332 | 41.332 | 3 | 63 |
| access-switch | ether3 | 38.332 | 41.332 | 61 | 3 |
| access-switch | ether4 | 38.332 | 41.332 | 58 | 58 |
| access-switch | mgmt | 38.332 | 41.332 | 32 | 21 |
| access-switch | uplink | 38.332 | 41.332 | 64 | 66 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00181 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00161 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.673 | 3.328 | 69 | 12 |
| host2 | eth2 | -0.673 | 3.328 | 5 | 78 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.328 | 7.328 | 82 | 4 |
| host2 | eth2 | 3.328 | 7.328 | 4 | 82 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.328 | 38.332 | 485 | 38 |
| host2 | eth2 | 7.328 | 38.332 | 95 | 436 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 38.332 | 41.332 | 59 | 3 |
| host2 | eth2 | 38.332 | 41.332 | 3 | 59 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -8.048 | test | primary-reboot started in lab medium-mlag-rstp |
| -7.343 | state | lab state before the test, try 1: fail |
| -2.011 | state | lab state before the test, try 2: pass |
| -1.981 | access-switch log | script,info networka primary-reboot start |
| -1.953 | switch1 log | script,info networka primary-reboot start |
| -1.915 | switch2 log | script,info networka primary-reboot start |
| -1.909 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -1.191 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.191 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.191 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.675 | state | check before the steps: pass |
| -0.675 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.675 | state | All three switches run RSTP. pass |
| -0.675 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.675 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.675 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.675 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.675 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.675 | state | watching host bonds on host1, host2 |
| -0.675 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.674 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.674 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.674 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.673 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9b:09:03 |
| -0.673 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9b:09:03 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host2:bond0 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.813 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.813 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.813 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.810 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.810 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.810 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.838 | quiet window | clean |
| 3.838 | step | Baseline |
| 4.811 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.811 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.811 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.810 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.810 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.810 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.838 | step | Reboot switch1 |
| 7.929 | reboot | dispatching the reboot to switch1 |
| 7.962 | reboot | switch1 command returned: accepted |
| 8.096 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source |
| 8.112 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.913 to 3.119 s, request absent at destination |
| 8.326 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 11.330 | host2 eth1 | eligible yes → no |
| 11.864 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 11.864 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 11.864 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.864 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.864 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 11.864 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 11.865 | switch2 log | bridge,stp access-switch:0  discarding |
| 11.865 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 11.945 | host1-to-host2 | 90 pings lost at one ping every 100 ms, traffic stopped for 9.255 to 9.464 s, reply absent at source, request absent at destination |
| 11.960 | host2-to-host1 | 90 pings lost at one ping every 100 ms, traffic stopped for 9.256 to 9.463 s, request absent at destination |
| 12.864 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.865 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.865 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 13.165 | switch2 log | bridge,stp access-switch:0  learning |
| 14.098 | switch2 log | bridge,warning "bridge" peer disconnected |
| 14.099 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 14.099 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.099 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.099 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.099 | access-switch log | bridge,stp uplink:0  becomes Root |
| 14.099 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 14.099 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.099 | switch2 log | bridge,stp access-switch:0  discarding |
| 14.099 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 14.099 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.099 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.100 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.100 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.100 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 14.100 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 14.100 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.100 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.100 | switch2 log | bridge,warning "bridge" peer link down |
| 14.103 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.103 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 14.103 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 14.103 | switch2 log | bridge,stp access-switch:0  learning |
| 14.103 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 14.103 | switch2 log | bridge,stp access-switch:0  forwarding |
| 14.104 | switch2 log | bridge,stp ether2:0  learning |
| 14.104 | switch2 log | bridge,stp ether2:0  forwarding |
| 14.104 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.105 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 14.105 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.105 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.105 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.105 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.105 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.105 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.105 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.105 | access-switch log | bridge,stp uplink:0  discarding |
| 14.107 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.343 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.119 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 15.119 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.119 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.119 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.119 | switch1 log | bridge,stp host2:0  becomes Designated |
| 15.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 15.119 | switch1 log | bridge,stp host2:0  learning |
| 15.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 15.119 | switch1 log | bridge,stp host2:0  forwarding |
| 15.119 | switch1 log | bridge,stp ether2:0  learning |
| 15.119 | switch1 log | bridge,stp ether2:0  forwarding |
| 15.119 | switch1 log | interface,info lo link up |
| 15.119 | switch1 log | interface,info mgmt link up |
| 15.119 | switch1 log | interface,info access-switch link up |
| 15.119 | switch1 log | interface,info host2 link up |
| 15.119 | switch1 log | interface,info access-switch link down |
| 15.119 | switch1 log | interface,info access-switch link up |
| 15.119 | switch1 log | interface,info host2 link down |
| 15.119 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.119 | switch1 log | interface,info host2 link up |
| 15.119 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 15.119 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 15.119 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.119 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.119 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.119 | switch1 log | bridge,stp host2:0  becomes Designated |
| 15.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 15.119 | switch1 log | bridge,stp host2:0  learning |
| 15.119 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 15.119 | switch1 log | bridge,stp host2:0  forwarding |
| 15.269 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.169 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.169 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 16.269 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.306 | recovery | full lab state after reboot of switch1: fail |
| 16.330 | host2 eth1 | eligible no → yes |
| 17.267 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.267 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.267 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.267 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 17.267 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.268 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.268 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.268 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.268 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.268 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 17.268 | switch1 log | bridge,stp access-switch:0  learning |
| 17.268 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 17.268 | switch1 log | bridge,stp access-switch:0  forwarding |
| 17.268 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 17.268 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 17.268 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 17.268 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.269 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 17.269 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.269 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 17.269 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.268 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.268 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.268 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.168 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 20.268 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 20.268 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 21.268 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.268 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.268 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.268 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 21.268 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 21.268 | access-switch log | bridge,stp uplink:0  learning |
| 21.268 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 21.268 | access-switch log | bridge,stp uplink:0  forwarding |
| 21.268 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 22.611 | recovery | full lab state after reboot of switch1: pass |
| 23.268 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.268 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.268 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.268 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.268 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.268 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.268 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.268 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.268 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.268 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.268 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.268 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.267 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.267 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.267 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.273 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.273 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.273 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.269 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.269 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.269 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.269 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.269 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.269 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.611 | step | Reboot recovery |
| 39.269 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.269 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.269 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.269 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.269 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.269 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.612 | state | MLAG-state sampling stopped |
| 41.612 | state | host-bond sampling stopped |
| 41.613 | steps | last step ended |
| 43.275 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.275 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.275 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.420 | state | check after the steps: pass |
| 43.420 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.420 | state | All three switches run RSTP. pass |
| 43.420 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 43.420 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 43.420 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 43.420 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 43.420 | streams | measurement ended; captures wait for final replies |
| 43.932 | stopped | captures and streams stopped |
| 43.967 | access-switch log | script,info networka primary-reboot end |
| 43.996 | switch1 log | script,info networka primary-reboot end |
| 44.021 | switch2 log | script,info networka primary-reboot end |
| 44.036 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
