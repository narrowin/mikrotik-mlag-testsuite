# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2.

- Step Reboot switch2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 63 at one ping every 100 ms | 6.13601 to 6.34502 s | fail |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 63 at one ping every 100 ms | 6.13602 to 6.34502 s | fail |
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

- Uptime before dispatch was 114 s. The switch reported 5 s at +8.34827 s.
- Full lab state was pass at +22.0637 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00072 s.
- switch2 · 45 samples, 2 unreachable, longest interval 5.00854 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00087 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.872 s; first unreachable sample: switch2 at 8.873 s; traffic back: host1-to-host2 at 14.763 s, host2-to-host1 at 14.754 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.129 | 3.872 | 34 | 31 |
| switch1 | ether2 | -0.129 | 3.872 | 88 | 17 |
| switch1 | ether3 | -0.129 | 3.872 | 154 | 7 |
| switch1 | ether4 | -0.129 | 3.872 | 6 | 152 |
| switch1 | access-switch | -0.129 | 3.872 | 154 | 7 |
| switch1 | host2 | -0.129 | 3.872 | 6 | 152 |
| switch1 | mgmt | -0.129 | 3.872 | 33 | 30 |
| switch2 | ether1 | -0.128 | 3.873 | 33 | 31 |
| switch2 | ether2 | -0.128 | 3.873 | 17 | 88 |
| switch2 | ether3 | -0.128 | 3.873 | 9 | 83 |
| switch2 | ether4 | -0.128 | 3.873 | 87 | 3 |
| switch2 | access-switch | -0.128 | 3.873 | 9 | 83 |
| switch2 | host2 | -0.128 | 3.873 | 87 | 3 |
| switch2 | lo | -0.128 | 3.873 | 1 | 1 |
| switch2 | mgmt | -0.128 | 3.873 | 34 | 32 |
| access-switch | ether1 | -0.127 | 3.873 | 34 | 29 |
| access-switch | ether2 | -0.127 | 3.873 | 7 | 157 |
| access-switch | ether3 | -0.127 | 3.873 | 84 | 9 |
| access-switch | ether4 | -0.127 | 3.873 | 161 | 76 |
| access-switch | lo | -0.127 | 3.873 | 1 | 1 |
| access-switch | mgmt | -0.127 | 3.873 | 36 | 31 |
| access-switch | uplink | -0.127 | 3.873 | 91 | 166 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.872 | 7.872 | 33 | 26 |
| switch1 | ether2 | 3.872 | 7.872 | 86 | 10 |
| switch1 | ether3 | 3.872 | 7.872 | 158 | 4 |
| switch1 | ether4 | 3.872 | 7.872 | 4 | 156 |
| switch1 | access-switch | 3.872 | 7.872 | 158 | 4 |
| switch1 | host2 | 3.872 | 7.872 | 4 | 156 |
| switch1 | mgmt | 3.872 | 7.872 | 33 | 25 |
| switch2 | ether1 | 3.873 | 7.873 | 32 | 29 |
| switch2 | ether2 | 3.873 | 7.873 | 10 | 88 |
| switch2 | ether3 | 3.873 | 7.873 | 3 | 80 |
| switch2 | ether4 | 3.873 | 7.873 | 80 | 4 |
| switch2 | access-switch | 3.873 | 7.873 | 3 | 80 |
| switch2 | host2 | 3.873 | 7.873 | 80 | 4 |
| switch2 | mgmt | 3.873 | 7.873 | 32 | 29 |
| access-switch | ether1 | 3.873 | 7.873 | 40 | 27 |
| access-switch | ether2 | 3.873 | 7.873 | 4 | 159 |
| access-switch | ether3 | 3.873 | 7.873 | 79 | 3 |
| access-switch | ether4 | 3.873 | 7.873 | 153 | 76 |
| access-switch | mgmt | 3.873 | 7.873 | 40 | 27 |
| access-switch | uplink | 3.873 | 7.873 | 83 | 162 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.872 | 45.876 | 479 | 390 |
| switch1 | ether2 | 7.872 | 45.876 | 521 | 91 |
| switch1 | ether3 | 7.872 | 45.876 | 1462 | 207 |
| switch1 | ether4 | 7.872 | 45.876 | 212 | 1439 |
| switch1 | access-switch | 7.872 | 45.876 | 1462 | 207 |
| switch1 | bridge | 7.872 | 45.876 | 4 | 0 |
| switch1 | host2 | 7.872 | 45.876 | 212 | 1439 |
| switch1 | lo | 7.872 | 45.876 | 1 | 1 |
| switch1 | mgmt | 7.872 | 45.876 | 480 | 388 |
| switch2 | ether1 | 7.873 | 45.956 | 533 | 409 |
| switch2 | ether2 | 7.873 | 45.956 | 81 | 490 |
| switch2 | ether3 | 7.873 | 45.956 | 43 | 453 |
| switch2 | ether4 | 7.873 | 45.956 | 458 | 31 |
| switch2 | access-switch | 7.873 | 45.956 | 43 | 453 |
| switch2 | bridge | 7.873 | 45.956 | 11 | 0 |
| switch2 | host2 | 7.873 | 45.956 | 458 | 31 |
| switch2 | lo | 7.873 | 45.956 | 2 | 2 |
| switch2 | mgmt | 7.873 | 45.956 | 507 | 390 |
| access-switch | ether1 | 7.873 | 45.878 | 491 | 400 |
| access-switch | ether2 | 7.873 | 45.878 | 207 | 1460 |
| access-switch | ether3 | 7.873 | 45.878 | 485 | 51 |
| access-switch | ether4 | 7.873 | 45.878 | 1237 | 676 |
| access-switch | lo | 7.873 | 45.878 | 1 | 1 |
| access-switch | mgmt | 7.873 | 45.878 | 492 | 397 |
| access-switch | uplink | 7.873 | 45.878 | 692 | 1511 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.876 | 48.876 | 25 | 23 |
| switch1 | ether2 | 45.876 | 48.876 | 69 | 8 |
| switch1 | ether3 | 45.876 | 48.876 | 123 | 3 |
| switch1 | ether4 | 45.876 | 48.876 | 8 | 117 |
| switch1 | access-switch | 45.876 | 48.876 | 123 | 3 |
| switch1 | host2 | 45.876 | 48.876 | 8 | 117 |
| switch1 | lo | 45.876 | 48.876 | 1 | 1 |
| switch1 | mgmt | 45.876 | 48.876 | 27 | 25 |
| switch2 | ether1 | 45.956 | 48.957 | 24 | 24 |
| switch2 | ether2 | 45.956 | 48.957 | 6 | 64 |
| switch2 | ether3 | 45.956 | 48.957 | 2 | 61 |
| switch2 | ether4 | 45.956 | 48.957 | 60 | 3 |
| switch2 | access-switch | 45.956 | 48.957 | 2 | 61 |
| switch2 | host2 | 45.956 | 48.957 | 60 | 3 |
| switch2 | mgmt | 45.956 | 48.957 | 24 | 24 |
| access-switch | ether1 | 45.878 | 48.878 | 28 | 23 |
| access-switch | ether2 | 45.878 | 48.878 | 3 | 124 |
| access-switch | ether3 | 45.878 | 48.878 | 60 | 4 |
| access-switch | ether4 | 45.878 | 48.878 | 120 | 58 |
| access-switch | mgmt | 45.878 | 48.878 | 28 | 23 |
| access-switch | uplink | 45.878 | 48.878 | 63 | 128 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00119 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00232 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.126 | 3.875 | 157 | 7 |
| host2 | eth2 | -0.126 | 3.875 | 4 | 88 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.875 | 7.876 | 159 | 3 |
| host2 | eth2 | 3.875 | 7.876 | 3 | 81 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.876 | 45.883 | 1435 | 213 |
| host2 | eth2 | 7.876 | 45.883 | 40 | 486 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.883 | 48.883 | 119 | 7 |
| host2 | eth2 | 45.883 | 48.883 | 3 | 62 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 495 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 495 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.060 | test | secondary-reboot started in lab medium-mlag-rstp |
| -1.456 | state | lab state before the test, try 1: pass |
| -1.427 | access-switch log | script,info networka secondary-reboot start |
| -1.398 | switch1 log | script,info networka secondary-reboot start |
| -1.365 | switch2 log | script,info networka secondary-reboot start |
| -1.364 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -1.226 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.225 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.225 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.143 | state | check before the steps: pass |
| -0.143 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.143 | state | All three switches run RSTP. pass |
| -0.143 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.143 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.143 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.143 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.130 | state | watching host bonds on host1, host2 |
| -0.129 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.127 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.126 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:19:03 |
| -0.126 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:19:03 |
| -0.110 | capture | started at host1:eth1 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.006 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.773 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.773 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.773 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.767 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.767 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.767 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.425 | quiet window | clean |
| 4.425 | step | Baseline |
| 4.772 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.773 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.773 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.778 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.778 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.778 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.425 | step | Reboot switch2 |
| 8.511 | reboot | dispatching the reboot to switch2 |
| 8.543 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.544 | reboot | switch2 command returned: accepted |
| 8.545 | switch1 log | bridge,warning "bridge" peer link down |
| 8.549 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.550 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.550 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.550 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.550 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 8.550 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.550 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.550 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.552 | access-switch log | bridge,stp uplink:0  discarding |
| 8.552 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.552 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.552 | switch2 log | bridge,warning "bridge" peer link down |
| 8.618 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.345 s, request absent at destination |
| 8.627 | host1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.345 s, request absent at destination |
| 8.783 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.783 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.783 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.872 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.873 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 10.780 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.780 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.780 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.878 | host2 eth2 | eligible yes → no |
| 12.778 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.779 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.779 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.779 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.779 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.779 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.779 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 14.779 | access-switch log | bridge,stp uplink:0  learning |
| 14.779 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 14.779 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 14.779 | access-switch log | bridge,stp uplink:0  forwarding |
| 14.779 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 14.879 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:38:19:03 → 00:00:00:00:00:00 |
| 14.882 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.879 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:d4:ab:03 |
| 16.474 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 16.474 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 16.474 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 16.474 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.474 | switch2 log | bridge,stp host2:0  becomes Designated |
| 16.474 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.474 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 16.474 | switch2 log | bridge,stp host2:0  learning |
| 16.474 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 16.474 | switch2 log | bridge,stp host2:0  forwarding |
| 16.474 | switch2 log | interface,info lo link up |
| 16.474 | switch2 log | interface,info mgmt link up |
| 16.474 | switch2 log | interface,info access-switch link up |
| 16.474 | switch2 log | interface,info host2 link up |
| 16.778 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.779 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.779 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.384 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.125 | recovery | full lab state after reboot of switch2: fail |
| 18.778 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.779 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.779 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.378 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.778 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.778 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.778 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.219 | switch2 log | bridge,warning "bridge" peer link down |
| 21.380 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.779 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.779 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.779 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.379 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.546 | switch2 log | bridge,stp ether2:0  learning |
| 23.546 | switch1 log | bridge,stp ether2:0  learning |
| 23.549 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.549 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.549 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.549 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.549 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.549 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.551 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.551 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.551 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.551 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.553 | switch2 log | interface,info access-switch link down |
| 23.553 | switch2 log | interface,info access-switch link up |
| 23.553 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.553 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.557 | switch2 log | interface,info host2 link down |
| 23.557 | switch2 log | interface,info host2 link up |
| 23.562 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.562 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.562 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.567 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.567 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.567 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.567 | switch2 log | bridge,stp host2:0  learning |
| 23.567 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.567 | switch2 log | bridge,stp host2:0  forwarding |
| 23.570 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.570 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.570 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.570 | switch2 log | bridge,stp access-switch:0  learning |
| 23.570 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.571 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.571 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.571 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.572 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.572 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.572 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.594 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 23.602 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, request absent at destination |
| 23.784 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.785 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.785 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.874 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.880 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:d4:ab:03 → 52:54:00:38:19:03 |
| 23.955 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.342 | recovery | full lab state after reboot of switch2: fail |
| 24.779 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.779 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.779 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.779 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.779 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.379 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.379 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.779 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.779 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.779 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.780 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.780 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.780 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.575 | recovery | full lab state after reboot of switch2: pass |
| 30.779 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.779 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.779 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.780 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.780 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.780 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.780 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.780 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.780 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.780 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.780 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.780 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.781 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.780 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.781 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.781 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.781 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.575 | step | Reboot recovery |
| 46.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.781 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.781 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.575 | state | MLAG-state sampling stopped |
| 49.576 | state | host-bond sampling stopped |
| 49.576 | steps | last step ended |
| 50.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.781 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.419 | state | check after the steps: pass |
| 51.419 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.419 | state | All three switches run RSTP. pass |
| 51.419 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 51.419 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 51.419 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.419 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.419 | streams | measurement ended; captures wait for final replies |
| 51.934 | stopped | captures and streams stopped |
| 51.960 | access-switch log | script,info networka secondary-reboot end |
| 51.997 | switch1 log | script,info networka secondary-reboot end |
| 52.031 | switch2 log | script,info networka secondary-reboot end |
| 52.032 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
