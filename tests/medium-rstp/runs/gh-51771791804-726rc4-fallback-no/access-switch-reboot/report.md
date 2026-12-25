# FAIL — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

- Step Reboot the access switch is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 243 at one ping every 100 ms | 25.168 to 25.376 s | fail |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 243 at one ping every 100 ms | 25.168 to 25.3794 s | fail |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 243 at one ping every 100 ms | 25.1679 to 25.3796 s | fail |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 243 at one ping every 100 ms | 25.168 to 25.376 s | fail |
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

- Uptime before dispatch was 55 s. The switch reported 14 s at +17.3652 s.
- Full lab state was pass at +31.1964 s, against a 60 s limit.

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

- switch1 · 59 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 59 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 47 samples, 4 unreachable, longest interval 5.01888 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 24.850 s; first unreachable sample: access-switch at 8.821 s; traffic back: host1-to-host2 at 33.580 s, host2-to-host1 at 33.580 s, host1-via-switch1-to-host2 at 33.580 s, host1-via-switch2-to-host2 at 33.588 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.181 | 3.819 | 189 | 143 |
| switch1 | ether2 | -0.181 | 3.819 | 27 | 26 |
| switch1 | ether3 | -0.181 | 3.819 | 130 | 50 |
| switch1 | ether4 | -0.181 | 3.819 | 54 | 120 |
| switch1 | access-switch | -0.181 | 3.819 | 130 | 50 |
| switch1 | host2 | -0.181 | 3.819 | 54 | 120 |
| switch1 | lo | -0.181 | 3.819 | 1 | 1 |
| switch1 | mgmt | -0.181 | 3.819 | 191 | 144 |
| switch2 | ether1 | -0.181 | 3.819 | 183 | 137 |
| switch2 | ether2 | -0.181 | 3.819 | 26 | 27 |
| switch2 | ether3 | -0.181 | 3.819 | 49 | 124 |
| switch2 | ether4 | -0.181 | 3.819 | 128 | 45 |
| switch2 | access-switch | -0.181 | 3.819 | 49 | 124 |
| switch2 | host2 | -0.181 | 3.819 | 128 | 45 |
| switch2 | lo | -0.181 | 3.819 | 1 | 1 |
| switch2 | mgmt | -0.181 | 3.819 | 185 | 138 |
| access-switch | ether1 | -0.180 | 3.821 | 199 | 143 |
| access-switch | ether2 | -0.180 | 3.821 | 50 | 130 |
| access-switch | ether3 | -0.180 | 3.821 | 124 | 49 |
| access-switch | ether4 | -0.180 | 3.821 | 164 | 154 |
| access-switch | lo | -0.180 | 3.821 | 1 | 1 |
| access-switch | mgmt | -0.180 | 3.821 | 201 | 144 |
| access-switch | uplink | -0.180 | 3.821 | 174 | 179 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.819 | 7.819 | 33 | 28 |
| switch1 | ether2 | 3.819 | 7.819 | 12 | 11 |
| switch1 | ether3 | 3.819 | 7.819 | 127 | 45 |
| switch1 | ether4 | 3.819 | 7.819 | 45 | 123 |
| switch1 | access-switch | 3.819 | 7.819 | 127 | 45 |
| switch1 | host2 | 3.819 | 7.819 | 45 | 123 |
| switch1 | mgmt | 3.819 | 7.819 | 33 | 28 |
| switch2 | ether1 | 3.819 | 7.820 | 30 | 24 |
| switch2 | ether2 | 3.819 | 7.820 | 11 | 12 |
| switch2 | ether3 | 3.819 | 7.820 | 45 | 124 |
| switch2 | ether4 | 3.819 | 7.820 | 124 | 45 |
| switch2 | access-switch | 3.819 | 7.820 | 45 | 124 |
| switch2 | host2 | 3.819 | 7.820 | 124 | 45 |
| switch2 | mgmt | 3.819 | 7.820 | 30 | 24 |
| access-switch | ether1 | 3.821 | 7.821 | 40 | 28 |
| access-switch | ether2 | 3.821 | 7.821 | 45 | 127 |
| access-switch | ether3 | 3.821 | 7.821 | 124 | 45 |
| access-switch | ether4 | 3.821 | 7.821 | 160 | 161 |
| access-switch | mgmt | 3.821 | 7.821 | 40 | 28 |
| access-switch | uplink | 3.821 | 7.821 | 169 | 172 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.819 | 54.824 | 556 | 459 |
| switch1 | ether2 | 7.819 | 54.824 | 216 | 134 |
| switch1 | ether3 | 7.819 | 54.824 | 905 | 253 |
| switch1 | ether4 | 7.819 | 54.824 | 266 | 918 |
| switch1 | access-switch | 7.819 | 54.824 | 905 | 253 |
| switch1 | host2 | 7.819 | 54.824 | 266 | 918 |
| switch1 | lo | 7.819 | 54.824 | 1 | 1 |
| switch1 | mgmt | 7.819 | 54.824 | 557 | 457 |
| switch2 | ether1 | 7.820 | 54.824 | 537 | 463 |
| switch2 | ether2 | 7.820 | 54.824 | 134 | 216 |
| switch2 | ether3 | 7.820 | 54.824 | 249 | 674 |
| switch2 | ether4 | 7.820 | 54.824 | 686 | 256 |
| switch2 | access-switch | 7.820 | 54.824 | 249 | 674 |
| switch2 | host2 | 7.820 | 54.824 | 686 | 256 |
| switch2 | lo | 7.820 | 54.824 | 1 | 1 |
| switch2 | mgmt | 7.820 | 54.824 | 538 | 461 |
| access-switch | ether1 | 7.821 | 54.893 | 536 | 399 |
| access-switch | ether2 | 7.821 | 54.893 | 234 | 721 |
| access-switch | ether3 | 7.821 | 54.893 | 625 | 227 |
| access-switch | ether4 | 7.821 | 54.893 | 793 | 1034 |
| access-switch | lo | 7.821 | 54.893 | 2 | 2 |
| access-switch | mgmt | 7.821 | 54.893 | 512 | 383 |
| access-switch | uplink | 7.821 | 54.893 | 859 | 948 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 54.824 | 57.824 | 31 | 23 |
| switch1 | ether2 | 54.824 | 57.824 | 8 | 8 |
| switch1 | ether3 | 54.824 | 57.824 | 93 | 33 |
| switch1 | ether4 | 54.824 | 57.824 | 33 | 91 |
| switch1 | access-switch | 54.824 | 57.824 | 93 | 33 |
| switch1 | host2 | 54.824 | 57.824 | 33 | 91 |
| switch1 | mgmt | 54.824 | 57.824 | 31 | 23 |
| switch2 | ether1 | 54.824 | 57.824 | 29 | 21 |
| switch2 | ether2 | 54.824 | 57.824 | 8 | 8 |
| switch2 | ether3 | 54.824 | 57.824 | 33 | 91 |
| switch2 | ether4 | 54.824 | 57.824 | 90 | 33 |
| switch2 | access-switch | 54.824 | 57.824 | 33 | 91 |
| switch2 | host2 | 54.824 | 57.824 | 90 | 33 |
| switch2 | mgmt | 54.824 | 57.824 | 29 | 21 |
| access-switch | ether1 | 54.893 | 57.893 | 28 | 21 |
| access-switch | ether2 | 54.893 | 57.893 | 33 | 91 |
| access-switch | ether3 | 54.893 | 57.893 | 93 | 34 |
| access-switch | ether4 | 54.893 | 57.893 | 119 | 120 |
| access-switch | mgmt | 54.893 | 57.893 | 28 | 21 |
| access-switch | uplink | 54.893 | 57.893 | 126 | 125 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.398 | test | access-switch-reboot started in lab medium-mlag-rstp |
| -0.642 | state | lab state before the test, try 1: pass |
| -0.606 | access-switch log | script,info networka access-switch-reboot start |
| -0.576 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.576 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.576 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.573 | switch1 log | script,info networka access-switch-reboot start |
| -0.531 | switch2 log | script,info networka access-switch-reboot start |
| -0.529 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.182 | state | check before the steps: pass |
| -0.182 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.182 | state | All three switches run RSTP. pass |
| -0.182 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.182 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.182 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.182 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.182 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.181 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.181 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.180 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.069 | capture | started at access-switch:eth1 |
| -0.069 | capture | started at access-switch:eth2 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.068 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.425 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.426 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.426 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.425 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.425 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.425 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.137 | quiet window | clean |
| 4.137 | step | Baseline |
| 5.425 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.425 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.425 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.425 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.425 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.425 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.137 | step | Reboot the access switch |
| 8.242 | reboot | dispatching the reboot to access-switch |
| 8.285 | reboot | access-switch command returned: accepted |
| 8.412 | host2-to-host1 | 243 pings lost at one ping every 100 ms, traffic stopped for 25.168 to 25.379 s, request absent at destination; lost requests seen at access-switch:eth1 211 of 243, access-switch:eth2 0 of 243, host2:eth1 243 of 243, host2:eth2 0 of 243 |
| 8.412 | host1-to-host2 | 243 pings lost at one ping every 100 ms, traffic stopped for 25.168 to 25.376 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 243, access-switch:eth2 0 of 243, host2:eth1 0 of 243, host2:eth2 0 of 243 |
| 8.412 | host1-via-switch1-to-host2 | 243 pings lost at one ping every 100 ms, traffic stopped for 25.168 to 25.38 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 243, access-switch:eth2 0 of 243, host2:eth1 0 of 243, host2:eth2 0 of 243 |
| 8.420 | host1-via-switch2-to-host2 | 243 pings lost at one ping every 100 ms, traffic stopped for 25.168 to 25.376 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 243, access-switch:eth2 0 of 243, host2:eth1 0 of 243, host2:eth2 0 of 243 |
| 8.821 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 9.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.850 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 24.988 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.988 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 24.988 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.988 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 25.419 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.420 | access-switch log | interface,info lo link up |
| 25.420 | access-switch log | interface,info mgmt link up |
| 25.420 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 25.420 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 25.420 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 25.420 | access-switch log | bridge,stp ether4:0  learning |
| 25.420 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 25.420 | access-switch log | bridge,stp ether4:0  forwarding |
| 25.420 | access-switch log | interface,info uplink link up |
| 25.420 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 25.420 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 25.420 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 25.420 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.420 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.420 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.420 | access-switch log | bridge,stp uplink:0  becomes Root |
| 25.420 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 25.420 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 25.420 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 25.420 | access-switch log | bridge,stp uplink:0  learning |
| 25.420 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 25.420 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 25.420 | access-switch log | bridge,stp uplink:0  forwarding |
| 25.420 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.420 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.420 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 25.420 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.421 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.421 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.421 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 25.421 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.421 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 25.421 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 25.421 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 25.421 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 25.422 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 25.422 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 25.422 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.026 | access-switch log | script,error collector logging could not find the active management route |
| 26.104 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.885 | recovery | full lab state after reboot of access-switch: fail |
| 27.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.105 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 28.105 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.307 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 28.307 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 28.417 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 28.417 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.105 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 31.105 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 31.105 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.426 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.159 | recovery | full lab state after reboot of access-switch: fail |
| 33.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.106 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.108 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.108 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 34.108 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 34.108 | switch2 log | bridge,stp access-switch:0  discarding |
| 34.108 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 34.108 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.108 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 34.108 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 34.109 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.109 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.109 | access-switch log | bridge,stp uplink:0  becomes Root |
| 34.109 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 34.109 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 34.109 | switch1 log | bridge,stp access-switch:0  discarding |
| 34.109 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 34.109 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.109 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 34.109 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 34.109 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.109 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.109 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 34.109 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 34.109 | switch2 log | bridge,stp access-switch:0  learning |
| 34.109 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 34.110 | switch2 log | bridge,stp access-switch:0  forwarding |
| 34.111 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.111 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 34.111 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 34.112 | switch1 log | bridge,stp access-switch:0  learning |
| 34.112 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 34.112 | switch1 log | bridge,stp access-switch:0  forwarding |
| 35.418 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.418 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.418 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.421 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.421 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.421 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.438 | recovery | full lab state after reboot of access-switch: pass |
| 41.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.418 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.418 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.418 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.418 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.419 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.419 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.418 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.419 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.419 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.419 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.419 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.419 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.419 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.419 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.419 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.419 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.419 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.419 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 55.420 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.420 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.420 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 55.438 | step | Reboot recovery |
| 57.420 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.420 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.420 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 58.439 | state | MLAG-state sampling stopped |
| 58.439 | steps | last step ended |
| 59.385 | state | check after the steps: pass |
| 59.385 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 59.385 | state | All three switches run RSTP. pass |
| 59.385 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 59.385 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 59.385 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 59.385 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 59.385 | streams | measurement ended; captures wait for final replies |
| 59.418 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.418 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.418 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 59.899 | stopped | captures and streams stopped |
| 59.932 | access-switch log | script,info networka access-switch-reboot end |
| 59.980 | switch1 log | script,info networka access-switch-reboot end |
| 60.024 | switch2 log | script,info networka access-switch-reboot end |
| 60.028 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
