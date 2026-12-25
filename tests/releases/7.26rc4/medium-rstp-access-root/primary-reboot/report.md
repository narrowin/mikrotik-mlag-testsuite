# PASS — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 27 at one ping every 100 ms | 2.70502 to 2.91301 s | pass |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 27 at one ping every 100 ms | 2.704 to 2.91199 s | pass |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 28 at one ping every 100 ms | 2.80801 to 3.01601 s | pass |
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

- Uptime before dispatch was 48 s. The switch reported 13 s at +16.3439 s.
- Full lab state was pass at +23.9101 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 40 samples, 4 unreachable, longest interval 5.00816 s.
- switch2 · 52 samples, 0 unreachable, longest interval 1.00132 s.
- access-switch · 52 samples, 0 unreachable, longest interval 1.00078 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.863 s; first unreachable sample: switch1 at 8.862 s; traffic back: host1-to-host2 at 11.118 s, host2-to-host1 at 11.125 s, host1-via-switch1-to-host2 at 11.229 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.139 | 3.861 | 195 | 135 |
| switch1 | ether2 | -0.139 | 3.861 | 25 | 25 |
| switch1 | ether3 | -0.139 | 3.861 | 123 | 47 |
| switch1 | ether4 | -0.139 | 3.861 | 47 | 124 |
| switch1 | access-switch | -0.139 | 3.861 | 123 | 47 |
| switch1 | host2 | -0.139 | 3.861 | 47 | 124 |
| switch1 | mgmt | -0.139 | 3.861 | 195 | 134 |
| switch2 | ether1 | -0.138 | 3.862 | 187 | 137 |
| switch2 | ether2 | -0.138 | 3.862 | 27 | 27 |
| switch2 | ether3 | -0.138 | 3.862 | 49 | 130 |
| switch2 | ether4 | -0.138 | 3.862 | 125 | 49 |
| switch2 | access-switch | -0.138 | 3.862 | 49 | 130 |
| switch2 | host2 | -0.138 | 3.862 | 125 | 49 |
| switch2 | mgmt | -0.138 | 3.862 | 187 | 136 |
| access-switch | ether1 | -0.138 | 3.863 | 173 | 131 |
| access-switch | ether2 | -0.138 | 3.863 | 43 | 120 |
| access-switch | ether3 | -0.138 | 3.863 | 123 | 44 |
| access-switch | ether4 | -0.138 | 3.863 | 152 | 152 |
| access-switch | mgmt | -0.138 | 3.863 | 172 | 129 |
| access-switch | uplink | -0.138 | 3.863 | 166 | 164 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.861 | 7.862 | 36 | 30 |
| switch1 | ether2 | 3.861 | 7.862 | 9 | 9 |
| switch1 | ether3 | 3.861 | 7.862 | 118 | 43 |
| switch1 | ether4 | 3.861 | 7.862 | 42 | 118 |
| switch1 | access-switch | 3.861 | 7.862 | 118 | 43 |
| switch1 | host2 | 3.861 | 7.862 | 42 | 118 |
| switch1 | mgmt | 3.861 | 7.862 | 36 | 30 |
| switch2 | ether1 | 3.862 | 7.862 | 36 | 29 |
| switch2 | ether2 | 3.862 | 7.862 | 9 | 9 |
| switch2 | ether3 | 3.862 | 7.862 | 42 | 120 |
| switch2 | ether4 | 3.862 | 7.862 | 118 | 43 |
| switch2 | access-switch | 3.862 | 7.862 | 42 | 120 |
| switch2 | host2 | 3.862 | 7.862 | 118 | 43 |
| switch2 | mgmt | 3.862 | 7.862 | 36 | 29 |
| access-switch | ether1 | 3.863 | 7.863 | 39 | 29 |
| access-switch | ether2 | 3.863 | 7.863 | 43 | 118 |
| access-switch | ether3 | 3.863 | 7.863 | 120 | 42 |
| access-switch | ether4 | 3.863 | 7.863 | 154 | 154 |
| access-switch | mgmt | 3.863 | 7.863 | 39 | 29 |
| access-switch | uplink | 3.863 | 7.863 | 163 | 160 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.862 | 47.882 | 458 | 315 |
| switch1 | ether2 | 7.862 | 47.882 | 94 | 84 |
| switch1 | ether3 | 7.862 | 47.882 | 655 | 230 |
| switch1 | ether4 | 7.862 | 47.882 | 240 | 646 |
| switch1 | access-switch | 7.862 | 47.882 | 655 | 230 |
| switch1 | bridge | 7.862 | 47.882 | 2 | 0 |
| switch1 | host2 | 7.862 | 47.882 | 240 | 646 |
| switch1 | lo | 7.862 | 47.882 | 2 | 2 |
| switch1 | mgmt | 7.862 | 47.882 | 435 | 295 |
| switch2 | ether1 | 7.862 | 47.868 | 468 | 374 |
| switch2 | ether2 | 7.862 | 47.868 | 89 | 102 |
| switch2 | ether3 | 7.862 | 47.868 | 872 | 1341 |
| switch2 | ether4 | 7.862 | 47.868 | 1326 | 867 |
| switch2 | access-switch | 7.862 | 47.868 | 872 | 1341 |
| switch2 | bridge | 7.862 | 47.868 | 4 | 0 |
| switch2 | host2 | 7.862 | 47.868 | 1326 | 867 |
| switch2 | lo | 7.862 | 47.868 | 1 | 1 |
| switch2 | mgmt | 7.862 | 47.868 | 469 | 373 |
| access-switch | ether1 | 7.863 | 47.868 | 433 | 363 |
| access-switch | ether2 | 7.863 | 47.868 | 270 | 676 |
| access-switch | ether3 | 7.863 | 47.868 | 1341 | 872 |
| access-switch | ether4 | 7.863 | 47.868 | 1482 | 1520 |
| access-switch | lo | 7.863 | 47.868 | 1 | 1 |
| access-switch | mgmt | 7.863 | 47.868 | 434 | 361 |
| access-switch | uplink | 7.863 | 47.868 | 1611 | 1548 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.882 | 50.882 | 26 | 24 |
| switch1 | ether2 | 47.882 | 50.882 | 15 | 18 |
| switch1 | ether3 | 47.882 | 50.882 | 93 | 38 |
| switch1 | ether4 | 47.882 | 50.882 | 37 | 91 |
| switch1 | access-switch | 47.882 | 50.882 | 93 | 38 |
| switch1 | host2 | 47.882 | 50.882 | 37 | 91 |
| switch1 | mgmt | 47.882 | 50.882 | 26 | 24 |
| switch2 | ether1 | 47.868 | 50.868 | 26 | 22 |
| switch2 | ether2 | 47.868 | 50.868 | 18 | 15 |
| switch2 | ether3 | 47.868 | 50.868 | 38 | 97 |
| switch2 | ether4 | 47.868 | 50.868 | 100 | 33 |
| switch2 | access-switch | 47.868 | 50.868 | 38 | 97 |
| switch2 | host2 | 47.868 | 50.868 | 100 | 33 |
| switch2 | lo | 47.868 | 50.868 | 1 | 1 |
| switch2 | mgmt | 47.868 | 50.868 | 28 | 24 |
| access-switch | ether1 | 47.868 | 50.868 | 25 | 23 |
| access-switch | ether2 | 47.868 | 50.868 | 38 | 93 |
| access-switch | ether3 | 47.868 | 50.868 | 96 | 38 |
| access-switch | ether4 | 47.868 | 50.868 | 127 | 118 |
| access-switch | lo | 47.868 | 50.868 | 1 | 1 |
| access-switch | mgmt | 47.868 | 50.868 | 27 | 25 |
| access-switch | uplink | 47.868 | 50.868 | 134 | 131 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 52 samples, 0 unreachable, longest interval 1.00056 s.
- host2 · 52 samples, 0 unreachable, longest interval 1.00101 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.137 | 3.864 | 118 | 42 |
| host2 | eth2 | -0.137 | 3.864 | 41 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.864 | 7.865 | 121 | 43 |
| host2 | eth2 | 3.864 | 7.865 | 44 | 121 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.865 | 47.869 | 720 | 250 |
| host2 | eth2 | 7.865 | 47.869 | 866 | 1324 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 47.869 | 50.870 | 90 | 37 |
| host2 | eth2 | 47.869 | 50.870 | 33 | 99 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.171 | test | primary-reboot started in lab medium-mlag-rstp-access-root |
| -0.569 | state | lab state before the test, try 1: pass |
| -0.538 | access-switch log | script,info networka primary-reboot start |
| -0.515 | switch1 log | script,info networka primary-reboot start |
| -0.480 | switch2 log | script,info networka primary-reboot start |
| -0.470 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.140 | state | All three switches run RSTP. pass |
| -0.140 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.140 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.140 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.140 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.139 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.139 | state | watching host bonds on host1, host2 |
| -0.139 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.138 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.138 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.137 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.137 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a8:a6:03 |
| -0.137 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a8:a6:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.157 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.158 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.158 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.158 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.158 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.125 | quiet window | clean |
| 4.125 | step | Baseline |
| 5.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.162 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.162 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.125 | step | Reboot switch1 |
| 8.221 | reboot | dispatching the reboot to switch1 |
| 8.261 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.261 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 8.261 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.261 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.261 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.261 | switch2 log | bridge,warning "bridge" peer link down |
| 8.263 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.263 | switch1 log | bridge,warning "bridge" peer link down |
| 8.264 | reboot | switch1 command returned: accepted |
| 8.413 | host1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.705 to 2.913 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 27 of 27; lost replies seen at access-switch:eth1 0 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27 |
| 8.421 | host1-via-switch1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, request absent at destination; lost requests seen at access-switch:eth1 28 of 28, access-switch:eth2 0 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28 |
| 8.421 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27 |
| 8.862 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.863 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.865 | host2 eth1 | eligible yes → no; between 10.865 and 11.919 s |
| 13.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.865 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:a8:a6:03 → 00:00:00:00:00:00; between 13.865 and 14.920 s |
| 15.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.160 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.860 | switch2 log | bridge,stp ether2:0  learning |
| 23.861 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.861 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 23.862 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.862 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.862 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.862 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.862 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.865 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.894 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.867 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:a8:a6:03; between 23.866 and 24.916 s |
| 24.880 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.899 | switch1 log | interface,info lo link up |
| 24.899 | switch1 log | interface,info mgmt link up |
| 24.899 | switch1 log | bridge,stp ether2:0  learning |
| 24.899 | switch1 log | bridge,stp ether2:0  forwarding |
| 24.899 | switch1 log | interface,info host2 link up |
| 24.899 | switch1 log | interface,info access-switch link up |
| 24.899 | switch1 log | interface,info access-switch link down |
| 24.899 | switch1 log | interface,info access-switch link up |
| 24.899 | switch1 log | interface,info host2 link down |
| 24.899 | switch1 log | interface,info host2 link up |
| 24.899 | switch1 log | bridge,stp host2:0  becomes Designated |
| 24.899 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.899 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.899 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 24.899 | switch1 log | bridge,stp host2:0  learning |
| 24.899 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 24.899 | switch1 log | bridge,stp host2:0  forwarding |
| 24.899 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 24.899 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 24.899 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 24.899 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 24.899 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.899 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 24.899 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 24.899 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 24.899 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.899 | switch1 log | bridge,stp host2:0  becomes Designated |
| 24.899 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.899 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 24.899 | switch1 log | bridge,stp host2:0  learning |
| 24.899 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 24.899 | switch1 log | bridge,stp host2:0  forwarding |
| 25.055 | switch1 log | script,error collector logging could not find the active management route |
| 25.084 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.164 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.165 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.165 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.165 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.165 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.165 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 25.165 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 25.165 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 25.165 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 25.165 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 25.165 | switch1 log | bridge,stp access-switch:0  learning |
| 25.165 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 25.165 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 25.165 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 25.167 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 25.167 | switch1 log | bridge,stp access-switch:0  forwarding |
| 25.167 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 25.167 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 25.167 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.167 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.817 | recovery | full lab state after reboot of switch1: fail |
| 26.080 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.080 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.085 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.867 | host2 eth1 | eligible no → yes; between 25.867 and 26.924 s |
| 27.086 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.086 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.086 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 27.156 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.157 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.157 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.157 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.157 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.084 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.164 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.164 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.164 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.131 | recovery | full lab state after reboot of switch1: pass |
| 33.162 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.162 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.164 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.164 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.164 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.164 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.164 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.164 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.164 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.131 | step | Reboot recovery |
| 49.164 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.165 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.165 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.165 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.165 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.132 | state | MLAG-state sampling stopped |
| 51.132 | state | host-bond sampling stopped |
| 51.132 | steps | last step ended |
| 51.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.174 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.079 | state | check after the steps: pass |
| 52.079 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 52.079 | state | All three switches run RSTP. pass |
| 52.079 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 52.079 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 52.079 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 52.079 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 52.079 | streams | measurement ended; captures wait for final replies |
| 52.591 | stopped | captures and streams stopped |
| 52.628 | access-switch log | script,info networka primary-reboot end |
| 52.673 | switch1 log | script,info networka primary-reboot end |
| 52.713 | switch2 log | script,info networka primary-reboot end |
| 52.720 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
