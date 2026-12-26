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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 30 at one ping every 100 ms | 2.704 to 2.91202 s | pass |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 31 at one ping every 100 ms | 2.70401 to 2.91203 s | pass |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 30 at one ping every 100 ms | 2.704 to 2.91202 s | pass |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.208001 to 0.416012 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 14 s at +17.1202 s.
- Full lab state was pass at +24.6036 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 244 frames (121 from 52:54:00:5c:d7:01, 123 from 52:54:00:86:ba:01), most in 10 s: 92, from 24.2252 s (Reboot switch1), most in 1 s: 36 · pass.
- switch2:eth1 · 244 frames (121 from 52:54:00:5c:d7:01, 123 from 52:54:00:86:ba:01), most in 10 s: 92, from 24.2251 s (Reboot switch1), most in 1 s: 36 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 40 samples, 4 unreachable, longest interval 5.00718 s.
- switch2 · 52 samples, 0 unreachable, longest interval 1.00012 s.
- access-switch · 52 samples, 0 unreachable, longest interval 1.00106 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.859 s; first unreachable sample: switch1 at 8.859 s; traffic back: host1-to-host2 at 11.123 s, host2-to-host1 at 11.122 s, host1-via-switch1-to-host2 at 11.122 s, host1-via-switch2-to-host2 at 24.650 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.142 | 3.859 | 177 | 131 |
| switch1 | ether2 | -0.142 | 3.859 | 25 | 25 |
| switch1 | ether3 | -0.142 | 3.859 | 122 | 51 |
| switch1 | ether4 | -0.142 | 3.859 | 50 | 123 |
| switch1 | access-switch | -0.142 | 3.859 | 122 | 51 |
| switch1 | host2 | -0.142 | 3.859 | 50 | 123 |
| switch1 | mgmt | -0.142 | 3.859 | 176 | 129 |
| switch2 | ether1 | -0.142 | 3.859 | 201 | 144 |
| switch2 | ether2 | -0.142 | 3.859 | 26 | 26 |
| switch2 | ether3 | -0.142 | 3.859 | 45 | 130 |
| switch2 | ether4 | -0.142 | 3.859 | 126 | 45 |
| switch2 | access-switch | -0.142 | 3.859 | 45 | 130 |
| switch2 | host2 | -0.142 | 3.859 | 126 | 45 |
| switch2 | mgmt | -0.142 | 3.859 | 201 | 142 |
| access-switch | ether1 | -0.140 | 3.862 | 78 | 68 |
| access-switch | ether2 | -0.140 | 3.862 | 42 | 118 |
| access-switch | ether3 | -0.140 | 3.862 | 120 | 42 |
| access-switch | ether4 | -0.140 | 3.862 | 152 | 152 |
| access-switch | mgmt | -0.140 | 3.862 | 78 | 67 |
| access-switch | uplink | -0.140 | 3.862 | 162 | 160 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.859 | 7.859 | 36 | 31 |
| switch1 | ether2 | 3.859 | 7.859 | 11 | 11 |
| switch1 | ether3 | 3.859 | 7.859 | 118 | 42 |
| switch1 | ether4 | 3.859 | 7.859 | 42 | 118 |
| switch1 | access-switch | 3.859 | 7.859 | 118 | 42 |
| switch1 | host2 | 3.859 | 7.859 | 42 | 118 |
| switch1 | mgmt | 3.859 | 7.859 | 36 | 30 |
| switch2 | ether1 | 3.859 | 7.859 | 36 | 29 |
| switch2 | ether2 | 3.859 | 7.859 | 11 | 11 |
| switch2 | ether3 | 3.859 | 7.859 | 45 | 124 |
| switch2 | ether4 | 3.859 | 7.859 | 121 | 46 |
| switch2 | access-switch | 3.859 | 7.859 | 45 | 124 |
| switch2 | host2 | 3.859 | 7.859 | 121 | 46 |
| switch2 | mgmt | 3.859 | 7.859 | 36 | 29 |
| access-switch | ether1 | 3.862 | 7.862 | 40 | 29 |
| access-switch | ether2 | 3.862 | 7.862 | 42 | 118 |
| access-switch | ether3 | 3.862 | 7.862 | 124 | 45 |
| access-switch | ether4 | 3.862 | 7.862 | 157 | 157 |
| access-switch | mgmt | 3.862 | 7.862 | 40 | 29 |
| access-switch | uplink | 3.862 | 7.862 | 166 | 163 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.859 | 47.879 | 448 | 318 |
| switch1 | ether2 | 7.859 | 47.879 | 94 | 91 |
| switch1 | ether3 | 7.859 | 47.879 | 621 | 220 |
| switch1 | ether4 | 7.859 | 47.879 | 230 | 613 |
| switch1 | access-switch | 7.859 | 47.879 | 621 | 220 |
| switch1 | bridge | 7.859 | 47.879 | 2 | 0 |
| switch1 | host2 | 7.859 | 47.879 | 230 | 613 |
| switch1 | lo | 7.859 | 47.879 | 2 | 2 |
| switch1 | mgmt | 7.859 | 47.879 | 425 | 300 |
| switch2 | ether1 | 7.859 | 47.863 | 470 | 368 |
| switch2 | ether2 | 7.859 | 47.863 | 99 | 104 |
| switch2 | ether3 | 7.859 | 47.863 | 879 | 1343 |
| switch2 | ether4 | 7.859 | 47.863 | 1323 | 872 |
| switch2 | access-switch | 7.859 | 47.863 | 879 | 1343 |
| switch2 | bridge | 7.859 | 47.863 | 4 | 0 |
| switch2 | host2 | 7.859 | 47.863 | 1323 | 872 |
| switch2 | lo | 7.859 | 47.863 | 2 | 2 |
| switch2 | mgmt | 7.859 | 47.863 | 473 | 369 |
| access-switch | ether1 | 7.862 | 47.866 | 446 | 372 |
| access-switch | ether2 | 7.862 | 47.866 | 265 | 662 |
| access-switch | ether3 | 7.862 | 47.866 | 1343 | 879 |
| access-switch | ether4 | 7.862 | 47.866 | 1474 | 1518 |
| access-switch | lo | 7.862 | 47.866 | 1 | 1 |
| access-switch | mgmt | 7.862 | 47.866 | 447 | 371 |
| access-switch | uplink | 7.862 | 47.866 | 1608 | 1541 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.879 | 50.879 | 26 | 23 |
| switch1 | ether2 | 47.879 | 50.879 | 8 | 8 |
| switch1 | ether3 | 47.879 | 50.879 | 90 | 32 |
| switch1 | ether4 | 47.879 | 50.879 | 32 | 90 |
| switch1 | access-switch | 47.879 | 50.879 | 90 | 32 |
| switch1 | host2 | 47.879 | 50.879 | 32 | 90 |
| switch1 | mgmt | 47.879 | 50.879 | 26 | 23 |
| switch2 | ether1 | 47.863 | 50.863 | 29 | 24 |
| switch2 | ether2 | 47.863 | 50.863 | 9 | 9 |
| switch2 | ether3 | 47.863 | 50.863 | 32 | 93 |
| switch2 | ether4 | 47.863 | 50.863 | 91 | 33 |
| switch2 | access-switch | 47.863 | 50.863 | 32 | 93 |
| switch2 | host2 | 47.863 | 50.863 | 91 | 33 |
| switch2 | mgmt | 47.863 | 50.863 | 29 | 24 |
| access-switch | ether1 | 47.866 | 50.866 | 26 | 22 |
| access-switch | ether2 | 47.866 | 50.866 | 31 | 89 |
| access-switch | ether3 | 47.866 | 50.866 | 93 | 32 |
| access-switch | ether4 | 47.866 | 50.866 | 117 | 117 |
| access-switch | mgmt | 47.866 | 50.866 | 26 | 22 |
| access-switch | uplink | 47.866 | 50.866 | 124 | 121 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 52 samples, 0 unreachable, longest interval 1.00069 s.
- host2 · 52 samples, 0 unreachable, longest interval 1.00087 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.140 | 3.860 | 118 | 42 |
| host2 | eth2 | -0.140 | 3.860 | 41 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.860 | 7.861 | 122 | 43 |
| host2 | eth2 | 3.860 | 7.861 | 47 | 124 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.861 | 47.865 | 706 | 247 |
| host2 | eth2 | 7.861 | 47.865 | 871 | 1321 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 47.865 | 50.865 | 90 | 31 |
| host2 | eth2 | 47.865 | 50.865 | 33 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.578049 to 53.296 s, switch1 -0.537765 to 53.3285 s, switch2 -0.493571 to 53.361 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.578049 to 53.296 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.578049 to 53.296 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.493571 to 53.361 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.185 | test | primary-reboot started in lab medium-mlag-rstp-access-root |
| -0.603 | state | lab state before the test, try 1: pass |
| -0.578 | access-switch log | script,info networka primary-reboot start |
| -0.538 | switch1 log | script,info networka primary-reboot start |
| -0.494 | switch2 log | script,info networka primary-reboot start |
| -0.489 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.143 | state | check before the steps: pass |
| -0.143 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.143 | state | All three switches run RSTP. pass |
| -0.143 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.143 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.143 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.143 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.142 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.142 | state | watching host bonds on host1, host2 |
| -0.142 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.142 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.141 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.140 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5c:d7:03 |
| -0.140 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5c:d7:03 |
| -0.140 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.667 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.668 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.668 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.668 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.668 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.667 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.668 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.668 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.668 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.668 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.097 | quiet window | clean |
| 4.097 | step | Baseline |
| 4.670 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.670 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.670 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.670 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.670 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.678 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.679 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.679 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.679 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.679 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.097 | step | Reboot switch1 |
| 8.190 | reboot | dispatching the reboot to switch1 |
| 8.225 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.225 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 8.225 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.225 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.225 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.225 | switch2 log | bridge,warning "bridge" peer link down |
| 8.227 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.227 | switch1 log | bridge,warning "bridge" peer link down |
| 8.233 | reboot | switch1 command returned: accepted |
| 8.418 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27 |
| 8.418 | host1-via-switch1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at access-switch:eth1 27 of 27, access-switch:eth2 0 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.419 | host1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 27 of 27; lost replies seen at access-switch:eth1 0 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27 |
| 8.675 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.676 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.676 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.859 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.859 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.679 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.680 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.680 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.862 | host2 eth1 | eligible yes → no; between 10.861 and 11.926 s |
| 12.689 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.687 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.687 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.687 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.862 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:5c:d7:03 → 00:00:00:00:00:00; between 13.862 and 14.927 s |
| 16.687 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.687 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.687 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.688 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.688 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.688 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.689 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.688 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.281 | switch2 log | bridge,stp ether2:0  learning |
| 24.281 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.281 | switch2 log | bridge,stp ether2:0  forwarding |
| 24.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.281 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 24.281 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 24.281 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.281 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.281 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.307 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.434 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.434 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.435 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3 |
| 24.442 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.685 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.861 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.863 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:5c:d7:03; between 23.862 and 24.914 s |
| 24.877 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.307 | switch1 log | interface,info lo link up |
| 25.307 | switch1 log | interface,info mgmt link up |
| 25.307 | switch1 log | bridge,stp ether2:0  learning |
| 25.307 | switch1 log | bridge,stp ether2:0  forwarding |
| 25.307 | switch1 log | interface,info access-switch link up |
| 25.307 | switch1 log | interface,info host2 link up |
| 25.307 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 25.307 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 25.307 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 25.307 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 25.307 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 25.307 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.307 | switch1 log | bridge,stp host2:0  becomes Designated |
| 25.307 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.307 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 25.307 | switch1 log | bridge,stp host2:0  learning |
| 25.307 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 25.307 | switch1 log | bridge,stp host2:0  forwarding |
| 25.316 | switch1 log | script,error collector logging could not find the active management route |
| 25.438 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.433 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.559 | recovery | full lab state after reboot of switch1: fail |
| 26.681 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.682 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.682 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.682 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.682 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.682 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 26.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 26.682 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 26.682 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 26.682 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 26.682 | switch1 log | bridge,stp access-switch:0  learning |
| 26.682 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 26.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 26.682 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 26.682 | switch1 log | bridge,stp access-switch:0  forwarding |
| 26.682 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 26.682 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 26.682 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 26.682 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 26.682 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.683 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 26.722 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1 |
| 26.760 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.760 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.863 | host2 eth1 | eligible no → yes; between 25.862 and 26.928 s |
| 27.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.441 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.441 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 28.689 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.690 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.690 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.442 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 29.442 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.442 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.442 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 30.689 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.690 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.690 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.702 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.702 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.702 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.703 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.703 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.793 | recovery | full lab state after reboot of switch1: pass |
| 34.719 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.719 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.719 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.720 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.720 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.739 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.739 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.739 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.739 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.739 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.761 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.761 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.761 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.761 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.761 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.761 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.761 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.761 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.762 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.762 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.761 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.762 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.762 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.762 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.762 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.794 | step | Reboot recovery |
| 50.761 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.761 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.761 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.761 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.761 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.795 | state | MLAG-state sampling stopped |
| 51.795 | state | host-bond sampling stopped |
| 51.795 | steps | last step ended |
| 52.746 | state | check after the steps: pass |
| 52.746 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 52.746 | state | All three switches run RSTP. pass |
| 52.746 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 52.746 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 52.746 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 52.746 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 52.746 | streams | measurement ended; captures wait for final replies |
| 52.762 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.762 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.762 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.763 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.763 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.257 | stopped | captures and streams stopped |
| 53.296 | access-switch log | script,info networka primary-reboot end |
| 53.329 | switch1 log | script,info networka primary-reboot end |
| 53.361 | switch2 log | script,info networka primary-reboot end |
| 53.365 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
