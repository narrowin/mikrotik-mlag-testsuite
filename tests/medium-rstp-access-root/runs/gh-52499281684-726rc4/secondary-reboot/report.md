# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 33 at one ping every 100 ms | 3.016 to 3.22499 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 34 at one ping every 100 ms | 3.01701 to 3.22404 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 32 at one ping every 100 ms | 3.01701 to 3.22401 s | pass |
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

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 165 s. The switch reported 4 s at +7.30312 s.
- Full lab state was pass at +21.003 s, against a 60 s limit.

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
- switch1:eth1 · 240 frames (123 from 52:54:00:0e:22:01, 117 from 52:54:00:cc:a1:01), most in 10 s: 90, from 23.1261 s (Reboot switch2), most in 1 s: 46 · pass.
- switch2:eth1 · 240 frames (123 from 52:54:00:0e:22:01, 117 from 52:54:00:cc:a1:01), most in 10 s: 90, from 23.1261 s (Reboot switch2), most in 1 s: 46 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 49 samples, 0 unreachable, longest interval 1.00009 s.
- switch2 · 44 samples, 2 unreachable, longest interval 6.00116 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.862 s; first unreachable sample: switch2 at 8.863 s; traffic back: host1-to-host2 at 11.849 s, host2-to-host1 at 11.849 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.857 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.138 | 3.862 | 91 | 73 |
| switch1 | ether2 | -0.138 | 3.862 | 77 | 11 |
| switch1 | ether3 | -0.138 | 3.862 | 168 | 37 |
| switch1 | ether4 | -0.138 | 3.862 | 36 | 168 |
| switch1 | access-switch | -0.138 | 3.862 | 168 | 37 |
| switch1 | host2 | -0.138 | 3.862 | 36 | 168 |
| switch1 | mgmt | -0.138 | 3.862 | 91 | 73 |
| switch2 | ether1 | -0.138 | 3.863 | 88 | 67 |
| switch2 | ether2 | -0.138 | 3.863 | 11 | 79 |
| switch2 | ether3 | -0.138 | 3.863 | 38 | 108 |
| switch2 | ether4 | -0.138 | 3.863 | 105 | 38 |
| switch2 | access-switch | -0.138 | 3.863 | 38 | 108 |
| switch2 | host2 | -0.138 | 3.863 | 105 | 38 |
| switch2 | mgmt | -0.138 | 3.863 | 88 | 67 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.862 | 7.862 | 36 | 30 |
| switch1 | ether2 | 3.862 | 7.862 | 87 | 10 |
| switch1 | ether3 | 3.862 | 7.862 | 195 | 43 |
| switch1 | ether4 | 3.862 | 7.862 | 44 | 195 |
| switch1 | access-switch | 3.862 | 7.862 | 195 | 43 |
| switch1 | host2 | 3.862 | 7.862 | 44 | 195 |
| switch1 | mgmt | 3.862 | 7.862 | 36 | 30 |
| switch2 | ether1 | 3.863 | 7.863 | 35 | 30 |
| switch2 | ether2 | 3.863 | 7.863 | 10 | 87 |
| switch2 | ether3 | 3.863 | 7.863 | 41 | 120 |
| switch2 | ether4 | 3.863 | 7.863 | 118 | 42 |
| switch2 | access-switch | 3.863 | 7.863 | 41 | 120 |
| switch2 | host2 | 3.863 | 7.863 | 118 | 42 |
| switch2 | mgmt | 3.863 | 7.863 | 35 | 30 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.862 | 44.862 | 498 | 382 |
| switch1 | ether2 | 7.862 | 44.862 | 508 | 100 |
| switch1 | ether3 | 7.862 | 44.862 | 1911 | 754 |
| switch1 | ether4 | 7.862 | 44.862 | 751 | 1905 |
| switch1 | access-switch | 7.862 | 44.862 | 1911 | 754 |
| switch1 | bridge | 7.862 | 44.862 | 4 | 0 |
| switch1 | host2 | 7.862 | 44.862 | 751 | 1905 |
| switch1 | lo | 7.862 | 44.862 | 1 | 1 |
| switch1 | mgmt | 7.862 | 44.862 | 499 | 381 |
| switch2 | ether1 | 7.863 | 44.863 | 529 | 383 |
| switch2 | ether2 | 7.863 | 44.863 | 89 | 471 |
| switch2 | ether3 | 7.863 | 44.863 | 231 | 623 |
| switch2 | ether4 | 7.863 | 44.863 | 616 | 224 |
| switch2 | access-switch | 7.863 | 44.863 | 231 | 623 |
| switch2 | bridge | 7.863 | 44.863 | 8 | 0 |
| switch2 | host2 | 7.863 | 44.863 | 616 | 224 |
| switch2 | lo | 7.863 | 44.863 | 2 | 2 |
| switch2 | mgmt | 7.863 | 44.863 | 504 | 364 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.862 | 47.862 | 26 | 23 |
| switch1 | ether2 | 44.862 | 47.862 | 65 | 7 |
| switch1 | ether3 | 44.862 | 47.862 | 148 | 32 |
| switch1 | ether4 | 44.862 | 47.862 | 32 | 148 |
| switch1 | access-switch | 44.862 | 47.862 | 148 | 32 |
| switch1 | host2 | 44.862 | 47.862 | 32 | 148 |
| switch1 | mgmt | 44.862 | 47.862 | 26 | 23 |
| switch2 | ether1 | 44.863 | 47.863 | 26 | 23 |
| switch2 | ether2 | 44.863 | 47.863 | 7 | 63 |
| switch2 | ether3 | 44.863 | 47.863 | 31 | 89 |
| switch2 | ether4 | 44.863 | 47.863 | 89 | 31 |
| switch2 | access-switch | 44.863 | 47.863 | 31 | 89 |
| switch2 | host2 | 44.863 | 47.863 | 89 | 31 |
| switch2 | mgmt | 44.863 | 47.863 | 26 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00104 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00076 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.137 | 3.864 | 194 | 42 |
| host2 | eth2 | -0.137 | 3.864 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.864 | 7.864 | 200 | 44 |
| host2 | eth2 | 3.864 | 7.864 | 44 | 121 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.864 | 44.869 | 1904 | 752 |
| host2 | eth2 | 7.864 | 44.869 | 249 | 671 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 44.869 | 47.869 | 143 | 31 |
| host2 | eth2 | 44.869 | 47.869 | 31 | 87 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 476 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 477 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.566248 to 50.1354 s, switch1 -0.536206 to 50.1684 s, switch2 -0.500013 to 50.1924 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.185 | test | secondary-reboot started in lab medium-mlag-rstp-access-root |
| -0.605 | state | lab state before the test, try 1: pass |
| -0.566 | access-switch log | script,info networka secondary-reboot start |
| -0.536 | switch1 log | script,info networka secondary-reboot start |
| -0.500 | switch2 log | script,info networka secondary-reboot start |
| -0.492 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.150 | state | check before the steps: pass |
| -0.150 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.150 | state | All three switches run RSTP. pass |
| -0.150 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.150 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.150 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.150 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.138 | state | watching MLAG state on switch1, switch2 |
| -0.138 | state | watching host bonds on host1, host2 |
| -0.138 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.138 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.137 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.137 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cc:a1:03 |
| -0.137 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cc:a1:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.115 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.841 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.841 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.841 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.841 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.841 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.843 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.843 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.843 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.844 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.844 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.568 | quiet window | clean |
| 4.568 | step | Baseline |
| 5.845 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.845 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.845 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.845 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.845 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.846 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.847 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.847 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.847 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.847 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.569 | step | Reboot switch2 |
| 8.637 | reboot | dispatching the reboot to switch2 |
| 8.677 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.677 | switch1 log | bridge,warning "bridge" peer link down |
| 8.678 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.678 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 8.678 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.678 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.678 | switch2 log | bridge,warning "bridge" peer link down |
| 8.680 | reboot | switch2 command returned: accepted |
| 8.832 | host2-to-host1 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.017 to 3.224 s, reply absent at source; lost requests seen at access-switch:eth1 30 of 30, access-switch:eth2 0 of 30, host2:eth1 30 of 30, host2:eth2 0 of 30; lost replies seen at access-switch:eth1 0 of 30, access-switch:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30 |
| 8.833 | host1-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.225 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 30, access-switch:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30 |
| 8.840 | host1-via-switch2-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.017 to 3.224 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 30, access-switch:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30 |
| 8.862 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.863 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.849 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.851 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.865 | host2 eth2 | eligible yes → no; between 10.864 and 11.919 s |
| 13.336 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.336 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 13.336 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.336 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.336 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 13.336 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_DISCARD |
| 13.337 | access-switch log | bridge,stp uplink:0  discarding |
| 13.337 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.337 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.337 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.337 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.337 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.337 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 13.337 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.337 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.337 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 13.337 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.338 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.338 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 13.338 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 13.338 | access-switch log | bridge,stp uplink:0  learning |
| 13.338 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 13.338 | access-switch log | bridge,stp uplink:0  forwarding |
| 13.851 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.851 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.851 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.865 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:cc:a1:03 → 00:00:00:00:00:00; between 13.865 and 14.920 s |
| 15.851 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.851 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.851 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.864 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.866 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:0e:22:03; between 14.865 and 15.930 s |
| 17.097 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.177 | recovery | full lab state after reboot of switch2: fail |
| 17.858 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.858 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.858 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.097 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.860 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.860 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.860 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.127 | switch2 log | bridge,warning "bridge" peer link down |
| 21.096 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.862 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.862 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.862 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.096 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.406 | recovery | full lab state after reboot of switch2: fail |
| 23.677 | switch2 log | bridge,stp ether2:0  learning |
| 23.677 | switch1 log | bridge,stp ether2:0  learning |
| 23.678 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.678 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.678 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.678 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.678 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.678 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.680 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.680 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.680 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.680 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.681 | switch2 log | interface,info access-switch link down |
| 23.681 | switch2 log | interface,info access-switch link up |
| 23.686 | switch2 log | interface,info host2 link down |
| 23.687 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.687 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.687 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.687 | switch2 log | interface,info host2 link up |
| 23.692 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.692 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.692 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.692 | switch2 log | bridge,stp host2:0  learning |
| 23.692 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.692 | switch2 log | bridge,stp host2:0  forwarding |
| 23.862 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.863 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.866 | host2 eth2 | partner system 52:54:00:0e:22:03 → 52:54:00:cc:a1:03; between 22.866 and 23.921 s |
| 23.868 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.869 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.869 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 23.869 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.869 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 23.869 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 23.869 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 23.869 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 23.869 | switch2 log | bridge,stp access-switch:0  learning |
| 23.869 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 23.869 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 23.869 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 23.869 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.869 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 23.869 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.869 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.869 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.912 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 3 of 4, access-switch:eth2 0 of 4, host2:eth1 4 of 4, host2:eth2 0 of 4; lost replies seen at access-switch:eth1 0 of 4, access-switch:eth2 3 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 24.016 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.024 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2 |
| 24.866 | host2 eth2 | aggregator 2 → 1, eligible no → yes; between 23.866 and 24.931 s |
| 25.337 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.337 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.337 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 25.877 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.878 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.878 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.878 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.878 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.098 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.098 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.339 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.339 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 27.880 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.880 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.880 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.880 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.880 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.640 | recovery | full lab state after reboot of switch2: pass |
| 29.879 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.879 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.879 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.880 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.880 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.881 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.881 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.881 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.882 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.882 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.883 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.884 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.884 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.884 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.884 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.886 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.886 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.886 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.886 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.886 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.886 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.887 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.887 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.888 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.888 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.888 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.888 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.888 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.889 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.889 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.890 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.890 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.891 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.891 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.891 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.892 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.893 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.893 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.893 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.893 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.641 | step | Reboot recovery |
| 45.895 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.895 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.895 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.895 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.895 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.896 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.896 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.896 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.896 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.896 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.641 | state | MLAG-state sampling stopped |
| 48.641 | state | host-bond sampling stopped |
| 48.642 | steps | last step ended |
| 49.584 | state | check after the steps: pass |
| 49.584 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.584 | state | All three switches run RSTP. pass |
| 49.584 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 49.584 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.584 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.584 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.585 | streams | measurement ended; captures wait for final replies |
| 49.898 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.898 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.898 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.898 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.898 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.096 | stopped | captures and streams stopped |
| 50.135 | access-switch log | script,info networka secondary-reboot end |
| 50.168 | switch1 log | script,info networka secondary-reboot end |
| 50.192 | switch2 log | script,info networka secondary-reboot end |
| 50.196 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
