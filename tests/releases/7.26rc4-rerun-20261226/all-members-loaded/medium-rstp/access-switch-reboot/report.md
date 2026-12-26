# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 136 at one ping every 100 ms | 7.69601 to 7.90405 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 136 at one ping every 100 ms | 7.69698 to 7.90402 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 136 at one ping every 100 ms | 7.69601 to 7.90402 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 5 s at +8.37192 s.
- Full lab state was pass at +22.1727 s, against a 60 s limit.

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
- switch1:eth1 · 260 frames (130 from 52:54:00:5e:92:01, 130 from 52:54:00:7b:07:01), most in 10 s: 70, from 7.20469 s (Baseline), most in 1 s: 30 · pass.
- switch2:eth1 · 260 frames (130 from 52:54:00:5e:92:01, 130 from 52:54:00:7b:07:01), most in 10 s: 70, from 7.2047 s (Baseline), most in 1 s: 30 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00014 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.01762 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.789 s; first unreachable sample: access-switch at 8.771 s; traffic back: host1-to-host2 at 16.105 s, host2-to-host1 at 16.114 s, host1-via-switch1-to-host2 at 16.113 s, host1-via-switch2-to-host2 at 23.601 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.231 | 3.770 | 201 | 145 |
| switch1 | ether2 | -0.231 | 3.770 | 27 | 26 |
| switch1 | ether3 | -0.231 | 3.770 | 126 | 51 |
| switch1 | ether4 | -0.231 | 3.770 | 54 | 120 |
| switch1 | access-switch | -0.231 | 3.770 | 126 | 51 |
| switch1 | host2 | -0.231 | 3.770 | 54 | 120 |
| switch1 | lo | -0.231 | 3.770 | 1 | 1 |
| switch1 | mgmt | -0.231 | 3.770 | 203 | 146 |
| switch2 | ether1 | -0.230 | 3.770 | 192 | 144 |
| switch2 | ether2 | -0.230 | 3.770 | 26 | 27 |
| switch2 | ether3 | -0.230 | 3.770 | 52 | 125 |
| switch2 | ether4 | -0.230 | 3.770 | 128 | 46 |
| switch2 | access-switch | -0.230 | 3.770 | 52 | 125 |
| switch2 | host2 | -0.230 | 3.770 | 128 | 46 |
| switch2 | lo | -0.230 | 3.770 | 1 | 1 |
| switch2 | mgmt | -0.230 | 3.770 | 194 | 145 |
| access-switch | ether1 | -0.230 | 3.771 | 193 | 145 |
| access-switch | ether2 | -0.230 | 3.771 | 51 | 126 |
| access-switch | ether3 | -0.230 | 3.771 | 125 | 52 |
| access-switch | ether4 | -0.230 | 3.771 | 164 | 154 |
| access-switch | lo | -0.230 | 3.771 | 1 | 1 |
| access-switch | mgmt | -0.230 | 3.771 | 195 | 145 |
| access-switch | uplink | -0.230 | 3.771 | 176 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.770 | 7.770 | 34 | 30 |
| switch1 | ether2 | 3.770 | 7.770 | 10 | 12 |
| switch1 | ether3 | 3.770 | 7.770 | 121 | 42 |
| switch1 | ether4 | 3.770 | 7.770 | 43 | 119 |
| switch1 | access-switch | 3.770 | 7.770 | 121 | 42 |
| switch1 | host2 | 3.770 | 7.770 | 43 | 119 |
| switch1 | mgmt | 3.770 | 7.770 | 34 | 30 |
| switch2 | ether1 | 3.770 | 7.770 | 32 | 32 |
| switch2 | ether2 | 3.770 | 7.770 | 12 | 10 |
| switch2 | ether3 | 3.770 | 7.770 | 46 | 121 |
| switch2 | ether4 | 3.770 | 7.770 | 122 | 44 |
| switch2 | access-switch | 3.770 | 7.770 | 46 | 121 |
| switch2 | host2 | 3.770 | 7.770 | 122 | 44 |
| switch2 | mgmt | 3.770 | 7.770 | 32 | 31 |
| access-switch | ether1 | 3.771 | 7.771 | 42 | 31 |
| access-switch | ether2 | 3.771 | 7.771 | 42 | 121 |
| access-switch | ether3 | 3.771 | 7.771 | 121 | 46 |
| access-switch | ether4 | 3.771 | 7.771 | 155 | 157 |
| access-switch | mgmt | 3.771 | 7.771 | 42 | 31 |
| access-switch | uplink | 3.771 | 7.771 | 163 | 167 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.770 | 45.773 | 486 | 398 |
| switch1 | ether2 | 7.770 | 45.773 | 113 | 112 |
| switch1 | ether3 | 7.770 | 45.773 | 855 | 311 |
| switch1 | ether4 | 7.770 | 45.773 | 311 | 865 |
| switch1 | access-switch | 7.770 | 45.773 | 855 | 311 |
| switch1 | host2 | 7.770 | 45.773 | 311 | 865 |
| switch1 | lo | 7.770 | 45.773 | 1 | 1 |
| switch1 | mgmt | 7.770 | 45.773 | 487 | 396 |
| switch2 | ether1 | 7.770 | 45.774 | 462 | 392 |
| switch2 | ether2 | 7.770 | 45.774 | 112 | 113 |
| switch2 | ether3 | 7.770 | 45.774 | 274 | 706 |
| switch2 | ether4 | 7.770 | 45.774 | 708 | 270 |
| switch2 | access-switch | 7.770 | 45.774 | 274 | 706 |
| switch2 | host2 | 7.770 | 45.774 | 708 | 270 |
| switch2 | lo | 7.770 | 45.774 | 1 | 1 |
| switch2 | mgmt | 7.770 | 45.774 | 463 | 391 |
| access-switch | ether1 | 7.771 | 45.860 | 531 | 403 |
| access-switch | ether2 | 7.771 | 45.860 | 291 | 768 |
| access-switch | ether3 | 7.771 | 45.860 | 656 | 252 |
| access-switch | ether4 | 7.771 | 45.860 | 869 | 1066 |
| access-switch | bridge | 7.771 | 45.860 | 6 | 0 |
| access-switch | lo | 7.771 | 45.860 | 2 | 2 |
| access-switch | mgmt | 7.771 | 45.860 | 508 | 385 |
| access-switch | uplink | 7.771 | 45.860 | 947 | 1020 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.773 | 48.774 | 26 | 24 |
| switch1 | ether2 | 45.773 | 48.774 | 7 | 7 |
| switch1 | ether3 | 45.773 | 48.774 | 92 | 32 |
| switch1 | ether4 | 45.773 | 48.774 | 32 | 90 |
| switch1 | access-switch | 45.773 | 48.774 | 92 | 32 |
| switch1 | host2 | 45.773 | 48.774 | 32 | 90 |
| switch1 | mgmt | 45.773 | 48.774 | 26 | 24 |
| switch2 | ether1 | 45.774 | 48.774 | 24 | 23 |
| switch2 | ether2 | 45.774 | 48.774 | 7 | 7 |
| switch2 | ether3 | 45.774 | 48.774 | 32 | 90 |
| switch2 | ether4 | 45.774 | 48.774 | 90 | 32 |
| switch2 | access-switch | 45.774 | 48.774 | 32 | 90 |
| switch2 | host2 | 45.774 | 48.774 | 90 | 32 |
| switch2 | mgmt | 45.774 | 48.774 | 24 | 23 |
| access-switch | ether1 | 45.860 | 48.860 | 28 | 22 |
| access-switch | ether2 | 45.860 | 48.860 | 31 | 91 |
| access-switch | ether3 | 45.860 | 48.860 | 89 | 32 |
| access-switch | ether4 | 45.860 | 48.860 | 116 | 116 |
| access-switch | mgmt | 45.860 | 48.860 | 28 | 22 |
| access-switch | uplink | 45.860 | 48.860 | 120 | 123 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.630376 to 50.8702 s, switch1 -0.584972 to 50.9049 s, switch2 -0.560277 to 50.9401 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.411 | test | access-switch-reboot started in lab medium-mlag-rstp |
| -0.658 | state | lab state before the test, try 1: pass |
| -0.630 | access-switch log | script,info networka access-switch-reboot start |
| -0.585 | switch1 log | script,info networka access-switch-reboot start |
| -0.560 | switch2 log | script,info networka access-switch-reboot start |
| -0.558 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.231 | state | check before the steps: pass |
| -0.231 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.231 | state | All three switches run RSTP. pass |
| -0.231 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.231 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.231 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.231 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.231 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.231 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.230 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.230 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.067 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.205 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.205 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 0.205 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.209 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.210 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.210 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.118 | quiet window | clean |
| 4.119 | step | Baseline |
| 4.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.207 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.207 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.206 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.206 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.119 | step | Reboot the access switch |
| 8.198 | reboot | dispatching the reboot to access-switch |
| 8.205 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.205 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.205 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.241 | reboot | access-switch command returned: accepted |
| 8.409 | host1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 75, access-switch:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75 |
| 8.417 | host1-via-switch2-to-host2 | 147 pings lost at one ping every 100 ms, traffic stopped for 15.184 to 15.392 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 11 of 147, access-switch:eth2 0 of 147, host2:eth1 11 of 147, host2:eth2 0 of 147; lost replies seen at access-switch:eth1 0 of 147, access-switch:eth2 11 of 147, host2:eth1 0 of 147, host2:eth2 11 of 147 |
| 8.417 | host1-via-switch1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 75, access-switch:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75 |
| 8.417 | host2-to-host1 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.697 to 7.904 s, request absent at destination; lost requests seen at access-switch:eth1 43 of 75, access-switch:eth2 0 of 75, host2:eth1 75 of 75, host2:eth2 0 of 75 |
| 8.771 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 10.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.789 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 14.929 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.929 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.930 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.930 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.932 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 15.932 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 15.932 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 15.932 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.932 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 15.932 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.932 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 15.932 | access-switch log | bridge,stp ether4:0  learning |
| 15.932 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 15.932 | access-switch log | bridge,stp ether4:0  forwarding |
| 15.932 | access-switch log | interface,info lo link up |
| 15.932 | access-switch log | interface,info mgmt link up |
| 15.932 | access-switch log | interface,info uplink link up |
| 16.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.206 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.206 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.207 | access-switch log | bridge,stp uplink:0  becomes Root |
| 16.207 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 16.207 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 16.207 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 16.207 | access-switch log | bridge,stp uplink:0  learning |
| 16.207 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 16.207 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 16.207 | access-switch log | bridge,stp uplink:0  forwarding |
| 16.207 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 16.207 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 16.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.208 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.208 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.208 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.208 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.209 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.209 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.209 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.209 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.209 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.209 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.209 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.854 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.854 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.854 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.854 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.854 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.854 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 16.854 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.855 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.855 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.855 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.353 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 17.357 | host1-via-switch1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.244 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 17.361 | host2-to-host1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.449 s, request absent at destination; lost requests seen at access-switch:eth1 61 of 61, access-switch:eth2 0 of 61, host2:eth1 61 of 61, host2:eth2 0 of 61 |
| 17.835 | recovery | full lab state after reboot of access-switch: fail |
| 18.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.256 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.256 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.857 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 18.857 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.206 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 19.206 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 20.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.206 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.857 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 22.857 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 22.857 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.110 | recovery | full lab state after reboot of access-switch: fail |
| 24.207 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.207 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.207 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.207 | access-switch log | bridge,stp uplink:0  becomes Root |
| 24.207 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 24.207 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 24.207 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.207 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.207 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.207 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.207 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.207 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.207 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.207 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.207 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.208 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.208 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.207 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.207 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.207 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.370 | recovery | full lab state after reboot of access-switch: pass |
| 32.210 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.210 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.210 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.208 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.208 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.208 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.208 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.208 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.208 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.207 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.208 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.208 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.208 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.208 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.208 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.208 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.208 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.208 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.208 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.209 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.209 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.208 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.208 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.208 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.371 | step | Reboot recovery |
| 48.209 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.209 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.209 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.371 | state | MLAG-state sampling stopped |
| 49.372 | steps | last step ended |
| 50.204 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.204 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.204 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.319 | state | check after the steps: pass |
| 50.319 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.319 | state | All three switches run RSTP. pass |
| 50.319 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.319 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.319 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.319 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.320 | streams | measurement ended; captures wait for final replies |
| 50.832 | stopped | captures and streams stopped |
| 50.870 | access-switch log | script,info networka access-switch-reboot end |
| 50.905 | switch1 log | script,info networka access-switch-reboot end |
| 50.940 | switch2 log | script,info networka access-switch-reboot end |
| 50.941 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
