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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 90 at one ping every 100 ms | 6.96806 to 7.17601 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 90 at one ping every 100 ms | 6.96802 to 7.17601 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 91 at one ping every 100 ms | 6.96802 to 7.17602 s | fail |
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

- Uptime before dispatch was 48 s. The switch reported 5 s at +8.33334 s.
- Full lab state was pass at +22.1207 s, against a 60 s limit.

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
- switch1:eth1 · 245 frames (125 from 52:54:00:50:ce:01, 120 from 52:54:00:85:18:01), most in 10 s: 95, from 23.2519 s (Reboot switch1), most in 1 s: 38 · pass.
- switch2:eth1 · 245 frames (125 from 52:54:00:50:ce:01, 120 from 52:54:00:85:18:01), most in 10 s: 95, from 23.2519 s (Reboot switch1), most in 1 s: 38 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 45 samples, 2 unreachable, longest interval 5.0085 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00013 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00036 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.855 s; first unreachable sample: switch1 at 8.855 s; traffic back: host1-to-host2 at 24.521 s, host2-to-host1 at 24.537 s, host1-via-switch1-to-host2 at 24.537 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.146 | 3.855 | 186 | 135 |
| switch1 | ether2 | -0.146 | 3.855 | 26 | 26 |
| switch1 | ether3 | -0.146 | 3.855 | 121 | 51 |
| switch1 | ether4 | -0.146 | 3.855 | 49 | 122 |
| switch1 | access-switch | -0.146 | 3.855 | 121 | 51 |
| switch1 | host2 | -0.146 | 3.855 | 49 | 122 |
| switch1 | mgmt | -0.146 | 3.855 | 185 | 133 |
| switch2 | ether1 | -0.145 | 3.855 | 211 | 150 |
| switch2 | ether2 | -0.145 | 3.855 | 27 | 27 |
| switch2 | ether3 | -0.145 | 3.855 | 46 | 130 |
| switch2 | ether4 | -0.145 | 3.855 | 125 | 46 |
| switch2 | access-switch | -0.145 | 3.855 | 46 | 130 |
| switch2 | host2 | -0.145 | 3.855 | 125 | 46 |
| switch2 | mgmt | -0.145 | 3.855 | 211 | 149 |
| access-switch | ether1 | -0.145 | 3.855 | 173 | 132 |
| access-switch | ether2 | -0.145 | 3.855 | 49 | 120 |
| access-switch | ether3 | -0.145 | 3.855 | 127 | 44 |
| access-switch | ether4 | -0.145 | 3.855 | 157 | 152 |
| access-switch | lo | -0.145 | 3.855 | 1 | 1 |
| access-switch | mgmt | -0.145 | 3.855 | 175 | 133 |
| access-switch | uplink | -0.145 | 3.855 | 176 | 164 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.855 | 7.855 | 34 | 29 |
| switch1 | ether2 | 3.855 | 7.855 | 11 | 11 |
| switch1 | ether3 | 3.855 | 7.855 | 118 | 41 |
| switch1 | ether4 | 3.855 | 7.855 | 42 | 118 |
| switch1 | access-switch | 3.855 | 7.855 | 118 | 41 |
| switch1 | host2 | 3.855 | 7.855 | 42 | 118 |
| switch1 | mgmt | 3.855 | 7.855 | 34 | 29 |
| switch2 | ether1 | 3.855 | 7.855 | 36 | 29 |
| switch2 | ether2 | 3.855 | 7.855 | 11 | 11 |
| switch2 | ether3 | 3.855 | 7.855 | 44 | 122 |
| switch2 | ether4 | 3.855 | 7.855 | 120 | 44 |
| switch2 | access-switch | 3.855 | 7.855 | 44 | 122 |
| switch2 | host2 | 3.855 | 7.855 | 120 | 44 |
| switch2 | mgmt | 3.855 | 7.855 | 35 | 28 |
| access-switch | ether1 | 3.855 | 7.856 | 37 | 27 |
| access-switch | ether2 | 3.855 | 7.856 | 41 | 118 |
| access-switch | ether3 | 3.855 | 7.856 | 122 | 44 |
| access-switch | ether4 | 3.855 | 7.856 | 154 | 154 |
| access-switch | mgmt | 3.855 | 7.856 | 37 | 27 |
| access-switch | uplink | 3.855 | 7.856 | 163 | 162 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.855 | 45.956 | 531 | 405 |
| switch1 | ether2 | 7.855 | 45.956 | 98 | 86 |
| switch1 | ether3 | 7.855 | 45.956 | 665 | 308 |
| switch1 | ether4 | 7.855 | 45.956 | 251 | 785 |
| switch1 | access-switch | 7.855 | 45.956 | 665 | 308 |
| switch1 | bridge | 7.855 | 45.956 | 10 | 0 |
| switch1 | host2 | 7.855 | 45.956 | 251 | 785 |
| switch1 | lo | 7.855 | 45.956 | 2 | 2 |
| switch1 | mgmt | 7.855 | 45.956 | 506 | 384 |
| switch2 | ether1 | 7.855 | 45.859 | 496 | 385 |
| switch2 | ether2 | 7.855 | 45.859 | 89 | 105 |
| switch2 | ether3 | 7.855 | 45.859 | 613 | 1140 |
| switch2 | ether4 | 7.855 | 45.859 | 1126 | 607 |
| switch2 | access-switch | 7.855 | 45.859 | 613 | 1140 |
| switch2 | bridge | 7.855 | 45.859 | 4 | 0 |
| switch2 | host2 | 7.855 | 45.859 | 1126 | 607 |
| switch2 | lo | 7.855 | 45.859 | 1 | 1 |
| switch2 | mgmt | 7.855 | 45.859 | 497 | 383 |
| access-switch | ether1 | 7.856 | 45.860 | 452 | 374 |
| access-switch | ether2 | 7.856 | 45.860 | 342 | 682 |
| access-switch | ether3 | 7.856 | 45.860 | 1140 | 613 |
| access-switch | ether4 | 7.856 | 45.860 | 1218 | 1383 |
| access-switch | lo | 7.856 | 45.860 | 1 | 1 |
| access-switch | mgmt | 7.856 | 45.860 | 453 | 372 |
| access-switch | uplink | 7.856 | 45.860 | 1482 | 1295 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.956 | 48.956 | 28 | 24 |
| switch1 | ether2 | 45.956 | 48.956 | 9 | 9 |
| switch1 | ether3 | 45.956 | 48.956 | 89 | 32 |
| switch1 | ether4 | 45.956 | 48.956 | 31 | 90 |
| switch1 | access-switch | 45.956 | 48.956 | 89 | 32 |
| switch1 | host2 | 45.956 | 48.956 | 31 | 90 |
| switch1 | mgmt | 45.956 | 48.956 | 28 | 24 |
| switch2 | ether1 | 45.859 | 48.860 | 27 | 22 |
| switch2 | ether2 | 45.859 | 48.860 | 9 | 9 |
| switch2 | ether3 | 45.859 | 48.860 | 31 | 91 |
| switch2 | ether4 | 45.859 | 48.860 | 89 | 31 |
| switch2 | access-switch | 45.859 | 48.860 | 31 | 91 |
| switch2 | host2 | 45.859 | 48.860 | 89 | 31 |
| switch2 | mgmt | 45.859 | 48.860 | 27 | 22 |
| access-switch | ether1 | 45.860 | 48.860 | 26 | 22 |
| access-switch | ether2 | 45.860 | 48.860 | 32 | 89 |
| access-switch | ether3 | 45.860 | 48.860 | 91 | 31 |
| access-switch | ether4 | 45.860 | 48.860 | 115 | 115 |
| access-switch | mgmt | 45.860 | 48.860 | 26 | 22 |
| access-switch | uplink | 45.860 | 48.860 | 123 | 120 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00339 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00133 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.144 | 3.856 | 118 | 46 |
| host2 | eth2 | -0.144 | 3.856 | 42 | 121 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.856 | 7.857 | 121 | 43 |
| host2 | eth2 | 3.856 | 7.857 | 45 | 123 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.857 | 45.862 | 849 | 260 |
| host2 | eth2 | 7.857 | 45.862 | 606 | 1125 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.862 | 48.862 | 90 | 31 |
| host2 | eth2 | 45.862 | 48.862 | 32 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.556359 to 50.8326 s, switch1 -0.521296 to 50.8797 s, switch2 -0.488358 to 50.9073 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.556359 to 50.8326 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.556359 to 50.8326 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.488358 to 50.9073 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.186 | test | primary-reboot started in lab medium-mlag-rstp-access-root |
| -0.595 | state | lab state before the test, try 1: pass |
| -0.556 | access-switch log | script,info networka primary-reboot start |
| -0.521 | switch1 log | script,info networka primary-reboot start |
| -0.488 | switch2 log | script,info networka primary-reboot start |
| -0.486 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.147 | state | check before the steps: pass |
| -0.147 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.147 | state | All three switches run RSTP. pass |
| -0.147 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.147 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.147 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.147 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.146 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.146 | state | watching host bonds on host1, host2 |
| -0.146 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.145 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.145 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.144 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:50:ce:03 |
| -0.144 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:50:ce:03 |
| -0.144 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.116 | capture | started at access-switch:eth1 |
| -0.116 | capture | started at access-switch:eth2 |
| -0.116 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.611 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.611 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.611 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.611 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.611 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.612 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.612 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.612 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.612 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.612 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.131 | quiet window | clean |
| 4.131 | step | Baseline |
| 4.612 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.612 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.612 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.613 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.613 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.612 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.612 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.612 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.612 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.612 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.132 | step | Reboot switch1 |
| 8.210 | reboot | dispatching the reboot to switch1 |
| 8.245 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.245 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 8.246 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.246 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.246 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.246 | switch2 log | bridge,warning "bridge" peer link down |
| 8.248 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.248 | switch1 log | bridge,warning "bridge" peer link down |
| 8.254 | reboot | switch1 command returned: accepted |
| 8.401 | host1-to-host2 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.185 to 2.393 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 22, access-switch:eth2 22 of 22, host2:eth1 0 of 22, host2:eth2 22 of 22; lost replies seen at access-switch:eth1 0 of 22, access-switch:eth2 0 of 22, host2:eth1 22 of 22, host2:eth2 0 of 22 |
| 8.417 | host1-via-switch1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.501 s, request absent at destination; lost requests seen at access-switch:eth1 23 of 23, access-switch:eth2 0 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23 |
| 8.417 | host2-to-host1 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.393 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 22, access-switch:eth2 0 of 22, host2:eth1 22 of 22, host2:eth2 0 of 22 |
| 8.606 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.606 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.606 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.855 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.855 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.614 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.615 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.615 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.858 | host2 eth1 | eligible yes → no; between 9.858 and 10.913 s |
| 12.613 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.613 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.613 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.859 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:50:ce:03 → 00:00:00:00:00:00; between 12.858 and 13.924 s |
| 14.613 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.613 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.613 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.864 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.859 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:50:ce:03; between 14.858 and 15.913 s |
| 16.613 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.613 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.613 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.802 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.553 | host1-to-host2 | 68 pings lost at one ping every 100 ms, traffic stopped for 6.968 to 7.176 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 68, access-switch:eth2 68 of 68, host2:eth1 0 of 68, host2:eth2 68 of 68; lost replies seen at access-switch:eth1 0 of 68, access-switch:eth2 0 of 68, host2:eth1 68 of 68, host2:eth2 0 of 68 |
| 17.569 | host2-to-host1 | 68 pings lost at one ping every 100 ms, traffic stopped for 6.968 to 7.176 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 68, access-switch:eth2 0 of 68, host2:eth1 68 of 68, host2:eth2 0 of 68 |
| 17.569 | host1-via-switch1-to-host2 | 68 pings lost at one ping every 100 ms, traffic stopped for 6.968 to 7.176 s, request absent at destination; lost requests seen at access-switch:eth1 68 of 68, access-switch:eth2 0 of 68, host2:eth1 0 of 68, host2:eth2 0 of 68 |
| 17.789 | recovery | full lab state after reboot of switch1: fail |
| 18.614 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.614 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.614 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.798 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.498 | switch1 log | bridge,warning "bridge" peer link down |
| 20.614 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.614 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.614 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.802 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.613 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.614 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.614 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.796 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.253 | switch1 log | bridge,stp ether2:0  learning |
| 23.253 | switch2 log | bridge,stp ether2:0  learning |
| 23.254 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.254 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 23.255 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.255 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.255 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.255 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.255 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.255 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.255 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.259 | switch1 log | interface,info access-switch link down |
| 23.259 | switch1 log | interface,info access-switch link up |
| 23.264 | switch1 log | interface,info host2 link down |
| 23.265 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.267 | switch1 log | interface,info host2 link up |
| 23.269 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.271 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.271 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.271 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.272 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.272 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.272 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.276 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.276 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.276 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.276 | switch1 log | bridge,stp host2:0  learning |
| 23.276 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.276 | switch1 log | bridge,stp host2:0  forwarding |
| 23.857 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.860 | host2 eth1 | eligible no → yes; between 22.859 and 23.966 s |
| 23.953 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.077 | recovery | full lab state after reboot of switch1: fail |
| 24.613 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.614 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.614 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.614 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.614 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.614 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 24.614 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.614 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 24.614 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 24.615 | switch1 log | bridge,stp access-switch:0  learning |
| 24.615 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 24.615 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 24.615 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 24.615 | switch1 log | bridge,stp access-switch:0  forwarding |
| 24.615 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 24.615 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 24.615 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.615 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.615 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.615 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.618 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.803 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.803 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.803 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 25.649 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.649 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.799 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.609 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.609 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.609 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.610 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.610 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.801 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.801 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.801 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.801 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 28.614 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.614 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.614 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.614 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.614 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.331 | recovery | full lab state after reboot of switch1: pass |
| 30.611 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.611 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.611 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.611 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.611 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.624 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.624 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.624 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.624 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.624 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.634 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.634 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.634 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.634 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.634 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.644 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.645 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.645 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.645 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.645 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.663 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.664 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.664 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.664 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.664 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.664 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.665 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.665 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.665 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.665 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.664 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.665 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.665 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.665 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.665 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.665 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.665 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.665 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.665 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.665 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.331 | step | Reboot recovery |
| 46.665 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.666 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.666 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.666 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.666 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.665 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.665 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.665 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.666 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.666 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.332 | state | MLAG-state sampling stopped |
| 49.332 | state | host-bond sampling stopped |
| 49.333 | steps | last step ended |
| 50.284 | state | check after the steps: pass |
| 50.284 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.284 | state | All three switches run RSTP. pass |
| 50.284 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 50.284 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.284 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.284 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.284 | streams | measurement ended; captures wait for final replies |
| 50.663 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.664 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.664 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.664 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.664 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.799 | stopped | captures and streams stopped |
| 50.833 | access-switch log | script,info networka primary-reboot end |
| 50.880 | switch1 log | script,info networka primary-reboot end |
| 50.907 | switch2 log | script,info networka primary-reboot end |
| 50.910 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
