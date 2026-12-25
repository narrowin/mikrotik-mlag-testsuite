# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 136 at one ping every 100 ms | 7.696 to 7.90401 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 136 at one ping every 100 ms | 7.69602 to 7.90399 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 136 at one ping every 100 ms | 7.696 to 7.90401 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 151 at one ping every 100 ms | 15.6 to 15.808 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 5 s at +8.32591 s.
- Full lab state was pass at +22.164 s, against a 60 s limit.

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

- switch1 · 50 samples, 0 unreachable, longest interval 1.00012 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.01836 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.690 s; first unreachable sample: access-switch at 8.672 s; traffic back: host1-to-host2 at 16.102 s, host2-to-host1 at 16.110 s, host1-via-switch1-to-host2 at 16.102 s, host1-via-switch2-to-host2 at 24.022 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.330 | 3.670 | 178 | 136 |
| switch1 | ether2 | -0.330 | 3.670 | 27 | 26 |
| switch1 | ether3 | -0.330 | 3.670 | 123 | 49 |
| switch1 | ether4 | -0.330 | 3.670 | 53 | 116 |
| switch1 | access-switch | -0.330 | 3.670 | 123 | 49 |
| switch1 | host2 | -0.330 | 3.670 | 53 | 116 |
| switch1 | lo | -0.330 | 3.670 | 1 | 1 |
| switch1 | mgmt | -0.330 | 3.670 | 180 | 137 |
| switch2 | ether1 | -0.330 | 3.670 | 200 | 148 |
| switch2 | ether2 | -0.330 | 3.670 | 26 | 27 |
| switch2 | ether3 | -0.330 | 3.670 | 51 | 121 |
| switch2 | ether4 | -0.330 | 3.670 | 125 | 44 |
| switch2 | access-switch | -0.330 | 3.670 | 51 | 121 |
| switch2 | host2 | -0.330 | 3.670 | 125 | 44 |
| switch2 | lo | -0.330 | 3.670 | 1 | 1 |
| switch2 | mgmt | -0.330 | 3.670 | 202 | 149 |
| access-switch | ether1 | -0.329 | 3.671 | 201 | 139 |
| access-switch | ether2 | -0.329 | 3.671 | 49 | 123 |
| access-switch | ether3 | -0.329 | 3.671 | 121 | 51 |
| access-switch | ether4 | -0.329 | 3.671 | 160 | 150 |
| access-switch | lo | -0.329 | 3.671 | 1 | 1 |
| access-switch | mgmt | -0.329 | 3.671 | 203 | 140 |
| access-switch | uplink | -0.329 | 3.671 | 170 | 174 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.670 | 7.670 | 30 | 26 |
| switch1 | ether2 | 3.670 | 7.670 | 12 | 11 |
| switch1 | ether3 | 3.670 | 7.670 | 122 | 44 |
| switch1 | ether4 | 3.670 | 7.670 | 44 | 120 |
| switch1 | access-switch | 3.670 | 7.670 | 122 | 44 |
| switch1 | host2 | 3.670 | 7.670 | 44 | 120 |
| switch1 | mgmt | 3.670 | 7.670 | 30 | 26 |
| switch2 | ether1 | 3.670 | 7.671 | 32 | 27 |
| switch2 | ether2 | 3.670 | 7.671 | 11 | 12 |
| switch2 | ether3 | 3.670 | 7.671 | 46 | 121 |
| switch2 | ether4 | 3.670 | 7.671 | 121 | 44 |
| switch2 | access-switch | 3.670 | 7.671 | 46 | 121 |
| switch2 | host2 | 3.670 | 7.671 | 121 | 44 |
| switch2 | mgmt | 3.670 | 7.671 | 32 | 27 |
| access-switch | ether1 | 3.671 | 7.672 | 40 | 27 |
| access-switch | ether2 | 3.671 | 7.672 | 44 | 122 |
| access-switch | ether3 | 3.671 | 7.672 | 121 | 46 |
| access-switch | ether4 | 3.671 | 7.672 | 156 | 157 |
| access-switch | mgmt | 3.671 | 7.672 | 40 | 27 |
| access-switch | uplink | 3.671 | 7.672 | 165 | 168 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.670 | 45.674 | 491 | 406 |
| switch1 | ether2 | 7.670 | 45.674 | 114 | 110 |
| switch1 | ether3 | 7.670 | 45.674 | 853 | 326 |
| switch1 | ether4 | 7.670 | 45.674 | 327 | 864 |
| switch1 | access-switch | 7.670 | 45.674 | 853 | 326 |
| switch1 | host2 | 7.670 | 45.674 | 327 | 864 |
| switch1 | lo | 7.670 | 45.674 | 1 | 1 |
| switch1 | mgmt | 7.670 | 45.674 | 492 | 404 |
| switch2 | ether1 | 7.671 | 45.674 | 460 | 389 |
| switch2 | ether2 | 7.671 | 45.674 | 110 | 114 |
| switch2 | ether3 | 7.671 | 45.674 | 271 | 690 |
| switch2 | ether4 | 7.671 | 45.674 | 692 | 268 |
| switch2 | access-switch | 7.671 | 45.674 | 271 | 690 |
| switch2 | host2 | 7.671 | 45.674 | 692 | 268 |
| switch2 | lo | 7.671 | 45.674 | 1 | 1 |
| switch2 | mgmt | 7.671 | 45.674 | 461 | 387 |
| access-switch | ether1 | 7.672 | 45.775 | 532 | 402 |
| access-switch | ether2 | 7.672 | 45.775 | 309 | 774 |
| access-switch | ether3 | 7.672 | 45.775 | 651 | 252 |
| access-switch | ether4 | 7.672 | 45.775 | 876 | 1072 |
| access-switch | bridge | 7.672 | 45.775 | 6 | 0 |
| access-switch | lo | 7.672 | 45.775 | 2 | 2 |
| access-switch | mgmt | 7.672 | 45.775 | 508 | 385 |
| access-switch | uplink | 7.672 | 45.775 | 960 | 1026 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.674 | 48.674 | 26 | 23 |
| switch1 | ether2 | 45.674 | 48.674 | 8 | 8 |
| switch1 | ether3 | 45.674 | 48.674 | 92 | 32 |
| switch1 | ether4 | 45.674 | 48.674 | 31 | 89 |
| switch1 | access-switch | 45.674 | 48.674 | 92 | 32 |
| switch1 | host2 | 45.674 | 48.674 | 31 | 89 |
| switch1 | mgmt | 45.674 | 48.674 | 26 | 23 |
| switch2 | ether1 | 45.674 | 48.674 | 24 | 21 |
| switch2 | ether2 | 45.674 | 48.674 | 8 | 8 |
| switch2 | ether3 | 45.674 | 48.674 | 32 | 91 |
| switch2 | ether4 | 45.674 | 48.674 | 91 | 32 |
| switch2 | access-switch | 45.674 | 48.674 | 32 | 91 |
| switch2 | host2 | 45.674 | 48.674 | 91 | 32 |
| switch2 | mgmt | 45.674 | 48.674 | 24 | 21 |
| access-switch | ether1 | 45.775 | 48.776 | 31 | 23 |
| access-switch | ether2 | 45.775 | 48.776 | 32 | 92 |
| access-switch | ether3 | 45.775 | 48.776 | 89 | 31 |
| access-switch | ether4 | 45.775 | 48.776 | 115 | 115 |
| access-switch | mgmt | 45.775 | 48.776 | 31 | 23 |
| access-switch | uplink | 45.775 | 48.776 | 121 | 123 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.538 | test | access-switch-reboot started in lab medium-mlag-rstp |
| -0.776 | state | lab state before the test, try 1: pass |
| -0.754 | access-switch log | script,info networka access-switch-reboot start |
| -0.723 | switch1 log | script,info networka access-switch-reboot start |
| -0.683 | switch2 log | script,info networka access-switch-reboot start |
| -0.677 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.331 | state | check before the steps: pass |
| -0.331 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.331 | state | All three switches run RSTP. pass |
| -0.331 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.331 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.331 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.331 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.331 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.330 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.330 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.329 | access-switch MLAG | mlag-state —, mlag-active-role — |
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
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.155 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.156 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.156 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.149 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.149 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.149 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.129 | quiet window | clean |
| 4.129 | step | Baseline |
| 4.156 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.156 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.156 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.167 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.167 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.167 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.129 | step | Reboot the access switch |
| 8.177 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.177 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.177 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.226 | reboot | dispatching the reboot to access-switch |
| 8.269 | reboot | access-switch command returned: accepted |
| 8.406 | host1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 75, access-switch:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75 |
| 8.406 | host1-via-switch1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 75, access-switch:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75 |
| 8.414 | host2-to-host1 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination; lost requests seen at access-switch:eth1 44 of 75, access-switch:eth2 0 of 75, host2:eth1 75 of 75, host2:eth2 0 of 75 |
| 8.422 | host1-via-switch2-to-host2 | 151 pings lost at one ping every 100 ms, traffic stopped for 15.6 to 15.808 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 15 of 151, access-switch:eth2 0 of 151, host2:eth1 15 of 151, host2:eth2 0 of 151; lost replies seen at access-switch:eth1 0 of 151, access-switch:eth2 15 of 151, host2:eth1 0 of 151, host2:eth2 15 of 151 |
| 8.672 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 10.178 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.185 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.177 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.690 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.354 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.354 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.354 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.354 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 16.177 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.178 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.178 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.178 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.178 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.178 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.178 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.179 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.179 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.179 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.179 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.179 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.179 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.349 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 16.349 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 16.349 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 16.349 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.349 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 16.349 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.349 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 16.349 | access-switch log | bridge,stp ether4:0  learning |
| 16.349 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 16.349 | access-switch log | bridge,stp ether4:0  forwarding |
| 16.349 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.349 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.349 | access-switch log | bridge,stp uplink:0  becomes Root |
| 16.349 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 16.349 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 16.349 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 16.349 | access-switch log | bridge,stp uplink:0  learning |
| 16.350 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 16.350 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 16.350 | access-switch log | bridge,stp uplink:0  forwarding |
| 16.350 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 16.350 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 16.350 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.350 | access-switch log | interface,info lo link up |
| 16.350 | access-switch log | interface,info mgmt link up |
| 16.350 | access-switch log | interface,info uplink link up |
| 17.177 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.177 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.177 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.227 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.228 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.228 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.228 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 17.228 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.228 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.228 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 17.766 | host1-via-switch1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.447 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 17.766 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.447 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 17.774 | host2-to-host1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 61 of 61, access-switch:eth2 0 of 61, host2:eth1 61 of 61, host2:eth2 0 of 61 |
| 17.789 | recovery | full lab state after reboot of access-switch: fail |
| 18.186 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.226 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 18.226 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.226 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 19.186 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 19.186 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 20.187 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.187 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.228 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 22.228 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 22.228 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.228 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.085 | recovery | full lab state after reboot of access-switch: fail |
| 24.187 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.188 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.188 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.188 | access-switch log | bridge,stp uplink:0  becomes Root |
| 24.188 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 24.188 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 24.188 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.188 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.188 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.188 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.188 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.188 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.188 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.188 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.188 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.189 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.390 | recovery | full lab state after reboot of access-switch: pass |
| 32.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.191 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.191 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.188 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.188 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.189 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.189 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.189 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.390 | step | Reboot recovery |
| 48.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.391 | state | MLAG-state sampling stopped |
| 49.391 | steps | last step ended |
| 50.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.339 | state | check after the steps: pass |
| 50.339 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.339 | state | All three switches run RSTP. pass |
| 50.339 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.339 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.339 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.339 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.339 | streams | measurement ended; captures wait for final replies |
| 50.849 | stopped | captures and streams stopped |
| 50.880 | access-switch log | script,info networka access-switch-reboot end |
| 50.919 | switch1 log | script,info networka access-switch-reboot end |
| 50.964 | switch2 log | script,info networka access-switch-reboot end |
| 50.968 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
