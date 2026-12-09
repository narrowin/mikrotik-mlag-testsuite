# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 145 at one ping every 100 ms | 14.664 to 14.8719 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 147 at one ping every 100 ms | 14.688 to 14.897 s | fail |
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

- Uptime before dispatch was 57 s. The switch reported 4 s at +6.25439 s.
- Full lab state was pass at +19.8367 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 44 samples, 1 unreachable, longest interval 4.31014 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00162 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00015 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 7.806 s; first unreachable sample: switch1 at 8.806 s; traffic back: host1-to-host2 at 22.568 s, host2-to-host1 at 22.592 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.195 | 2.805 | 131 | 105 |
| switch1 | ether2 | -0.195 | 2.805 | 31 | 31 |
| switch1 | ether3 | -0.195 | 2.805 | 76 | 13 |
| switch1 | ether4 | -0.195 | 2.805 | 17 | 65 |
| switch1 | access-switch | -0.195 | 2.805 | 76 | 13 |
| switch1 | host2 | -0.195 | 2.805 | 17 | 65 |
| switch1 | lo | -0.195 | 2.805 | 1 | 1 |
| switch1 | mgmt | -0.195 | 2.805 | 133 | 106 |
| switch2 | ether1 | -0.195 | 2.806 | 126 | 105 |
| switch2 | ether2 | -0.195 | 2.806 | 29 | 29 |
| switch2 | ether3 | -0.195 | 2.806 | 13 | 69 |
| switch2 | ether4 | -0.195 | 2.806 | 72 | 10 |
| switch2 | access-switch | -0.195 | 2.806 | 13 | 69 |
| switch2 | host2 | -0.195 | 2.806 | 72 | 10 |
| switch2 | lo | -0.195 | 2.806 | 1 | 1 |
| switch2 | mgmt | -0.195 | 2.806 | 128 | 106 |
| access-switch | ether1 | -0.195 | 2.805 | 136 | 105 |
| access-switch | ether2 | -0.195 | 2.805 | 14 | 78 |
| access-switch | ether3 | -0.195 | 2.805 | 70 | 14 |
| access-switch | ether4 | -0.195 | 2.805 | 72 | 58 |
| access-switch | lo | -0.195 | 2.805 | 1 | 1 |
| access-switch | mgmt | -0.195 | 2.805 | 138 | 103 |
| access-switch | uplink | -0.195 | 2.805 | 84 | 92 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 2.805 | 6.805 | 33 | 30 |
| switch1 | ether2 | 2.805 | 6.805 | 9 | 9 |
| switch1 | ether3 | 2.805 | 6.805 | 86 | 4 |
| switch1 | ether4 | 2.805 | 6.805 | 4 | 83 |
| switch1 | access-switch | 2.805 | 6.805 | 86 | 4 |
| switch1 | host2 | 2.805 | 6.805 | 4 | 83 |
| switch1 | mgmt | 2.805 | 6.805 | 33 | 30 |
| switch2 | ether1 | 2.806 | 6.807 | 30 | 31 |
| switch2 | ether2 | 2.806 | 6.807 | 9 | 9 |
| switch2 | ether3 | 2.806 | 6.807 | 4 | 83 |
| switch2 | ether4 | 2.806 | 6.807 | 83 | 4 |
| switch2 | access-switch | 2.806 | 6.807 | 4 | 83 |
| switch2 | host2 | 2.806 | 6.807 | 83 | 4 |
| switch2 | mgmt | 2.806 | 6.807 | 30 | 30 |
| access-switch | ether1 | 2.805 | 6.806 | 32 | 24 |
| access-switch | ether2 | 2.805 | 6.806 | 4 | 86 |
| access-switch | ether3 | 2.805 | 6.806 | 83 | 4 |
| access-switch | ether4 | 2.805 | 6.806 | 79 | 79 |
| access-switch | mgmt | 2.805 | 6.806 | 31 | 23 |
| access-switch | uplink | 2.805 | 6.806 | 87 | 90 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 6.805 | 43.118 | 548 | 402 |
| switch1 | ether2 | 6.805 | 43.118 | 82 | 70 |
| switch1 | ether3 | 6.805 | 43.118 | 459 | 45 |
| switch1 | ether4 | 6.805 | 43.118 | 49 | 504 |
| switch1 | access-switch | 6.805 | 43.118 | 459 | 45 |
| switch1 | bridge | 6.805 | 43.118 | 11 | 0 |
| switch1 | host2 | 6.805 | 43.118 | 49 | 504 |
| switch1 | lo | 6.805 | 43.118 | 2 | 2 |
| switch1 | mgmt | 6.805 | 43.118 | 524 | 384 |
| switch2 | ether1 | 6.807 | 42.811 | 460 | 367 |
| switch2 | ether2 | 6.807 | 42.811 | 73 | 88 |
| switch2 | ether3 | 6.807 | 42.811 | 45 | 442 |
| switch2 | ether4 | 6.807 | 42.811 | 442 | 39 |
| switch2 | access-switch | 6.807 | 42.811 | 45 | 442 |
| switch2 | bridge | 6.807 | 42.811 | 4 | 0 |
| switch2 | host2 | 6.807 | 42.811 | 442 | 39 |
| switch2 | lo | 6.807 | 42.811 | 1 | 1 |
| switch2 | mgmt | 6.807 | 42.811 | 461 | 365 |
| access-switch | ether1 | 6.806 | 42.808 | 472 | 373 |
| access-switch | ether2 | 6.806 | 42.808 | 50 | 468 |
| access-switch | ether3 | 6.806 | 42.808 | 442 | 45 |
| access-switch | ether4 | 6.806 | 42.808 | 423 | 553 |
| access-switch | lo | 6.806 | 42.808 | 1 | 1 |
| access-switch | mgmt | 6.806 | 42.808 | 473 | 371 |
| access-switch | uplink | 6.806 | 42.808 | 492 | 513 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.118 | 46.118 | 24 | 23 |
| switch1 | ether2 | 43.118 | 46.118 | 8 | 8 |
| switch1 | ether3 | 43.118 | 46.118 | 61 | 3 |
| switch1 | ether4 | 43.118 | 46.118 | 2 | 61 |
| switch1 | access-switch | 43.118 | 46.118 | 61 | 3 |
| switch1 | host2 | 43.118 | 46.118 | 2 | 61 |
| switch1 | mgmt | 43.118 | 46.118 | 24 | 23 |
| switch2 | ether1 | 42.811 | 45.812 | 24 | 24 |
| switch2 | ether2 | 42.811 | 45.812 | 8 | 8 |
| switch2 | ether3 | 42.811 | 45.812 | 2 | 61 |
| switch2 | ether4 | 42.811 | 45.812 | 60 | 2 |
| switch2 | access-switch | 42.811 | 45.812 | 2 | 61 |
| switch2 | host2 | 42.811 | 45.812 | 60 | 2 |
| switch2 | mgmt | 42.811 | 45.812 | 24 | 24 |
| access-switch | ether1 | 42.808 | 45.809 | 26 | 24 |
| access-switch | ether2 | 42.808 | 45.809 | 3 | 61 |
| access-switch | ether3 | 42.808 | 45.809 | 61 | 2 |
| access-switch | ether4 | 42.808 | 45.809 | 58 | 58 |
| access-switch | mgmt | 42.808 | 45.809 | 26 | 24 |
| access-switch | uplink | 42.808 | 45.809 | 64 | 63 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00156 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00127 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.194 | 2.806 | 59 | 3 |
| host2 | eth2 | -0.194 | 2.806 | 5 | 59 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 2.806 | 6.807 | 81 | 4 |
| host2 | eth2 | 2.806 | 6.807 | 4 | 81 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 6.807 | 42.811 | 541 | 54 |
| host2 | eth2 | 6.807 | 42.811 | 39 | 443 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 42.811 | 45.811 | 61 | 2 |
| host2 | eth2 | 42.811 | 45.811 | 3 | 60 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.522 | test | primary-reboot started in lab medium-mlag-rstp |
| -6.848 | state | lab state before the test, try 1: fail |
| -1.500 | state | lab state before the test, try 2: pass |
| -1.476 | access-switch log | script,info networka primary-reboot start |
| -1.443 | switch1 log | script,info networka primary-reboot start |
| -1.402 | switch2 log | script,info networka primary-reboot start |
| -1.400 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -1.104 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.104 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.104 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.196 | state | check before the steps: pass |
| -0.196 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.196 | state | All three switches run RSTP. pass |
| -0.196 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.196 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.196 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.196 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.195 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.195 | state | watching host bonds on host1, host2 |
| -0.195 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.195 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.195 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.194 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.194 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:58:93:03 |
| -0.194 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:58:93:03 |
| -0.082 | capture | started at host1:eth1 |
| -0.082 | capture | started at host2:bond0 |
| -0.030 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.027 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.900 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.900 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.900 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.898 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.898 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.898 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.778 | quiet window | clean |
| 3.778 | step | Baseline |
| 4.898 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.898 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.898 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.898 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.898 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.898 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.779 | step | Reboot switch1 |
| 7.857 | reboot | dispatching the reboot to switch1 |
| 7.889 | switch2 log | bridge,warning "bridge" peer rebooted |
| 7.890 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.890 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.890 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.890 | reboot | switch1 command returned: accepted |
| 7.890 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.890 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 7.890 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 7.891 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.891 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.891 | switch2 log | bridge,warning "bridge" peer link down |
| 7.891 | access-switch log | bridge,stp uplink:0  discarding |
| 7.891 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_AGREE |
| 7.891 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.891 | switch1 log | bridge,warning "bridge" peer disconnected |
| 7.892 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.892 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 7.892 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 7.892 | switch1 log | bridge,warning "bridge" peer link down |
| 7.904 | host1-to-host2 | 142 pings lost at one ping every 100 ms, traffic stopped for 14.664 to 14.872 s, request absent at destination |
| 7.904 | host2-to-host1 | 144 pings lost at one ping every 100 ms, traffic stopped for 14.688 to 14.897 s, request absent at destination |
| 8.806 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.807 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.807 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:58:93:03 → 52:54:00:f4:1b:03 |
| 9.240 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.806 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 10.808 | host2 eth1 | eligible yes → no |
| 11.242 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.241 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.509 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 13.509 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 13.509 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.509 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 13.509 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.632 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.241 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.312 | recovery | full lab state after reboot of switch1: fail |
| 15.507 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.629 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.242 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.509 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.499 | switch1 log | bridge,warning "bridge" peer link down |
| 18.629 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.242 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.509 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.631 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.242 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.508 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.508 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.508 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 21.509 | recovery | full lab state after reboot of switch1: fail |
| 21.809 | host2 eth1 | eligible no → yes |
| 22.629 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.629 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.629 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.629 | access-switch log | bridge,stp uplink:0  becomes Root |
| 22.629 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 22.629 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 22.629 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 22.629 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 22.629 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 22.629 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 22.629 | access-switch log | bridge,stp uplink:0  learning |
| 22.629 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 22.629 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 22.629 | access-switch log | bridge,stp uplink:0  forwarding |
| 22.629 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 22.629 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.629 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.629 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 22.629 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 22.629 | switch1 log | bridge,stp access-switch:0  learning |
| 22.630 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 22.630 | switch1 log | bridge,stp access-switch:0  forwarding |
| 22.630 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 22.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.631 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.631 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.892 | switch1 log | bridge,stp ether2:0  learning |
| 22.892 | switch2 log | bridge,stp ether2:0  learning |
| 22.892 | switch1 log | bridge,stp ether2:0  forwarding |
| 22.894 | switch2 log | bridge,stp ether2:0  forwarding |
| 22.894 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.894 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 22.894 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 22.894 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 22.894 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.895 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.895 | switch1 log | interface,info access-switch link down |
| 22.895 | switch1 log | interface,info access-switch link up |
| 22.897 | switch1 log | interface,info host2 link down |
| 22.897 | switch1 log | interface,info host2 link up |
| 22.898 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 22.898 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 22.898 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 22.899 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 22.900 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 22.900 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 22.900 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 22.900 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.901 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.901 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.901 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 22.901 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.902 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.902 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.902 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 22.902 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 22.902 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.902 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 22.902 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 22.902 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 22.902 | switch1 log | bridge,stp access-switch:0  learning |
| 22.902 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 22.903 | switch1 log | bridge,stp access-switch:0  forwarding |
| 22.903 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 22.903 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 22.903 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.903 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.903 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.903 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 22.903 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.904 | switch1 log | bridge,stp host2:0  becomes Designated |
| 22.904 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.904 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 22.904 | switch1 log | bridge,stp host2:0  learning |
| 22.904 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 22.904 | switch1 log | bridge,stp host2:0  forwarding |
| 22.906 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 22.984 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 23.008 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 23.116 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.810 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:f4:1b:03 → 52:54:00:58:93:03 |
| 23.810 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.629 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.629 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.629 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.240 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.240 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.629 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.629 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.633 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.633 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.633 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.694 | recovery | full lab state after reboot of switch1: pass |
| 28.629 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.629 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.629 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.630 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.630 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.630 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.630 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.630 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.630 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.630 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.630 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.630 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.630 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.630 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.630 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.630 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.630 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.694 | step | Reboot recovery |
| 44.630 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.630 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.630 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.631 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.631 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.631 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.695 | state | MLAG-state sampling stopped |
| 46.695 | state | host-bond sampling stopped |
| 46.695 | steps | last step ended |
| 48.467 | state | check after the steps: pass |
| 48.467 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.467 | state | All three switches run RSTP. pass |
| 48.467 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 48.467 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 48.467 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.467 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.467 | streams | measurement ended; captures wait for final replies |
| 48.633 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.633 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.633 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.976 | stopped | captures and streams stopped |
| 49.006 | access-switch log | script,info networka primary-reboot end |
| 49.046 | switch1 log | script,info networka primary-reboot end |
| 49.087 | switch2 log | script,info networka primary-reboot end |
| 49.093 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
