# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Log rule must\_not 'uplink:0  becomes' on access-switch is fail: access-switch logged it.
- Log rule must\_not 'uplink:0  discarding' on access-switch is fail: access-switch logged it.
- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 99 at one ping every 100 ms | 8.00897 to 8.21598 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 99 at one ping every 100 ms | 8.00897 to 8.21599 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 100 at one ping every 100 ms | 8.00699 to 8.21499 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 79 at one ping every 100 ms | 8.11087 to 8.31899 s | fail |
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

- Uptime before dispatch was 49 s. The switch reported 4 s at +7.16279 s.
- Full lab state was pass at +14.6216 s, against a 60 s limit.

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
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 232 frames (123 from 52:54:00:8b:2d:01, 109 from 52:54:00:ac:66:01), most in 10 s: 91, from 14.1027 s (Reboot switch1), most in 1 s: 40 · pass.
- switch2:eth1 · 232 frames (123 from 52:54:00:8b:2d:01, 109 from 52:54:00:ac:66:01), most in 10 s: 91, from 14.1027 s (Reboot switch1), most in 1 s: 40 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.00722 s.
- switch2 · 42 samples, 0 unreachable, longest interval 1.00118 s.
- access-switch · 42 samples, 0 unreachable, longest interval 1.00013 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 8.860 s; first unreachable sample: switch1 at 8.860 s; traffic back: host1-to-host2 at 21.108 s, host2-to-host1 at 21.108 s, host1-via-switch1-to-host2 at 21.107 s, host1-via-switch2-to-host2 at 21.115 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.141 | 3.859 | 114 | 85 |
| switch1 | ether2 | -0.141 | 3.859 | 10 | 10 |
| switch1 | ether3 | -0.141 | 3.859 | 102 | 36 |
| switch1 | ether4 | -0.141 | 3.859 | 36 | 100 |
| switch1 | access-switch | -0.141 | 3.859 | 102 | 36 |
| switch1 | host2 | -0.141 | 3.859 | 36 | 100 |
| switch1 | mgmt | -0.141 | 3.859 | 114 | 84 |
| switch2 | ether1 | -0.141 | 3.860 | 166 | 119 |
| switch2 | ether2 | -0.141 | 3.860 | 10 | 10 |
| switch2 | ether3 | -0.141 | 3.860 | 32 | 90 |
| switch2 | ether4 | -0.141 | 3.860 | 91 | 32 |
| switch2 | access-switch | -0.141 | 3.860 | 32 | 90 |
| switch2 | host2 | -0.141 | 3.860 | 91 | 32 |
| switch2 | mgmt | -0.141 | 3.860 | 165 | 117 |
| access-switch | ether1 | -0.141 | 3.860 | 191 | 130 |
| access-switch | ether2 | -0.141 | 3.860 | 32 | 92 |
| access-switch | ether3 | -0.141 | 3.860 | 90 | 32 |
| access-switch | ether4 | -0.141 | 3.860 | 116 | 116 |
| access-switch | mgmt | -0.141 | 3.860 | 191 | 129 |
| access-switch | uplink | -0.141 | 3.860 | 122 | 124 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.859 | 7.860 | 32 | 27 |
| switch1 | ether2 | 3.859 | 7.860 | 10 | 10 |
| switch1 | ether3 | 3.859 | 7.860 | 120 | 42 |
| switch1 | ether4 | 3.859 | 7.860 | 42 | 119 |
| switch1 | access-switch | 3.859 | 7.860 | 120 | 42 |
| switch1 | host2 | 3.859 | 7.860 | 42 | 119 |
| switch1 | mgmt | 3.859 | 7.860 | 32 | 27 |
| switch2 | ether1 | 3.860 | 7.861 | 30 | 27 |
| switch2 | ether2 | 3.860 | 7.861 | 8 | 8 |
| switch2 | ether3 | 3.860 | 7.861 | 44 | 120 |
| switch2 | ether4 | 3.860 | 7.861 | 120 | 44 |
| switch2 | access-switch | 3.860 | 7.861 | 44 | 120 |
| switch2 | host2 | 3.860 | 7.861 | 120 | 44 |
| switch2 | mgmt | 3.860 | 7.861 | 30 | 27 |
| access-switch | ether1 | 3.860 | 7.860 | 41 | 29 |
| access-switch | ether2 | 3.860 | 7.860 | 43 | 121 |
| access-switch | ether3 | 3.860 | 7.860 | 120 | 44 |
| access-switch | ether4 | 3.860 | 7.860 | 155 | 155 |
| access-switch | mgmt | 3.860 | 7.860 | 41 | 29 |
| access-switch | uplink | 3.860 | 7.860 | 163 | 165 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.860 | 37.869 | 398 | 314 |
| switch1 | ether2 | 7.860 | 37.869 | 81 | 80 |
| switch1 | ether3 | 7.860 | 37.869 | 541 | 179 |
| switch1 | ether4 | 7.860 | 37.869 | 183 | 540 |
| switch1 | access-switch | 7.860 | 37.869 | 541 | 179 |
| switch1 | bridge | 7.860 | 37.869 | 7 | 0 |
| switch1 | host2 | 7.860 | 37.869 | 183 | 540 |
| switch1 | mgmt | 7.860 | 37.869 | 370 | 294 |
| switch2 | ether1 | 7.861 | 37.865 | 369 | 293 |
| switch2 | ether2 | 7.861 | 37.865 | 97 | 88 |
| switch2 | ether3 | 7.861 | 37.865 | 338 | 705 |
| switch2 | ether4 | 7.861 | 37.865 | 672 | 344 |
| switch2 | access-switch | 7.861 | 37.865 | 338 | 705 |
| switch2 | bridge | 7.861 | 37.865 | 2 | 0 |
| switch2 | host2 | 7.861 | 37.865 | 672 | 344 |
| switch2 | mgmt | 7.861 | 37.865 | 370 | 292 |
| access-switch | ether1 | 7.860 | 37.863 | 377 | 291 |
| access-switch | ether2 | 7.860 | 37.863 | 222 | 578 |
| access-switch | ether3 | 7.860 | 37.863 | 705 | 338 |
| access-switch | ether4 | 7.860 | 37.863 | 792 | 1065 |
| access-switch | mgmt | 7.860 | 37.863 | 377 | 289 |
| access-switch | uplink | 7.860 | 37.863 | 927 | 916 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.869 | 40.869 | 25 | 24 |
| switch1 | ether2 | 37.869 | 40.869 | 10 | 10 |
| switch1 | ether3 | 37.869 | 40.869 | 94 | 35 |
| switch1 | ether4 | 37.869 | 40.869 | 34 | 89 |
| switch1 | access-switch | 37.869 | 40.869 | 94 | 35 |
| switch1 | host2 | 37.869 | 40.869 | 34 | 89 |
| switch1 | mgmt | 37.869 | 40.869 | 25 | 24 |
| switch2 | ether1 | 37.865 | 40.865 | 23 | 21 |
| switch2 | ether2 | 37.865 | 40.865 | 10 | 10 |
| switch2 | ether3 | 37.865 | 40.865 | 32 | 93 |
| switch2 | ether4 | 37.865 | 40.865 | 92 | 32 |
| switch2 | access-switch | 37.865 | 40.865 | 32 | 93 |
| switch2 | host2 | 37.865 | 40.865 | 92 | 32 |
| switch2 | mgmt | 37.865 | 40.865 | 23 | 21 |
| access-switch | ether1 | 37.863 | 40.863 | 28 | 21 |
| access-switch | ether2 | 37.863 | 40.863 | 35 | 94 |
| access-switch | ether3 | 37.863 | 40.863 | 93 | 32 |
| access-switch | ether4 | 37.863 | 40.863 | 119 | 116 |
| access-switch | mgmt | 37.863 | 40.863 | 29 | 23 |
| access-switch | uplink | 37.863 | 40.863 | 128 | 126 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 42 samples, 0 unreachable, longest interval 1.00086 s.
- host2 · 42 samples, 0 unreachable, longest interval 1.00089 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.140 | 3.861 | 118 | 41 |
| host2 | eth2 | -0.140 | 3.861 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.861 | 7.861 | 121 | 46 |
| host2 | eth2 | 3.861 | 7.861 | 45 | 125 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.861 | 37.866 | 619 | 199 |
| host2 | eth2 | 7.861 | 37.866 | 343 | 669 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 37.866 | 40.866 | 90 | 32 |
| host2 | eth2 | 37.866 | 40.866 | 32 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.540972 to 43.1952 s, switch1 -0.509597 to 43.2356 s, switch2 -0.482556 to 43.2669 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.540972 to 43.1952 s | must\_not uplink:0  becomes | fail | access-switch logged it<br>2026-12-26T12:33:01.767981+00:00 access-switch bridge,stp uplink:0  becomes Designated<br>2026-12-26T12:33:02.868344+00:00 access-switch bridge,stp uplink:0  becomes Root |
| Whole test | access-switch -0.540972 to 43.1952 s | must\_not uplink:0  discarding | fail | access-switch logged it<br>2026-12-26T12:33:02.873544+00:00 access-switch bridge,stp uplink:0  discarding |
| Whole test | switch2 -0.482556 to 43.2669 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.131 | test | primary-reboot started in lab medium-mlag-rstp |
| -0.578 | state | lab state before the test, try 1: pass |
| -0.541 | access-switch log | script,info networka primary-reboot start |
| -0.510 | switch1 log | script,info networka primary-reboot start |
| -0.483 | switch2 log | script,info networka primary-reboot start |
| -0.481 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.142 | state | check before the steps: pass |
| -0.142 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.142 | state | All three switches run RSTP. pass |
| -0.142 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.142 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.142 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.142 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.141 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.141 | state | watching host bonds on host1, host2 |
| -0.141 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.141 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.141 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.140 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.140 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ac:66:03 |
| -0.140 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ac:66:03 |
| -0.117 | capture | started at access-switch:eth1 |
| -0.117 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.005 | quiet window | clean |
| 4.005 | step | Baseline |
| 5.255 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.255 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.255 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.256 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.256 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.256 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.005 | step | Reboot switch1 |
| 8.089 | reboot | dispatching the reboot to switch1 |
| 8.133 | reboot | switch1 command returned: accepted |
| 8.315 | host1-to-host2 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.08 to 2.288 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 21, access-switch:eth2 21 of 21, host2:eth1 0 of 21, host2:eth2 21 of 21; lost replies seen at access-switch:eth1 0 of 21, access-switch:eth2 0 of 21, host2:eth1 21 of 21, host2:eth2 0 of 21 |
| 8.315 | host1-via-switch1-to-host2 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.393 s, request absent at destination; lost requests seen at access-switch:eth1 22 of 22, access-switch:eth2 0 of 22, host2:eth1 0 of 22, host2:eth2 0 of 22 |
| 8.315 | host2-to-host1 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.081 to 2.288 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 21, access-switch:eth2 0 of 21, host2:eth1 21 of 21, host2:eth2 0 of 21 |
| 8.860 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.863 | host2 eth1 | eligible yes → no; between 9.862 and 10.927 s |
| 13.004 | host1-via-switch2-to-host2 | 79 pings lost at one ping every 100 ms, traffic stopped for 8.111 to 8.319 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 79, access-switch:eth2 11 of 79, host2:eth1 0 of 79, host2:eth2 0 of 79 |
| 13.004 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 13.004 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 13.004 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.004 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.004 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 13.004 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 13.005 | switch2 log | bridge,stp access-switch:0  discarding |
| 13.005 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 13.099 | host2-to-host1 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.009 to 8.216 s, request absent at destination; lost requests seen at access-switch:eth1 38 of 78, access-switch:eth2 17 of 78, host2:eth1 51 of 78, host2:eth2 27 of 78 |
| 13.099 | host1-to-host2 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.009 to 8.216 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 78, access-switch:eth2 10 of 78, host2:eth1 0 of 78, host2:eth2 0 of 78 |
| 13.100 | host1-via-switch1-to-host2 | 78 pings lost at one ping every 100 ms, traffic stopped for 8.007 to 8.215 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 78, access-switch:eth2 10 of 78, host2:eth1 0 of 78, host2:eth2 0 of 78 |
| 14.004 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.004 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.004 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.105 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.105 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.105 | access-switch log | bridge,stp uplink:0  becomes Root |
| 14.105 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.105 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 14.105 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.105 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 14.105 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 14.105 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.105 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.105 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.105 | switch2 log | bridge,warning "bridge" peer disconnected |
| 14.105 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.105 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 14.105 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 14.105 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.105 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.105 | switch2 log | bridge,warning "bridge" peer link down |
| 14.107 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.107 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 14.107 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 14.107 | switch2 log | bridge,stp access-switch:0  learning |
| 14.107 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 14.108 | switch2 log | bridge,stp access-switch:0  discarding |
| 14.108 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 14.108 | switch2 log | bridge,stp access-switch:0  learning |
| 14.108 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 14.108 | switch2 log | bridge,stp access-switch:0  forwarding |
| 14.109 | switch2 log | bridge,stp ether2:0  learning |
| 14.109 | switch2 log | bridge,stp ether2:0  forwarding |
| 14.109 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.109 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.109 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.109 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.109 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.109 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.109 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.109 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.110 | access-switch log | bridge,stp uplink:0  discarding |
| 14.111 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.867 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.205 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.863 | host2 eth1 | eligible no → yes; between 14.862 and 15.908 s |
| 16.201 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.468 | recovery | full lab state after reboot of switch1: fail |
| 16.541 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.541 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.201 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.201 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.201 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.201 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 17.201 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.201 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.201 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.201 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 17.201 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.201 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.201 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 17.201 | switch1 log | bridge,stp access-switch:0  learning |
| 17.201 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 17.201 | switch1 log | bridge,stp access-switch:0  forwarding |
| 17.201 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 17.201 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.201 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 17.201 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 17.201 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.201 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.201 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 17.201 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 19.201 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.201 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.201 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.547 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 20.201 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 20.201 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 21.200 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.201 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.201 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.201 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 21.201 | access-switch log | bridge,stp uplink:0  learning |
| 21.201 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 21.201 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 21.201 | access-switch log | bridge,stp uplink:0  forwarding |
| 21.201 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 22.711 | recovery | full lab state after reboot of switch1: pass |
| 23.201 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.201 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.201 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.202 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.202 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.202 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.201 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.201 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.201 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.202 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.202 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.202 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.202 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.202 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.202 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.202 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.202 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.202 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.203 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.203 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.203 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.202 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.203 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.203 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.711 | step | Reboot recovery |
| 39.202 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.203 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.203 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.203 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.203 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.203 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.712 | state | MLAG-state sampling stopped |
| 41.712 | state | host-bond sampling stopped |
| 41.712 | steps | last step ended |
| 42.661 | state | check after the steps: pass |
| 42.661 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 42.661 | state | All three switches run RSTP. pass |
| 42.661 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 42.661 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 42.661 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 42.661 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 42.661 | streams | measurement ended; captures wait for final replies |
| 43.173 | stopped | captures and streams stopped |
| 43.195 | access-switch log | script,info networka primary-reboot end |
| 43.201 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.201 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.201 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.236 | switch1 log | script,info networka primary-reboot end |
| 43.267 | switch2 log | script,info networka primary-reboot end |
| 43.272 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
