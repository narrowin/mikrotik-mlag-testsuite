# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 131 at one ping every 100 ms | 7.28003 to 7.49051 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 132 at one ping every 100 ms | 7.28003 to 7.4905 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 131 at one ping every 100 ms | 7.28003 to 7.49041 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 148 at one ping every 100 ms | 15.288 to 15.496 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 5 s at +8.37348 s.
- Full lab state was pass at +22.2045 s, against a 60 s limit.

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
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00016 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00017 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.01952 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.892 s; first unreachable sample: access-switch at 8.872 s; traffic back: host1-to-host2 at 15.687 s, host2-to-host1 at 15.695 s, host1-via-switch1-to-host2 at 15.687 s, host1-via-switch2-to-host2 at 23.711 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.130 | 3.871 | 208 | 148 |
| switch1 | ether2 | -0.130 | 3.871 | 31 | 30 |
| switch1 | ether3 | -0.130 | 3.871 | 127 | 52 |
| switch1 | ether4 | -0.130 | 3.871 | 56 | 124 |
| switch1 | access-switch | -0.130 | 3.871 | 127 | 52 |
| switch1 | host2 | -0.130 | 3.871 | 56 | 124 |
| switch1 | lo | -0.130 | 3.871 | 1 | 1 |
| switch1 | mgmt | -0.130 | 3.871 | 210 | 149 |
| switch2 | ether1 | -0.129 | 3.871 | 201 | 140 |
| switch2 | ether2 | -0.129 | 3.871 | 31 | 31 |
| switch2 | ether3 | -0.129 | 3.871 | 51 | 133 |
| switch2 | ether4 | -0.129 | 3.871 | 133 | 48 |
| switch2 | access-switch | -0.129 | 3.871 | 51 | 133 |
| switch2 | host2 | -0.129 | 3.871 | 133 | 48 |
| switch2 | lo | -0.129 | 3.871 | 1 | 1 |
| switch2 | mgmt | -0.129 | 3.871 | 203 | 141 |
| access-switch | ether1 | -0.129 | 3.872 | 171 | 129 |
| access-switch | ether2 | -0.129 | 3.872 | 50 | 125 |
| access-switch | ether3 | -0.129 | 3.872 | 129 | 49 |
| access-switch | ether4 | -0.129 | 3.872 | 167 | 158 |
| access-switch | lo | -0.129 | 3.872 | 1 | 1 |
| access-switch | mgmt | -0.129 | 3.872 | 173 | 130 |
| access-switch | uplink | -0.129 | 3.872 | 179 | 174 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.871 | 7.871 | 36 | 32 |
| switch1 | ether2 | 3.871 | 7.871 | 12 | 12 |
| switch1 | ether3 | 3.871 | 7.871 | 118 | 44 |
| switch1 | ether4 | 3.871 | 7.871 | 44 | 119 |
| switch1 | access-switch | 3.871 | 7.871 | 118 | 44 |
| switch1 | host2 | 3.871 | 7.871 | 44 | 119 |
| switch1 | mgmt | 3.871 | 7.871 | 36 | 32 |
| switch2 | ether1 | 3.871 | 7.872 | 37 | 32 |
| switch2 | ether2 | 3.871 | 7.872 | 12 | 12 |
| switch2 | ether3 | 3.871 | 7.872 | 43 | 123 |
| switch2 | ether4 | 3.871 | 7.872 | 121 | 44 |
| switch2 | access-switch | 3.871 | 7.872 | 43 | 123 |
| switch2 | host2 | 3.871 | 7.872 | 121 | 44 |
| switch2 | mgmt | 3.871 | 7.872 | 37 | 31 |
| access-switch | ether1 | 3.872 | 7.872 | 40 | 29 |
| access-switch | ether2 | 3.872 | 7.872 | 44 | 118 |
| access-switch | ether3 | 3.872 | 7.872 | 123 | 43 |
| access-switch | ether4 | 3.872 | 7.872 | 155 | 157 |
| access-switch | mgmt | 3.872 | 7.872 | 40 | 28 |
| access-switch | uplink | 3.872 | 7.872 | 167 | 161 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.871 | 45.875 | 504 | 394 |
| switch1 | ether2 | 7.871 | 45.875 | 128 | 117 |
| switch1 | ether3 | 7.871 | 45.875 | 853 | 334 |
| switch1 | ether4 | 7.871 | 45.875 | 335 | 875 |
| switch1 | access-switch | 7.871 | 45.875 | 853 | 334 |
| switch1 | host2 | 7.871 | 45.875 | 335 | 875 |
| switch1 | lo | 7.871 | 45.875 | 1 | 1 |
| switch1 | mgmt | 7.871 | 45.875 | 505 | 392 |
| switch2 | ether1 | 7.872 | 45.875 | 504 | 390 |
| switch2 | ether2 | 7.872 | 45.875 | 117 | 128 |
| switch2 | ether3 | 7.872 | 45.875 | 276 | 712 |
| switch2 | ether4 | 7.872 | 45.875 | 704 | 273 |
| switch2 | access-switch | 7.872 | 45.875 | 276 | 712 |
| switch2 | host2 | 7.872 | 45.875 | 704 | 273 |
| switch2 | lo | 7.872 | 45.875 | 1 | 1 |
| switch2 | mgmt | 7.872 | 45.875 | 505 | 389 |
| access-switch | ether1 | 7.872 | 45.960 | 519 | 401 |
| access-switch | ether2 | 7.872 | 45.960 | 316 | 769 |
| access-switch | ether3 | 7.872 | 45.960 | 665 | 254 |
| access-switch | ether4 | 7.872 | 45.960 | 884 | 1068 |
| access-switch | bridge | 7.872 | 45.960 | 5 | 0 |
| access-switch | lo | 7.872 | 45.960 | 2 | 2 |
| access-switch | mgmt | 7.872 | 45.960 | 495 | 383 |
| access-switch | uplink | 7.872 | 45.960 | 981 | 1023 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.875 | 48.875 | 26 | 23 |
| switch1 | ether2 | 45.875 | 48.875 | 6 | 6 |
| switch1 | ether3 | 45.875 | 48.875 | 90 | 33 |
| switch1 | ether4 | 45.875 | 48.875 | 33 | 89 |
| switch1 | access-switch | 45.875 | 48.875 | 90 | 33 |
| switch1 | host2 | 45.875 | 48.875 | 33 | 89 |
| switch1 | mgmt | 45.875 | 48.875 | 26 | 23 |
| switch2 | ether1 | 45.875 | 48.875 | 26 | 22 |
| switch2 | ether2 | 45.875 | 48.875 | 6 | 6 |
| switch2 | ether3 | 45.875 | 48.875 | 31 | 89 |
| switch2 | ether4 | 45.875 | 48.875 | 88 | 30 |
| switch2 | access-switch | 45.875 | 48.875 | 31 | 89 |
| switch2 | host2 | 45.875 | 48.875 | 88 | 30 |
| switch2 | mgmt | 45.875 | 48.875 | 26 | 22 |
| access-switch | ether1 | 45.960 | 48.960 | 26 | 25 |
| access-switch | ether2 | 45.960 | 48.960 | 32 | 91 |
| access-switch | ether3 | 45.960 | 48.960 | 90 | 32 |
| access-switch | ether4 | 45.960 | 48.960 | 117 | 117 |
| access-switch | mgmt | 45.960 | 48.960 | 25 | 24 |
| access-switch | uplink | 45.960 | 48.960 | 122 | 123 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.373 | test | access-switch-reboot started in lab medium-mlag-rstp-access-root |
| -0.590 | state | lab state before the test, try 1: pass |
| -0.557 | access-switch log | script,info networka access-switch-reboot start |
| -0.524 | switch1 log | script,info networka access-switch-reboot start |
| -0.485 | switch2 log | script,info networka access-switch-reboot start |
| -0.479 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.408 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.407 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.407 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.407 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.407 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.130 | state | All three switches run RSTP. pass |
| -0.130 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.130 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.130 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.130 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.130 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.129 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.067 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.597 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.597 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.597 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.597 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.598 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.599 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.599 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.599 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.599 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.154 | quiet window | clean |
| 4.154 | step | Baseline |
| 5.607 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.608 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.608 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.608 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.608 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.608 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.608 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.608 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.608 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.608 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.154 | step | Reboot the access switch |
| 8.234 | reboot | dispatching the reboot to access-switch |
| 8.277 | reboot | access-switch command returned: accepted |
| 8.407 | host1-via-switch1-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.28 to 7.49 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71 |
| 8.407 | host1-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.28 to 7.491 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71 |
| 8.415 | host2-to-host1 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.28 to 7.49 s, request absent at destination; lost requests seen at access-switch:eth1 40 of 71, access-switch:eth2 0 of 71, host2:eth1 71 of 71, host2:eth2 0 of 71 |
| 8.423 | host1-via-switch2-to-host2 | 148 pings lost at one ping every 100 ms, traffic stopped for 15.288 to 15.496 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 16 of 148, access-switch:eth2 0 of 148, host2:eth1 16 of 148, host2:eth2 0 of 148; lost replies seen at access-switch:eth1 0 of 148, access-switch:eth2 16 of 148, host2:eth1 0 of 148, host2:eth2 16 of 148 |
| 8.872 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 12.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 12.732 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 12.732 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.418 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 13.418 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 13.418 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.737 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.892 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.050 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.050 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.050 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 15.050 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.050 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.050 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.050 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 15.050 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.050 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.050 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.050 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 15.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 15.051 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.051 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.051 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.051 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 15.052 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.052 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.052 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.052 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.052 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.052 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 15.052 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.053 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.734 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.042 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 16.042 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 16.042 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 16.042 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.042 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.042 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 16.042 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 16.042 | access-switch log | bridge,stp uplink:0  learning |
| 16.042 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 16.042 | access-switch log | bridge,stp uplink:0  forwarding |
| 16.042 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 16.042 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.042 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 16.042 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.042 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 16.042 | access-switch log | bridge,stp ether4:0  learning |
| 16.042 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 16.042 | access-switch log | bridge,stp ether4:0  forwarding |
| 16.042 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.042 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 16.042 | access-switch log | interface,info lo link up |
| 16.042 | access-switch log | interface,info mgmt link up |
| 16.042 | access-switch log | interface,info uplink link up |
| 16.971 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.971 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.971 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.971 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.971 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.971 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.971 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 17.411 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.411 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.463 | host2-to-host1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.447 s, request absent at destination; lost requests seen at access-switch:eth1 61 of 61, access-switch:eth2 0 of 61, host2:eth1 61 of 61, host2:eth2 0 of 61 |
| 17.559 | host1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.559 | host1-via-switch1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.740 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.740 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.740 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.883 | recovery | full lab state after reboot of access-switch: fail |
| 17.971 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 18.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.971 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.418 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 22.418 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 22.418 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.748 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 22.748 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 22.748 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.748 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.742 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.742 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.742 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.742 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_DISCARD |
| 23.742 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.742 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.742 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.742 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 23.742 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.742 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.742 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.742 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.742 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 23.742 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.743 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.743 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 23.743 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.743 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 23.743 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.744 | access-switch log | bridge,stp uplink:0  discarding |
| 23.744 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 23.744 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.744 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.744 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 23.744 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 23.744 | access-switch log | bridge,stp uplink:0  learning |
| 23.744 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 23.744 | access-switch log | bridge,stp uplink:0  forwarding |
| 24.159 | recovery | full lab state after reboot of access-switch: fail |
| 24.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.972 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.972 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.972 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.972 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.439 | recovery | full lab state after reboot of access-switch: pass |
| 30.973 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.973 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.972 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.973 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.973 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.974 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.974 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.973 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.973 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.973 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.973 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.974 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.974 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.974 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.974 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.439 | step | Reboot recovery |
| 46.973 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.973 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.973 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.974 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.974 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.974 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.974 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.974 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.974 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.974 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.439 | state | MLAG-state sampling stopped |
| 49.440 | steps | last step ended |
| 50.388 | state | check after the steps: pass |
| 50.388 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.388 | state | All three switches run RSTP. pass |
| 50.388 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 50.388 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.388 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.388 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.388 | streams | measurement ended; captures wait for final replies |
| 50.900 | stopped | captures and streams stopped |
| 50.937 | access-switch log | script,info networka access-switch-reboot end |
| 50.976 | switch1 log | script,info networka access-switch-reboot end |
| 50.976 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.976 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.976 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.976 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.976 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.023 | switch2 log | script,info networka access-switch-reboot end |
| 51.029 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
