# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 21 at one ping every 100 ms | 2.08004 to 2.28803 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 22 at one ping every 100 ms | 2.08004 to 2.28803 s | pass |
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

- Uptime before dispatch was 105 s. The switch reported 5 s at +7.31485 s.
- Full lab state was pass at +8.60147 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 37 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 33 samples, 2 unreachable, longest interval 5.00795 s.
- access-switch · 37 samples, 0 unreachable, longest interval 1.00026 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.877 s; first unreachable sample: switch2 at 8.876 s; traffic back: host1-to-host2 at 10.705 s, host2-to-host1 at 10.705 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.125 | 3.876 | 33 | 31 |
| switch1 | ether2 | -0.125 | 3.876 | 71 | 10 |
| switch1 | ether3 | -0.125 | 3.876 | 127 | 4 |
| switch1 | ether4 | -0.125 | 3.876 | 4 | 125 |
| switch1 | access-switch | -0.125 | 3.876 | 127 | 4 |
| switch1 | host2 | -0.125 | 3.876 | 4 | 125 |
| switch1 | mgmt | -0.125 | 3.876 | 33 | 31 |
| switch2 | ether1 | -0.125 | 3.876 | 32 | 29 |
| switch2 | ether2 | -0.125 | 3.876 | 10 | 83 |
| switch2 | ether3 | -0.125 | 3.876 | 4 | 76 |
| switch2 | ether4 | -0.125 | 3.876 | 76 | 4 |
| switch2 | access-switch | -0.125 | 3.876 | 4 | 76 |
| switch2 | host2 | -0.125 | 3.876 | 76 | 4 |
| switch2 | mgmt | -0.125 | 3.876 | 31 | 28 |
| access-switch | ether1 | -0.124 | 3.876 | 35 | 30 |
| access-switch | ether2 | -0.124 | 3.876 | 3 | 151 |
| access-switch | ether3 | -0.124 | 3.876 | 76 | 4 |
| access-switch | ether4 | -0.124 | 3.876 | 145 | 72 |
| access-switch | mgmt | -0.124 | 3.876 | 35 | 30 |
| access-switch | uplink | -0.124 | 3.876 | 79 | 155 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.876 | 7.876 | 34 | 26 |
| switch1 | ether2 | 3.876 | 7.876 | 86 | 10 |
| switch1 | ether3 | 3.876 | 7.876 | 158 | 4 |
| switch1 | ether4 | 3.876 | 7.876 | 4 | 156 |
| switch1 | access-switch | 3.876 | 7.876 | 158 | 4 |
| switch1 | host2 | 3.876 | 7.876 | 4 | 156 |
| switch1 | mgmt | 3.876 | 7.876 | 33 | 25 |
| switch2 | ether1 | 3.876 | 7.876 | 31 | 29 |
| switch2 | ether2 | 3.876 | 7.876 | 10 | 86 |
| switch2 | ether3 | 3.876 | 7.876 | 4 | 80 |
| switch2 | ether4 | 3.876 | 7.876 | 80 | 3 |
| switch2 | access-switch | 3.876 | 7.876 | 4 | 80 |
| switch2 | host2 | 3.876 | 7.876 | 80 | 3 |
| switch2 | mgmt | 3.876 | 7.876 | 31 | 29 |
| access-switch | ether1 | 3.876 | 7.877 | 40 | 29 |
| access-switch | ether2 | 3.876 | 7.877 | 4 | 157 |
| access-switch | ether3 | 3.876 | 7.877 | 80 | 4 |
| access-switch | ether4 | 3.876 | 7.877 | 152 | 76 |
| access-switch | mgmt | 3.876 | 7.877 | 40 | 29 |
| access-switch | uplink | 3.876 | 7.877 | 84 | 161 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.876 | 32.878 | 275 | 211 |
| switch1 | ether2 | 7.876 | 32.878 | 566 | 76 |
| switch1 | ether3 | 7.876 | 32.878 | 985 | 138 |
| switch1 | ether4 | 7.876 | 32.878 | 143 | 967 |
| switch1 | access-switch | 7.876 | 32.878 | 985 | 138 |
| switch1 | bridge | 7.876 | 32.878 | 2 | 0 |
| switch1 | host2 | 7.876 | 32.878 | 143 | 967 |
| switch1 | lo | 7.876 | 32.878 | 1 | 1 |
| switch1 | mgmt | 7.876 | 32.878 | 277 | 210 |
| switch2 | ether1 | 7.876 | 32.904 | 337 | 241 |
| switch2 | ether2 | 7.876 | 32.904 | 68 | 396 |
| switch2 | ether3 | 7.876 | 32.904 | 22 | 315 |
| switch2 | ether4 | 7.876 | 32.904 | 321 | 20 |
| switch2 | access-switch | 7.876 | 32.904 | 22 | 315 |
| switch2 | bridge | 7.876 | 32.904 | 8 | 0 |
| switch2 | host2 | 7.876 | 32.904 | 321 | 20 |
| switch2 | lo | 7.876 | 32.904 | 1 | 1 |
| switch2 | mgmt | 7.876 | 32.904 | 310 | 222 |
| access-switch | ether1 | 7.877 | 32.879 | 265 | 222 |
| access-switch | ether2 | 7.877 | 32.879 | 139 | 983 |
| access-switch | ether3 | 7.877 | 32.879 | 394 | 27 |
| access-switch | ether4 | 7.877 | 32.879 | 953 | 483 |
| access-switch | lo | 7.877 | 32.879 | 1 | 1 |
| access-switch | mgmt | 7.877 | 32.879 | 266 | 220 |
| access-switch | uplink | 7.877 | 32.879 | 533 | 1010 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 32.878 | 35.879 | 23 | 20 |
| switch1 | ether2 | 32.878 | 35.879 | 66 | 8 |
| switch1 | ether3 | 32.878 | 35.879 | 120 | 3 |
| switch1 | ether4 | 32.878 | 35.879 | 3 | 119 |
| switch1 | access-switch | 32.878 | 35.879 | 120 | 3 |
| switch1 | host2 | 32.878 | 35.879 | 3 | 119 |
| switch1 | mgmt | 32.878 | 35.879 | 23 | 20 |
| switch2 | ether1 | 32.904 | 35.905 | 23 | 23 |
| switch2 | ether2 | 32.904 | 35.905 | 8 | 66 |
| switch2 | ether3 | 32.904 | 35.905 | 2 | 59 |
| switch2 | ether4 | 32.904 | 35.905 | 58 | 3 |
| switch2 | access-switch | 32.904 | 35.905 | 2 | 59 |
| switch2 | host2 | 32.904 | 35.905 | 58 | 3 |
| switch2 | mgmt | 32.904 | 35.905 | 23 | 23 |
| access-switch | ether1 | 32.879 | 35.879 | 30 | 22 |
| access-switch | ether2 | 32.879 | 35.879 | 2 | 119 |
| access-switch | ether3 | 32.879 | 35.879 | 60 | 2 |
| access-switch | ether4 | 32.879 | 35.879 | 115 | 57 |
| access-switch | mgmt | 32.879 | 35.879 | 30 | 22 |
| access-switch | uplink | 32.879 | 35.879 | 62 | 121 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 37 samples, 0 unreachable, longest interval 1.00043 s.
- host2 · 37 samples, 0 unreachable, longest interval 1.00101 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.123 | 3.877 | 157 | 4 |
| host2 | eth2 | -0.123 | 3.877 | 4 | 79 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.877 | 7.877 | 160 | 4 |
| host2 | eth2 | 3.877 | 7.877 | 4 | 82 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.877 | 32.882 | 963 | 143 |
| host2 | eth2 | 7.877 | 32.882 | 27 | 357 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 32.882 | 35.882 | 118 | 3 |
| host2 | eth2 | 32.882 | 35.882 | 3 | 60 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 363 frames at one every 100 ms, 0 returned to the sender, 41 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 364 frames at one every 100 ms, 0 returned to the sender, 42 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.208 | test | secondary-reboot started in lab medium-mlag-rstp |
| -1.455 | state | lab state before the test, try 1: pass |
| -1.429 | access-switch log | script,info networka secondary-reboot start |
| -1.400 | switch1 log | script,info networka secondary-reboot start |
| -1.375 | switch2 log | script,info networka secondary-reboot start |
| -1.375 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.137 | state | check before the steps: pass |
| -0.137 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.137 | state | All three switches run RSTP. pass |
| -0.137 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.137 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.137 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.137 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.126 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.126 | state | watching host bonds on host1, host2 |
| -0.125 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.124 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.123 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:98:03 |
| -0.123 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:04:98:03 |
| -0.060 | capture | started at host1:eth1 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.006 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.051 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.051 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.051 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.050 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.050 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.050 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.052 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.052 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.052 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.344 | quiet window | clean |
| 4.344 | step | Baseline |
| 6.050 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.050 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.050 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.050 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.050 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.050 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.344 | step | Reboot switch2 |
| 8.422 | reboot | dispatching the reboot to switch2 |
| 8.465 | reboot | switch2 command returned: accepted |
| 8.625 | host1-to-host2 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.08 to 2.288 s, request absent at destination |
| 8.625 | host2-to-host1 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.08 to 2.288 s, reply absent at source |
| 8.876 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 10.054 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.054 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.054 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 10.879 | host2 eth2 | eligible yes → no |
| 12.050 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.050 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.051 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.879 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:04:98:03 → 00:00:00:00:00:00 |
| 14.051 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.051 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.051 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.711 | switch1 log | bridge,warning "bridge" peer disconnected |
| 14.712 | switch1 log | bridge,warning "bridge" peer link down |
| 14.715 | switch1 log | bridge,stp ether2:0  learning |
| 14.715 | switch1 log | bridge,stp ether2:0  forwarding |
| 14.716 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.716 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.716 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.716 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.731 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.879 | host2 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:04:98:03 |
| 14.884 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.052 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.053 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.053 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.730 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 15.730 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.730 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.730 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.730 | switch2 log | bridge,stp host2:0  becomes Designated |
| 15.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 15.730 | switch2 log | bridge,stp host2:0  learning |
| 15.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 15.730 | switch2 log | bridge,stp host2:0  forwarding |
| 15.730 | switch2 log | bridge,stp ether2:0  learning |
| 15.730 | switch2 log | bridge,stp ether2:0  forwarding |
| 15.730 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.730 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 15.730 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.730 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.730 | switch2 log | interface,info lo link up |
| 15.730 | switch2 log | interface,info mgmt link up |
| 15.730 | switch2 log | interface,info access-switch link up |
| 15.730 | switch2 log | interface,info host2 link up |
| 15.730 | switch2 log | interface,info access-switch link down |
| 15.730 | switch2 log | interface,info access-switch link up |
| 15.730 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.730 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.730 | switch2 log | interface,info host2 link down |
| 15.730 | switch2 log | interface,info host2 link up |
| 15.730 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 15.730 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.730 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.730 | switch2 log | bridge,stp host2:0  becomes Designated |
| 15.731 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.731 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 15.731 | switch2 log | bridge,stp host2:0  learning |
| 15.731 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 15.731 | switch2 log | bridge,stp host2:0  forwarding |
| 15.731 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.731 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.731 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 15.731 | switch2 log | bridge,stp access-switch:0  learning |
| 15.731 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 15.731 | switch2 log | bridge,stp access-switch:0  forwarding |
| 15.731 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.731 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 15.731 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.731 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.051 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.051 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.051 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.529 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 16.880 | host2 eth2 | eligible no → yes |
| 16.895 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 16.895 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.023 | recovery | full lab state after reboot of switch2: pass |
| 17.051 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.051 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.051 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.051 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.051 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.051 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.051 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.051 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.051 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.052 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.052 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.052 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.052 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.052 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.052 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.053 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.053 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.052 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.052 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.052 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.052 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.052 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.052 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.052 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.052 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.052 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.024 | step | Reboot recovery |
| 34.053 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.053 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.053 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.024 | state | MLAG-state sampling stopped |
| 36.024 | state | host-bond sampling stopped |
| 36.025 | steps | last step ended |
| 36.053 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.053 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.053 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.856 | state | check after the steps: pass |
| 37.856 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 37.856 | state | All three switches run RSTP. pass |
| 37.856 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 37.856 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 37.856 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 37.856 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 37.856 | streams | measurement ended; captures wait for final replies |
| 38.050 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.050 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.050 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.364 | stopped | captures and streams stopped |
| 38.394 | access-switch log | script,info networka secondary-reboot end |
| 38.425 | switch1 log | script,info networka secondary-reboot end |
| 38.468 | switch2 log | script,info networka secondary-reboot end |
| 38.472 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
