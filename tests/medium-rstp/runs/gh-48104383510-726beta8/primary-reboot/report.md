# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 96 at one ping every 100 ms | 7.80002 to 8.00801 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 96 at one ping every 100 ms | 7.80002 to 8.00703 s | fail |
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

- Uptime before dispatch was 58 s. The switch reported 5 s at +7.15669 s.
- Full lab state was pass at +14.5469 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.0169 s.
- switch2 · 42 samples, 0 unreachable, longest interval 1.00205 s.
- access-switch · 42 samples, 0 unreachable, longest interval 1.00198 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 8.757 s; first unreachable sample: switch1 at 8.755 s; traffic back: host1-to-host2 at 20.066 s, host2-to-host1 at 20.066 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.246 | 3.754 | 132 | 107 |
| switch1 | ether2 | -0.246 | 3.754 | 29 | 29 |
| switch1 | ether3 | -0.246 | 3.754 | 74 | 12 |
| switch1 | ether4 | -0.246 | 3.754 | 16 | 62 |
| switch1 | access-switch | -0.246 | 3.754 | 74 | 12 |
| switch1 | host2 | -0.246 | 3.754 | 16 | 62 |
| switch1 | lo | -0.246 | 3.754 | 1 | 1 |
| switch1 | mgmt | -0.246 | 3.754 | 134 | 108 |
| switch2 | ether1 | -0.245 | 3.755 | 127 | 108 |
| switch2 | ether2 | -0.245 | 3.755 | 31 | 31 |
| switch2 | ether3 | -0.245 | 3.755 | 14 | 88 |
| switch2 | ether4 | -0.245 | 3.755 | 92 | 10 |
| switch2 | access-switch | -0.245 | 3.755 | 14 | 88 |
| switch2 | host2 | -0.245 | 3.755 | 92 | 10 |
| switch2 | lo | -0.245 | 3.755 | 1 | 1 |
| switch2 | mgmt | -0.245 | 3.755 | 129 | 108 |
| access-switch | ether1 | -0.245 | 3.756 | 138 | 102 |
| access-switch | ether2 | -0.245 | 3.756 | 13 | 97 |
| access-switch | ether3 | -0.245 | 3.756 | 88 | 13 |
| access-switch | ether4 | -0.245 | 3.756 | 89 | 77 |
| access-switch | lo | -0.245 | 3.756 | 1 | 1 |
| access-switch | mgmt | -0.245 | 3.756 | 140 | 103 |
| access-switch | uplink | -0.245 | 3.756 | 101 | 110 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.754 | 7.755 | 33 | 30 |
| switch1 | ether2 | 3.754 | 7.755 | 9 | 9 |
| switch1 | ether3 | 3.754 | 7.755 | 86 | 4 |
| switch1 | ether4 | 3.754 | 7.755 | 4 | 83 |
| switch1 | access-switch | 3.754 | 7.755 | 86 | 4 |
| switch1 | host2 | 3.754 | 7.755 | 4 | 83 |
| switch1 | mgmt | 3.754 | 7.755 | 33 | 30 |
| switch2 | ether1 | 3.755 | 7.756 | 31 | 28 |
| switch2 | ether2 | 3.755 | 7.756 | 9 | 9 |
| switch2 | ether3 | 3.755 | 7.756 | 4 | 81 |
| switch2 | ether4 | 3.755 | 7.756 | 81 | 4 |
| switch2 | access-switch | 3.755 | 7.756 | 4 | 81 |
| switch2 | host2 | 3.755 | 7.756 | 81 | 4 |
| switch2 | mgmt | 3.755 | 7.756 | 31 | 28 |
| access-switch | ether1 | 3.756 | 7.756 | 34 | 30 |
| access-switch | ether2 | 3.756 | 7.756 | 4 | 83 |
| access-switch | ether3 | 3.756 | 7.756 | 81 | 4 |
| access-switch | ether4 | 3.756 | 7.756 | 77 | 77 |
| access-switch | mgmt | 3.756 | 7.756 | 35 | 30 |
| access-switch | uplink | 3.756 | 7.756 | 85 | 87 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.755 | 37.774 | 401 | 306 |
| switch1 | ether2 | 7.755 | 37.774 | 80 | 76 |
| switch1 | ether3 | 7.755 | 37.774 | 388 | 25 |
| switch1 | ether4 | 7.755 | 37.774 | 29 | 384 |
| switch1 | access-switch | 7.755 | 37.774 | 388 | 25 |
| switch1 | bridge | 7.755 | 37.774 | 7 | 0 |
| switch1 | host2 | 7.755 | 37.774 | 29 | 384 |
| switch1 | lo | 7.755 | 37.774 | 1 | 1 |
| switch1 | mgmt | 7.755 | 37.774 | 372 | 286 |
| switch2 | ether1 | 7.756 | 37.761 | 370 | 280 |
| switch2 | ether2 | 7.756 | 37.761 | 95 | 86 |
| switch2 | ether3 | 7.756 | 37.761 | 102 | 461 |
| switch2 | ether4 | 7.756 | 37.761 | 446 | 116 |
| switch2 | access-switch | 7.756 | 37.761 | 102 | 461 |
| switch2 | bridge | 7.756 | 37.761 | 2 | 0 |
| switch2 | host2 | 7.756 | 37.761 | 446 | 116 |
| switch2 | lo | 7.756 | 37.761 | 1 | 1 |
| switch2 | mgmt | 7.756 | 37.761 | 372 | 279 |
| access-switch | ether1 | 7.756 | 37.761 | 358 | 282 |
| access-switch | ether2 | 7.756 | 37.761 | 32 | 412 |
| access-switch | ether3 | 7.756 | 37.761 | 461 | 102 |
| access-switch | ether4 | 7.756 | 37.761 | 399 | 484 |
| access-switch | lo | 7.756 | 37.761 | 1 | 1 |
| access-switch | mgmt | 7.756 | 37.761 | 358 | 279 |
| access-switch | uplink | 7.756 | 37.761 | 493 | 514 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.774 | 40.775 | 26 | 24 |
| switch1 | ether2 | 37.774 | 40.775 | 8 | 8 |
| switch1 | ether3 | 37.774 | 40.775 | 63 | 3 |
| switch1 | ether4 | 37.774 | 40.775 | 3 | 61 |
| switch1 | access-switch | 37.774 | 40.775 | 63 | 3 |
| switch1 | host2 | 37.774 | 40.775 | 3 | 61 |
| switch1 | mgmt | 37.774 | 40.775 | 26 | 24 |
| switch2 | ether1 | 37.761 | 40.761 | 24 | 24 |
| switch2 | ether2 | 37.761 | 40.761 | 8 | 8 |
| switch2 | ether3 | 37.761 | 40.761 | 3 | 59 |
| switch2 | ether4 | 37.761 | 40.761 | 59 | 3 |
| switch2 | access-switch | 37.761 | 40.761 | 3 | 59 |
| switch2 | host2 | 37.761 | 40.761 | 59 | 3 |
| switch2 | mgmt | 37.761 | 40.761 | 24 | 24 |
| access-switch | ether1 | 37.761 | 40.761 | 31 | 22 |
| access-switch | ether2 | 37.761 | 40.761 | 2 | 61 |
| access-switch | ether3 | 37.761 | 40.761 | 59 | 3 |
| access-switch | ether4 | 37.761 | 40.761 | 56 | 56 |
| access-switch | mgmt | 37.761 | 40.761 | 31 | 22 |
| access-switch | uplink | 37.761 | 40.761 | 61 | 64 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00204 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00068 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.244 | 3.757 | 77 | 8 |
| host2 | eth2 | -0.244 | 3.757 | 5 | 86 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.757 | 7.758 | 83 | 3 |
| host2 | eth2 | 3.757 | 7.758 | 4 | 83 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.758 | 37.761 | 447 | 35 |
| host2 | eth2 | 7.758 | 37.761 | 116 | 444 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 37.761 | 40.761 | 61 | 3 |
| host2 | eth2 | 37.761 | 40.761 | 3 | 61 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.570 | test | primary-reboot started in lab medium-mlag-rstp |
| -6.879 | state | lab state before the test, try 1: fail |
| -1.535 | state | lab state before the test, try 2: pass |
| -1.505 | access-switch log | script,info networka primary-reboot start |
| -1.462 | switch1 log | script,info networka primary-reboot start |
| -1.437 | switch2 log | script,info networka primary-reboot start |
| -1.436 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.785 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.785 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.785 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.247 | state | check before the steps: pass |
| -0.247 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.247 | state | All three switches run RSTP. pass |
| -0.247 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.247 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.247 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.247 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.246 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.246 | state | watching host bonds on host1, host2 |
| -0.246 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.245 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.245 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.245 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.244 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:98:03 |
| -0.244 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:98:03 |
| -0.078 | capture | started at host1:eth1 |
| -0.078 | capture | started at host2:bond0 |
| -0.024 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.021 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.219 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.219 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.220 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.219 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.220 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.220 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.843 | quiet window | clean |
| 3.843 | step | Baseline |
| 5.229 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.230 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.230 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.229 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.230 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.230 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.844 | step | Reboot switch1 |
| 7.920 | reboot | dispatching the reboot to switch1 |
| 7.953 | reboot | switch1 command returned: accepted |
| 8.106 | host2-to-host1 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.184 s, request absent at destination |
| 8.107 | host1-to-host2 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.975 to 2.184 s, reply absent at source |
| 8.755 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.758 | host2 eth1 | eligible yes → no |
| 12.255 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 12.255 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 12.255 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.255 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.255 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 12.255 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 12.255 | switch2 log | bridge,stp access-switch:0  discarding |
| 12.255 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 12.266 | host1-to-host2 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.8 to 8.008 s, reply absent at source, request absent at destination |
| 12.266 | host2-to-host1 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.8 to 8.007 s, request absent at destination |
| 13.759 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:04:98:03 → 00:00:00:00:00:00 |
| 13.983 | switch2 log | bridge,stp access-switch:0  learning |
| 14.180 | switch2 log | bridge,warning "bridge" peer disconnected |
| 14.180 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.180 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.180 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.180 | access-switch log | bridge,stp uplink:0  becomes Root |
| 14.180 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 14.180 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.181 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 14.181 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.182 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.182 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.182 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.182 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.182 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 14.182 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.182 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.182 | switch2 log | bridge,warning "bridge" peer link down |
| 14.182 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_AGREE |
| 14.183 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x5e { PROP LEARN AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.184 | access-switch log | bridge,stp uplink:0  discarding |
| 14.184 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x5e { PROP LEARN AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.184 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.184 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.185 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.185 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 14.185 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 14.185 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 14.185 | switch2 log | bridge,stp access-switch:0  forwarding |
| 14.187 | switch2 log | bridge,stp ether2:0  learning |
| 14.187 | switch2 log | bridge,stp ether2:0  forwarding |
| 14.187 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.187 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 14.187 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.187 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.187 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.187 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.187 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.187 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.187 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.189 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.759 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:04:98:03 |
| 14.772 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 16.146 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.273 | recovery | full lab state after reboot of switch1: fail |
| 16.759 | host2 eth1 | eligible no → yes |
| 16.983 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.983 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.146 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.146 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.146 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.146 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.146 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 18.146 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.146 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.146 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 18.147 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.147 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 18.147 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 18.147 | switch1 log | bridge,stp access-switch:0  learning |
| 18.147 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 18.147 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.147 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.147 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 18.147 | switch1 log | bridge,stp access-switch:0  forwarding |
| 18.147 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 18.147 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 18.147 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 18.147 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 18.147 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.146 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.146 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.146 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.146 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 20.146 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 20.146 | access-switch log | bridge,stp uplink:0  learning |
| 20.146 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 20.147 | access-switch log | bridge,stp uplink:0  forwarding |
| 20.147 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 20.985 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 21.146 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 21.146 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 22.147 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.147 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.147 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.467 | recovery | full lab state after reboot of switch1: pass |
| 24.147 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.147 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.147 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.147 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.147 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.147 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.138 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.139 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.139 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.157 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.157 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.157 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.156 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.156 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.156 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.155 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.155 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.155 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.149 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.149 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.149 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.148 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.148 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.148 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.467 | step | Reboot recovery |
| 40.148 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.148 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.148 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.468 | state | MLAG-state sampling stopped |
| 41.468 | state | host-bond sampling stopped |
| 41.469 | steps | last step ended |
| 42.156 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.156 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.156 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.288 | state | check after the steps: pass |
| 43.288 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.288 | state | All three switches run RSTP. pass |
| 43.288 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 43.288 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 43.288 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 43.288 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 43.288 | streams | measurement ended; captures wait for final replies |
| 43.799 | stopped | captures and streams stopped |
| 43.821 | access-switch log | script,info networka primary-reboot end |
| 43.867 | switch1 log | script,info networka primary-reboot end |
| 43.906 | switch2 log | script,info networka primary-reboot end |
| 43.913 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
