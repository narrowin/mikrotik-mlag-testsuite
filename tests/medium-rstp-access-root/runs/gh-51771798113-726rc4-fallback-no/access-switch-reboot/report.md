# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 144 at one ping every 100 ms | 8.31903 to 8.52801 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 144 at one ping every 100 ms | 8.32001 to 8.528 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 144 at one ping every 100 ms | 8.32 to 8.52901 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 147 at one ping every 100 ms | 15.184 to 15.392 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 5 s at +7.34629 s.
- Full lab state was pass at +21.1146 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 49 samples, 0 unreachable, longest interval 1.00016 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.0002 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.01888 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.843 s; first unreachable sample: access-switch at 8.824 s; traffic back: host1-to-host2 at 23.597 s, host2-to-host1 at 23.597 s, host1-via-switch1-to-host2 at 23.605 s, host1-via-switch2-to-host2 at 23.605 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.178 | 3.823 | 196 | 147 |
| switch1 | ether2 | -0.178 | 3.823 | 39 | 38 |
| switch1 | ether3 | -0.178 | 3.823 | 128 | 54 |
| switch1 | ether4 | -0.178 | 3.823 | 59 | 125 |
| switch1 | access-switch | -0.178 | 3.823 | 128 | 54 |
| switch1 | host2 | -0.178 | 3.823 | 59 | 125 |
| switch1 | lo | -0.178 | 3.823 | 1 | 1 |
| switch1 | mgmt | -0.178 | 3.823 | 198 | 145 |
| switch2 | ether1 | -0.177 | 3.823 | 188 | 140 |
| switch2 | ether2 | -0.177 | 3.823 | 36 | 37 |
| switch2 | ether3 | -0.177 | 3.823 | 50 | 133 |
| switch2 | ether4 | -0.177 | 3.823 | 133 | 48 |
| switch2 | access-switch | -0.177 | 3.823 | 50 | 133 |
| switch2 | host2 | -0.177 | 3.823 | 133 | 48 |
| switch2 | lo | -0.177 | 3.823 | 1 | 1 |
| switch2 | mgmt | -0.177 | 3.823 | 190 | 139 |
| access-switch | ether1 | -0.177 | 3.823 | 197 | 135 |
| access-switch | ether2 | -0.177 | 3.823 | 50 | 124 |
| access-switch | ether3 | -0.177 | 3.823 | 127 | 49 |
| access-switch | ether4 | -0.177 | 3.823 | 163 | 154 |
| access-switch | lo | -0.177 | 3.823 | 1 | 1 |
| access-switch | mgmt | -0.177 | 3.823 | 199 | 136 |
| access-switch | uplink | -0.177 | 3.823 | 177 | 173 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.823 | 7.823 | 36 | 30 |
| switch1 | ether2 | 3.823 | 7.823 | 10 | 11 |
| switch1 | ether3 | 3.823 | 7.823 | 121 | 44 |
| switch1 | ether4 | 3.823 | 7.823 | 44 | 122 |
| switch1 | access-switch | 3.823 | 7.823 | 121 | 44 |
| switch1 | host2 | 3.823 | 7.823 | 44 | 122 |
| switch1 | mgmt | 3.823 | 7.823 | 36 | 30 |
| switch2 | ether1 | 3.823 | 7.823 | 36 | 30 |
| switch2 | ether2 | 3.823 | 7.823 | 11 | 10 |
| switch2 | ether3 | 3.823 | 7.823 | 45 | 126 |
| switch2 | ether4 | 3.823 | 7.823 | 124 | 45 |
| switch2 | access-switch | 3.823 | 7.823 | 45 | 126 |
| switch2 | host2 | 3.823 | 7.823 | 124 | 45 |
| switch2 | mgmt | 3.823 | 7.823 | 36 | 29 |
| access-switch | ether1 | 3.823 | 7.824 | 40 | 30 |
| access-switch | ether2 | 3.823 | 7.824 | 44 | 121 |
| access-switch | ether3 | 3.823 | 7.824 | 126 | 45 |
| access-switch | ether4 | 3.823 | 7.824 | 159 | 160 |
| access-switch | mgmt | 3.823 | 7.824 | 40 | 29 |
| access-switch | uplink | 3.823 | 7.824 | 170 | 166 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.823 | 44.827 | 505 | 388 |
| switch1 | ether2 | 7.823 | 44.827 | 117 | 115 |
| switch1 | ether3 | 7.823 | 44.827 | 798 | 266 |
| switch1 | ether4 | 7.823 | 44.827 | 268 | 818 |
| switch1 | access-switch | 7.823 | 44.827 | 798 | 266 |
| switch1 | host2 | 7.823 | 44.827 | 268 | 818 |
| switch1 | lo | 7.823 | 44.827 | 1 | 1 |
| switch1 | mgmt | 7.823 | 44.827 | 505 | 386 |
| switch2 | ether1 | 7.823 | 44.827 | 496 | 384 |
| switch2 | ether2 | 7.823 | 44.827 | 115 | 117 |
| switch2 | ether3 | 7.823 | 44.827 | 251 | 683 |
| switch2 | ether4 | 7.823 | 44.827 | 675 | 249 |
| switch2 | access-switch | 7.823 | 44.827 | 251 | 683 |
| switch2 | host2 | 7.823 | 44.827 | 675 | 249 |
| switch2 | lo | 7.823 | 44.827 | 1 | 1 |
| switch2 | mgmt | 7.823 | 44.827 | 497 | 383 |
| access-switch | ether1 | 7.824 | 44.870 | 492 | 391 |
| access-switch | ether2 | 7.824 | 44.870 | 257 | 744 |
| access-switch | ether3 | 7.824 | 44.870 | 664 | 240 |
| access-switch | ether4 | 7.824 | 44.870 | 844 | 1077 |
| access-switch | bridge | 7.824 | 44.870 | 4 | 0 |
| access-switch | lo | 7.824 | 44.870 | 2 | 2 |
| access-switch | mgmt | 7.824 | 44.870 | 466 | 373 |
| access-switch | uplink | 7.824 | 44.870 | 921 | 984 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.827 | 47.827 | 26 | 22 |
| switch1 | ether2 | 44.827 | 47.827 | 7 | 7 |
| switch1 | ether3 | 44.827 | 47.827 | 89 | 31 |
| switch1 | ether4 | 44.827 | 47.827 | 31 | 89 |
| switch1 | access-switch | 44.827 | 47.827 | 89 | 31 |
| switch1 | host2 | 44.827 | 47.827 | 31 | 89 |
| switch1 | mgmt | 44.827 | 47.827 | 26 | 22 |
| switch2 | ether1 | 44.827 | 47.827 | 26 | 23 |
| switch2 | ether2 | 44.827 | 47.827 | 7 | 7 |
| switch2 | ether3 | 44.827 | 47.827 | 31 | 90 |
| switch2 | ether4 | 44.827 | 47.827 | 89 | 31 |
| switch2 | access-switch | 44.827 | 47.827 | 31 | 90 |
| switch2 | host2 | 44.827 | 47.827 | 89 | 31 |
| switch2 | mgmt | 44.827 | 47.827 | 26 | 23 |
| access-switch | ether1 | 44.870 | 47.870 | 24 | 22 |
| access-switch | ether2 | 44.870 | 47.870 | 31 | 89 |
| access-switch | ether3 | 44.870 | 47.870 | 90 | 31 |
| access-switch | ether4 | 44.870 | 47.870 | 114 | 114 |
| access-switch | mgmt | 44.870 | 47.870 | 24 | 22 |
| access-switch | uplink | 44.870 | 47.870 | 121 | 120 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.374 | test | access-switch-reboot started in lab medium-mlag-rstp-access-root |
| -0.626 | state | lab state before the test, try 1: pass |
| -0.604 | access-switch log | script,info networka access-switch-reboot start |
| -0.573 | switch1 log | script,info networka access-switch-reboot start |
| -0.534 | switch2 log | script,info networka access-switch-reboot start |
| -0.526 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.178 | state | check before the steps: pass |
| -0.178 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.178 | state | All three switches run RSTP. pass |
| -0.178 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.178 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.178 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.178 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.178 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.178 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.177 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.177 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.066 | capture | started at access-switch:eth1 |
| -0.066 | capture | started at access-switch:eth2 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.359 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.359 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.359 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.360 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.360 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.360 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.360 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.360 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.361 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.361 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.092 | quiet window | clean |
| 4.092 | step | Baseline |
| 4.361 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.361 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.361 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.361 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.361 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.359 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.359 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.359 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.360 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.360 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.093 | step | Reboot the access switch |
| 8.170 | reboot | dispatching the reboot to access-switch |
| 8.213 | reboot | access-switch command returned: accepted |
| 8.413 | host1-to-host2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.448 to 6.656 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 63, access-switch:eth2 0 of 63, host2:eth1 0 of 63, host2:eth2 0 of 63 |
| 8.413 | host2-to-host1 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.448 to 6.652 s, request absent at destination; lost requests seen at access-switch:eth1 31 of 63, access-switch:eth2 0 of 63, host2:eth1 63 of 63, host2:eth2 0 of 63 |
| 8.421 | host1-via-switch1-to-host2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.449 to 6.656 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 63, access-switch:eth2 0 of 63, host2:eth1 0 of 63, host2:eth2 0 of 63 |
| 8.421 | host1-via-switch2-to-host2 | 147 pings lost at one ping every 100 ms, traffic stopped for 15.184 to 15.392 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 3 of 147, access-switch:eth2 0 of 147, host2:eth1 3 of 147, host2:eth2 0 of 147; lost replies seen at access-switch:eth1 0 of 147, access-switch:eth2 3 of 147, host2:eth1 0 of 147, host2:eth2 3 of 147 |
| 8.824 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 11.824 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 11.824 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 11.824 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.824 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.079 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 12.079 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 12.079 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.820 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.821 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.843 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 14.923 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.923 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.923 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.923 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 14.923 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.923 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.923 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.923 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.923 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 14.923 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.924 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.924 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.924 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 14.924 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.924 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.924 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.924 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.924 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 14.924 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.924 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.924 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.924 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 14.924 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.924 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.924 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.924 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.924 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.924 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 14.925 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.925 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.277 | host2-to-host1 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.32 to 8.528 s, request absent at destination; lost requests seen at access-switch:eth1 81 of 81, access-switch:eth2 0 of 81, host2:eth1 81 of 81, host2:eth2 0 of 81 |
| 15.278 | host1-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.319 to 8.528 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 81, access-switch:eth2 0 of 81, host2:eth1 0 of 81, host2:eth2 0 of 81 |
| 15.285 | host1-via-switch1-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.32 to 8.529 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 81, access-switch:eth2 0 of 81, host2:eth1 0 of 81, host2:eth2 0 of 81 |
| 15.817 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.775 | recovery | full lab state after reboot of access-switch: fail |
| 16.820 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.820 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.079 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.079 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.820 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.820 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.822 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 18.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.080 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 20.080 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 20.080 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.821 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 20.821 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 20.821 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.821 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.821 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.822 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.822 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.049 | recovery | full lab state after reboot of access-switch: fail |
| 24.821 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.822 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.822 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.822 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 24.822 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_DISCARD |
| 24.822 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.822 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.822 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.822 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 24.822 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.822 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.822 | access-switch log | bridge,stp uplink:0  discarding |
| 24.822 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 24.822 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.822 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.822 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.822 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.823 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.823 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.823 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.823 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 24.823 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.823 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.823 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.823 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.823 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.823 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.823 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.824 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.824 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.824 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 24.824 | access-switch log | bridge,stp uplink:0  learning |
| 24.824 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 24.824 | access-switch log | bridge,stp uplink:0  forwarding |
| 24.824 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.824 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 26.823 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.823 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.823 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.823 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.823 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.821 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.821 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.821 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.822 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.822 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.284 | recovery | full lab state after reboot of access-switch: pass |
| 30.823 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.824 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.824 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.824 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.824 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.824 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.824 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.824 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.824 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.824 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.824 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.824 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.824 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.824 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.824 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.824 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.824 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.825 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.825 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.825 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.825 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.825 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.825 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.284 | step | Reboot recovery |
| 46.825 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.825 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.825 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.285 | state | MLAG-state sampling stopped |
| 48.286 | steps | last step ended |
| 48.825 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.825 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.825 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.233 | state | check after the steps: pass |
| 49.233 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.233 | state | All three switches run RSTP. pass |
| 49.233 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 49.233 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.233 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.233 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.233 | streams | measurement ended; captures wait for final replies |
| 49.748 | stopped | captures and streams stopped |
| 49.775 | access-switch log | script,info networka access-switch-reboot end |
| 49.810 | switch1 log | script,info networka access-switch-reboot end |
| 49.848 | switch2 log | script,info networka access-switch-reboot end |
| 49.857 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
