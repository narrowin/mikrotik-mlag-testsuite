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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 104 at one ping every 100 ms | 8.00704 to 8.21501 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 104 at one ping every 100 ms | 8.00703 to 8.21501 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 106 at one ping every 100 ms | 8.00801 to 8.215 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 78 at one ping every 100 ms | 8.00799 to 8.21598 s | fail |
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

- Uptime before dispatch was 52 s. The switch reported 5 s at +8.12338 s.
- Full lab state was pass at +15.6131 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 39 samples, 2 unreachable, longest interval 5.00661 s.
- switch2 · 43 samples, 0 unreachable, longest interval 1.00038 s.
- access-switch · 43 samples, 0 unreachable, longest interval 1.00072 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 8.861 s; first unreachable sample: switch1 at 8.855 s; traffic back: host1-to-host2 at 21.106 s, host2-to-host1 at 21.106 s, host1-via-switch1-to-host2 at 21.098 s, host1-via-switch2-to-host2 at 21.114 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.146 | 3.855 | 41 | 33 |
| switch1 | ether2 | -0.146 | 3.855 | 10 | 10 |
| switch1 | ether3 | -0.146 | 3.855 | 110 | 38 |
| switch1 | ether4 | -0.146 | 3.855 | 38 | 109 |
| switch1 | access-switch | -0.146 | 3.855 | 110 | 38 |
| switch1 | host2 | -0.146 | 3.855 | 38 | 109 |
| switch1 | mgmt | -0.146 | 3.855 | 40 | 31 |
| switch2 | ether1 | -0.140 | 3.860 | 74 | 60 |
| switch2 | ether2 | -0.140 | 3.860 | 10 | 10 |
| switch2 | ether3 | -0.140 | 3.860 | 33 | 91 |
| switch2 | ether4 | -0.140 | 3.860 | 90 | 33 |
| switch2 | access-switch | -0.140 | 3.860 | 33 | 91 |
| switch2 | host2 | -0.140 | 3.860 | 90 | 33 |
| switch2 | mgmt | -0.140 | 3.860 | 74 | 59 |
| access-switch | ether1 | -0.140 | 3.861 | 77 | 65 |
| access-switch | ether2 | -0.140 | 3.861 | 34 | 93 |
| access-switch | ether3 | -0.140 | 3.861 | 91 | 33 |
| access-switch | ether4 | -0.140 | 3.861 | 117 | 117 |
| access-switch | mgmt | -0.140 | 3.861 | 77 | 64 |
| access-switch | uplink | -0.140 | 3.861 | 125 | 126 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.855 | 7.855 | 34 | 32 |
| switch1 | ether2 | 3.855 | 7.855 | 10 | 10 |
| switch1 | ether3 | 3.855 | 7.855 | 120 | 42 |
| switch1 | ether4 | 3.855 | 7.855 | 42 | 118 |
| switch1 | access-switch | 3.855 | 7.855 | 120 | 42 |
| switch1 | host2 | 3.855 | 7.855 | 42 | 118 |
| switch1 | mgmt | 3.855 | 7.855 | 34 | 32 |
| switch2 | ether1 | 3.860 | 7.861 | 32 | 32 |
| switch2 | ether2 | 3.860 | 7.861 | 10 | 10 |
| switch2 | ether3 | 3.860 | 7.861 | 43 | 121 |
| switch2 | ether4 | 3.860 | 7.861 | 122 | 44 |
| switch2 | access-switch | 3.860 | 7.861 | 43 | 121 |
| switch2 | host2 | 3.860 | 7.861 | 122 | 44 |
| switch2 | mgmt | 3.860 | 7.861 | 32 | 32 |
| access-switch | ether1 | 3.861 | 7.861 | 40 | 28 |
| access-switch | ether2 | 3.861 | 7.861 | 41 | 122 |
| access-switch | ether3 | 3.861 | 7.861 | 121 | 43 |
| access-switch | ether4 | 3.861 | 7.861 | 156 | 156 |
| access-switch | mgmt | 3.861 | 7.861 | 40 | 28 |
| access-switch | uplink | 3.861 | 7.861 | 162 | 165 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.855 | 39.098 | 404 | 320 |
| switch1 | ether2 | 7.855 | 39.098 | 112 | 101 |
| switch1 | ether3 | 7.855 | 39.098 | 548 | 187 |
| switch1 | ether4 | 7.855 | 39.098 | 190 | 549 |
| switch1 | access-switch | 7.855 | 39.098 | 548 | 187 |
| switch1 | bridge | 7.855 | 39.098 | 6 | 0 |
| switch1 | host2 | 7.855 | 39.098 | 190 | 549 |
| switch1 | mgmt | 7.855 | 39.098 | 375 | 299 |
| switch2 | ether1 | 7.861 | 38.864 | 386 | 305 |
| switch2 | ether2 | 7.861 | 38.864 | 124 | 117 |
| switch2 | ether3 | 7.861 | 38.864 | 343 | 751 |
| switch2 | ether4 | 7.861 | 38.864 | 714 | 385 |
| switch2 | access-switch | 7.861 | 38.864 | 343 | 751 |
| switch2 | bridge | 7.861 | 38.864 | 2 | 0 |
| switch2 | host2 | 7.861 | 38.864 | 714 | 385 |
| switch2 | mgmt | 7.861 | 38.864 | 387 | 303 |
| access-switch | ether1 | 7.861 | 38.865 | 384 | 300 |
| access-switch | ether2 | 7.861 | 38.865 | 233 | 583 |
| access-switch | ether3 | 7.861 | 38.865 | 751 | 343 |
| access-switch | ether4 | 7.861 | 38.865 | 810 | 1095 |
| access-switch | mgmt | 7.861 | 38.865 | 384 | 298 |
| access-switch | uplink | 7.861 | 38.865 | 984 | 926 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 39.098 | 42.099 | 26 | 24 |
| switch1 | ether2 | 39.098 | 42.099 | 8 | 8 |
| switch1 | ether3 | 39.098 | 42.099 | 92 | 32 |
| switch1 | ether4 | 39.098 | 42.099 | 32 | 90 |
| switch1 | access-switch | 39.098 | 42.099 | 92 | 32 |
| switch1 | host2 | 39.098 | 42.099 | 32 | 90 |
| switch1 | mgmt | 39.098 | 42.099 | 26 | 24 |
| switch2 | ether1 | 38.864 | 41.864 | 24 | 23 |
| switch2 | ether2 | 38.864 | 41.864 | 8 | 8 |
| switch2 | ether3 | 38.864 | 41.864 | 32 | 90 |
| switch2 | ether4 | 38.864 | 41.864 | 90 | 31 |
| switch2 | access-switch | 38.864 | 41.864 | 32 | 90 |
| switch2 | host2 | 38.864 | 41.864 | 90 | 31 |
| switch2 | mgmt | 38.864 | 41.864 | 24 | 23 |
| access-switch | ether1 | 38.865 | 41.865 | 25 | 21 |
| access-switch | ether2 | 38.865 | 41.865 | 31 | 91 |
| access-switch | ether3 | 38.865 | 41.865 | 90 | 32 |
| access-switch | ether4 | 38.865 | 41.865 | 116 | 116 |
| access-switch | mgmt | 38.865 | 41.865 | 25 | 21 |
| access-switch | uplink | 38.865 | 41.865 | 121 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.00055 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00056 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.139 | 3.862 | 118 | 42 |
| host2 | eth2 | -0.139 | 3.862 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.862 | 7.862 | 121 | 42 |
| host2 | eth2 | 3.862 | 7.862 | 44 | 122 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.862 | 38.866 | 639 | 205 |
| host2 | eth2 | 7.862 | 38.866 | 384 | 714 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 38.866 | 41.866 | 90 | 32 |
| host2 | eth2 | 38.866 | 41.866 | 33 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.039 | test | primary-reboot started in lab medium-mlag-rstp |
| -1.476 | state | lab state before the test, try 1: pass |
| -1.444 | access-switch log | script,info networka primary-reboot start |
| -1.404 | switch1 log | script,info networka primary-reboot start |
| -1.373 | switch2 log | script,info networka primary-reboot start |
| -1.368 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.446 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.446 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.446 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.146 | state | check before the steps: pass |
| -0.146 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.146 | state | All three switches run RSTP. pass |
| -0.146 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.146 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.146 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.146 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.146 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.146 | state | watching host bonds on host1, host2 |
| -0.146 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.140 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.140 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.139 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.139 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:69:03 |
| -0.139 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:69:03 |
| -0.114 | capture | started at access-switch:eth1 |
| -0.113 | capture | started at access-switch:eth2 |
| -0.113 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:via-switch1 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.556 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.556 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.556 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.556 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.556 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.556 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.060 | quiet window | clean |
| 4.060 | step | Baseline |
| 5.556 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.556 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.556 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.556 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.557 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.557 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.060 | step | Reboot switch1 |
| 8.139 | reboot | dispatching the reboot to switch1 |
| 8.182 | reboot | switch1 command returned: accepted |
| 8.306 | host1-via-switch1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.809 to 3.021 s, request absent at destination; lost requests seen at access-switch:eth1 28 of 28, access-switch:eth2 0 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28 |
| 8.314 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 26, access-switch:eth2 26 of 26, host2:eth1 0 of 26, host2:eth2 26 of 26; lost replies seen at access-switch:eth1 0 of 26, access-switch:eth2 0 of 26, host2:eth1 26 of 26, host2:eth2 0 of 26 |
| 8.314 | host2-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 26, access-switch:eth2 0 of 26, host2:eth1 26 of 26, host2:eth2 0 of 26 |
| 8.855 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 11.863 | host2 eth1 | eligible yes → no; between 10.863 and 11.907 s |
| 13.057 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 13.057 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 13.057 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 13.057 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 13.057 | switch2 log | bridge,stp access-switch:0  discarding |
| 13.057 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 13.090 | host1-via-switch1-to-host2 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.008 to 8.215 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 0 of 78, access-switch:eth2 21 of 78, host2:eth1 0 of 78, host2:eth2 9 of 78; lost replies seen at access-switch:eth1 0 of 78, access-switch:eth2 0 of 78, host2:eth1 0 of 78, host2:eth2 9 of 78 |
| 13.099 | host2-to-host1 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.007 to 8.215 s, request absent at destination; lost requests seen at access-switch:eth1 19 of 78, access-switch:eth2 25 of 78, host2:eth1 32 of 78, host2:eth2 46 of 78 |
| 13.099 | host1-to-host2 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.007 to 8.215 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 0 of 78, access-switch:eth2 21 of 78, host2:eth1 0 of 78, host2:eth2 9 of 78; lost replies seen at access-switch:eth1 0 of 78, access-switch:eth2 0 of 78, host2:eth1 0 of 78, host2:eth2 9 of 78 |
| 13.106 | host1-via-switch2-to-host2 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.008 to 8.216 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 0 of 78, access-switch:eth2 21 of 78, host2:eth1 0 of 78, host2:eth2 9 of 78; lost replies seen at access-switch:eth1 0 of 78, access-switch:eth2 0 of 78, host2:eth1 0 of 78, host2:eth2 9 of 78 |
| 14.057 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.057 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.057 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.267 | switch2 log | bridge,stp access-switch:0  learning |
| 14.862 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 14.863 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:5e:69:03 → 00:00:00:00:00:00; between 13.863 and 14.918 s |
| 15.222 | switch2 log | bridge,warning "bridge" peer disconnected |
| 15.222 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 15.222 | switch2 log | bridge,stp access-switch:0  discarding |
| 15.222 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.222 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.223 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.223 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.223 | access-switch log | bridge,stp uplink:0  becomes Root |
| 15.223 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 15.223 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.223 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 15.223 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 15.223 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.223 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.223 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 15.224 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.224 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.224 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.224 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.224 | switch2 log | bridge,warning "bridge" peer link down |
| 15.226 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.226 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.226 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 15.227 | switch2 log | bridge,stp access-switch:0  learning |
| 15.227 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 15.227 | switch2 log | bridge,stp access-switch:0  forwarding |
| 15.229 | switch2 log | bridge,stp ether2:0  learning |
| 15.229 | switch2 log | bridge,stp ether2:0  forwarding |
| 15.229 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.229 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 15.229 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.229 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.229 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.229 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.229 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.229 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 15.229 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 15.229 | access-switch log | bridge,stp uplink:0  discarding |
| 15.232 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.232 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.864 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:5e:69:03; between 14.863 and 15.911 s |
| 17.181 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.261 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.261 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.488 | recovery | full lab state after reboot of switch1: fail |
| 17.864 | host2 eth1 | eligible no → yes; between 16.863 and 17.928 s |
| 18.180 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 19.180 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.180 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.180 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.180 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 19.180 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.181 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.181 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 19.181 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.181 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 19.181 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 19.181 | switch1 log | bridge,stp access-switch:0  learning |
| 19.181 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 19.182 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.182 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.182 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 19.182 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 19.183 | switch1 log | bridge,stp access-switch:0  forwarding |
| 19.183 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 19.183 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 19.183 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 19.183 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.180 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.180 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.180 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.180 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 21.180 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 21.180 | access-switch log | bridge,stp uplink:0  learning |
| 21.180 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 21.182 | access-switch log | bridge,stp uplink:0  forwarding |
| 21.182 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 21.269 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 22.180 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 22.180 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 23.180 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.180 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.180 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.752 | recovery | full lab state after reboot of switch1: pass |
| 25.180 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.181 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.181 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.181 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.181 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.181 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.181 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.181 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.181 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.181 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.181 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.181 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.181 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.181 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.181 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.181 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.182 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.182 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.182 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.182 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.182 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.182 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.182 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.182 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.752 | step | Reboot recovery |
| 41.182 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.182 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.182 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.753 | state | MLAG-state sampling stopped |
| 42.753 | state | host-bond sampling stopped |
| 42.753 | steps | last step ended |
| 43.184 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.184 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.184 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.549 | state | check after the steps: pass |
| 44.549 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 44.549 | state | All three switches run RSTP. pass |
| 44.549 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 44.549 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 44.549 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 44.549 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 44.549 | streams | measurement ended; captures wait for final replies |
| 45.059 | stopped | captures and streams stopped |
| 45.083 | access-switch log | script,info networka primary-reboot end |
| 45.107 | switch1 log | script,info networka primary-reboot end |
| 45.147 | switch2 log | script,info networka primary-reboot end |
| 45.152 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
