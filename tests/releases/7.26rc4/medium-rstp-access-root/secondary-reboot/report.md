# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

- After the steps, host1-to-host2: 247 pings lost in total at one ping every 100 ms, longest measured outage at least 25.585 s, 0 duplicated.
- After the steps, host2-to-host1: 247 pings lost in total at one ping every 100 ms, longest measured outage at least 25.584 s, 0 duplicated.
- Step Reboot switch2 is fail.
- Step Reboot recovery is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 277 at one ping every 100 ms | at least 25.585 s | fail |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 277 at one ping every 100 ms | at least 25.584 s | fail |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 42 at one ping every 100 ms | 3.01601 to 3.22402 s | pass |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 247 at one ping every 100 ms | at least 25.585 s | fail |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 247 at one ping every 100 ms | at least 25.584 s | fail |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · fail

- host1:eth1 → host2:bond0 · 247 pings lost in total at one ping every 100 ms, longest measured outage at least 25.585 s · 0 duplicates
- host2:bond0 → host1:eth1 · 247 pings lost in total at one ping every 100 ms, longest measured outage at least 25.584 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 44 s. The switch reported 4 s at +7.32652 s.
- Full lab state was pass at +21.0318 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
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

- switch1 · 49 samples, 0 unreachable, longest interval 1.00116 s.
- switch2 · 45 samples, 2 unreachable, longest interval 5.00807 s.
- access-switch · 49 samples, 0 unreachable, longest interval 1.00015 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.863 s; first unreachable sample: switch2 at 8.863 s; traffic back: host1-to-host2 at 49.679 s, host2-to-host1 at 49.694 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 12.062 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, access-switch None, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.138 | 3.864 | 45 | 37 |
| switch1 | ether2 | -0.138 | 3.864 | 63 | 7 |
| switch1 | ether3 | -0.138 | 3.864 | 143 | 31 |
| switch1 | ether4 | -0.138 | 3.864 | 31 | 143 |
| switch1 | access-switch | -0.138 | 3.864 | 143 | 31 |
| switch1 | host2 | -0.138 | 3.864 | 43 | 194 |
| switch1 | mgmt | -0.138 | 3.864 | 53 | 44 |
| switch2 | ether1 | -0.138 | 3.862 | 239 | 177 |
| switch2 | ether2 | -0.138 | 3.862 | 38 | 96 |
| switch2 | ether3 | -0.138 | 3.862 | 78 | 206 |
| switch2 | ether4 | -0.138 | 3.862 | 203 | 75 |
| switch2 | access-switch | -0.138 | 3.862 | 78 | 206 |
| switch2 | host2 | -0.138 | 3.862 | 203 | 75 |
| switch2 | lo | -0.138 | 3.862 | 1 | 1 |
| switch2 | mgmt | -0.138 | 3.862 | 241 | 177 |
| access-switch | ether1 | -0.138 | 3.863 | 236 | 177 |
| access-switch | ether2 | -0.138 | 3.863 | 53 | 212 |
| access-switch | ether3 | -0.138 | 3.863 | 142 | 57 |
| access-switch | ether4 | -0.138 | 3.863 | 248 | 169 |
| access-switch | mgmt | -0.138 | 3.863 | 236 | 177 |
| access-switch | uplink | -0.138 | 3.863 | 195 | 269 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.864 | 7.864 | 42 | 37 |
| switch1 | ether2 | 3.864 | 7.864 | 111 | 14 |
| switch1 | ether3 | 3.864 | 7.864 | 247 | 55 |
| switch1 | ether4 | 3.864 | 7.864 | 56 | 247 |
| switch1 | access-switch | 3.864 | 7.864 | 247 | 55 |
| switch1 | host2 | 3.864 | 7.864 | 44 | 196 |
| switch1 | mgmt | 3.864 | 7.864 | 35 | 30 |
| switch2 | ether1 | 3.862 | 7.863 | 33 | 27 |
| switch2 | ether2 | 3.862 | 7.863 | 9 | 85 |
| switch2 | ether3 | 3.862 | 7.863 | 45 | 123 |
| switch2 | ether4 | 3.862 | 7.863 | 122 | 45 |
| switch2 | access-switch | 3.862 | 7.863 | 45 | 123 |
| switch2 | host2 | 3.862 | 7.863 | 122 | 45 |
| switch2 | mgmt | 3.862 | 7.863 | 32 | 27 |
| access-switch | ether1 | 3.863 | 7.863 | 39 | 26 |
| access-switch | ether2 | 3.863 | 7.863 | 43 | 196 |
| access-switch | ether3 | 3.863 | 7.863 | 122 | 44 |
| access-switch | ether4 | 3.863 | 7.863 | 233 | 157 |
| access-switch | mgmt | 3.863 | 7.863 | 38 | 25 |
| access-switch | uplink | 3.863 | 7.863 | 165 | 240 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.864 | 44.869 | 502 | 386 |
| switch1 | ether2 | 7.864 | 44.869 | 889 | 99 |
| switch1 | ether3 | 7.864 | 44.869 | 1525 | 753 |
| switch1 | ether4 | 7.864 | 44.869 | 754 | 1891 |
| switch1 | access-switch | 7.864 | 44.869 | 1525 | 753 |
| switch1 | bridge | 7.864 | 44.869 | 4 | 0 |
| switch1 | host2 | 7.864 | 44.869 | 754 | 1891 |
| switch1 | lo | 7.864 | 44.869 | 2 | 2 |
| switch1 | mgmt | 7.864 | 44.869 | 503 | 386 |
| switch2 | ether1 | 7.863 | 45.132 | 546 | 394 |
| switch2 | ether2 | 7.863 | 45.132 | 90 | 861 |
| switch2 | ether3 | 7.863 | 45.132 | 231 | 458 |
| switch2 | ether4 | 7.863 | 45.132 | 424 | 222 |
| switch2 | access-switch | 7.863 | 45.132 | 231 | 458 |
| switch2 | bridge | 7.863 | 45.132 | 9 | 0 |
| switch2 | host2 | 7.863 | 45.132 | 424 | 222 |
| switch2 | lo | 7.863 | 45.132 | 2 | 2 |
| switch2 | mgmt | 7.863 | 45.132 | 522 | 375 |
| access-switch | ether1 | 7.863 | 44.867 | 456 | 369 |
| access-switch | ether2 | 7.863 | 44.867 | 753 | 1525 |
| access-switch | ether3 | 7.863 | 44.867 | 591 | 250 |
| access-switch | ether4 | 7.863 | 44.867 | 1705 | 1239 |
| access-switch | lo | 7.863 | 44.867 | 2 | 2 |
| access-switch | mgmt | 7.863 | 44.867 | 460 | 371 |
| access-switch | uplink | 7.863 | 44.867 | 1344 | 1775 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.869 | 47.869 | 28 | 24 |
| switch1 | ether2 | 44.869 | 47.869 | 123 | 7 |
| switch1 | ether3 | 44.869 | 47.869 | 91 | 33 |
| switch1 | ether4 | 44.869 | 47.869 | 33 | 149 |
| switch1 | access-switch | 44.869 | 47.869 | 91 | 33 |
| switch1 | host2 | 44.869 | 47.869 | 33 | 149 |
| switch1 | mgmt | 44.869 | 47.869 | 28 | 24 |
| switch2 | ether1 | 45.132 | 48.133 | 26 | 22 |
| switch2 | ether2 | 45.132 | 48.133 | 7 | 121 |
| switch2 | ether3 | 45.132 | 48.133 | 32 | 62 |
| switch2 | ether4 | 45.132 | 48.133 | 60 | 32 |
| switch2 | access-switch | 45.132 | 48.133 | 32 | 62 |
| switch2 | host2 | 45.132 | 48.133 | 60 | 32 |
| switch2 | mgmt | 45.132 | 48.133 | 26 | 22 |
| access-switch | ether1 | 44.867 | 47.867 | 26 | 22 |
| access-switch | ether2 | 44.867 | 47.867 | 33 | 91 |
| access-switch | ether3 | 44.867 | 47.867 | 62 | 32 |
| access-switch | ether4 | 44.867 | 47.867 | 117 | 88 |
| access-switch | mgmt | 44.867 | 47.867 | 26 | 22 |
| access-switch | uplink | 44.867 | 47.867 | 95 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00104 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00096 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.136 | 3.865 | 193 | 43 |
| host2 | eth2 | -0.136 | 3.865 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.865 | 7.867 | 201 | 45 |
| host2 | eth2 | 3.865 | 7.867 | 45 | 123 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.867 | 44.870 | 1888 | 753 |
| host2 | eth2 | 7.867 | 44.870 | 240 | 462 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 44.870 | 47.871 | 149 | 33 |
| host2 | eth2 | 44.870 | 47.871 | 32 | 60 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 479 frames at one every 100 ms, 0 returned to the sender, 46 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 479 frames at one every 100 ms, 0 returned to the sender, 46 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.206 | test | secondary-reboot started in lab medium-mlag-rstp-access-root |
| -0.594 | state | lab state before the test, try 1: pass |
| -0.569 | access-switch log | script,info networka secondary-reboot start |
| -0.540 | switch1 log | script,info networka secondary-reboot start |
| -0.512 | switch2 log | script,info networka secondary-reboot start |
| -0.509 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.150 | state | check before the steps: pass |
| -0.150 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.150 | state | All three switches run RSTP. pass |
| -0.150 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.150 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.150 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.150 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.139 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.139 | state | watching host bonds on host1, host2 |
| -0.138 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.138 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.138 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.137 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.136 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a8:a6:03 |
| -0.136 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a8:a6:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.000 | flood check | started from host2:bond0 to 10.110.0.99 |
| 1.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.159 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.159 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.159 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.159 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.705 | quiet window | clean |
| 4.706 | step | Baseline |
| 5.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.162 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.162 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.162 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.706 | step | Reboot switch2 |
| 8.795 | reboot | dispatching the reboot to switch2 |
| 8.834 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.834 | switch1 log | bridge,warning "bridge" peer link down |
| 8.835 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.835 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 8.835 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.835 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.835 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.835 | switch2 log | bridge,warning "bridge" peer link down |
| 8.838 | reboot | switch2 command returned: accepted |
| 8.863 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.865 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.014 | host1-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.224 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 30, access-switch:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30 |
| 9.030 | host2-to-host1 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.223 s, reply absent at source; lost requests seen at access-switch:eth1 30 of 30, access-switch:eth2 0 of 30, host2:eth1 30 of 30, host2:eth2 0 of 30; lost replies seen at access-switch:eth1 0 of 30, access-switch:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30 |
| 9.046 | host1-via-switch2-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.224 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 30, access-switch:eth2 30 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30 |
| 9.158 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.868 | host2 eth2 | eligible yes → no; between 11.867 and 12.913 s |
| 13.033 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 13.033 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.033 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.033 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.033 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 13.033 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_DISCARD |
| 13.034 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.034 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.034 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 13.034 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.034 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.034 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.034 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 13.034 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.035 | access-switch log | bridge,stp uplink:0  discarding |
| 13.035 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.035 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.035 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.035 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 13.035 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 13.035 | access-switch log | bridge,stp uplink:0  learning |
| 13.035 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 13.036 | access-switch log | bridge,stp uplink:0  forwarding |
| 13.158 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.158 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.158 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.871 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.155 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.156 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.156 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.868 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:a8:a6:03 → 52:54:00:eb:82:03; between 14.867 and 15.933 s |
| 15.907 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 15.907 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.907 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.907 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.907 | switch2 log | bridge,stp host2:0  becomes Designated |
| 15.907 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.907 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 15.907 | switch2 log | bridge,stp host2:0  learning |
| 15.907 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 15.907 | switch2 log | bridge,stp host2:0  forwarding |
| 15.907 | switch2 log | interface,info lo link up |
| 15.907 | switch2 log | interface,info mgmt link up |
| 15.907 | switch2 log | interface,info access-switch link up |
| 15.907 | switch2 log | interface,info host2 link up |
| 16.802 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.339 | recovery | full lab state after reboot of switch2: fail |
| 18.805 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.159 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.159 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.635 | switch2 log | bridge,warning "bridge" peer link down |
| 20.807 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.807 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.609 | recovery | full lab state after reboot of switch2: fail |
| 23.832 | switch1 log | bridge,stp ether2:0  learning |
| 23.832 | switch2 log | bridge,stp ether2:0  learning |
| 23.832 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.832 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.832 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.832 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.832 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.832 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.832 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.835 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.835 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.835 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.835 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.836 | switch2 log | interface,info access-switch link down |
| 23.836 | switch2 log | interface,info access-switch link up |
| 23.841 | switch2 log | interface,info host2 link down |
| 23.842 | switch2 log | interface,info host2 link up |
| 23.843 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.843 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.843 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.850 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.850 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.850 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.850 | switch2 log | bridge,stp host2:0  learning |
| 23.850 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.850 | switch2 log | bridge,stp host2:0  forwarding |
| 23.867 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.014 | host1-via-switch2-to-host2 | 12 pings lost at one ping every 100 ms, traffic stopped for 1.144 to 1.352 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 12, access-switch:eth2 12 of 12, host2:eth1 0 of 12, host2:eth2 0 of 12 |
| 24.033 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.034 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.034 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.094 | host1-to-host2 | 247 pings lost at one ping every 100 ms, traffic stopped for at least 25.585 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 0 of 247, access-switch:eth2 247 of 247, host2:eth1 0 of 247, host2:eth2 236 of 247; lost replies seen at access-switch:eth1 0 of 247, access-switch:eth2 0 of 247, host2:eth1 236 of 247, host2:eth2 0 of 247 |
| 24.110 | host2-to-host1 | 247 pings lost at one ping every 100 ms, traffic stopped for at least 25.584 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 11 of 247, access-switch:eth2 0 of 247, host2:eth1 247 of 247, host2:eth2 0 of 247; lost replies seen at access-switch:eth1 0 of 247, access-switch:eth2 11 of 247, host2:eth1 0 of 247, host2:eth2 0 of 247 |
| 24.130 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.869 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:eb:82:03 → 52:54:00:a8:a6:03; between 23.868 and 24.923 s |
| 25.032 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.032 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.032 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 25.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.163 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 25.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 25.163 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 25.163 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 25.163 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 25.163 | switch2 log | bridge,stp access-switch:0  learning |
| 25.163 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 25.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 25.163 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 25.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.164 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.164 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 25.164 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 25.165 | switch2 log | bridge,stp access-switch:0  forwarding |
| 25.165 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 25.165 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 25.165 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 26.032 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.032 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.804 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 27.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.811 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.827 | recovery | full lab state after reboot of switch2: pass |
| 31.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.162 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.162 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.162 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.162 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.827 | step | Reboot recovery |
| 47.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.828 | state | MLAG-state sampling stopped |
| 48.828 | state | host-bond sampling stopped |
| 48.828 | steps | last step ended |
| 49.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.777 | state | check after the steps: pass |
| 49.777 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.777 | state | All three switches run RSTP. pass |
| 49.777 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 49.777 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.777 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.777 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.778 | streams | measurement ended; captures wait for final replies |
| 50.290 | stopped | captures and streams stopped |
| 50.332 | access-switch log | script,info networka secondary-reboot end |
| 50.366 | switch1 log | script,info networka secondary-reboot end |
| 50.408 | switch2 log | script,info networka secondary-reboot end |
| 50.409 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
