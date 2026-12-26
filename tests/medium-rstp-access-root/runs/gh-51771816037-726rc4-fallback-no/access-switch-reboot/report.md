# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 134 at one ping every 100 ms | 7.592 to 7.8033 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 134 at one ping every 100 ms | 7.592 to 7.80001 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 134 at one ping every 100 ms | 7.59203 to 7.8035 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 150 at one ping every 100 ms | 15.4959 to 15.704 s | pass |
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

## Reboot of access-switch

Reboot the access switch · pass

- Uptime before dispatch was 55 s. The switch reported 5 s at +8.34184 s.
- Full lab state was pass at +22.0513 s, against a 60 s limit.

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
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.01857 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.890 s; first unreachable sample: access-switch at 8.871 s; traffic back: host1-to-host2 at 15.994 s, host2-to-host1 at 15.994 s, host1-via-switch1-to-host2 at 15.986 s, host1-via-switch2-to-host2 at 23.906 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.131 | 3.869 | 189 | 142 |
| switch1 | ether2 | -0.131 | 3.869 | 29 | 28 |
| switch1 | ether3 | -0.131 | 3.869 | 129 | 51 |
| switch1 | ether4 | -0.131 | 3.869 | 54 | 122 |
| switch1 | access-switch | -0.131 | 3.869 | 129 | 51 |
| switch1 | host2 | -0.131 | 3.869 | 54 | 122 |
| switch1 | lo | -0.131 | 3.869 | 1 | 1 |
| switch1 | mgmt | -0.131 | 3.869 | 191 | 143 |
| switch2 | ether1 | -0.131 | 3.870 | 197 | 143 |
| switch2 | ether2 | -0.131 | 3.870 | 28 | 29 |
| switch2 | ether3 | -0.131 | 3.870 | 50 | 130 |
| switch2 | ether4 | -0.131 | 3.870 | 131 | 46 |
| switch2 | access-switch | -0.131 | 3.870 | 50 | 130 |
| switch2 | host2 | -0.131 | 3.870 | 131 | 46 |
| switch2 | lo | -0.131 | 3.870 | 1 | 1 |
| switch2 | mgmt | -0.131 | 3.870 | 199 | 144 |
| access-switch | ether1 | -0.130 | 3.870 | 197 | 143 |
| access-switch | ether2 | -0.130 | 3.870 | 52 | 130 |
| access-switch | ether3 | -0.130 | 3.870 | 131 | 51 |
| access-switch | ether4 | -0.130 | 3.870 | 168 | 158 |
| access-switch | lo | -0.130 | 3.870 | 1 | 1 |
| access-switch | mgmt | -0.130 | 3.870 | 199 | 144 |
| access-switch | uplink | -0.130 | 3.870 | 183 | 181 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.869 | 7.870 | 35 | 30 |
| switch1 | ether2 | 3.869 | 7.870 | 13 | 13 |
| switch1 | ether3 | 3.869 | 7.870 | 122 | 42 |
| switch1 | ether4 | 3.869 | 7.870 | 43 | 120 |
| switch1 | access-switch | 3.869 | 7.870 | 122 | 42 |
| switch1 | host2 | 3.869 | 7.870 | 43 | 120 |
| switch1 | mgmt | 3.869 | 7.870 | 35 | 29 |
| switch2 | ether1 | 3.870 | 7.870 | 36 | 31 |
| switch2 | ether2 | 3.870 | 7.870 | 13 | 13 |
| switch2 | ether3 | 3.870 | 7.870 | 44 | 122 |
| switch2 | ether4 | 3.870 | 7.870 | 121 | 44 |
| switch2 | access-switch | 3.870 | 7.870 | 44 | 122 |
| switch2 | host2 | 3.870 | 7.870 | 121 | 44 |
| switch2 | mgmt | 3.870 | 7.870 | 36 | 31 |
| access-switch | ether1 | 3.870 | 7.871 | 39 | 29 |
| access-switch | ether2 | 3.870 | 7.871 | 43 | 122 |
| access-switch | ether3 | 3.870 | 7.871 | 122 | 44 |
| access-switch | ether4 | 3.870 | 7.871 | 156 | 157 |
| access-switch | mgmt | 3.870 | 7.871 | 39 | 29 |
| access-switch | uplink | 3.870 | 7.871 | 165 | 166 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.870 | 45.873 | 512 | 391 |
| switch1 | ether2 | 7.870 | 45.873 | 133 | 120 |
| switch1 | ether3 | 7.870 | 45.873 | 845 | 330 |
| switch1 | ether4 | 7.870 | 45.873 | 331 | 868 |
| switch1 | access-switch | 7.870 | 45.873 | 845 | 330 |
| switch1 | host2 | 7.870 | 45.873 | 331 | 868 |
| switch1 | lo | 7.870 | 45.873 | 1 | 1 |
| switch1 | mgmt | 7.870 | 45.873 | 513 | 390 |
| switch2 | ether1 | 7.870 | 45.874 | 505 | 400 |
| switch2 | ether2 | 7.870 | 45.874 | 120 | 133 |
| switch2 | ether3 | 7.870 | 45.874 | 272 | 707 |
| switch2 | ether4 | 7.870 | 45.874 | 698 | 270 |
| switch2 | access-switch | 7.870 | 45.874 | 272 | 707 |
| switch2 | host2 | 7.870 | 45.874 | 698 | 270 |
| switch2 | lo | 7.870 | 45.874 | 1 | 1 |
| switch2 | mgmt | 7.870 | 45.874 | 506 | 398 |
| access-switch | ether1 | 7.871 | 45.931 | 519 | 404 |
| access-switch | ether2 | 7.871 | 45.931 | 313 | 767 |
| access-switch | ether3 | 7.871 | 45.931 | 665 | 252 |
| access-switch | ether4 | 7.871 | 45.931 | 880 | 1065 |
| access-switch | bridge | 7.871 | 45.931 | 6 | 0 |
| access-switch | lo | 7.871 | 45.931 | 2 | 2 |
| access-switch | mgmt | 7.871 | 45.931 | 495 | 387 |
| access-switch | uplink | 7.871 | 45.931 | 978 | 1019 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.873 | 48.874 | 26 | 24 |
| switch1 | ether2 | 45.873 | 48.874 | 8 | 8 |
| switch1 | ether3 | 45.873 | 48.874 | 92 | 34 |
| switch1 | ether4 | 45.873 | 48.874 | 33 | 92 |
| switch1 | access-switch | 45.873 | 48.874 | 92 | 34 |
| switch1 | host2 | 45.873 | 48.874 | 33 | 92 |
| switch1 | mgmt | 45.873 | 48.874 | 26 | 24 |
| switch2 | ether1 | 45.874 | 48.874 | 26 | 23 |
| switch2 | ether2 | 45.874 | 48.874 | 8 | 8 |
| switch2 | ether3 | 45.874 | 48.874 | 34 | 93 |
| switch2 | ether4 | 45.874 | 48.874 | 91 | 34 |
| switch2 | access-switch | 45.874 | 48.874 | 34 | 93 |
| switch2 | host2 | 45.874 | 48.874 | 91 | 34 |
| switch2 | mgmt | 45.874 | 48.874 | 26 | 23 |
| access-switch | ether1 | 45.931 | 48.931 | 26 | 25 |
| access-switch | ether2 | 45.931 | 48.931 | 31 | 90 |
| access-switch | ether3 | 45.931 | 48.931 | 90 | 32 |
| access-switch | ether4 | 45.931 | 48.931 | 116 | 116 |
| access-switch | mgmt | 45.931 | 48.931 | 25 | 24 |
| access-switch | uplink | 45.931 | 48.931 | 121 | 122 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.336 | test | access-switch-reboot started in lab medium-mlag-rstp-access-root |
| -0.586 | state | lab state before the test, try 1: pass |
| -0.552 | access-switch log | script,info networka access-switch-reboot start |
| -0.516 | switch1 log | script,info networka access-switch-reboot start |
| -0.476 | switch2 log | script,info networka access-switch-reboot start |
| -0.468 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.131 | state | check before the steps: pass |
| -0.131 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.131 | state | All three switches run RSTP. pass |
| -0.131 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.131 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.131 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.131 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.131 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.131 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.131 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.130 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.069 | capture | started at access-switch:eth1 |
| -0.069 | capture | started at access-switch:eth2 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host1:via-switch1 |
| -0.068 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.166 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.166 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.166 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.166 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.166 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.168 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.168 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.168 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.168 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.168 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.133 | quiet window | clean |
| 4.133 | step | Baseline |
| 4.168 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.169 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.169 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.169 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.169 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.176 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.176 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.176 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.176 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.176 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.133 | step | Reboot the access switch |
| 8.177 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.178 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.178 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.178 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.178 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.243 | reboot | dispatching the reboot to access-switch |
| 8.276 | reboot | access-switch command returned: accepted |
| 8.394 | host1-via-switch1-to-host2 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.803 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 74, access-switch:eth2 0 of 74, host2:eth1 0 of 74, host2:eth2 0 of 74 |
| 8.402 | host1-to-host2 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.803 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 74, access-switch:eth2 0 of 74, host2:eth1 0 of 74, host2:eth2 0 of 74 |
| 8.402 | host2-to-host1 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.8 s, request absent at destination; lost requests seen at access-switch:eth1 42 of 74, access-switch:eth2 0 of 74, host2:eth1 74 of 74, host2:eth2 0 of 74 |
| 8.410 | host1-via-switch2-to-host2 | 150 pings lost at one ping every 100 ms, traffic stopped for 15.496 to 15.704 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 15 of 150, access-switch:eth2 0 of 150, host2:eth1 15 of 150, host2:eth2 0 of 150; lost replies seen at access-switch:eth1 0 of 150, access-switch:eth2 15 of 150, host2:eth1 0 of 150, host2:eth2 15 of 150 |
| 8.871 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 13.738 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 13.738 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 13.738 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.088 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.088 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 14.088 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.088 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.890 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.246 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.246 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.246 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.246 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 15.246 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.246 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.246 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.246 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.246 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 15.246 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.246 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.246 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.246 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.246 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 15.246 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.246 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.246 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.246 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.246 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 15.247 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.247 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.247 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.247 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 15.248 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.248 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.248 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.248 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 15.248 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.248 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.248 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.248 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.086 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.241 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 16.241 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 16.241 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 16.241 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.241 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 16.241 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 16.241 | access-switch log | bridge,stp uplink:0  learning |
| 16.241 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 16.241 | access-switch log | bridge,stp uplink:0  forwarding |
| 16.241 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 16.241 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.241 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 16.241 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.241 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 16.241 | access-switch log | bridge,stp ether4:0  learning |
| 16.241 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 16.241 | access-switch log | bridge,stp ether4:0  forwarding |
| 16.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.241 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 16.241 | access-switch log | interface,info lo link up |
| 16.241 | access-switch log | interface,info mgmt link up |
| 16.241 | access-switch log | interface,info uplink link up |
| 17.162 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.163 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 17.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.163 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 17.746 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.746 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.754 | host1-via-switch1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.762 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 60 of 60, access-switch:eth2 0 of 60, host2:eth1 60 of 60, host2:eth2 0 of 60 |
| 17.762 | host1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.819 | recovery | full lab state after reboot of access-switch: fail |
| 18.086 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.086 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.086 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.166 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 19.173 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.173 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 22.747 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 22.747 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.084 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.084 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.084 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.084 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.175 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.052 | recovery | full lab state after reboot of access-switch: fail |
| 24.086 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.086 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.086 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 24.086 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_DISCARD |
| 24.087 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.087 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.087 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 24.087 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.087 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.087 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.087 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.087 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.087 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.087 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.087 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 24.087 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.087 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.087 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.087 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.087 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.087 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.088 | access-switch log | bridge,stp uplink:0  discarding |
| 24.088 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 24.088 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.089 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.089 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.089 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 24.089 | access-switch log | bridge,stp uplink:0  learning |
| 24.089 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 24.089 | access-switch log | bridge,stp uplink:0  forwarding |
| 25.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.174 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.173 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.174 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.173 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.174 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.294 | recovery | full lab state after reboot of access-switch: pass |
| 31.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.174 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.175 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.175 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.175 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.175 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.294 | step | Reboot recovery |
| 47.175 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.175 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.175 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.176 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.176 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.176 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.176 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.176 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.176 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.176 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.295 | state | MLAG-state sampling stopped |
| 49.295 | steps | last step ended |
| 50.232 | state | check after the steps: pass |
| 50.232 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.232 | state | All three switches run RSTP. pass |
| 50.232 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 50.232 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.232 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.232 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.232 | streams | measurement ended; captures wait for final replies |
| 50.743 | stopped | captures and streams stopped |
| 50.763 | access-switch log | script,info networka access-switch-reboot end |
| 50.807 | switch1 log | script,info networka access-switch-reboot end |
| 50.843 | switch2 log | script,info networka access-switch-reboot end |
| 50.851 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
