# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 25 at one ping every 100 ms | 2.49603 to 2.70302 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 25 at one ping every 100 ms | 2.496 to 2.70308 s | pass |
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

- Uptime before dispatch was 108 s. The switch reported 6 s at +9.36682 s.
- Full lab state was pass at +16.8598 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 45 samples, 0 unreachable, longest interval 1.00016 s.
- switch2 · 39 samples, 2 unreachable, longest interval 5.00635 s.
- access-switch · 45 samples, 0 unreachable, longest interval 1.00094 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.884 s; first unreachable sample: switch2 at 8.881 s; traffic back: host1-to-host2 at 11.020 s, host2-to-host1 at 11.020 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.120 | 3.880 | 46 | 40 |
| switch1 | ether2 | -0.120 | 3.880 | 67 | 9 |
| switch1 | ether3 | -0.120 | 3.880 | 122 | 4 |
| switch1 | ether4 | -0.120 | 3.880 | 4 | 120 |
| switch1 | access-switch | -0.120 | 3.880 | 122 | 4 |
| switch1 | host2 | -0.120 | 3.880 | 4 | 120 |
| switch1 | mgmt | -0.120 | 3.880 | 46 | 40 |
| switch2 | ether1 | -0.120 | 3.880 | 78 | 65 |
| switch2 | ether2 | -0.120 | 3.880 | 9 | 67 |
| switch2 | ether3 | -0.120 | 3.880 | 3 | 62 |
| switch2 | ether4 | -0.120 | 3.880 | 62 | 3 |
| switch2 | access-switch | -0.120 | 3.880 | 3 | 62 |
| switch2 | host2 | -0.120 | 3.880 | 62 | 3 |
| switch2 | mgmt | -0.120 | 3.880 | 77 | 64 |
| access-switch | ether1 | -0.118 | 3.883 | 79 | 62 |
| access-switch | ether2 | -0.118 | 3.883 | 4 | 122 |
| access-switch | ether3 | -0.118 | 3.883 | 62 | 3 |
| access-switch | ether4 | -0.118 | 3.883 | 116 | 58 |
| access-switch | mgmt | -0.118 | 3.883 | 79 | 62 |
| access-switch | uplink | -0.118 | 3.883 | 66 | 125 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.880 | 7.881 | 33 | 31 |
| switch1 | ether2 | 3.880 | 7.881 | 86 | 10 |
| switch1 | ether3 | 3.880 | 7.881 | 158 | 3 |
| switch1 | ether4 | 3.880 | 7.881 | 4 | 156 |
| switch1 | access-switch | 3.880 | 7.881 | 158 | 3 |
| switch1 | host2 | 3.880 | 7.881 | 4 | 156 |
| switch1 | mgmt | 3.880 | 7.881 | 33 | 31 |
| switch2 | ether1 | 3.880 | 7.881 | 31 | 32 |
| switch2 | ether2 | 3.880 | 7.881 | 10 | 88 |
| switch2 | ether3 | 3.880 | 7.881 | 4 | 81 |
| switch2 | ether4 | 3.880 | 7.881 | 82 | 4 |
| switch2 | access-switch | 3.880 | 7.881 | 4 | 81 |
| switch2 | host2 | 3.880 | 7.881 | 82 | 4 |
| switch2 | mgmt | 3.880 | 7.881 | 31 | 31 |
| access-switch | ether1 | 3.883 | 7.884 | 40 | 28 |
| access-switch | ether2 | 3.883 | 7.884 | 3 | 162 |
| access-switch | ether3 | 3.883 | 7.884 | 81 | 4 |
| access-switch | ether4 | 3.883 | 7.884 | 156 | 78 |
| access-switch | mgmt | 3.883 | 7.884 | 40 | 28 |
| access-switch | uplink | 3.883 | 7.884 | 84 | 166 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.881 | 40.884 | 385 | 319 |
| switch1 | ether2 | 7.881 | 40.884 | 736 | 86 |
| switch1 | ether3 | 7.881 | 40.884 | 1302 | 183 |
| switch1 | ether4 | 7.881 | 40.884 | 188 | 1280 |
| switch1 | access-switch | 7.881 | 40.884 | 1302 | 183 |
| switch1 | bridge | 7.881 | 40.884 | 2 | 0 |
| switch1 | host2 | 7.881 | 40.884 | 188 | 1280 |
| switch1 | lo | 7.881 | 40.884 | 1 | 1 |
| switch1 | mgmt | 7.881 | 40.884 | 386 | 317 |
| switch2 | ether1 | 7.881 | 40.957 | 430 | 321 |
| switch2 | ether2 | 7.881 | 40.957 | 82 | 526 |
| switch2 | ether3 | 7.881 | 40.957 | 27 | 436 |
| switch2 | ether4 | 7.881 | 40.957 | 441 | 26 |
| switch2 | access-switch | 7.881 | 40.957 | 27 | 436 |
| switch2 | bridge | 7.881 | 40.957 | 9 | 0 |
| switch2 | host2 | 7.881 | 40.957 | 441 | 26 |
| switch2 | lo | 7.881 | 40.957 | 1 | 1 |
| switch2 | mgmt | 7.881 | 40.957 | 403 | 303 |
| access-switch | ether1 | 7.884 | 40.888 | 379 | 328 |
| access-switch | ether2 | 7.884 | 40.888 | 183 | 1298 |
| access-switch | ether3 | 7.884 | 40.888 | 521 | 33 |
| access-switch | ether4 | 7.884 | 40.888 | 1259 | 639 |
| access-switch | lo | 7.884 | 40.888 | 1 | 1 |
| access-switch | mgmt | 7.884 | 40.888 | 380 | 325 |
| access-switch | uplink | 7.884 | 40.888 | 704 | 1331 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 40.884 | 43.884 | 25 | 24 |
| switch1 | ether2 | 40.884 | 43.884 | 67 | 11 |
| switch1 | ether3 | 40.884 | 43.884 | 115 | 7 |
| switch1 | ether4 | 40.884 | 43.884 | 5 | 115 |
| switch1 | access-switch | 40.884 | 43.884 | 115 | 7 |
| switch1 | host2 | 40.884 | 43.884 | 5 | 115 |
| switch1 | mgmt | 40.884 | 43.884 | 25 | 24 |
| switch2 | ether1 | 40.957 | 43.957 | 24 | 24 |
| switch2 | ether2 | 40.957 | 43.957 | 11 | 69 |
| switch2 | ether3 | 40.957 | 43.957 | 6 | 66 |
| switch2 | ether4 | 40.957 | 43.957 | 65 | 4 |
| switch2 | access-switch | 40.957 | 43.957 | 6 | 66 |
| switch2 | host2 | 40.957 | 43.957 | 65 | 4 |
| switch2 | mgmt | 40.957 | 43.957 | 24 | 24 |
| access-switch | ether1 | 40.888 | 43.888 | 27 | 24 |
| access-switch | ether2 | 40.888 | 43.888 | 7 | 119 |
| access-switch | ether3 | 40.888 | 43.888 | 65 | 5 |
| access-switch | ether4 | 40.888 | 43.888 | 122 | 59 |
| access-switch | lo | 40.888 | 43.888 | 1 | 1 |
| access-switch | mgmt | 40.888 | 43.888 | 29 | 26 |
| access-switch | uplink | 40.888 | 43.888 | 72 | 124 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00031 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00026 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.117 | 3.883 | 156 | 4 |
| host2 | eth2 | -0.117 | 3.883 | 3 | 80 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.883 | 7.884 | 160 | 4 |
| host2 | eth2 | 3.883 | 7.884 | 4 | 81 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.884 | 40.886 | 1276 | 188 |
| host2 | eth2 | 7.884 | 40.886 | 34 | 472 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 40.886 | 43.886 | 119 | 5 |
| host2 | eth2 | 40.886 | 43.886 | 4 | 65 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 441 frames at one every 100 ms, 0 returned to the sender, 40 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 441 frames at one every 100 ms, 0 returned to the sender, 40 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.938 | test | secondary-reboot started in lab medium-mlag-rstp |
| -1.397 | state | lab state before the test, try 1: pass |
| -1.363 | access-switch log | script,info networka secondary-reboot start |
| -1.328 | switch1 log | script,info networka secondary-reboot start |
| -1.299 | switch2 log | script,info networka secondary-reboot start |
| -1.296 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.130 | state | All three switches run RSTP. pass |
| -0.130 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.130 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.130 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.130 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.121 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.121 | state | watching host bonds on host1, host2 |
| -0.120 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.120 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.119 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.118 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.117 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ca:52:03 |
| -0.117 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ca:52:03 |
| -0.108 | capture | started at host1:eth1 |
| -0.073 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.073 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.073 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.057 | capture | started at host2:bond0 |
| -0.057 | capture | started at host2:eth1 |
| -0.057 | capture | started at host2:eth2 |
| -0.005 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.924 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.924 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.924 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.924 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.924 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.924 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.222 | quiet window | clean |
| 4.222 | step | Baseline |
| 5.924 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.924 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.924 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.924 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.925 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.925 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.222 | step | Reboot switch2 |
| 8.288 | reboot | dispatching the reboot to switch2 |
| 8.332 | reboot | switch2 command returned: accepted |
| 8.524 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, request absent at destination |
| 8.524 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, reply absent at source |
| 8.881 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.926 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.926 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.926 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.884 | host2 eth2 | eligible yes → no |
| 11.924 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.924 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.924 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.924 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.925 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.925 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.884 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:ca:52:03 → 00:00:00:00:00:00 |
| 14.888 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.925 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.925 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.925 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.884 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:ab:23:03 |
| 16.982 | switch1 log | bridge,warning "bridge" peer disconnected |
| 16.982 | switch1 log | bridge,warning "bridge" peer link down |
| 16.985 | switch1 log | bridge,stp ether2:0  learning |
| 16.985 | switch1 log | bridge,stp ether2:0  forwarding |
| 16.987 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.988 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.988 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.988 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 17.006 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 17.884 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:ab:23:03 → 52:54:00:ca:52:03 |
| 17.932 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.932 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.932 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.002 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 18.002 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 18.002 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 18.002 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.002 | switch2 log | bridge,stp host2:0  becomes Designated |
| 18.002 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.002 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 18.002 | switch2 log | bridge,stp host2:0  learning |
| 18.002 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 18.002 | switch2 log | bridge,stp host2:0  forwarding |
| 18.002 | switch2 log | bridge,stp ether2:0  learning |
| 18.002 | switch2 log | bridge,stp ether2:0  forwarding |
| 18.002 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 18.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 18.003 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 18.003 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.003 | switch2 log | interface,info lo link up |
| 18.003 | switch2 log | interface,info mgmt link up |
| 18.003 | switch2 log | interface,info access-switch link up |
| 18.003 | switch2 log | interface,info host2 link up |
| 18.003 | switch2 log | interface,info access-switch link down |
| 18.003 | switch2 log | interface,info access-switch link up |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 18.003 | switch2 log | interface,info host2 link down |
| 18.003 | switch2 log | interface,info host2 link up |
| 18.003 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 18.003 | switch2 log | bridge,stp host2:0  becomes Designated |
| 18.003 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.003 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 18.003 | switch2 log | bridge,stp host2:0  learning |
| 18.003 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 18.003 | switch2 log | bridge,stp host2:0  forwarding |
| 18.003 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 18.003 | switch2 log | bridge,stp access-switch:0  learning |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 18.003 | switch2 log | bridge,stp access-switch:0  forwarding |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 18.003 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 18.003 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.003 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 18.873 | recovery | full lab state after reboot of switch2: fail |
| 18.884 | host2 eth2 | eligible no → yes |
| 19.196 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 19.196 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 19.935 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 19.935 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 19.935 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.935 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.935 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.935 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.935 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.935 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.935 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.935 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.935 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.148 | recovery | full lab state after reboot of switch2: pass |
| 25.936 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.937 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.937 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.936 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.936 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.936 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.936 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.936 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.936 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.937 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.937 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.937 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.937 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.937 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.937 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.937 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.937 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.937 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.937 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.937 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.937 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.937 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.938 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.938 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.148 | step | Reboot recovery |
| 41.938 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.938 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.938 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.938 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.938 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.938 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.149 | state | MLAG-state sampling stopped |
| 44.150 | state | host-bond sampling stopped |
| 44.150 | steps | last step ended |
| 45.939 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.939 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.939 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.961 | state | check after the steps: pass |
| 45.961 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 45.961 | state | All three switches run RSTP. pass |
| 45.961 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 45.961 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 45.961 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 45.961 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 45.961 | streams | measurement ended; captures wait for final replies |
| 46.476 | stopped | captures and streams stopped |
| 46.504 | access-switch log | script,info networka secondary-reboot end |
| 46.534 | switch1 log | script,info networka secondary-reboot end |
| 46.580 | switch2 log | script,info networka secondary-reboot end |
| 46.595 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
