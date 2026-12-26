# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 150 at one ping every 100 ms | 8.11201 to 8.32375 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 150 at one ping every 100 ms | 8.11202 to 8.32001 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 150 at one ping every 100 ms | 8.112 to 8.32101 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 154 at one ping every 100 ms | 15.912 to 16.12 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 5 s at +8.13821 s.
- Full lab state was pass at +21.9419 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 258 frames (129 from 52:54:00:50:40:01, 129 from 52:54:00:5e:de:01), most in 10 s: 72, from 6.71643 s (Baseline), most in 1 s: 28 · pass.
- switch2:eth1 · 258 frames (129 from 52:54:00:50:40:01, 129 from 52:54:00:5e:de:01), most in 10 s: 72, from 6.71642 s (Baseline), most in 1 s: 28 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00012 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00023 s.
- access-switch · 46 samples, 2 unreachable, longest interval 5.01473 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.838 s; first unreachable sample: access-switch at 8.823 s; traffic back: host1-to-host2 at 24.317 s, host2-to-host1 at 24.333 s, host1-via-switch1-to-host2 at 24.333 s, host1-via-switch2-to-host2 at 24.333 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.179 | 3.821 | 199 | 143 |
| switch1 | ether2 | -0.179 | 3.821 | 25 | 24 |
| switch1 | ether3 | -0.179 | 3.821 | 125 | 49 |
| switch1 | ether4 | -0.179 | 3.821 | 53 | 118 |
| switch1 | access-switch | -0.179 | 3.821 | 125 | 49 |
| switch1 | host2 | -0.179 | 3.821 | 53 | 118 |
| switch1 | lo | -0.179 | 3.821 | 1 | 1 |
| switch1 | mgmt | -0.179 | 3.821 | 201 | 144 |
| switch2 | ether1 | -0.179 | 3.821 | 195 | 144 |
| switch2 | ether2 | -0.179 | 3.821 | 24 | 25 |
| switch2 | ether3 | -0.179 | 3.821 | 50 | 123 |
| switch2 | ether4 | -0.179 | 3.821 | 126 | 44 |
| switch2 | access-switch | -0.179 | 3.821 | 50 | 123 |
| switch2 | host2 | -0.179 | 3.821 | 126 | 44 |
| switch2 | lo | -0.179 | 3.821 | 1 | 1 |
| switch2 | mgmt | -0.179 | 3.821 | 197 | 145 |
| access-switch | ether1 | -0.178 | 3.823 | 192 | 139 |
| access-switch | ether2 | -0.178 | 3.823 | 50 | 127 |
| access-switch | ether3 | -0.178 | 3.823 | 124 | 51 |
| access-switch | ether4 | -0.178 | 3.823 | 164 | 154 |
| access-switch | lo | -0.178 | 3.823 | 1 | 1 |
| access-switch | mgmt | -0.178 | 3.823 | 194 | 140 |
| access-switch | uplink | -0.178 | 3.823 | 174 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.821 | 7.821 | 33 | 29 |
| switch1 | ether2 | 3.821 | 7.821 | 12 | 10 |
| switch1 | ether3 | 3.821 | 7.821 | 125 | 45 |
| switch1 | ether4 | 3.821 | 7.821 | 45 | 123 |
| switch1 | access-switch | 3.821 | 7.821 | 125 | 45 |
| switch1 | host2 | 3.821 | 7.821 | 45 | 123 |
| switch1 | mgmt | 3.821 | 7.821 | 33 | 29 |
| switch2 | ether1 | 3.821 | 7.822 | 32 | 30 |
| switch2 | ether2 | 3.821 | 7.822 | 10 | 12 |
| switch2 | ether3 | 3.821 | 7.822 | 48 | 123 |
| switch2 | ether4 | 3.821 | 7.822 | 123 | 45 |
| switch2 | access-switch | 3.821 | 7.822 | 48 | 123 |
| switch2 | host2 | 3.821 | 7.822 | 123 | 45 |
| switch2 | mgmt | 3.821 | 7.822 | 32 | 30 |
| access-switch | ether1 | 3.823 | 7.823 | 40 | 28 |
| access-switch | ether2 | 3.823 | 7.823 | 45 | 125 |
| access-switch | ether3 | 3.823 | 7.823 | 123 | 48 |
| access-switch | ether4 | 3.823 | 7.823 | 160 | 160 |
| access-switch | mgmt | 3.823 | 7.823 | 40 | 28 |
| access-switch | uplink | 3.823 | 7.823 | 168 | 173 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.821 | 45.825 | 488 | 393 |
| switch1 | ether2 | 7.821 | 45.825 | 113 | 113 |
| switch1 | ether3 | 7.821 | 45.825 | 824 | 275 |
| switch1 | ether4 | 7.821 | 45.825 | 277 | 834 |
| switch1 | access-switch | 7.821 | 45.825 | 824 | 275 |
| switch1 | host2 | 7.821 | 45.825 | 277 | 834 |
| switch1 | lo | 7.821 | 45.825 | 1 | 1 |
| switch1 | mgmt | 7.821 | 45.825 | 489 | 391 |
| switch2 | ether1 | 7.822 | 45.826 | 476 | 394 |
| switch2 | ether2 | 7.822 | 45.826 | 113 | 113 |
| switch2 | ether3 | 7.822 | 45.826 | 258 | 683 |
| switch2 | ether4 | 7.822 | 45.826 | 686 | 255 |
| switch2 | access-switch | 7.822 | 45.826 | 258 | 683 |
| switch2 | host2 | 7.822 | 45.826 | 686 | 255 |
| switch2 | lo | 7.822 | 45.826 | 1 | 1 |
| switch2 | mgmt | 7.822 | 45.826 | 477 | 392 |
| access-switch | ether1 | 7.823 | 46.068 | 510 | 397 |
| access-switch | ether2 | 7.823 | 46.068 | 263 | 756 |
| access-switch | ether3 | 7.823 | 46.068 | 657 | 244 |
| access-switch | ether4 | 7.823 | 46.068 | 850 | 1080 |
| access-switch | bridge | 7.823 | 46.068 | 4 | 0 |
| access-switch | lo | 7.823 | 46.068 | 2 | 2 |
| access-switch | mgmt | 7.823 | 46.068 | 485 | 378 |
| access-switch | uplink | 7.823 | 46.068 | 920 | 1000 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.825 | 48.826 | 24 | 22 |
| switch1 | ether2 | 45.825 | 48.826 | 8 | 8 |
| switch1 | ether3 | 45.825 | 48.826 | 91 | 31 |
| switch1 | ether4 | 45.825 | 48.826 | 32 | 90 |
| switch1 | access-switch | 45.825 | 48.826 | 91 | 31 |
| switch1 | host2 | 45.825 | 48.826 | 32 | 90 |
| switch1 | mgmt | 45.825 | 48.826 | 24 | 22 |
| switch2 | ether1 | 45.826 | 48.826 | 24 | 23 |
| switch2 | ether2 | 45.826 | 48.826 | 8 | 8 |
| switch2 | ether3 | 45.826 | 48.826 | 31 | 89 |
| switch2 | ether4 | 45.826 | 48.826 | 89 | 32 |
| switch2 | access-switch | 45.826 | 48.826 | 31 | 89 |
| switch2 | host2 | 45.826 | 48.826 | 89 | 32 |
| switch2 | mgmt | 45.826 | 48.826 | 24 | 23 |
| access-switch | ether1 | 46.068 | 49.068 | 29 | 21 |
| access-switch | ether2 | 46.068 | 49.068 | 32 | 92 |
| access-switch | ether3 | 46.068 | 49.068 | 90 | 32 |
| access-switch | ether4 | 46.068 | 49.068 | 116 | 116 |
| access-switch | mgmt | 46.068 | 49.068 | 29 | 21 |
| access-switch | uplink | 46.068 | 49.068 | 122 | 124 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.60683 to 50.6286 s, switch1 -0.564057 to 50.6664 s, switch2 -0.530897 to 50.7113 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.383 | test | access-switch-reboot started in lab medium-mlag-rstp |
| -0.635 | state | lab state before the test, try 1: pass |
| -0.607 | access-switch log | script,info networka access-switch-reboot start |
| -0.564 | switch1 log | script,info networka access-switch-reboot start |
| -0.531 | switch2 log | script,info networka access-switch-reboot start |
| -0.527 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.288 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.287 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.287 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.180 | state | check before the steps: pass |
| -0.180 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.180 | state | All three switches run RSTP. pass |
| -0.180 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.180 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.180 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.180 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.180 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.179 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.179 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.178 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.066 | capture | started at access-switch:eth1 |
| -0.066 | capture | started at access-switch:eth2 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.717 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.717 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.717 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.717 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.717 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.717 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.111 | quiet window | clean |
| 4.111 | step | Baseline |
| 5.713 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.713 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.713 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.718 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.718 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.718 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.112 | step | Reboot the access switch |
| 8.205 | reboot | dispatching the reboot to access-switch |
| 8.238 | reboot | access-switch command returned: accepted |
| 8.405 | host1-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.28 to 7.488 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71 |
| 8.421 | host1-via-switch1-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.28 to 7.488 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71 |
| 8.421 | host1-via-switch2-to-host2 | 154 pings lost at one ping every 100 ms, traffic stopped for 15.912 to 16.12 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 4 of 154, access-switch:eth2 0 of 154, host2:eth1 4 of 154, host2:eth2 0 of 154; lost replies seen at access-switch:eth1 0 of 154, access-switch:eth2 4 of 154, host2:eth1 0 of 154, host2:eth2 4 of 154 |
| 8.422 | host2-to-host1 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.28 to 7.489 s, request absent at destination; lost requests seen at access-switch:eth1 40 of 71, access-switch:eth2 0 of 71, host2:eth1 71 of 71, host2:eth2 0 of 71 |
| 8.823 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 9.710 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.718 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.713 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.838 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.700 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.700 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.700 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.700 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.720 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.722 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.722 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 15.722 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.722 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.722 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.722 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 15.722 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.722 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.722 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.722 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.205 | host1-to-host2 | 79 pings lost at one ping every 100 ms, traffic stopped for 8.112 to 8.324 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 79, access-switch:eth2 0 of 79, host2:eth1 0 of 79, host2:eth2 0 of 79 |
| 16.221 | host2-to-host1 | 79 pings lost at one ping every 100 ms, traffic stopped for 8.112 to 8.32 s, request absent at destination; lost requests seen at access-switch:eth1 79 of 79, access-switch:eth2 0 of 79, host2:eth1 79 of 79, host2:eth2 0 of 79 |
| 16.221 | host1-via-switch1-to-host2 | 79 pings lost at one ping every 100 ms, traffic stopped for 8.112 to 8.321 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 79, access-switch:eth2 0 of 79, host2:eth1 0 of 79, host2:eth2 0 of 79 |
| 16.719 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.584 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.609 | recovery | full lab state after reboot of access-switch: fail |
| 17.718 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.228 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.228 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.589 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 18.719 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.719 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 19.719 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.600 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 21.600 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 21.600 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.728 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.619 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.741 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.882 | recovery | full lab state after reboot of access-switch: fail |
| 25.630 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.630 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.630 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 25.630 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 25.630 | switch2 log | bridge,stp access-switch:0  discarding |
| 25.630 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 25.631 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.631 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 25.631 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 25.631 | switch1 log | bridge,stp access-switch:0  discarding |
| 25.631 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 25.631 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.632 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.632 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.632 | access-switch log | bridge,stp uplink:0  becomes Root |
| 25.632 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 25.632 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 25.632 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 25.632 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 25.632 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.632 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.632 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.632 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 25.632 | switch2 log | bridge,stp access-switch:0  learning |
| 25.632 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 25.633 | switch2 log | bridge,stp access-switch:0  forwarding |
| 25.633 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.633 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.633 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 25.633 | switch1 log | bridge,stp access-switch:0  learning |
| 25.633 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 25.634 | switch1 log | bridge,stp access-switch:0  forwarding |
| 25.746 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.746 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.746 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.740 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.740 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.740 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.742 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.742 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.742 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.147 | recovery | full lab state after reboot of access-switch: pass |
| 31.740 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.740 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.740 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.744 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.744 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.744 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.740 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.740 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.740 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.741 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.742 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.742 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.741 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.741 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.741 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.741 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.741 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.741 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.741 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.742 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.742 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.741 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.742 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.742 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.147 | step | Reboot recovery |
| 47.741 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.741 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.741 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.148 | state | MLAG-state sampling stopped |
| 49.149 | steps | last step ended |
| 49.741 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.741 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.741 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.085 | state | check after the steps: pass |
| 50.085 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.085 | state | All three switches run RSTP. pass |
| 50.085 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.085 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.085 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.085 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.086 | streams | measurement ended; captures wait for final replies |
| 50.598 | stopped | captures and streams stopped |
| 50.629 | access-switch log | script,info networka access-switch-reboot end |
| 50.666 | switch1 log | script,info networka access-switch-reboot end |
| 50.711 | switch2 log | script,info networka access-switch-reboot end |
| 50.717 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
