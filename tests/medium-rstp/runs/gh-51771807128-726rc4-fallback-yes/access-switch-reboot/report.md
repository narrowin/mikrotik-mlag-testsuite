# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 134 at one ping every 100 ms | 7.48802 to 7.69601 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 133 at one ping every 100 ms | 7.48801 to 7.69501 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 133 at one ping every 100 ms | 7.48801 to 7.69601 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 149 at one ping every 100 ms | 15.392 to 15.6 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 5 s at +8.3352 s.
- Full lab state was pass at +22.0769 s, against a 60 s limit.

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

- switch1 · 50 samples, 0 unreachable, longest interval 1.00068 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00011 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.02213 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.791 s; first unreachable sample: access-switch at 8.769 s; traffic back: host1-to-host2 at 15.899 s, host2-to-host1 at 15.907 s, host1-via-switch1-to-host2 at 15.907 s, host1-via-switch2-to-host2 at 23.811 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, access-switch None, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.232 | 3.769 | 189 | 138 |
| switch1 | ether2 | -0.232 | 3.769 | 27 | 26 |
| switch1 | ether3 | -0.232 | 3.769 | 130 | 50 |
| switch1 | ether4 | -0.232 | 3.769 | 54 | 119 |
| switch1 | access-switch | -0.232 | 3.769 | 130 | 50 |
| switch1 | host2 | -0.232 | 3.769 | 54 | 119 |
| switch1 | lo | -0.232 | 3.769 | 1 | 1 |
| switch1 | mgmt | -0.232 | 3.769 | 191 | 139 |
| switch2 | ether1 | -0.232 | 3.768 | 202 | 146 |
| switch2 | ether2 | -0.232 | 3.768 | 26 | 27 |
| switch2 | ether3 | -0.232 | 3.768 | 49 | 124 |
| switch2 | ether4 | -0.232 | 3.768 | 128 | 46 |
| switch2 | access-switch | -0.232 | 3.768 | 49 | 124 |
| switch2 | host2 | -0.232 | 3.768 | 128 | 46 |
| switch2 | lo | -0.232 | 3.768 | 1 | 1 |
| switch2 | mgmt | -0.232 | 3.768 | 204 | 147 |
| access-switch | ether1 | -0.232 | 3.768 | 194 | 142 |
| access-switch | ether2 | -0.232 | 3.768 | 50 | 130 |
| access-switch | ether3 | -0.232 | 3.768 | 124 | 49 |
| access-switch | ether4 | -0.232 | 3.768 | 164 | 154 |
| access-switch | lo | -0.232 | 3.768 | 1 | 1 |
| access-switch | mgmt | -0.232 | 3.768 | 196 | 143 |
| access-switch | uplink | -0.232 | 3.768 | 174 | 179 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.769 | 7.769 | 34 | 31 |
| switch1 | ether2 | 3.769 | 7.769 | 11 | 11 |
| switch1 | ether3 | 3.769 | 7.769 | 124 | 43 |
| switch1 | ether4 | 3.769 | 7.769 | 43 | 120 |
| switch1 | access-switch | 3.769 | 7.769 | 124 | 43 |
| switch1 | host2 | 3.769 | 7.769 | 43 | 120 |
| switch1 | mgmt | 3.769 | 7.769 | 34 | 31 |
| switch2 | ether1 | 3.768 | 7.768 | 32 | 31 |
| switch2 | ether2 | 3.768 | 7.768 | 11 | 11 |
| switch2 | ether3 | 3.768 | 7.768 | 44 | 121 |
| switch2 | ether4 | 3.768 | 7.768 | 121 | 44 |
| switch2 | access-switch | 3.768 | 7.768 | 44 | 121 |
| switch2 | host2 | 3.768 | 7.768 | 121 | 44 |
| switch2 | mgmt | 3.768 | 7.768 | 32 | 31 |
| access-switch | ether1 | 3.768 | 7.769 | 37 | 27 |
| access-switch | ether2 | 3.768 | 7.769 | 43 | 124 |
| access-switch | ether3 | 3.768 | 7.769 | 121 | 44 |
| access-switch | ether4 | 3.768 | 7.769 | 156 | 156 |
| access-switch | mgmt | 3.768 | 7.769 | 37 | 26 |
| access-switch | uplink | 3.768 | 7.769 | 164 | 168 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.769 | 45.773 | 495 | 397 |
| switch1 | ether2 | 7.769 | 45.773 | 118 | 112 |
| switch1 | ether3 | 7.769 | 45.773 | 862 | 334 |
| switch1 | ether4 | 7.769 | 45.773 | 334 | 870 |
| switch1 | access-switch | 7.769 | 45.773 | 862 | 334 |
| switch1 | host2 | 7.769 | 45.773 | 334 | 870 |
| switch1 | lo | 7.769 | 45.773 | 1 | 1 |
| switch1 | mgmt | 7.769 | 45.773 | 496 | 395 |
| switch2 | ether1 | 7.768 | 45.772 | 471 | 397 |
| switch2 | ether2 | 7.768 | 45.772 | 112 | 118 |
| switch2 | ether3 | 7.768 | 45.772 | 277 | 701 |
| switch2 | ether4 | 7.768 | 45.772 | 702 | 273 |
| switch2 | access-switch | 7.768 | 45.772 | 277 | 701 |
| switch2 | host2 | 7.768 | 45.772 | 702 | 273 |
| switch2 | lo | 7.768 | 45.772 | 1 | 1 |
| switch2 | mgmt | 7.768 | 45.772 | 473 | 396 |
| access-switch | ether1 | 7.769 | 45.845 | 532 | 403 |
| access-switch | ether2 | 7.769 | 45.845 | 317 | 782 |
| access-switch | ether3 | 7.769 | 45.845 | 660 | 257 |
| access-switch | ether4 | 7.769 | 45.845 | 887 | 1074 |
| access-switch | bridge | 7.769 | 45.845 | 6 | 0 |
| access-switch | lo | 7.769 | 45.845 | 2 | 2 |
| access-switch | mgmt | 7.769 | 45.845 | 507 | 385 |
| access-switch | uplink | 7.769 | 45.845 | 977 | 1039 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.773 | 48.773 | 25 | 22 |
| switch1 | ether2 | 45.773 | 48.773 | 8 | 8 |
| switch1 | ether3 | 45.773 | 48.773 | 92 | 33 |
| switch1 | ether4 | 45.773 | 48.773 | 33 | 91 |
| switch1 | access-switch | 45.773 | 48.773 | 92 | 33 |
| switch1 | host2 | 45.773 | 48.773 | 33 | 91 |
| switch1 | mgmt | 45.773 | 48.773 | 25 | 22 |
| switch2 | ether1 | 45.772 | 48.772 | 24 | 22 |
| switch2 | ether2 | 45.772 | 48.772 | 8 | 8 |
| switch2 | ether3 | 45.772 | 48.772 | 33 | 91 |
| switch2 | ether4 | 45.772 | 48.772 | 91 | 33 |
| switch2 | access-switch | 45.772 | 48.772 | 33 | 91 |
| switch2 | host2 | 45.772 | 48.772 | 91 | 33 |
| switch2 | mgmt | 45.772 | 48.772 | 24 | 22 |
| access-switch | ether1 | 45.845 | 48.845 | 30 | 21 |
| access-switch | ether2 | 45.845 | 48.845 | 32 | 93 |
| access-switch | ether3 | 45.845 | 48.845 | 90 | 33 |
| access-switch | ether4 | 45.845 | 48.845 | 118 | 118 |
| access-switch | mgmt | 45.845 | 48.845 | 30 | 21 |
| access-switch | uplink | 45.845 | 48.845 | 122 | 126 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.425 | test | access-switch-reboot started in lab medium-mlag-rstp |
| -0.689 | state | lab state before the test, try 1: pass |
| -0.648 | access-switch log | script,info networka access-switch-reboot start |
| -0.624 | switch1 log | script,info networka access-switch-reboot start |
| -0.584 | switch2 log | script,info networka access-switch-reboot start |
| -0.579 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.379 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.379 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.379 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.233 | state | check before the steps: pass |
| -0.233 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.233 | state | All three switches run RSTP. pass |
| -0.233 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.233 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.233 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.233 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.233 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.232 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.232 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.232 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.068 | capture | started at access-switch:eth1 |
| -0.068 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.624 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.625 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.625 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.624 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.625 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.625 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.127 | quiet window | clean |
| 4.127 | step | Baseline |
| 5.624 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.625 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.625 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.625 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.625 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.625 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.128 | step | Reboot the access switch |
| 8.222 | reboot | dispatching the reboot to access-switch |
| 8.265 | reboot | access-switch command returned: accepted |
| 8.411 | host1-to-host2 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 73, access-switch:eth2 0 of 73, host2:eth1 0 of 73, host2:eth2 0 of 73 |
| 8.419 | host2-to-host1 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.695 s, request absent at destination; lost requests seen at access-switch:eth1 41 of 73, access-switch:eth2 0 of 73, host2:eth1 73 of 73, host2:eth2 0 of 73 |
| 8.419 | host1-via-switch2-to-host2 | 149 pings lost at one ping every 100 ms, traffic stopped for 15.392 to 15.6 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 16 of 149, access-switch:eth2 0 of 149, host2:eth1 16 of 149, host2:eth2 0 of 149; lost replies seen at access-switch:eth1 0 of 149, access-switch:eth2 16 of 149, host2:eth1 0 of 149, host2:eth2 16 of 149 |
| 8.419 | host1-via-switch1-to-host2 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 73, access-switch:eth2 0 of 73, host2:eth1 0 of 73, host2:eth2 0 of 73 |
| 8.769 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 9.628 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.625 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.625 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.791 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.233 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.233 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.233 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.233 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.624 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.624 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.624 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.624 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.624 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 15.625 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.625 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.625 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.625 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 15.625 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.625 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.625 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.625 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.226 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 16.226 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.226 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.226 | access-switch log | bridge,stp uplink:0  becomes Root |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 16.226 | access-switch log | bridge,stp uplink:0  learning |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 16.226 | access-switch log | bridge,stp uplink:0  forwarding |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 16.226 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 16.226 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.226 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 16.226 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.226 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 16.226 | access-switch log | bridge,stp ether4:0  learning |
| 16.226 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 16.226 | access-switch log | bridge,stp ether4:0  forwarding |
| 16.226 | access-switch log | interface,info lo link up |
| 16.226 | access-switch log | interface,info mgmt link up |
| 16.226 | access-switch log | interface,info uplink link up |
| 16.623 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.623 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.624 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.158 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.158 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.158 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.158 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 17.158 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.158 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.158 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 17.621 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.621 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.621 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.667 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 17.671 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.14 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 60 of 60, access-switch:eth2 0 of 60, host2:eth1 60 of 60, host2:eth2 0 of 60 |
| 17.672 | host1-via-switch1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.14 to 6.343 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.819 | recovery | full lab state after reboot of access-switch: fail |
| 18.157 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 18.285 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.285 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.626 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.626 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 19.627 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.627 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.157 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 23.157 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.157 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.626 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.044 | recovery | full lab state after reboot of access-switch: fail |
| 25.157 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.158 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.158 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 25.158 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 25.158 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.158 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 25.158 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 25.159 | switch1 log | bridge,stp access-switch:0  discarding |
| 25.159 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.159 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.159 | access-switch log | bridge,stp uplink:0  becomes Root |
| 25.159 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 25.159 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 25.159 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 25.159 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 25.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.159 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 25.159 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.160 | switch2 log | bridge,stp access-switch:0  discarding |
| 25.160 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 25.160 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.160 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.160 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 25.160 | switch2 log | bridge,stp access-switch:0  learning |
| 25.160 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 25.160 | switch2 log | bridge,stp access-switch:0  forwarding |
| 25.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.161 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 25.161 | switch1 log | bridge,stp access-switch:0  learning |
| 25.161 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 25.161 | switch1 log | bridge,stp access-switch:0  forwarding |
| 25.622 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.622 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.622 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.626 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.626 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.626 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.622 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.623 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.623 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.299 | recovery | full lab state after reboot of access-switch: pass |
| 31.626 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.626 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.626 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.628 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.628 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.628 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.627 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.627 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.627 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.626 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.627 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.627 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.626 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.627 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.627 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.627 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.627 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.627 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.628 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.628 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.628 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.627 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.627 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.627 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.299 | step | Reboot recovery |
| 47.628 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.628 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.628 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.300 | state | MLAG-state sampling stopped |
| 49.300 | steps | last step ended |
| 49.628 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.628 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.628 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.237 | state | check after the steps: pass |
| 50.237 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.237 | state | All three switches run RSTP. pass |
| 50.237 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.237 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.237 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.237 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.237 | streams | measurement ended; captures wait for final replies |
| 50.748 | stopped | captures and streams stopped |
| 50.785 | access-switch log | script,info networka access-switch-reboot end |
| 50.815 | switch1 log | script,info networka access-switch-reboot end |
| 50.854 | switch2 log | script,info networka access-switch-reboot end |
| 50.859 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
