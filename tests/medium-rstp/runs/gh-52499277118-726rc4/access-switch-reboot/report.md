# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 153 at one ping every 100 ms | 9.56802 to 9.77601 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 153 at one ping every 100 ms | 9.56801 to 9.77598 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 153 at one ping every 100 ms | 9.56802 to 9.77599 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 158 at one ping every 100 ms | 16.3318 to 16.5359 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 5 s at +8.39055 s.
- Full lab state was pass at +22.2174 s, against a 60 s limit.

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
- switch1:eth1 · 260 frames (130 from 52:54:00:01:2e:01, 130 from 52:54:00:07:a4:01), most in 10 s: 72, from 11.3153 s (Reboot the access switch), most in 1 s: 24 · pass.
- switch2:eth1 · 260 frames (130 from 52:54:00:01:2e:01, 130 from 52:54:00:07:a4:01), most in 10 s: 71, from 11.3153 s (Reboot the access switch), most in 1 s: 24 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: none; first unreachable sample: none; traffic back: host1-to-host2 at 17.979 s, host2-to-host1 at 17.987 s, host1-via-switch1-to-host2 at 17.987 s, host1-via-switch2-to-host2 at 24.747 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.180 | 3.820 | 200 | 143 |
| switch1 | ether2 | -0.180 | 3.820 | 29 | 28 |
| switch1 | ether3 | -0.180 | 3.820 | 126 | 51 |
| switch1 | ether4 | -0.180 | 3.820 | 54 | 120 |
| switch1 | access-switch | -0.180 | 3.820 | 126 | 51 |
| switch1 | host2 | -0.180 | 3.820 | 54 | 120 |
| switch1 | lo | -0.180 | 3.820 | 1 | 1 |
| switch1 | mgmt | -0.180 | 3.820 | 202 | 144 |
| switch2 | ether1 | -0.180 | 3.820 | 178 | 141 |
| switch2 | ether2 | -0.180 | 3.820 | 28 | 29 |
| switch2 | ether3 | -0.180 | 3.820 | 49 | 124 |
| switch2 | ether4 | -0.180 | 3.820 | 128 | 46 |
| switch2 | access-switch | -0.180 | 3.820 | 49 | 124 |
| switch2 | host2 | -0.180 | 3.820 | 128 | 46 |
| switch2 | lo | -0.180 | 3.820 | 1 | 1 |
| switch2 | mgmt | -0.180 | 3.820 | 180 | 142 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.820 | 7.820 | 34 | 29 |
| switch1 | ether2 | 3.820 | 7.820 | 9 | 9 |
| switch1 | ether3 | 3.820 | 7.820 | 125 | 44 |
| switch1 | ether4 | 3.820 | 7.820 | 44 | 123 |
| switch1 | access-switch | 3.820 | 7.820 | 125 | 44 |
| switch1 | host2 | 3.820 | 7.820 | 44 | 123 |
| switch1 | mgmt | 3.820 | 7.820 | 34 | 29 |
| switch2 | ether1 | 3.820 | 7.820 | 32 | 31 |
| switch2 | ether2 | 3.820 | 7.820 | 9 | 9 |
| switch2 | ether3 | 3.820 | 7.820 | 45 | 124 |
| switch2 | ether4 | 3.820 | 7.820 | 124 | 45 |
| switch2 | access-switch | 3.820 | 7.820 | 45 | 124 |
| switch2 | host2 | 3.820 | 7.820 | 124 | 45 |
| switch2 | mgmt | 3.820 | 7.820 | 32 | 31 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.820 | 45.820 | 486 | 392 |
| switch1 | ether2 | 7.820 | 45.820 | 111 | 112 |
| switch1 | ether3 | 7.820 | 45.820 | 816 | 273 |
| switch1 | ether4 | 7.820 | 45.820 | 275 | 827 |
| switch1 | access-switch | 7.820 | 45.820 | 816 | 273 |
| switch1 | host2 | 7.820 | 45.820 | 275 | 827 |
| switch1 | lo | 7.820 | 45.820 | 1 | 1 |
| switch1 | mgmt | 7.820 | 45.820 | 487 | 390 |
| switch2 | ether1 | 7.820 | 45.820 | 464 | 401 |
| switch2 | ether2 | 7.820 | 45.820 | 112 | 111 |
| switch2 | ether3 | 7.820 | 45.820 | 251 | 666 |
| switch2 | ether4 | 7.820 | 45.820 | 670 | 249 |
| switch2 | access-switch | 7.820 | 45.820 | 251 | 666 |
| switch2 | host2 | 7.820 | 45.820 | 670 | 249 |
| switch2 | lo | 7.820 | 45.820 | 1 | 1 |
| switch2 | mgmt | 7.820 | 45.820 | 466 | 400 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.820 | 48.820 | 26 | 23 |
| switch1 | ether2 | 45.820 | 48.820 | 8 | 8 |
| switch1 | ether3 | 45.820 | 48.820 | 93 | 33 |
| switch1 | ether4 | 45.820 | 48.820 | 33 | 91 |
| switch1 | access-switch | 45.820 | 48.820 | 93 | 33 |
| switch1 | host2 | 45.820 | 48.820 | 33 | 91 |
| switch1 | mgmt | 45.820 | 48.820 | 26 | 23 |
| switch2 | ether1 | 45.820 | 48.820 | 24 | 23 |
| switch2 | ether2 | 45.820 | 48.820 | 8 | 8 |
| switch2 | ether3 | 45.820 | 48.820 | 32 | 90 |
| switch2 | ether4 | 45.820 | 48.820 | 90 | 32 |
| switch2 | access-switch | 45.820 | 48.820 | 32 | 90 |
| switch2 | host2 | 45.820 | 48.820 | 90 | 32 |
| switch2 | mgmt | 45.820 | 48.820 | 24 | 23 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.59101 to 50.9255 s, switch1 -0.551883 to 50.9611 s, switch2 -0.521872 to 50.9962 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.377 | test | access-switch-reboot started in lab medium-mlag-rstp |
| -0.622 | state | lab state before the test, try 1: pass |
| -0.591 | access-switch log | script,info networka access-switch-reboot start |
| -0.552 | switch1 log | script,info networka access-switch-reboot start |
| -0.522 | switch2 log | script,info networka access-switch-reboot start |
| -0.519 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.181 | state | check before the steps: pass |
| -0.181 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.181 | state | All three switches run RSTP. pass |
| -0.181 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.181 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.181 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.181 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.181 | state | watching MLAG state on switch1, switch2 |
| -0.180 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.180 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.069 | capture | started at access-switch:eth1 |
| -0.069 | capture | started at access-switch:eth2 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.068 | capture | started at switch1:eth1 |
| -0.068 | capture | started at switch2:eth1 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.119 | quiet window | clean |
| 4.119 | step | Baseline |
| 6.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.120 | step | Reboot the access switch |
| 8.222 | reboot | dispatching the reboot to access-switch |
| 8.265 | reboot | access-switch command returned: accepted |
| 8.411 | host1-to-host2 | 93 pings lost at one ping every 100 ms, traffic stopped for 9.568 to 9.776 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 93, access-switch:eth2 0 of 93, host2:eth1 0 of 93, host2:eth2 0 of 93 |
| 8.415 | host1-via-switch2-to-host2 | 158 pings lost at one ping every 100 ms, traffic stopped for 16.332 to 16.536 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 5 of 158, access-switch:eth2 0 of 158, host2:eth1 5 of 158, host2:eth2 0 of 158; lost replies seen at access-switch:eth1 0 of 158, access-switch:eth2 5 of 158, host2:eth1 0 of 158, host2:eth2 5 of 158 |
| 8.419 | host1-via-switch1-to-host2 | 93 pings lost at one ping every 100 ms, traffic stopped for 9.568 to 9.776 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 93, access-switch:eth2 0 of 93, host2:eth1 0 of 93, host2:eth2 0 of 93 |
| 8.419 | host2-to-host1 | 93 pings lost at one ping every 100 ms, traffic stopped for 9.568 to 9.776 s, request absent at destination; lost requests seen at access-switch:eth1 62 of 93, access-switch:eth2 0 of 93, host2:eth1 93 of 93, host2:eth2 0 of 93 |
| 10.006 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.127 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.127 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 16.127 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.127 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 17.895 | recovery | full lab state after reboot of access-switch: fail |
| 18.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.005 | access-switch log | bridge,stp uplink:0  becomes Root |
| 18.005 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 18.005 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 18.005 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 18.005 | access-switch log | bridge,stp uplink:0  learning |
| 18.005 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 18.005 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 18.005 | access-switch log | bridge,stp uplink:0  forwarding |
| 18.005 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 18.005 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 18.005 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.006 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.006 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 18.006 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 18.006 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 18.006 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.006 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 18.006 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 18.006 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 18.006 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 18.006 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 18.006 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 18.006 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 18.026 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.027 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.027 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 18.027 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 18.027 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.027 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.027 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.028 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.028 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 18.028 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 18.603 | host1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 18.611 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 60 of 60, access-switch:eth2 0 of 60, host2:eth1 60 of 60, host2:eth2 0 of 60 |
| 18.611 | host1-via-switch1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 20.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.035 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 20.035 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.315 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 20.315 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 21.004 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 21.004 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 22.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.035 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 24.035 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 24.035 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.180 | recovery | full lab state after reboot of access-switch: fail |
| 26.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.005 | access-switch log | bridge,stp uplink:0  becomes Root |
| 26.005 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 26.005 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 26.005 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.006 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.006 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.006 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.006 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 28.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.439 | recovery | full lab state after reboot of access-switch: pass |
| 32.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.006 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.006 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.004 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.004 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.439 | step | Reboot recovery |
| 48.004 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.440 | state | MLAG-state sampling stopped |
| 49.440 | steps | last step ended |
| 50.006 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.006 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.006 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.376 | state | check after the steps: pass |
| 50.376 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.376 | state | All three switches run RSTP. pass |
| 50.376 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.376 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.376 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.376 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.377 | streams | measurement ended; captures wait for final replies |
| 50.887 | stopped | captures and streams stopped |
| 50.926 | access-switch log | script,info networka access-switch-reboot end |
| 50.961 | switch1 log | script,info networka access-switch-reboot end |
| 50.996 | switch2 log | script,info networka access-switch-reboot end |
| 51.006 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
