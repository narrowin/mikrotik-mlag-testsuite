# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.91202 to 3.12101 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 29 at one ping every 100 ms | 2.91201 to 3.12101 s | pass |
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

- Uptime before dispatch was 105 s. The switch reported 4 s at +7.15899 s.
- Full lab state was pass at +8.41527 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 36 samples, 0 unreachable, longest interval 1.00015 s.
- switch2 · 32 samples, 2 unreachable, longest interval 5.00615 s.
- access-switch · 36 samples, 0 unreachable, longest interval 1.00086 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.874 s; first unreachable sample: switch2 at 8.874 s; traffic back: host1-to-host2 at 11.538 s, host2-to-host1 at 11.538 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.128 | 3.872 | 33 | 28 |
| switch1 | ether2 | -0.128 | 3.872 | 72 | 10 |
| switch1 | ether3 | -0.128 | 3.872 | 130 | 4 |
| switch1 | ether4 | -0.128 | 3.872 | 4 | 127 |
| switch1 | access-switch | -0.128 | 3.872 | 130 | 4 |
| switch1 | host2 | -0.128 | 3.872 | 4 | 127 |
| switch1 | mgmt | -0.128 | 3.872 | 33 | 28 |
| switch2 | ether1 | -0.128 | 3.873 | 40 | 37 |
| switch2 | ether2 | -0.128 | 3.873 | 10 | 72 |
| switch2 | ether3 | -0.128 | 3.873 | 4 | 66 |
| switch2 | ether4 | -0.128 | 3.873 | 66 | 4 |
| switch2 | access-switch | -0.128 | 3.873 | 4 | 66 |
| switch2 | host2 | -0.128 | 3.873 | 66 | 4 |
| switch2 | mgmt | -0.128 | 3.873 | 40 | 37 |
| access-switch | ether1 | -0.127 | 3.874 | 78 | 63 |
| access-switch | ether2 | -0.127 | 3.874 | 4 | 130 |
| access-switch | ether3 | -0.127 | 3.874 | 66 | 4 |
| access-switch | ether4 | -0.127 | 3.874 | 124 | 62 |
| access-switch | mgmt | -0.127 | 3.874 | 78 | 63 |
| access-switch | uplink | -0.127 | 3.874 | 70 | 134 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.872 | 7.873 | 34 | 29 |
| switch1 | ether2 | 3.872 | 7.873 | 86 | 10 |
| switch1 | ether3 | 3.872 | 7.873 | 158 | 3 |
| switch1 | ether4 | 3.872 | 7.873 | 4 | 156 |
| switch1 | access-switch | 3.872 | 7.873 | 158 | 3 |
| switch1 | host2 | 3.872 | 7.873 | 4 | 156 |
| switch1 | mgmt | 3.872 | 7.873 | 34 | 29 |
| switch2 | ether1 | 3.873 | 7.874 | 31 | 29 |
| switch2 | ether2 | 3.873 | 7.874 | 10 | 88 |
| switch2 | ether3 | 3.873 | 7.874 | 4 | 81 |
| switch2 | ether4 | 3.873 | 7.874 | 82 | 3 |
| switch2 | access-switch | 3.873 | 7.874 | 4 | 81 |
| switch2 | host2 | 3.873 | 7.874 | 82 | 3 |
| switch2 | mgmt | 3.873 | 7.874 | 31 | 29 |
| access-switch | ether1 | 3.874 | 7.874 | 41 | 28 |
| access-switch | ether2 | 3.874 | 7.874 | 3 | 162 |
| access-switch | ether3 | 3.874 | 7.874 | 81 | 4 |
| access-switch | ether4 | 3.874 | 7.874 | 156 | 78 |
| access-switch | mgmt | 3.874 | 7.874 | 41 | 28 |
| access-switch | uplink | 3.874 | 7.874 | 84 | 166 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.873 | 31.875 | 267 | 215 |
| switch1 | ether2 | 7.873 | 31.875 | 541 | 72 |
| switch1 | ether3 | 7.873 | 31.875 | 934 | 118 |
| switch1 | ether4 | 7.873 | 31.875 | 121 | 919 |
| switch1 | access-switch | 7.873 | 31.875 | 934 | 118 |
| switch1 | bridge | 7.873 | 31.875 | 2 | 0 |
| switch1 | host2 | 7.873 | 31.875 | 121 | 919 |
| switch1 | lo | 7.873 | 31.875 | 1 | 1 |
| switch1 | mgmt | 7.873 | 31.875 | 268 | 212 |
| switch2 | ether1 | 7.874 | 31.882 | 288 | 227 |
| switch2 | ether2 | 7.874 | 31.882 | 67 | 395 |
| switch2 | ether3 | 7.874 | 31.882 | 22 | 317 |
| switch2 | ether4 | 7.874 | 31.882 | 322 | 21 |
| switch2 | access-switch | 7.874 | 31.882 | 22 | 317 |
| switch2 | bridge | 7.874 | 31.882 | 9 | 0 |
| switch2 | host2 | 7.874 | 31.882 | 322 | 21 |
| switch2 | lo | 7.874 | 31.882 | 1 | 1 |
| switch2 | mgmt | 7.874 | 31.882 | 261 | 209 |
| access-switch | ether1 | 7.874 | 31.876 | 254 | 216 |
| access-switch | ether2 | 7.874 | 31.876 | 118 | 934 |
| access-switch | ether3 | 7.874 | 31.876 | 397 | 27 |
| access-switch | ether4 | 7.874 | 31.876 | 910 | 464 |
| access-switch | lo | 7.874 | 31.876 | 1 | 1 |
| access-switch | mgmt | 7.874 | 31.876 | 255 | 214 |
| access-switch | uplink | 7.874 | 31.876 | 515 | 961 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 31.875 | 34.875 | 24 | 20 |
| switch1 | ether2 | 31.875 | 34.875 | 64 | 6 |
| switch1 | ether3 | 31.875 | 34.875 | 120 | 3 |
| switch1 | ether4 | 31.875 | 34.875 | 3 | 119 |
| switch1 | access-switch | 31.875 | 34.875 | 120 | 3 |
| switch1 | host2 | 31.875 | 34.875 | 3 | 119 |
| switch1 | mgmt | 31.875 | 34.875 | 24 | 20 |
| switch2 | ether1 | 31.882 | 34.882 | 23 | 22 |
| switch2 | ether2 | 31.882 | 34.882 | 8 | 64 |
| switch2 | ether3 | 31.882 | 34.882 | 3 | 59 |
| switch2 | ether4 | 31.882 | 34.882 | 59 | 3 |
| switch2 | access-switch | 31.882 | 34.882 | 3 | 59 |
| switch2 | host2 | 31.882 | 34.882 | 59 | 3 |
| switch2 | mgmt | 31.882 | 34.882 | 23 | 22 |
| access-switch | ether1 | 31.876 | 34.876 | 29 | 19 |
| access-switch | ether2 | 31.876 | 34.876 | 3 | 118 |
| access-switch | ether3 | 31.876 | 34.876 | 61 | 3 |
| access-switch | ether4 | 31.876 | 34.876 | 114 | 58 |
| access-switch | mgmt | 31.876 | 34.876 | 29 | 19 |
| access-switch | uplink | 31.876 | 34.876 | 64 | 121 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 36 samples, 0 unreachable, longest interval 1.00154 s.
- host2 · 36 samples, 0 unreachable, longest interval 1.00133 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.126 | 3.876 | 156 | 4 |
| host2 | eth2 | -0.126 | 3.876 | 4 | 80 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.876 | 7.878 | 160 | 3 |
| host2 | eth2 | 3.876 | 7.878 | 4 | 82 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.878 | 31.880 | 919 | 122 |
| host2 | eth2 | 7.878 | 31.880 | 28 | 342 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 31.880 | 34.881 | 115 | 3 |
| host2 | eth2 | 31.880 | 34.881 | 3 | 59 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 361 frames at one every 100 ms, 0 returned to the sender, 41 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 361 frames at one every 100 ms, 0 returned to the sender, 41 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.047 | test | secondary-reboot started in lab medium-mlag-rstp |
| -1.476 | state | lab state before the test, try 1: pass |
| -1.442 | access-switch log | script,info networka secondary-reboot start |
| -1.397 | switch1 log | script,info networka secondary-reboot start |
| -1.368 | switch2 log | script,info networka secondary-reboot start |
| -1.367 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.851 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.851 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.851 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.142 | state | check before the steps: pass |
| -0.142 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.142 | state | All three switches run RSTP. pass |
| -0.142 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.142 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.142 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.142 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.129 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.129 | state | watching host bonds on host1, host2 |
| -0.128 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.126 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.126 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9b:09:03 |
| -0.126 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9b:09:03 |
| -0.110 | capture | started at host1:eth1 |
| -0.110 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.006 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.148 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.148 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.148 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.149 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.149 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.149 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.290 | quiet window | clean |
| 4.290 | step | Baseline |
| 5.149 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.149 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.149 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.149 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.149 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.149 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.290 | step | Reboot switch2 |
| 8.381 | reboot | dispatching the reboot to switch2 |
| 8.424 | reboot | switch2 command returned: accepted |
| 8.626 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.121 s, request absent at destination |
| 8.626 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.121 s, reply absent at source |
| 8.874 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.148 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.148 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.148 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.157 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.157 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.157 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.878 | host2 eth2 | eligible yes → no |
| 13.148 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.148 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.148 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.670 | switch1 log | bridge,warning "bridge" peer disconnected |
| 14.671 | switch1 log | bridge,warning "bridge" peer link down |
| 14.674 | switch1 log | bridge,stp ether2:0  learning |
| 14.674 | switch1 log | bridge,stp ether2:0  forwarding |
| 14.676 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.676 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.676 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.676 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.689 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.880 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.157 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.157 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.157 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.797 | recovery | full lab state after reboot of switch2: pass |
| 16.800 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 16.800 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.879 | host2 eth2 | eligible no → yes |
| 17.158 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.158 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.158 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.158 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.158 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.158 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.158 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.158 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.158 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.158 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.158 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.158 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.159 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.159 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.159 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.159 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.159 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.158 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.158 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.158 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.160 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.160 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.160 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.159 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.159 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.159 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.797 | step | Reboot recovery |
| 33.160 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.160 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.160 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.159 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.159 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.159 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.798 | state | MLAG-state sampling stopped |
| 35.798 | state | host-bond sampling stopped |
| 35.798 | steps | last step ended |
| 37.167 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.167 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.167 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.644 | state | check after the steps: pass |
| 37.644 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 37.644 | state | All three switches run RSTP. pass |
| 37.644 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 37.644 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 37.644 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 37.644 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 37.644 | streams | measurement ended; captures wait for final replies |
| 38.159 | stopped | captures and streams stopped |
| 38.190 | access-switch log | script,info networka secondary-reboot end |
| 38.217 | switch1 log | script,info networka secondary-reboot end |
| 38.254 | switch2 log | script,info networka secondary-reboot end |
| 38.262 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
