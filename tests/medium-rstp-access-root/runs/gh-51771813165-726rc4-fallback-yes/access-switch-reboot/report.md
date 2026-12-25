# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 147 at one ping every 100 ms | 15.183 to 15.392 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 147 at one ping every 100 ms | 15.184 to 15.392 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 147 at one ping every 100 ms | 15.184 to 15.392 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 144 at one ping every 100 ms | 14.872 to 16.1456 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 4 s at +7.10951 s.
- Full lab state was pass at +20.9612 s, against a 60 s limit.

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

- switch1 · 49 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.00017 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.01965 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.798 s; first unreachable sample: access-switch at 8.778 s; traffic back: host1-to-host2 at 23.496 s, host2-to-host1 at 23.496 s, host1-via-switch1-to-host2 at 23.504 s, host1-via-switch2-to-host2 at 23.192 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.223 | 3.777 | 194 | 140 |
| switch1 | ether2 | -0.223 | 3.777 | 29 | 28 |
| switch1 | ether3 | -0.223 | 3.777 | 123 | 50 |
| switch1 | ether4 | -0.223 | 3.777 | 54 | 119 |
| switch1 | access-switch | -0.223 | 3.777 | 123 | 50 |
| switch1 | host2 | -0.223 | 3.777 | 54 | 119 |
| switch1 | lo | -0.223 | 3.777 | 1 | 1 |
| switch1 | mgmt | -0.223 | 3.777 | 196 | 141 |
| switch2 | ether1 | -0.223 | 3.778 | 193 | 129 |
| switch2 | ether2 | -0.223 | 3.778 | 26 | 27 |
| switch2 | ether3 | -0.223 | 3.778 | 50 | 126 |
| switch2 | ether4 | -0.223 | 3.778 | 127 | 45 |
| switch2 | access-switch | -0.223 | 3.778 | 50 | 126 |
| switch2 | host2 | -0.223 | 3.778 | 127 | 45 |
| switch2 | lo | -0.223 | 3.778 | 1 | 1 |
| switch2 | mgmt | -0.223 | 3.778 | 195 | 130 |
| access-switch | ether1 | -0.223 | 3.778 | 199 | 143 |
| access-switch | ether2 | -0.223 | 3.778 | 50 | 123 |
| access-switch | ether3 | -0.223 | 3.778 | 127 | 51 |
| access-switch | ether4 | -0.223 | 3.778 | 164 | 154 |
| access-switch | lo | -0.223 | 3.778 | 1 | 1 |
| access-switch | mgmt | -0.223 | 3.778 | 201 | 143 |
| access-switch | uplink | -0.223 | 3.778 | 177 | 174 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.777 | 7.778 | 37 | 28 |
| switch1 | ether2 | 3.777 | 7.778 | 10 | 10 |
| switch1 | ether3 | 3.777 | 7.778 | 119 | 42 |
| switch1 | ether4 | 3.777 | 7.778 | 43 | 119 |
| switch1 | access-switch | 3.777 | 7.778 | 119 | 42 |
| switch1 | host2 | 3.777 | 7.778 | 43 | 119 |
| switch1 | mgmt | 3.777 | 7.778 | 37 | 28 |
| switch2 | ether1 | 3.778 | 7.778 | 36 | 30 |
| switch2 | ether2 | 3.778 | 7.778 | 10 | 10 |
| switch2 | ether3 | 3.778 | 7.778 | 46 | 121 |
| switch2 | ether4 | 3.778 | 7.778 | 119 | 44 |
| switch2 | access-switch | 3.778 | 7.778 | 46 | 121 |
| switch2 | host2 | 3.778 | 7.778 | 119 | 44 |
| switch2 | mgmt | 3.778 | 7.778 | 36 | 30 |
| access-switch | ether1 | 3.778 | 7.778 | 38 | 29 |
| access-switch | ether2 | 3.778 | 7.778 | 42 | 119 |
| access-switch | ether3 | 3.778 | 7.778 | 121 | 46 |
| access-switch | ether4 | 3.778 | 7.778 | 155 | 155 |
| access-switch | mgmt | 3.778 | 7.778 | 38 | 28 |
| access-switch | uplink | 3.778 | 7.778 | 163 | 165 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.778 | 44.781 | 486 | 379 |
| switch1 | ether2 | 7.778 | 44.781 | 119 | 116 |
| switch1 | ether3 | 7.778 | 44.781 | 774 | 258 |
| switch1 | ether4 | 7.778 | 44.781 | 257 | 812 |
| switch1 | access-switch | 7.778 | 44.781 | 774 | 258 |
| switch1 | host2 | 7.778 | 44.781 | 257 | 812 |
| switch1 | lo | 7.778 | 44.781 | 1 | 1 |
| switch1 | mgmt | 7.778 | 44.781 | 487 | 377 |
| switch2 | ether1 | 7.778 | 44.781 | 482 | 386 |
| switch2 | ether2 | 7.778 | 44.781 | 116 | 119 |
| switch2 | ether3 | 7.778 | 44.781 | 252 | 686 |
| switch2 | ether4 | 7.778 | 44.781 | 676 | 246 |
| switch2 | access-switch | 7.778 | 44.781 | 252 | 686 |
| switch2 | host2 | 7.778 | 44.781 | 676 | 246 |
| switch2 | lo | 7.778 | 44.781 | 1 | 1 |
| switch2 | mgmt | 7.778 | 44.781 | 483 | 384 |
| access-switch | ether1 | 7.778 | 44.800 | 514 | 398 |
| access-switch | ether2 | 7.778 | 44.800 | 246 | 720 |
| access-switch | ether3 | 7.778 | 44.800 | 658 | 237 |
| access-switch | ether4 | 7.778 | 44.800 | 824 | 1077 |
| access-switch | bridge | 7.778 | 44.800 | 6 | 0 |
| access-switch | lo | 7.778 | 44.800 | 2 | 2 |
| access-switch | mgmt | 7.778 | 44.800 | 490 | 382 |
| access-switch | uplink | 7.778 | 44.800 | 904 | 957 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.781 | 47.781 | 28 | 24 |
| switch1 | ether2 | 44.781 | 47.781 | 9 | 9 |
| switch1 | ether3 | 44.781 | 47.781 | 91 | 32 |
| switch1 | ether4 | 44.781 | 47.781 | 33 | 91 |
| switch1 | access-switch | 44.781 | 47.781 | 91 | 32 |
| switch1 | host2 | 44.781 | 47.781 | 33 | 91 |
| switch1 | mgmt | 44.781 | 47.781 | 28 | 24 |
| switch2 | ether1 | 44.781 | 47.781 | 28 | 24 |
| switch2 | ether2 | 44.781 | 47.781 | 9 | 9 |
| switch2 | ether3 | 44.781 | 47.781 | 34 | 93 |
| switch2 | ether4 | 44.781 | 47.781 | 92 | 34 |
| switch2 | access-switch | 44.781 | 47.781 | 34 | 93 |
| switch2 | host2 | 44.781 | 47.781 | 92 | 34 |
| switch2 | mgmt | 44.781 | 47.781 | 28 | 24 |
| access-switch | ether1 | 44.800 | 47.800 | 26 | 24 |
| access-switch | ether2 | 44.800 | 47.800 | 32 | 91 |
| access-switch | ether3 | 44.800 | 47.800 | 94 | 35 |
| access-switch | ether4 | 44.800 | 47.800 | 120 | 120 |
| access-switch | mgmt | 44.800 | 47.800 | 26 | 24 |
| access-switch | uplink | 44.800 | 47.800 | 126 | 126 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.354 | test | access-switch-reboot started in lab medium-mlag-rstp-access-root |
| -0.658 | state | lab state before the test, try 1: pass |
| -0.627 | access-switch log | script,info networka access-switch-reboot start |
| -0.588 | switch1 log | script,info networka access-switch-reboot start |
| -0.560 | switch2 log | script,info networka access-switch-reboot start |
| -0.556 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.224 | state | check before the steps: pass |
| -0.224 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.224 | state | All three switches run RSTP. pass |
| -0.224 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.224 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.224 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.224 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.223 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.223 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.223 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.223 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.064 | capture | started at access-switch:eth1 |
| -0.064 | capture | started at access-switch:eth2 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.801 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.802 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.802 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.802 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.802 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.802 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.802 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.802 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.802 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.802 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.045 | quiet window | clean |
| 4.045 | step | Baseline |
| 4.802 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.802 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.802 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.802 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.802 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.803 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.803 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.803 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.803 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.803 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.046 | step | Reboot the access switch |
| 8.132 | reboot | dispatching the reboot to access-switch |
| 8.165 | reboot | access-switch command returned: accepted |
| 8.312 | host2-to-host1 | 147 pings lost at one ping every 100 ms, traffic stopped for 15.184 to 15.392 s, request absent at destination; lost requests seen at access-switch:eth1 98 of 147, access-switch:eth2 0 of 147, host2:eth1 147 of 147, host2:eth2 0 of 147 |
| 8.313 | host1-to-host2 | 147 pings lost at one ping every 100 ms, traffic stopped for 15.183 to 15.392 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 147, access-switch:eth2 0 of 147, host2:eth1 0 of 147, host2:eth2 0 of 147 |
| 8.320 | host1-via-switch1-to-host2 | 147 pings lost at one ping every 100 ms, traffic stopped for 15.184 to 15.392 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 147, access-switch:eth2 0 of 147, host2:eth1 0 of 147, host2:eth2 0 of 147 |
| 8.320 | host1-via-switch2-to-host2 | 144 pings lost at one ping every 100 ms, traffic stopped for 14.872 to 16.146 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 144, access-switch:eth2 0 of 144, host2:eth1 0 of 144, host2:eth2 0 of 144 |
| 8.778 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 12.193 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 12.193 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 12.193 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 12.802 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 12.802 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.802 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.590 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 14.590 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 14.590 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 14.590 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.590 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 14.590 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.590 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 14.590 | access-switch log | bridge,stp ether4:0  learning |
| 14.590 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 14.590 | access-switch log | bridge,stp ether4:0  forwarding |
| 14.590 | access-switch log | interface,info lo link up |
| 14.590 | access-switch log | interface,info mgmt link up |
| 14.590 | access-switch log | interface,info uplink link up |
| 14.798 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 14.802 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.516 | recovery | full lab state after reboot of access-switch: fail |
| 16.802 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.803 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.803 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.802 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.803 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.803 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 22.816 | recovery | full lab state after reboot of access-switch: fail |
| 23.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.504 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.504 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 23.504 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.504 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.504 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.504 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.504 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 23.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.504 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.504 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 23.504 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.504 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.504 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.504 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.504 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 23.504 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.505 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.505 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 23.505 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 23.505 | access-switch log | bridge,stp uplink:0  learning |
| 23.505 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_DISCARD |
| 23.505 | access-switch log | bridge,stp uplink:0  discarding |
| 23.505 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 23.505 | access-switch log | bridge,stp uplink:0  learning |
| 23.505 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 23.505 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.505 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 23.505 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.505 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.505 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.505 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.505 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.506 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.506 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.506 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.506 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.506 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.506 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.506 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.506 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.803 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.803 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.803 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.803 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.803 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.803 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 25.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.504 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.505 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.505 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.505 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.803 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.803 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.193 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.193 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.502 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 27.502 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.093 | recovery | full lab state after reboot of access-switch: pass |
| 29.497 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.497 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.497 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.497 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.497 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.093 | step | Reboot recovery |
| 45.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.504 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.504 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.504 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.504 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.505 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.505 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.094 | state | MLAG-state sampling stopped |
| 48.094 | steps | last step ended |
| 49.037 | state | check after the steps: pass |
| 49.037 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.037 | state | All three switches run RSTP. pass |
| 49.037 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 49.037 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.037 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.037 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.037 | streams | measurement ended; captures wait for final replies |
| 49.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.498 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.498 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.498 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.498 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.549 | stopped | captures and streams stopped |
| 49.575 | access-switch log | script,info networka access-switch-reboot end |
| 49.611 | switch1 log | script,info networka access-switch-reboot end |
| 49.654 | switch2 log | script,info networka access-switch-reboot end |
| 49.657 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
