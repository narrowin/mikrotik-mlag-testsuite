# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 149 at one ping every 100 ms | 15.391 to 15.6 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 149 at one ping every 100 ms | 15.392 to 15.599 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 149 at one ping every 100 ms | 15.392 to 15.599 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 149 at one ping every 100 ms | 15.392 to 15.599 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 4 s at +7.12214 s.
- Full lab state was pass at +20.8265 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 256 frames (128 from 52:54:00:8b:2d:01, 128 from 52:54:00:ac:66:01), most in 10 s: 72, from 15.7806 s (Reboot the access switch), most in 1 s: 24 · pass.
- switch2:eth1 · 256 frames (128 from 52:54:00:8b:2d:01, 128 from 52:54:00:ac:66:01), most in 10 s: 72, from 15.7806 s (Reboot the access switch), most in 1 s: 24 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 49 samples, 0 unreachable, longest interval 1.00023 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.00046 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.00983 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.789 s; first unreachable sample: access-switch at 8.779 s; traffic back: host1-to-host2 at 23.704 s, host2-to-host1 at 23.704 s, host1-via-switch1-to-host2 at 23.712 s, host1-via-switch2-to-host2 at 23.712 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.223 | 3.778 | 211 | 146 |
| switch1 | ether2 | -0.223 | 3.778 | 28 | 27 |
| switch1 | ether3 | -0.223 | 3.778 | 127 | 49 |
| switch1 | ether4 | -0.223 | 3.778 | 52 | 122 |
| switch1 | access-switch | -0.223 | 3.778 | 127 | 49 |
| switch1 | host2 | -0.223 | 3.778 | 52 | 122 |
| switch1 | mgmt | -0.223 | 3.778 | 212 | 147 |
| switch2 | ether1 | -0.222 | 3.778 | 205 | 141 |
| switch2 | ether2 | -0.222 | 3.778 | 27 | 28 |
| switch2 | ether3 | -0.222 | 3.778 | 49 | 125 |
| switch2 | ether4 | -0.222 | 3.778 | 127 | 47 |
| switch2 | access-switch | -0.222 | 3.778 | 49 | 125 |
| switch2 | host2 | -0.222 | 3.778 | 127 | 47 |
| switch2 | mgmt | -0.222 | 3.778 | 206 | 142 |
| access-switch | ether1 | -0.222 | 3.778 | 206 | 140 |
| access-switch | ether2 | -0.222 | 3.778 | 51 | 129 |
| access-switch | ether3 | -0.222 | 3.778 | 128 | 49 |
| access-switch | ether4 | -0.222 | 3.778 | 162 | 159 |
| access-switch | mgmt | -0.222 | 3.778 | 207 | 139 |
| access-switch | uplink | -0.222 | 3.778 | 179 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.778 | 7.778 | 25 | 21 |
| switch1 | ether2 | 3.778 | 7.778 | 6 | 6 |
| switch1 | ether3 | 3.778 | 7.778 | 93 | 33 |
| switch1 | ether4 | 3.778 | 7.778 | 32 | 91 |
| switch1 | access-switch | 3.778 | 7.778 | 93 | 33 |
| switch1 | host2 | 3.778 | 7.778 | 43 | 119 |
| switch1 | mgmt | 3.778 | 7.778 | 34 | 28 |
| switch2 | ether1 | 3.778 | 7.778 | 32 | 29 |
| switch2 | ether2 | 3.778 | 7.778 | 9 | 9 |
| switch2 | ether3 | 3.778 | 7.778 | 43 | 121 |
| switch2 | ether4 | 3.778 | 7.778 | 120 | 44 |
| switch2 | access-switch | 3.778 | 7.778 | 43 | 121 |
| switch2 | host2 | 3.778 | 7.778 | 120 | 44 |
| switch2 | mgmt | 3.778 | 7.778 | 32 | 29 |
| access-switch | ether1 | 3.778 | 7.779 | 45 | 34 |
| access-switch | ether2 | 3.778 | 7.779 | 44 | 120 |
| access-switch | ether3 | 3.778 | 7.779 | 121 | 43 |
| access-switch | ether4 | 3.778 | 7.779 | 155 | 157 |
| access-switch | mgmt | 3.778 | 7.779 | 45 | 34 |
| access-switch | uplink | 3.778 | 7.779 | 165 | 163 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.778 | 44.782 | 477 | 381 |
| switch1 | ether2 | 7.778 | 44.782 | 112 | 109 |
| switch1 | ether3 | 7.778 | 44.782 | 807 | 261 |
| switch1 | ether4 | 7.778 | 44.782 | 260 | 837 |
| switch1 | access-switch | 7.778 | 44.782 | 807 | 261 |
| switch1 | host2 | 7.778 | 44.782 | 249 | 809 |
| switch1 | mgmt | 7.778 | 44.782 | 468 | 371 |
| switch2 | ether1 | 7.778 | 44.782 | 446 | 376 |
| switch2 | ether2 | 7.778 | 44.782 | 106 | 109 |
| switch2 | ether3 | 7.778 | 44.782 | 250 | 668 |
| switch2 | ether4 | 7.778 | 44.782 | 666 | 246 |
| switch2 | access-switch | 7.778 | 44.782 | 250 | 668 |
| switch2 | host2 | 7.778 | 44.782 | 666 | 246 |
| switch2 | mgmt | 7.778 | 44.782 | 446 | 373 |
| access-switch | ether1 | 7.779 | 44.791 | 501 | 394 |
| access-switch | ether2 | 7.779 | 44.791 | 236 | 714 |
| access-switch | ether3 | 7.779 | 44.791 | 632 | 232 |
| access-switch | ether4 | 7.779 | 44.791 | 796 | 1073 |
| access-switch | bridge | 7.779 | 44.791 | 7 | 0 |
| access-switch | mgmt | 7.779 | 44.791 | 474 | 377 |
| access-switch | uplink | 7.779 | 44.791 | 868 | 946 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.782 | 47.782 | 25 | 22 |
| switch1 | ether2 | 44.782 | 47.782 | 8 | 8 |
| switch1 | ether3 | 44.782 | 47.782 | 91 | 32 |
| switch1 | ether4 | 44.782 | 47.782 | 32 | 90 |
| switch1 | access-switch | 44.782 | 47.782 | 91 | 32 |
| switch1 | host2 | 44.782 | 47.782 | 32 | 90 |
| switch1 | mgmt | 44.782 | 47.782 | 25 | 22 |
| switch2 | ether1 | 44.782 | 47.782 | 24 | 21 |
| switch2 | ether2 | 44.782 | 47.782 | 8 | 8 |
| switch2 | ether3 | 44.782 | 47.782 | 32 | 90 |
| switch2 | ether4 | 44.782 | 47.782 | 90 | 32 |
| switch2 | access-switch | 44.782 | 47.782 | 32 | 90 |
| switch2 | host2 | 44.782 | 47.782 | 90 | 32 |
| switch2 | mgmt | 44.782 | 47.782 | 24 | 21 |
| access-switch | ether1 | 44.791 | 47.791 | 26 | 24 |
| access-switch | ether2 | 44.791 | 47.791 | 31 | 91 |
| access-switch | ether3 | 44.791 | 47.791 | 89 | 32 |
| access-switch | ether4 | 44.791 | 47.791 | 116 | 116 |
| access-switch | mgmt | 44.791 | 47.791 | 26 | 24 |
| access-switch | uplink | 44.791 | 47.791 | 120 | 123 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.654337 to 49.4033 s, switch1 -0.621467 to 49.4422 s, switch2 -0.583627 to 49.4809 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.383 | test | access-switch-reboot started in lab medium-mlag-rstp |
| -0.694 | state | lab state before the test, try 1: pass |
| -0.654 | access-switch log | script,info networka access-switch-reboot start |
| -0.621 | switch1 log | script,info networka access-switch-reboot start |
| -0.584 | switch2 log | script,info networka access-switch-reboot start |
| -0.577 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.223 | state | check before the steps: pass |
| -0.223 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.223 | state | All three switches run RSTP. pass |
| -0.223 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.223 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.223 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.223 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.223 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.223 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.222 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.222 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.217 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.217 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.217 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.063 | capture | started at access-switch:eth1 |
| -0.063 | capture | started at access-switch:eth2 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:via-switch1 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.781 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.782 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.783 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.783 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.999 | quiet window | clean |
| 3.999 | step | Baseline |
| 5.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.781 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.782 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.782 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.782 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.999 | step | Reboot the access switch |
| 8.082 | reboot | dispatching the reboot to access-switch |
| 8.125 | reboot | access-switch command returned: accepted |
| 8.312 | host2-to-host1 | 149 pings lost at one ping every 100 ms, traffic stopped for 15.392 to 15.599 s, request absent at destination; lost requests seen at access-switch:eth1 99 of 149, access-switch:eth2 0 of 149, host2:eth1 149 of 149, host2:eth2 0 of 149 |
| 8.313 | host1-to-host2 | 149 pings lost at one ping every 100 ms, traffic stopped for 15.391 to 15.6 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 149, access-switch:eth2 0 of 149, host2:eth1 0 of 149, host2:eth2 0 of 149 |
| 8.320 | host1-via-switch1-to-host2 | 149 pings lost at one ping every 100 ms, traffic stopped for 15.392 to 15.599 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 149, access-switch:eth2 0 of 149, host2:eth1 0 of 149, host2:eth2 0 of 149 |
| 8.320 | host1-via-switch2-to-host2 | 149 pings lost at one ping every 100 ms, traffic stopped for 15.392 to 15.599 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 149, access-switch:eth2 0 of 149, host2:eth1 0 of 149, host2:eth2 0 of 149 |
| 8.779 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 9.783 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.782 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.782 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.789 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.101 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.436 | recovery | full lab state after reboot of access-switch: fail |
| 17.102 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.782 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.102 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.782 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.102 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.781 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.693 | recovery | full lab state after reboot of access-switch: fail |
| 23.102 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.102 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.102 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 23.103 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.103 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 23.783 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.783 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.783 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.783 | access-switch log | bridge,stp uplink:0  becomes Root |
| 23.783 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.783 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 23.783 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 23.783 | access-switch log | bridge,stp uplink:0  learning |
| 23.783 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 23.783 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 23.783 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.783 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 23.783 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 23.783 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.785 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.785 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.785 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.785 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.785 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.785 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.785 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.785 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.785 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.785 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.785 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.785 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.783 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.783 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.783 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.102 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.102 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.102 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.102 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.103 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.103 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.103 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.782 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.782 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.782 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.102 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 26.726 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.726 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.783 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.783 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.785 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.785 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.785 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.908 | recovery | full lab state after reboot of access-switch: pass |
| 29.785 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.785 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.785 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.784 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.784 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.784 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.784 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.784 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.784 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.785 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.785 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.785 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.785 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.785 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.785 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.784 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.784 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.784 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.786 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.786 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.786 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.784 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.785 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.785 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.909 | step | Reboot recovery |
| 45.785 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.785 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.785 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.785 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.786 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.786 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.909 | state | MLAG-state sampling stopped |
| 47.910 | steps | last step ended |
| 48.851 | state | check after the steps: pass |
| 48.851 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.851 | state | All three switches run RSTP. pass |
| 48.851 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 48.851 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 48.851 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.851 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.851 | streams | measurement ended; captures wait for final replies |
| 49.367 | stopped | captures and streams stopped |
| 49.403 | access-switch log | script,info networka access-switch-reboot end |
| 49.442 | switch1 log | script,info networka access-switch-reboot end |
| 49.481 | switch2 log | script,info networka access-switch-reboot end |
| 49.486 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
