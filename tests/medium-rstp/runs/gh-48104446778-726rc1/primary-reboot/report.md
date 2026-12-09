# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 83 at one ping every 100 ms | 7.07482 to 7.27899 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 84 at one ping every 100 ms | 7.05885 to 7.26298 s | fail |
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

- Uptime before dispatch was 58 s. The switch reported 5 s at +8.35425 s.
- Full lab state was pass at +22.1303 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 45 samples, 2 unreachable, longest interval 5.02163 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00022 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00462 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.806 s; first unreachable sample: switch1 at 8.806 s; traffic back: host1-to-host2 at 15.074 s, host2-to-host1 at 15.058 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.195 | 3.805 | 132 | 105 |
| switch1 | ether2 | -0.195 | 3.805 | 34 | 33 |
| switch1 | ether3 | -0.195 | 3.805 | 94 | 14 |
| switch1 | ether4 | -0.195 | 3.805 | 18 | 86 |
| switch1 | access-switch | -0.195 | 3.805 | 94 | 14 |
| switch1 | host2 | -0.195 | 3.805 | 18 | 86 |
| switch1 | lo | -0.195 | 3.805 | 1 | 1 |
| switch1 | mgmt | -0.195 | 3.805 | 134 | 105 |
| switch2 | ether1 | -0.195 | 3.806 | 124 | 108 |
| switch2 | ether2 | -0.195 | 3.806 | 33 | 33 |
| switch2 | ether3 | -0.195 | 3.806 | 20 | 88 |
| switch2 | ether4 | -0.195 | 3.806 | 93 | 11 |
| switch2 | access-switch | -0.195 | 3.806 | 20 | 88 |
| switch2 | host2 | -0.195 | 3.806 | 93 | 11 |
| switch2 | lo | -0.195 | 3.806 | 1 | 1 |
| switch2 | mgmt | -0.195 | 3.806 | 126 | 109 |
| access-switch | ether1 | -0.195 | 3.806 | 138 | 106 |
| access-switch | ether2 | -0.195 | 3.806 | 14 | 94 |
| access-switch | ether3 | -0.195 | 3.806 | 89 | 20 |
| access-switch | ether4 | -0.195 | 3.806 | 90 | 77 |
| access-switch | lo | -0.195 | 3.806 | 1 | 1 |
| access-switch | mgmt | -0.195 | 3.806 | 140 | 107 |
| access-switch | uplink | -0.195 | 3.806 | 103 | 114 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.805 | 7.806 | 31 | 28 |
| switch1 | ether2 | 3.805 | 7.806 | 9 | 9 |
| switch1 | ether3 | 3.805 | 7.806 | 84 | 4 |
| switch1 | ether4 | 3.805 | 7.806 | 3 | 82 |
| switch1 | access-switch | 3.805 | 7.806 | 84 | 4 |
| switch1 | host2 | 3.805 | 7.806 | 3 | 82 |
| switch1 | mgmt | 3.805 | 7.806 | 31 | 28 |
| switch2 | ether1 | 3.806 | 7.806 | 31 | 32 |
| switch2 | ether2 | 3.806 | 7.806 | 9 | 9 |
| switch2 | ether3 | 3.806 | 7.806 | 3 | 83 |
| switch2 | ether4 | 3.806 | 7.806 | 82 | 3 |
| switch2 | access-switch | 3.806 | 7.806 | 3 | 83 |
| switch2 | host2 | 3.806 | 7.806 | 82 | 3 |
| switch2 | mgmt | 3.806 | 7.806 | 31 | 31 |
| access-switch | ether1 | 3.806 | 7.806 | 35 | 30 |
| access-switch | ether2 | 3.806 | 7.806 | 4 | 84 |
| access-switch | ether3 | 3.806 | 7.806 | 83 | 3 |
| access-switch | ether4 | 3.806 | 7.806 | 79 | 79 |
| access-switch | mgmt | 3.806 | 7.806 | 35 | 29 |
| access-switch | uplink | 3.806 | 7.806 | 87 | 87 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.806 | 45.914 | 530 | 406 |
| switch1 | ether2 | 7.806 | 45.914 | 88 | 79 |
| switch1 | ether3 | 7.806 | 45.914 | 457 | 32 |
| switch1 | ether4 | 7.806 | 45.914 | 42 | 462 |
| switch1 | access-switch | 7.806 | 45.914 | 457 | 32 |
| switch1 | bridge | 7.806 | 45.914 | 9 | 0 |
| switch1 | host2 | 7.806 | 45.914 | 42 | 462 |
| switch1 | lo | 7.806 | 45.914 | 2 | 2 |
| switch1 | mgmt | 7.806 | 45.914 | 503 | 386 |
| switch2 | ether1 | 7.806 | 45.809 | 477 | 404 |
| switch2 | ether2 | 7.806 | 45.809 | 82 | 94 |
| switch2 | ether3 | 7.806 | 45.809 | 214 | 622 |
| switch2 | ether4 | 7.806 | 45.809 | 626 | 206 |
| switch2 | access-switch | 7.806 | 45.809 | 214 | 622 |
| switch2 | bridge | 7.806 | 45.809 | 4 | 0 |
| switch2 | host2 | 7.806 | 45.809 | 626 | 206 |
| switch2 | lo | 7.806 | 45.809 | 1 | 1 |
| switch2 | mgmt | 7.806 | 45.809 | 478 | 402 |
| access-switch | ether1 | 7.806 | 45.815 | 483 | 393 |
| access-switch | ether2 | 7.806 | 45.815 | 40 | 468 |
| access-switch | ether3 | 7.806 | 45.815 | 622 | 214 |
| access-switch | ether4 | 7.806 | 45.815 | 582 | 649 |
| access-switch | lo | 7.806 | 45.815 | 1 | 1 |
| access-switch | mgmt | 7.806 | 45.815 | 484 | 391 |
| access-switch | uplink | 7.806 | 45.815 | 662 | 682 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.914 | 48.914 | 25 | 24 |
| switch1 | ether2 | 45.914 | 48.914 | 8 | 8 |
| switch1 | ether3 | 45.914 | 48.914 | 61 | 3 |
| switch1 | ether4 | 45.914 | 48.914 | 2 | 61 |
| switch1 | access-switch | 45.914 | 48.914 | 61 | 3 |
| switch1 | host2 | 45.914 | 48.914 | 2 | 61 |
| switch1 | mgmt | 45.914 | 48.914 | 25 | 24 |
| switch2 | ether1 | 45.809 | 48.810 | 24 | 24 |
| switch2 | ether2 | 45.809 | 48.810 | 8 | 8 |
| switch2 | ether3 | 45.809 | 48.810 | 3 | 62 |
| switch2 | ether4 | 45.809 | 48.810 | 61 | 4 |
| switch2 | access-switch | 45.809 | 48.810 | 3 | 62 |
| switch2 | host2 | 45.809 | 48.810 | 61 | 4 |
| switch2 | mgmt | 45.809 | 48.810 | 24 | 24 |
| access-switch | ether1 | 45.815 | 48.815 | 28 | 24 |
| access-switch | ether2 | 45.815 | 48.815 | 2 | 62 |
| access-switch | ether3 | 45.815 | 48.815 | 62 | 3 |
| access-switch | ether4 | 45.815 | 48.815 | 59 | 59 |
| access-switch | mgmt | 45.815 | 48.815 | 28 | 24 |
| access-switch | uplink | 45.815 | 48.815 | 64 | 65 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00367 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00248 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.193 | 3.810 | 80 | 5 |
| host2 | eth2 | -0.193 | 3.810 | 6 | 81 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.810 | 7.811 | 80 | 3 |
| host2 | eth2 | 3.810 | 7.811 | 3 | 80 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.811 | 45.816 | 504 | 48 |
| host2 | eth2 | 7.811 | 45.816 | 206 | 628 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.816 | 48.816 | 60 | 2 |
| host2 | eth2 | 45.816 | 48.816 | 4 | 61 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.628 | test | primary-reboot started in lab medium-mlag-rstp |
| -6.896 | state | lab state before the test, try 1: fail |
| -1.545 | state | lab state before the test, try 2: pass |
| -1.511 | access-switch log | script,info networka primary-reboot start |
| -1.470 | switch1 log | script,info networka primary-reboot start |
| -1.439 | switch2 log | script,info networka primary-reboot start |
| -1.437 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.281 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.280 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.280 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.196 | state | check before the steps: pass |
| -0.196 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.196 | state | All three switches run RSTP. pass |
| -0.196 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.196 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.196 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.196 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.196 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.196 | state | watching host bonds on host1, host2 |
| -0.195 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.195 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.195 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.194 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.193 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:19:03 |
| -0.193 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:19:03 |
| -0.074 | capture | started at host1:eth1 |
| -0.074 | capture | started at host2:bond0 |
| -0.019 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.015 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.712 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.712 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.712 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.713 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.713 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.714 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.868 | quiet window | clean |
| 3.868 | step | Baseline |
| 5.712 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.712 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.712 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.712 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.712 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.712 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.868 | step | Reboot switch1 |
| 7.954 | reboot | dispatching the reboot to switch1 |
| 7.994 | switch2 log | bridge,warning "bridge" peer rebooted |
| 7.994 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.994 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.994 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.995 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.995 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 7.995 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 7.995 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.995 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.995 | switch2 log | bridge,warning "bridge" peer link down |
| 7.996 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_AGREE |
| 7.996 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.997 | access-switch log | bridge,stp uplink:0  discarding |
| 7.997 | reboot | switch1 command returned: accepted |
| 7.997 | switch1 log | bridge,warning "bridge" peer disconnected |
| 7.998 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.998 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 7.998 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 7.998 | switch1 log | bridge,warning "bridge" peer link down |
| 7.999 | host1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.075 to 7.279 s, request absent at destination |
| 7.999 | host2-to-host1 | 70 pings lost at one ping every 100 ms, traffic stopped for 7.059 to 7.263 s, request absent at destination |
| 8.806 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.806 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.811 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:38:19:03 → 52:54:00:d4:ab:03 |
| 9.082 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.081 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.812 | host2 eth1 | eligible yes → no |
| 13.082 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.517 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 13.517 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 13.517 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.517 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 13.517 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.814 | host2 eth1 | partner system 52:54:00:38:19:03 → 00:00:00:00:00:00 |
| 14.814 | host2 eth2 | eligible no → yes |
| 14.827 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.091 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.091 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.091 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.091 | access-switch log | bridge,stp uplink:0  becomes Root |
| 15.091 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.091 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 15.091 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 15.091 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 15.092 | access-switch log | bridge,stp uplink:0  learning |
| 15.092 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 15.092 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 15.092 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.092 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.092 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.093 | access-switch log | bridge,stp uplink:0  forwarding |
| 15.093 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 15.093 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.814 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:38:19:03 |
| 17.099 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.099 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.099 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.557 | recovery | full lab state after reboot of switch1: fail |
| 17.716 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.091 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.091 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.091 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.717 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.747 | switch1 log | bridge,warning "bridge" peer link down |
| 21.091 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.091 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.091 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.718 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.999 | switch1 log | bridge,stp ether2:0  learning |
| 23.000 | switch2 log | bridge,stp ether2:0  learning |
| 23.000 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.000 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.000 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.002 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.002 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.002 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.002 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.002 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.002 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.002 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.002 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.004 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.005 | switch1 log | interface,info access-switch link down |
| 23.005 | switch1 log | interface,info access-switch link up |
| 23.009 | switch1 log | interface,info host2 link down |
| 23.009 | switch1 log | interface,info host2 link up |
| 23.013 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.013 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.015 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.015 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.015 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.016 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.020 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.020 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.020 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.021 | switch1 log | bridge,stp host2:0  learning |
| 23.021 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.021 | switch1 log | bridge,stp host2:0  forwarding |
| 23.274 | host2-to-host1 | 14 pings lost at one ping every 100 ms, traffic stopped for 1.352 to 1.56 s, request absent at destination |
| 23.290 | host1-to-host2 | 14 pings lost at one ping every 100 ms, traffic stopped for 1.352 to 1.559 s, reply absent at source |
| 23.799 | recovery | full lab state after reboot of switch1: fail |
| 23.807 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.814 | host2 eth1 | eligible no → yes |
| 23.814 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:d4:ab:03 → 52:54:00:38:19:03 |
| 23.912 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.723 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.723 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.723 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.723 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 24.723 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.723 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.723 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.724 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.724 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.724 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 24.724 | switch1 log | bridge,stp access-switch:0  learning |
| 24.724 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 24.724 | switch1 log | bridge,stp access-switch:0  forwarding |
| 24.724 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 24.724 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.724 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.724 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.724 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.725 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 25.091 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.091 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.718 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.716 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.716 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.716 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.717 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 28.723 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.723 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.723 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.084 | recovery | full lab state after reboot of switch1: pass |
| 30.723 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.723 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.723 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.723 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.724 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.724 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.724 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.724 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.724 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.724 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.724 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.724 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.724 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.724 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.724 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.724 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.724 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.725 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.724 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.724 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.724 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.724 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.725 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.725 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.084 | step | Reboot recovery |
| 46.724 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.725 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.725 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.735 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.735 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.735 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.085 | state | MLAG-state sampling stopped |
| 49.085 | state | host-bond sampling stopped |
| 49.086 | steps | last step ended |
| 50.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.732 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.732 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.868 | state | check after the steps: pass |
| 50.868 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.868 | state | All three switches run RSTP. pass |
| 50.868 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.868 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.868 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.868 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.868 | streams | measurement ended; captures wait for final replies |
| 51.382 | stopped | captures and streams stopped |
| 51.420 | access-switch log | script,info networka primary-reboot end |
| 51.458 | switch1 log | script,info networka primary-reboot end |
| 51.491 | switch2 log | script,info networka primary-reboot end |
| 51.495 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
