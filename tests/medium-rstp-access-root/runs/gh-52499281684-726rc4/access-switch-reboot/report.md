# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 137 at one ping every 100 ms | 7.80001 to 8.008 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 137 at one ping every 100 ms | 7.80001 to 8.00898 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 137 at one ping every 100 ms | 7.80001 to 8.008 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 142 at one ping every 100 ms | 14.664 to 14.872 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 5 s at +7.30701 s.
- Full lab state was pass at +21.0495 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 276 frames (138 from 52:54:00:0e:22:01, 138 from 52:54:00:cc:a1:01), most in 10 s: 70, from 11.9753 s (Reboot the access switch), most in 1 s: 22 · pass.
- switch2:eth1 · 276 frames (138 from 52:54:00:0e:22:01, 138 from 52:54:00:cc:a1:01), most in 10 s: 70, from 11.9753 s (Reboot the access switch), most in 1 s: 22 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 49 samples, 0 unreachable, longest interval 1.0003 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.0005 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: none; first unreachable sample: none; traffic back: host1-to-host2 at 16.108 s, host2-to-host1 at 16.108 s, host1-via-switch1-to-host2 at 16.108 s, host1-via-switch2-to-host2 at 22.980 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.129 | 3.871 | 187 | 137 |
| switch1 | ether2 | -0.129 | 3.871 | 27 | 26 |
| switch1 | ether3 | -0.129 | 3.871 | 127 | 50 |
| switch1 | ether4 | -0.129 | 3.871 | 54 | 121 |
| switch1 | access-switch | -0.129 | 3.871 | 127 | 50 |
| switch1 | host2 | -0.129 | 3.871 | 54 | 121 |
| switch1 | lo | -0.129 | 3.871 | 1 | 1 |
| switch1 | mgmt | -0.129 | 3.871 | 189 | 138 |
| switch2 | ether1 | -0.128 | 3.872 | 199 | 144 |
| switch2 | ether2 | -0.128 | 3.872 | 28 | 29 |
| switch2 | ether3 | -0.128 | 3.872 | 50 | 130 |
| switch2 | ether4 | -0.128 | 3.872 | 130 | 46 |
| switch2 | access-switch | -0.128 | 3.872 | 50 | 130 |
| switch2 | host2 | -0.128 | 3.872 | 130 | 46 |
| switch2 | lo | -0.128 | 3.872 | 1 | 1 |
| switch2 | mgmt | -0.128 | 3.872 | 201 | 145 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.871 | 7.871 | 34 | 29 |
| switch1 | ether2 | 3.871 | 7.871 | 11 | 10 |
| switch1 | ether3 | 3.871 | 7.871 | 121 | 44 |
| switch1 | ether4 | 3.871 | 7.871 | 44 | 119 |
| switch1 | access-switch | 3.871 | 7.871 | 121 | 44 |
| switch1 | host2 | 3.871 | 7.871 | 44 | 119 |
| switch1 | mgmt | 3.871 | 7.871 | 34 | 29 |
| switch2 | ether1 | 3.872 | 7.872 | 35 | 29 |
| switch2 | ether2 | 3.872 | 7.872 | 10 | 11 |
| switch2 | ether3 | 3.872 | 7.872 | 43 | 122 |
| switch2 | ether4 | 3.872 | 7.872 | 120 | 44 |
| switch2 | access-switch | 3.872 | 7.872 | 43 | 122 |
| switch2 | host2 | 3.872 | 7.872 | 120 | 44 |
| switch2 | mgmt | 3.872 | 7.872 | 35 | 29 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.871 | 44.871 | 496 | 378 |
| switch1 | ether2 | 7.871 | 44.871 | 115 | 116 |
| switch1 | ether3 | 7.871 | 44.871 | 812 | 281 |
| switch1 | ether4 | 7.871 | 44.871 | 282 | 833 |
| switch1 | access-switch | 7.871 | 44.871 | 812 | 281 |
| switch1 | host2 | 7.871 | 44.871 | 282 | 833 |
| switch1 | lo | 7.871 | 44.871 | 1 | 1 |
| switch1 | mgmt | 7.871 | 44.871 | 497 | 376 |
| switch2 | ether1 | 7.872 | 44.872 | 493 | 380 |
| switch2 | ether2 | 7.872 | 44.872 | 116 | 115 |
| switch2 | ether3 | 7.872 | 44.872 | 262 | 701 |
| switch2 | ether4 | 7.872 | 44.872 | 694 | 258 |
| switch2 | access-switch | 7.872 | 44.872 | 262 | 701 |
| switch2 | host2 | 7.872 | 44.872 | 694 | 258 |
| switch2 | lo | 7.872 | 44.872 | 1 | 1 |
| switch2 | mgmt | 7.872 | 44.872 | 494 | 378 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.871 | 47.871 | 26 | 22 |
| switch1 | ether2 | 44.871 | 47.871 | 8 | 8 |
| switch1 | ether3 | 44.871 | 47.871 | 91 | 33 |
| switch1 | ether4 | 44.871 | 47.871 | 32 | 91 |
| switch1 | access-switch | 44.871 | 47.871 | 91 | 33 |
| switch1 | host2 | 44.871 | 47.871 | 32 | 91 |
| switch1 | mgmt | 44.871 | 47.871 | 26 | 22 |
| switch2 | ether1 | 44.872 | 47.872 | 26 | 24 |
| switch2 | ether2 | 44.872 | 47.872 | 8 | 8 |
| switch2 | ether3 | 44.872 | 47.872 | 33 | 92 |
| switch2 | ether4 | 44.872 | 47.872 | 90 | 33 |
| switch2 | access-switch | 44.872 | 47.872 | 33 | 92 |
| switch2 | host2 | 44.872 | 47.872 | 90 | 33 |
| switch2 | mgmt | 44.872 | 47.872 | 26 | 24 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.539501 to 49.6652 s, switch1 -0.498677 to 49.6963 s, switch2 -0.471421 to 49.7339 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.400 | test | access-switch-reboot started in lab medium-mlag-rstp-access-root |
| -0.565 | state | lab state before the test, try 1: pass |
| -0.540 | access-switch log | script,info networka access-switch-reboot start |
| -0.499 | switch1 log | script,info networka access-switch-reboot start |
| -0.471 | switch2 log | script,info networka access-switch-reboot start |
| -0.470 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.129 | state | check before the steps: pass |
| -0.129 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.129 | state | All three switches run RSTP. pass |
| -0.129 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.129 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.129 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.129 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.129 | state | watching MLAG state on switch1, switch2 |
| -0.129 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.070 | capture | started at access-switch:eth1 |
| -0.070 | capture | started at access-switch:eth2 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:via-switch1 |
| -0.070 | capture | started at host1:via-switch2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at host2:eth1 |
| -0.070 | capture | started at host2:eth2 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch2:eth1 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.861 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.861 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.861 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.861 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.861 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.862 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.862 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.862 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.863 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.863 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.052 | quiet window | clean |
| 4.053 | step | Baseline |
| 4.864 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.864 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.864 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.864 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.864 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.866 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.866 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.866 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.866 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.866 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.053 | step | Reboot the access switch |
| 8.140 | reboot | dispatching the reboot to access-switch |
| 8.183 | reboot | access-switch command returned: accepted |
| 8.308 | host1-to-host2 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.8 to 8.008 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 76, access-switch:eth2 0 of 76, host2:eth1 0 of 76, host2:eth2 0 of 76 |
| 8.308 | host2-to-host1 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.8 to 8.009 s, request absent at destination; lost requests seen at access-switch:eth1 44 of 76, access-switch:eth2 0 of 76, host2:eth1 76 of 76, host2:eth2 0 of 76 |
| 8.308 | host1-via-switch1-to-host2 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.8 to 8.008 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 76, access-switch:eth2 0 of 76, host2:eth1 0 of 76, host2:eth2 0 of 76 |
| 8.316 | host1-via-switch2-to-host2 | 142 pings lost at one ping every 100 ms, traffic stopped for 14.664 to 14.872 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 5 of 142, access-switch:eth2 0 of 142, host2:eth1 5 of 142, host2:eth2 0 of 142; lost replies seen at access-switch:eth1 0 of 142, access-switch:eth2 5 of 142, host2:eth1 0 of 142, host2:eth2 5 of 142 |
| 11.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 11.976 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 11.976 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.326 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 12.326 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 12.326 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.326 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.320 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.199 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.199 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.199 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.199 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 16.199 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 16.199 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.199 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.199 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.199 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 16.199 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 16.199 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.199 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.199 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 16.199 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 16.200 | access-switch log | bridge,stp uplink:0  learning |
| 16.200 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.200 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.200 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 16.200 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 16.200 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.200 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.200 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.200 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 16.200 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 16.200 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 16.200 | access-switch log | bridge,stp uplink:0  forwarding |
| 16.200 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 16.200 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.200 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.200 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.200 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.200 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.200 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.201 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.201 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.201 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.201 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.201 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.201 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.201 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.321 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.321 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.321 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 16.711 | recovery | full lab state after reboot of access-switch: fail |
| 16.732 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.241 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 16.732 | host1-via-switch1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 61, access-switch:eth2 0 of 61, host2:eth1 0 of 61, host2:eth2 0 of 61 |
| 16.732 | host2-to-host1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.447 s, request absent at destination; lost requests seen at access-switch:eth1 61 of 61, access-switch:eth2 0 of 61, host2:eth1 61 of 61, host2:eth2 0 of 61 |
| 18.194 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.323 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.323 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.323 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.975 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.975 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 19.194 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 20.195 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.326 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 21.326 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 21.326 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.326 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.975 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 21.975 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 21.975 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.197 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.326 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.953 | recovery | full lab state after reboot of access-switch: fail |
| 24.197 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.197 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.197 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.197 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.197 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 24.197 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.197 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.198 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.198 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.198 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.198 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.198 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 24.198 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.198 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.198 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.198 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 26.199 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.200 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.200 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.200 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.200 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.201 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.202 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.202 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.202 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.202 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.190 | recovery | full lab state after reboot of access-switch: pass |
| 30.204 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.204 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.204 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.204 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.204 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.206 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.206 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.206 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.206 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.206 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.208 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.208 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.208 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.209 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.209 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.209 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.209 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.209 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.210 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.210 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.210 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.211 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.211 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.212 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.213 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.213 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.213 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.213 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.214 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.215 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.215 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.215 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.215 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.217 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.217 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.217 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.217 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.217 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.190 | step | Reboot recovery |
| 46.218 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.218 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.218 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.218 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.218 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.191 | state | MLAG-state sampling stopped |
| 48.191 | steps | last step ended |
| 48.220 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.220 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.220 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.220 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.220 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.127 | state | check after the steps: pass |
| 49.127 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.127 | state | All three switches run RSTP. pass |
| 49.127 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 49.127 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.127 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.127 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.127 | streams | measurement ended; captures wait for final replies |
| 49.638 | stopped | captures and streams stopped |
| 49.665 | access-switch log | script,info networka access-switch-reboot end |
| 49.696 | switch1 log | script,info networka access-switch-reboot end |
| 49.734 | switch2 log | script,info networka access-switch-reboot end |
| 49.741 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
