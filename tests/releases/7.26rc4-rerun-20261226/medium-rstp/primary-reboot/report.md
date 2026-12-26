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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 77 at one ping every 100 ms | 5.51201 to 5.71899 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 77 at one ping every 100 ms | 5.51103 to 5.72004 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 80 at one ping every 100 ms | 5.61499 to 5.82401 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 59 s. The switch reported 5 s at +8.34006 s.
- Full lab state was pass at +22.0389 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 218 frames (111 from 52:54:00:50:40:01, 107 from 52:54:00:5e:de:01), most in 10 s: 79, from 22.7433 s (Reboot switch1), most in 1 s: 43 · pass.
- switch2:eth1 · 218 frames (111 from 52:54:00:50:40:01, 107 from 52:54:00:5e:de:01), most in 10 s: 79, from 22.7433 s (Reboot switch1), most in 1 s: 43 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 45 samples, 2 unreachable, longest interval 5.00823 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00012 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00077 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.856 s; first unreachable sample: switch1 at 8.857 s; traffic back: host1-to-host2 at 23.175 s, host2-to-host1 at 23.175 s, host1-via-switch1-to-host2 at 23.191 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.144 | 3.856 | 121 | 97 |
| switch1 | ether2 | -0.144 | 3.856 | 14 | 15 |
| switch1 | ether3 | -0.144 | 3.856 | 97 | 39 |
| switch1 | ether4 | -0.144 | 3.856 | 37 | 95 |
| switch1 | access-switch | -0.144 | 3.856 | 97 | 39 |
| switch1 | host2 | -0.144 | 3.856 | 37 | 95 |
| switch1 | mgmt | -0.144 | 3.856 | 121 | 96 |
| switch2 | ether1 | -0.145 | 3.856 | 166 | 126 |
| switch2 | ether2 | -0.145 | 3.856 | 15 | 14 |
| switch2 | ether3 | -0.145 | 3.856 | 33 | 96 |
| switch2 | ether4 | -0.145 | 3.856 | 96 | 32 |
| switch2 | access-switch | -0.145 | 3.856 | 33 | 96 |
| switch2 | host2 | -0.145 | 3.856 | 96 | 32 |
| switch2 | mgmt | -0.145 | 3.856 | 166 | 125 |
| access-switch | ether1 | -0.140 | 3.861 | 171 | 123 |
| access-switch | ether2 | -0.140 | 3.861 | 38 | 92 |
| access-switch | ether3 | -0.140 | 3.861 | 96 | 33 |
| access-switch | ether4 | -0.140 | 3.861 | 121 | 117 |
| access-switch | lo | -0.140 | 3.861 | 1 | 1 |
| access-switch | mgmt | -0.140 | 3.861 | 173 | 124 |
| access-switch | uplink | -0.140 | 3.861 | 134 | 125 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.856 | 7.856 | 35 | 31 |
| switch1 | ether2 | 3.856 | 7.856 | 10 | 10 |
| switch1 | ether3 | 3.856 | 7.856 | 122 | 44 |
| switch1 | ether4 | 3.856 | 7.856 | 44 | 120 |
| switch1 | access-switch | 3.856 | 7.856 | 122 | 44 |
| switch1 | host2 | 3.856 | 7.856 | 44 | 120 |
| switch1 | mgmt | 3.856 | 7.856 | 34 | 30 |
| switch2 | ether1 | 3.856 | 7.856 | 32 | 28 |
| switch2 | ether2 | 3.856 | 7.856 | 10 | 10 |
| switch2 | ether3 | 3.856 | 7.856 | 44 | 121 |
| switch2 | ether4 | 3.856 | 7.856 | 120 | 45 |
| switch2 | access-switch | 3.856 | 7.856 | 44 | 121 |
| switch2 | host2 | 3.856 | 7.856 | 120 | 45 |
| switch2 | mgmt | 3.856 | 7.856 | 32 | 28 |
| access-switch | ether1 | 3.861 | 7.861 | 41 | 30 |
| access-switch | ether2 | 3.861 | 7.861 | 43 | 121 |
| access-switch | ether3 | 3.861 | 7.861 | 121 | 44 |
| access-switch | ether4 | 3.861 | 7.861 | 156 | 156 |
| access-switch | mgmt | 3.861 | 7.861 | 41 | 30 |
| access-switch | uplink | 3.861 | 7.861 | 164 | 165 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.856 | 45.961 | 523 | 405 |
| switch1 | ether2 | 7.856 | 45.961 | 84 | 74 |
| switch1 | ether3 | 7.856 | 45.961 | 687 | 299 |
| switch1 | ether4 | 7.856 | 45.961 | 256 | 770 |
| switch1 | access-switch | 7.856 | 45.961 | 687 | 299 |
| switch1 | bridge | 7.856 | 45.961 | 10 | 0 |
| switch1 | host2 | 7.856 | 45.961 | 256 | 770 |
| switch1 | lo | 7.856 | 45.961 | 2 | 2 |
| switch1 | mgmt | 7.856 | 45.961 | 498 | 385 |
| switch2 | ether1 | 7.856 | 45.860 | 475 | 401 |
| switch2 | ether2 | 7.856 | 45.860 | 79 | 88 |
| switch2 | ether3 | 7.856 | 45.860 | 614 | 1127 |
| switch2 | ether4 | 7.856 | 45.860 | 1131 | 601 |
| switch2 | access-switch | 7.856 | 45.860 | 614 | 1127 |
| switch2 | bridge | 7.856 | 45.860 | 4 | 0 |
| switch2 | host2 | 7.856 | 45.860 | 1131 | 601 |
| switch2 | lo | 7.856 | 45.860 | 1 | 1 |
| switch2 | mgmt | 7.856 | 45.860 | 476 | 400 |
| access-switch | ether1 | 7.861 | 45.864 | 482 | 403 |
| access-switch | ether2 | 7.861 | 45.864 | 343 | 727 |
| access-switch | ether3 | 7.861 | 45.864 | 1127 | 614 |
| access-switch | ether4 | 7.861 | 45.864 | 1248 | 1392 |
| access-switch | lo | 7.861 | 45.864 | 1 | 1 |
| access-switch | mgmt | 7.861 | 45.864 | 483 | 402 |
| access-switch | uplink | 7.861 | 45.864 | 1470 | 1341 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.961 | 48.961 | 25 | 24 |
| switch1 | ether2 | 45.961 | 48.961 | 6 | 6 |
| switch1 | ether3 | 45.961 | 48.961 | 90 | 32 |
| switch1 | ether4 | 45.961 | 48.961 | 31 | 90 |
| switch1 | access-switch | 45.961 | 48.961 | 90 | 32 |
| switch1 | host2 | 45.961 | 48.961 | 31 | 90 |
| switch1 | mgmt | 45.961 | 48.961 | 25 | 24 |
| switch2 | ether1 | 45.860 | 48.860 | 24 | 24 |
| switch2 | ether2 | 45.860 | 48.860 | 6 | 11 |
| switch2 | ether3 | 45.860 | 48.860 | 32 | 90 |
| switch2 | ether4 | 45.860 | 48.860 | 90 | 32 |
| switch2 | access-switch | 45.860 | 48.860 | 32 | 90 |
| switch2 | host2 | 45.860 | 48.860 | 90 | 32 |
| switch2 | mgmt | 45.860 | 48.860 | 24 | 24 |
| access-switch | ether1 | 45.864 | 48.865 | 28 | 24 |
| access-switch | ether2 | 45.864 | 48.865 | 31 | 95 |
| access-switch | ether3 | 45.864 | 48.865 | 89 | 31 |
| access-switch | ether4 | 45.864 | 48.865 | 118 | 114 |
| access-switch | mgmt | 45.864 | 48.865 | 28 | 24 |
| access-switch | uplink | 45.864 | 48.865 | 120 | 126 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00025 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00041 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.141 | 3.860 | 118 | 45 |
| host2 | eth2 | -0.141 | 3.860 | 42 | 123 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.860 | 7.860 | 121 | 43 |
| host2 | eth2 | 3.860 | 7.860 | 45 | 122 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.860 | 45.864 | 861 | 275 |
| host2 | eth2 | 7.860 | 45.864 | 601 | 1129 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.864 | 48.864 | 90 | 31 |
| host2 | eth2 | 45.864 | 48.864 | 33 | 91 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.564631 to 50.7465 s, switch1 -0.528265 to 50.791 s, switch2 -0.490904 to 50.8392 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.564631 to 50.7465 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.564631 to 50.7465 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.490904 to 50.8392 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.198 | test | primary-reboot started in lab medium-mlag-rstp |
| -0.601 | state | lab state before the test, try 1: pass |
| -0.565 | access-switch log | script,info networka primary-reboot start |
| -0.528 | switch1 log | script,info networka primary-reboot start |
| -0.491 | switch2 log | script,info networka primary-reboot start |
| -0.481 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.145 | state | check before the steps: pass |
| -0.145 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.145 | state | All three switches run RSTP. pass |
| -0.145 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.145 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.145 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.145 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.145 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.145 | state | watching host bonds on host1, host2 |
| -0.145 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.144 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.144 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.141 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:40:03 |
| -0.141 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:40:03 |
| -0.140 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.117 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.151 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.151 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.151 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.151 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.151 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.151 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.129 | quiet window | clean |
| 4.129 | step | Baseline |
| 5.151 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.151 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.151 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.152 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.152 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.152 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.129 | step | Reboot switch1 |
| 8.210 | reboot | dispatching the reboot to switch1 |
| 8.248 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.248 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.249 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.249 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.249 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.249 | switch2 log | bridge,warning "bridge" peer link down |
| 8.251 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.251 | switch1 log | bridge,warning "bridge" peer link down |
| 8.253 | reboot | switch1 command returned: accepted |
| 8.333 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.333 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.333 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.407 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.497 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 23, access-switch:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 23 of 23; lost replies seen at access-switch:eth1 0 of 23, access-switch:eth2 0 of 23, host2:eth1 23 of 23, host2:eth2 0 of 23 |
| 8.408 | host2-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.287 to 2.496 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 23, access-switch:eth2 0 of 23, host2:eth1 23 of 23, host2:eth2 0 of 23 |
| 8.423 | host1-via-switch1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination; lost requests seen at access-switch:eth1 25 of 25, access-switch:eth2 0 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 8.856 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.857 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.333 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.333 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.333 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 10.861 | host2 eth1 | eligible yes → no; between 9.860 and 10.907 s |
| 12.332 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.332 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.332 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.861 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:50:40:03 → 00:00:00:00:00:00; between 12.860 and 13.926 s |
| 14.332 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.332 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.332 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.865 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.861 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:50:40:03; between 14.860 and 15.926 s |
| 16.332 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.332 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.332 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.001 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.576 | host1-via-switch1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.615 to 5.824 s, request absent at destination; lost requests seen at access-switch:eth1 55 of 55, access-switch:eth2 0 of 55, host2:eth1 0 of 55, host2:eth2 0 of 55 |
| 17.663 | host1-to-host2 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.512 to 5.719 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 54, access-switch:eth2 54 of 54, host2:eth1 0 of 54, host2:eth2 54 of 54; lost replies seen at access-switch:eth1 0 of 54, access-switch:eth2 0 of 54, host2:eth1 54 of 54, host2:eth2 0 of 54 |
| 17.664 | host2-to-host1 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.511 to 5.72 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 54, access-switch:eth2 0 of 54, host2:eth1 54 of 54, host2:eth2 0 of 54 |
| 17.741 | recovery | full lab state after reboot of switch1: fail |
| 18.332 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.332 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.332 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.002 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.332 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.332 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.332 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.743 | switch1 log | bridge,warning "bridge" peer link down |
| 21.003 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.332 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.332 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.332 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.008 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.249 | switch2 log | bridge,stp ether2:0  learning |
| 23.249 | switch1 log | bridge,stp ether2:0  learning |
| 23.249 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.249 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.249 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.251 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.251 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.251 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.251 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.251 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.251 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.255 | switch1 log | interface,info access-switch link down |
| 23.255 | switch1 log | interface,info access-switch link up |
| 23.260 | switch1 log | interface,info host2 link down |
| 23.261 | switch1 log | interface,info host2 link up |
| 23.261 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.265 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.268 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.268 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.268 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.268 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.269 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.270 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.270 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.271 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.271 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.271 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.271 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.271 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.271 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.271 | switch1 log | bridge,stp host2:0  learning |
| 23.271 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.271 | switch1 log | bridge,stp host2:0  forwarding |
| 23.274 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.274 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.274 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.274 | switch1 log | bridge,stp access-switch:0  learning |
| 23.274 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.274 | switch1 log | bridge,stp access-switch:0  forwarding |
| 23.275 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.275 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.275 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.275 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.275 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.277 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.858 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.862 | host2 eth1 | eligible no → yes; between 22.861 and 23.978 s |
| 23.959 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.036 | recovery | full lab state after reboot of switch1: fail |
| 25.003 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.334 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.334 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.003 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.003 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.003 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.003 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.003 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.003 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.003 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.003 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.249 | recovery | full lab state after reboot of switch1: pass |
| 31.003 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.003 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.003 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.003 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.249 | step | Reboot recovery |
| 47.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.250 | state | MLAG-state sampling stopped |
| 49.250 | state | host-bond sampling stopped |
| 49.251 | steps | last step ended |
| 50.198 | state | check after the steps: pass |
| 50.198 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.198 | state | All three switches run RSTP. pass |
| 50.198 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.198 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.198 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.198 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.198 | streams | measurement ended; captures wait for final replies |
| 50.712 | stopped | captures and streams stopped |
| 50.747 | access-switch log | script,info networka primary-reboot end |
| 50.791 | switch1 log | script,info networka primary-reboot end |
| 50.839 | switch2 log | script,info networka primary-reboot end |
| 50.842 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
