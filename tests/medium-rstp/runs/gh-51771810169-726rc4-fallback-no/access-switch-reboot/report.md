# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 142 at one ping every 100 ms | 8.39999 to 8.60803 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 142 at one ping every 100 ms | 8.39299 to 8.60376 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 142 at one ping every 100 ms | 8.39301 to 8.6034 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 147 at one ping every 100 ms | 15.247 to 15.459 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 4 s at +7.29166 s.
- Full lab state was pass at +21.0308 s, against a 60 s limit.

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

- switch1 · 49 samples, 0 unreachable, longest interval 1.00014 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.0002 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.01803 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.844 s; first unreachable sample: access-switch at 8.826 s; traffic back: host1-to-host2 at 16.705 s, host2-to-host1 at 16.706 s, host1-via-switch1-to-host2 at 16.706 s, host1-via-switch2-to-host2 at 23.569 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.175 | 3.825 | 191 | 142 |
| switch1 | ether2 | -0.175 | 3.825 | 27 | 26 |
| switch1 | ether3 | -0.175 | 3.825 | 126 | 49 |
| switch1 | ether4 | -0.175 | 3.825 | 54 | 119 |
| switch1 | access-switch | -0.175 | 3.825 | 126 | 49 |
| switch1 | host2 | -0.175 | 3.825 | 54 | 119 |
| switch1 | lo | -0.175 | 3.825 | 1 | 1 |
| switch1 | mgmt | -0.175 | 3.825 | 193 | 143 |
| switch2 | ether1 | -0.175 | 3.825 | 192 | 143 |
| switch2 | ether2 | -0.175 | 3.825 | 26 | 27 |
| switch2 | ether3 | -0.175 | 3.825 | 49 | 124 |
| switch2 | ether4 | -0.175 | 3.825 | 128 | 45 |
| switch2 | access-switch | -0.175 | 3.825 | 49 | 124 |
| switch2 | host2 | -0.175 | 3.825 | 128 | 45 |
| switch2 | lo | -0.175 | 3.825 | 1 | 1 |
| switch2 | mgmt | -0.175 | 3.825 | 194 | 144 |
| access-switch | ether1 | -0.175 | 3.826 | 182 | 137 |
| access-switch | ether2 | -0.175 | 3.826 | 49 | 125 |
| access-switch | ether3 | -0.175 | 3.826 | 123 | 48 |
| access-switch | ether4 | -0.175 | 3.826 | 163 | 154 |
| access-switch | lo | -0.175 | 3.826 | 1 | 1 |
| access-switch | mgmt | -0.175 | 3.826 | 184 | 138 |
| access-switch | uplink | -0.175 | 3.826 | 172 | 173 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.825 | 7.825 | 34 | 29 |
| switch1 | ether2 | 3.825 | 7.825 | 8 | 8 |
| switch1 | ether3 | 3.825 | 7.825 | 123 | 44 |
| switch1 | ether4 | 3.825 | 7.825 | 43 | 122 |
| switch1 | access-switch | 3.825 | 7.825 | 123 | 44 |
| switch1 | host2 | 3.825 | 7.825 | 43 | 122 |
| switch1 | mgmt | 3.825 | 7.825 | 34 | 29 |
| switch2 | ether1 | 3.825 | 7.826 | 32 | 31 |
| switch2 | ether2 | 3.825 | 7.826 | 8 | 8 |
| switch2 | ether3 | 3.825 | 7.826 | 45 | 123 |
| switch2 | ether4 | 3.825 | 7.826 | 122 | 45 |
| switch2 | access-switch | 3.825 | 7.826 | 45 | 123 |
| switch2 | host2 | 3.825 | 7.826 | 122 | 45 |
| switch2 | mgmt | 3.825 | 7.826 | 32 | 30 |
| access-switch | ether1 | 3.826 | 7.826 | 40 | 28 |
| access-switch | ether2 | 3.826 | 7.826 | 44 | 123 |
| access-switch | ether3 | 3.826 | 7.826 | 123 | 45 |
| access-switch | ether4 | 3.826 | 7.826 | 159 | 159 |
| access-switch | mgmt | 3.826 | 7.826 | 40 | 27 |
| access-switch | uplink | 3.826 | 7.826 | 167 | 168 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.825 | 44.829 | 475 | 383 |
| switch1 | ether2 | 7.825 | 44.829 | 110 | 109 |
| switch1 | ether3 | 7.825 | 44.829 | 809 | 275 |
| switch1 | ether4 | 7.825 | 44.829 | 276 | 820 |
| switch1 | access-switch | 7.825 | 44.829 | 809 | 275 |
| switch1 | host2 | 7.825 | 44.829 | 276 | 820 |
| switch1 | lo | 7.825 | 44.829 | 1 | 1 |
| switch1 | mgmt | 7.825 | 44.829 | 476 | 381 |
| switch2 | ether1 | 7.826 | 44.829 | 456 | 389 |
| switch2 | ether2 | 7.826 | 44.829 | 109 | 110 |
| switch2 | ether3 | 7.826 | 44.829 | 254 | 671 |
| switch2 | ether4 | 7.826 | 44.829 | 674 | 251 |
| switch2 | access-switch | 7.826 | 44.829 | 254 | 671 |
| switch2 | host2 | 7.826 | 44.829 | 674 | 251 |
| switch2 | lo | 7.826 | 44.829 | 1 | 1 |
| switch2 | mgmt | 7.826 | 44.829 | 457 | 388 |
| access-switch | ether1 | 7.826 | 44.873 | 512 | 388 |
| access-switch | ether2 | 7.826 | 44.873 | 265 | 755 |
| access-switch | ether3 | 7.826 | 44.873 | 654 | 243 |
| access-switch | ether4 | 7.826 | 44.873 | 850 | 1079 |
| access-switch | bridge | 7.826 | 44.873 | 4 | 0 |
| access-switch | lo | 7.826 | 44.873 | 2 | 2 |
| access-switch | mgmt | 7.826 | 44.873 | 485 | 367 |
| access-switch | uplink | 7.826 | 44.873 | 919 | 998 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.829 | 47.829 | 26 | 23 |
| switch1 | ether2 | 44.829 | 47.829 | 8 | 8 |
| switch1 | ether3 | 44.829 | 47.829 | 92 | 33 |
| switch1 | ether4 | 44.829 | 47.829 | 33 | 91 |
| switch1 | access-switch | 44.829 | 47.829 | 92 | 33 |
| switch1 | host2 | 44.829 | 47.829 | 33 | 91 |
| switch1 | mgmt | 44.829 | 47.829 | 25 | 22 |
| switch2 | ether1 | 44.829 | 47.830 | 24 | 22 |
| switch2 | ether2 | 44.829 | 47.830 | 8 | 8 |
| switch2 | ether3 | 44.829 | 47.830 | 33 | 91 |
| switch2 | ether4 | 44.829 | 47.830 | 91 | 33 |
| switch2 | access-switch | 44.829 | 47.830 | 33 | 91 |
| switch2 | host2 | 44.829 | 47.830 | 91 | 33 |
| switch2 | mgmt | 44.829 | 47.830 | 24 | 22 |
| access-switch | ether1 | 44.873 | 47.873 | 28 | 21 |
| access-switch | ether2 | 44.873 | 47.873 | 33 | 92 |
| access-switch | ether3 | 44.873 | 47.873 | 91 | 33 |
| access-switch | ether4 | 44.873 | 47.873 | 118 | 118 |
| access-switch | mgmt | 44.873 | 47.873 | 28 | 21 |
| access-switch | uplink | 44.873 | 47.873 | 124 | 125 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.340 | test | access-switch-reboot started in lab medium-mlag-rstp |
| -0.626 | state | lab state before the test, try 1: pass |
| -0.590 | access-switch log | script,info networka access-switch-reboot start |
| -0.554 | switch1 log | script,info networka access-switch-reboot start |
| -0.516 | switch2 log | script,info networka access-switch-reboot start |
| -0.508 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.176 | state | check before the steps: pass |
| -0.176 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.176 | state | All three switches run RSTP. pass |
| -0.176 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.176 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.176 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.176 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.176 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.175 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.175 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.175 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.720 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.720 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.720 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.730 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.730 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.730 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.067 | quiet window | clean |
| 4.068 | step | Baseline |
| 4.731 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.731 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.731 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.731 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.732 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.732 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.068 | step | Reboot the access switch |
| 8.153 | reboot | dispatching the reboot to access-switch |
| 8.187 | reboot | access-switch command returned: accepted |
| 8.305 | host1-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.4 to 8.608 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 81, access-switch:eth2 0 of 81, host2:eth1 0 of 81, host2:eth2 0 of 81 |
| 8.313 | host1-via-switch1-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.393 to 8.603 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 81, access-switch:eth2 0 of 81, host2:eth1 0 of 81, host2:eth2 0 of 81 |
| 8.313 | host2-to-host1 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.393 to 8.604 s, request absent at destination; lost requests seen at access-switch:eth1 49 of 81, access-switch:eth2 0 of 81, host2:eth1 81 of 81, host2:eth2 0 of 81 |
| 8.322 | host1-via-switch2-to-host2 | 147 pings lost at one ping every 100 ms, traffic stopped for 15.247 to 15.459 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 5 of 147, access-switch:eth2 0 of 147, host2:eth1 5 of 147, host2:eth2 0 of 147; lost replies seen at access-switch:eth1 0 of 147, access-switch:eth2 5 of 147, host2:eth1 0 of 147, host2:eth2 5 of 147 |
| 8.731 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.826 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 10.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.731 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.844 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 14.910 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.910 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.910 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.910 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 16.693 | recovery | full lab state after reboot of access-switch: fail |
| 16.733 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.733 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.733 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.733 | access-switch log | bridge,stp uplink:0  becomes Root |
| 16.734 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 16.734 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 16.734 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 16.734 | access-switch log | bridge,stp uplink:0  learning |
| 16.734 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 16.734 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 16.734 | access-switch log | bridge,stp uplink:0  forwarding |
| 16.734 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.734 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.734 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.734 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.735 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.735 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.735 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.735 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.735 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.735 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.735 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.735 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.736 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 16.736 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 16.736 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.796 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.797 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.797 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.797 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.797 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.797 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.797 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.797 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.797 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.797 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 17.329 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.449 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 17.329 | host2-to-host1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.449 s, request absent at destination; lost requests seen at access-switch:eth1 61 of 61, access-switch:eth2 0 of 61, host2:eth1 61 of 61, host2:eth2 0 of 61 |
| 17.329 | host1-via-switch1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 18.731 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.802 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 18.802 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.901 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.901 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 19.732 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 19.732 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 20.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.739 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.799 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 22.799 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 22.799 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.949 | recovery | full lab state after reboot of access-switch: fail |
| 24.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.732 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.732 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.732 | access-switch log | bridge,stp uplink:0  becomes Root |
| 24.732 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 24.732 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 24.732 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.732 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.732 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.732 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.732 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.732 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.732 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.732 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.732 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.184 | recovery | full lab state after reboot of access-switch: pass |
| 30.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.732 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.732 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.732 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.732 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.732 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.738 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.738 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.738 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.733 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.733 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.733 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.733 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.733 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.733 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.733 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.733 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.733 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.734 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.734 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.734 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.734 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.734 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.734 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.184 | step | Reboot recovery |
| 46.734 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.734 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.734 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.185 | state | MLAG-state sampling stopped |
| 48.185 | steps | last step ended |
| 48.734 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.735 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.735 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.136 | state | check after the steps: pass |
| 49.136 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.136 | state | All three switches run RSTP. pass |
| 49.136 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 49.136 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.136 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.136 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.137 | streams | measurement ended; captures wait for final replies |
| 49.647 | stopped | captures and streams stopped |
| 49.674 | access-switch log | script,info networka access-switch-reboot end |
| 49.703 | switch1 log | script,info networka access-switch-reboot end |
| 49.742 | switch2 log | script,info networka access-switch-reboot end |
| 49.750 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
