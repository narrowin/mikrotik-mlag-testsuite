# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 129 at one ping every 100 ms | 7.07203 to 7.28101 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 129 at one ping every 100 ms | 7.07202 to 7.28002 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 129 at one ping every 100 ms | 7.072 to 7.28 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 146 at one ping every 100 ms | 15.08 to 15.288 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 5 s at +8.39279 s.
- Full lab state was pass at +22.2388 s, against a 60 s limit.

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
- switch1:eth1 · 284 frames (142 from 52:54:00:50:ce:01, 142 from 52:54:00:85:18:01), most in 10 s: 69, from 11.8857 s (Reboot the access switch), most in 1 s: 22 · pass.
- switch2:eth1 · 284 frames (142 from 52:54:00:50:ce:01, 142 from 52:54:00:85:18:01), most in 10 s: 69, from 11.8857 s (Reboot the access switch), most in 1 s: 22 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.0002 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00022 s.
- access-switch · 45 samples, 2 unreachable, longest interval 5.01813 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.789 s; first unreachable sample: access-switch at 8.771 s; traffic back: host1-to-host2 at 15.472 s, host2-to-host1 at 15.488 s, host1-via-switch1-to-host2 at 15.488 s, host1-via-switch2-to-host2 at 23.504 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.232 | 3.769 | 210 | 149 |
| switch1 | ether2 | -0.232 | 3.769 | 28 | 27 |
| switch1 | ether3 | -0.232 | 3.769 | 125 | 50 |
| switch1 | ether4 | -0.232 | 3.769 | 53 | 119 |
| switch1 | access-switch | -0.232 | 3.769 | 125 | 50 |
| switch1 | host2 | -0.232 | 3.769 | 53 | 119 |
| switch1 | lo | -0.232 | 3.769 | 1 | 1 |
| switch1 | mgmt | -0.232 | 3.769 | 212 | 150 |
| switch2 | ether1 | -0.231 | 3.769 | 205 | 144 |
| switch2 | ether2 | -0.231 | 3.769 | 27 | 28 |
| switch2 | ether3 | -0.231 | 3.769 | 49 | 127 |
| switch2 | ether4 | -0.231 | 3.769 | 127 | 45 |
| switch2 | access-switch | -0.231 | 3.769 | 49 | 127 |
| switch2 | host2 | -0.231 | 3.769 | 127 | 45 |
| switch2 | lo | -0.231 | 3.769 | 1 | 1 |
| switch2 | mgmt | -0.231 | 3.769 | 207 | 145 |
| access-switch | ether1 | -0.230 | 3.770 | 200 | 146 |
| access-switch | ether2 | -0.230 | 3.770 | 50 | 125 |
| access-switch | ether3 | -0.230 | 3.770 | 127 | 49 |
| access-switch | ether4 | -0.230 | 3.770 | 164 | 154 |
| access-switch | lo | -0.230 | 3.770 | 1 | 1 |
| access-switch | mgmt | -0.230 | 3.770 | 202 | 147 |
| access-switch | uplink | -0.230 | 3.770 | 177 | 174 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.769 | 7.769 | 35 | 28 |
| switch1 | ether2 | 3.769 | 7.769 | 12 | 12 |
| switch1 | ether3 | 3.769 | 7.769 | 122 | 44 |
| switch1 | ether4 | 3.769 | 7.769 | 44 | 120 |
| switch1 | access-switch | 3.769 | 7.769 | 122 | 44 |
| switch1 | host2 | 3.769 | 7.769 | 44 | 120 |
| switch1 | mgmt | 3.769 | 7.769 | 35 | 28 |
| switch2 | ether1 | 3.769 | 7.769 | 36 | 29 |
| switch2 | ether2 | 3.769 | 7.769 | 12 | 12 |
| switch2 | ether3 | 3.769 | 7.769 | 43 | 124 |
| switch2 | ether4 | 3.769 | 7.769 | 122 | 44 |
| switch2 | access-switch | 3.769 | 7.769 | 43 | 124 |
| switch2 | host2 | 3.769 | 7.769 | 122 | 44 |
| switch2 | mgmt | 3.769 | 7.769 | 36 | 29 |
| access-switch | ether1 | 3.770 | 7.771 | 39 | 28 |
| access-switch | ether2 | 3.770 | 7.771 | 44 | 122 |
| access-switch | ether3 | 3.770 | 7.771 | 124 | 43 |
| access-switch | ether4 | 3.770 | 7.771 | 156 | 158 |
| access-switch | mgmt | 3.770 | 7.771 | 39 | 28 |
| access-switch | uplink | 3.770 | 7.771 | 168 | 165 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.769 | 45.773 | 517 | 396 |
| switch1 | ether2 | 7.769 | 45.773 | 128 | 117 |
| switch1 | ether3 | 7.769 | 45.773 | 857 | 338 |
| switch1 | ether4 | 7.769 | 45.773 | 338 | 879 |
| switch1 | access-switch | 7.769 | 45.773 | 857 | 338 |
| switch1 | host2 | 7.769 | 45.773 | 338 | 879 |
| switch1 | lo | 7.769 | 45.773 | 1 | 1 |
| switch1 | mgmt | 7.769 | 45.773 | 517 | 393 |
| switch2 | ether1 | 7.769 | 45.773 | 506 | 388 |
| switch2 | ether2 | 7.769 | 45.773 | 117 | 128 |
| switch2 | ether3 | 7.769 | 45.773 | 278 | 717 |
| switch2 | ether4 | 7.769 | 45.773 | 709 | 275 |
| switch2 | access-switch | 7.769 | 45.773 | 278 | 717 |
| switch2 | host2 | 7.769 | 45.773 | 709 | 275 |
| switch2 | lo | 7.769 | 45.773 | 1 | 1 |
| switch2 | mgmt | 7.769 | 45.773 | 506 | 385 |
| access-switch | ether1 | 7.771 | 45.826 | 524 | 404 |
| access-switch | ether2 | 7.771 | 45.826 | 328 | 801 |
| access-switch | ether3 | 7.771 | 45.826 | 695 | 265 |
| access-switch | ether4 | 7.771 | 45.826 | 922 | 1111 |
| access-switch | bridge | 7.771 | 45.826 | 6 | 0 |
| access-switch | lo | 7.771 | 45.826 | 2 | 2 |
| access-switch | mgmt | 7.771 | 45.826 | 500 | 388 |
| access-switch | uplink | 7.771 | 45.826 | 1023 | 1066 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.773 | 48.773 | 27 | 21 |
| switch1 | ether2 | 45.773 | 48.773 | 9 | 9 |
| switch1 | ether3 | 45.773 | 48.773 | 92 | 33 |
| switch1 | ether4 | 45.773 | 48.773 | 34 | 91 |
| switch1 | access-switch | 45.773 | 48.773 | 92 | 33 |
| switch1 | host2 | 45.773 | 48.773 | 34 | 91 |
| switch1 | mgmt | 45.773 | 48.773 | 27 | 21 |
| switch2 | ether1 | 45.773 | 48.774 | 28 | 24 |
| switch2 | ether2 | 45.773 | 48.774 | 9 | 9 |
| switch2 | ether3 | 45.773 | 48.774 | 33 | 92 |
| switch2 | ether4 | 45.773 | 48.774 | 90 | 32 |
| switch2 | access-switch | 45.773 | 48.774 | 33 | 92 |
| switch2 | host2 | 45.773 | 48.774 | 90 | 32 |
| switch2 | mgmt | 45.773 | 48.774 | 28 | 24 |
| access-switch | ether1 | 45.826 | 48.826 | 29 | 23 |
| access-switch | ether2 | 45.826 | 48.826 | 33 | 92 |
| access-switch | ether3 | 45.826 | 48.826 | 93 | 34 |
| access-switch | ether4 | 45.826 | 48.826 | 120 | 120 |
| access-switch | mgmt | 45.826 | 48.826 | 29 | 23 |
| access-switch | uplink | 45.826 | 48.826 | 126 | 126 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.674616 to 50.9371 s, switch1 -0.63369 to 50.9723 s, switch2 -0.582525 to 51.0164 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.446 | test | access-switch-reboot started in lab medium-mlag-rstp-access-root |
| -0.701 | state | lab state before the test, try 1: pass |
| -0.675 | access-switch log | script,info networka access-switch-reboot start |
| -0.634 | switch1 log | script,info networka access-switch-reboot start |
| -0.583 | switch2 log | script,info networka access-switch-reboot start |
| -0.582 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.232 | state | check before the steps: pass |
| -0.232 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.232 | state | All three switches run RSTP. pass |
| -0.232 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.232 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.232 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.232 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.232 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.232 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.231 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.230 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.117 | capture | started at access-switch:eth2 |
| -0.117 | capture | started at host1:eth1 |
| -0.117 | capture | started at host1:via-switch1 |
| -0.117 | capture | started at host1:via-switch2 |
| -0.117 | capture | started at host2:bond0 |
| -0.117 | capture | started at host2:eth1 |
| -0.117 | capture | started at host2:eth2 |
| -0.117 | capture | started at switch1:eth1 |
| -0.117 | capture | started at switch2:eth1 |
| -0.066 | capture | started at access-switch:eth1 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.569 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.569 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.569 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.569 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.569 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.566 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.566 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.566 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.567 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.567 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.133 | quiet window | clean |
| 4.133 | step | Baseline |
| 4.568 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.568 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.568 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.569 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.569 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.566 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.567 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.567 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.567 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.567 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.133 | step | Reboot the access switch |
| 8.212 | reboot | dispatching the reboot to access-switch |
| 8.255 | reboot | access-switch command returned: accepted |
| 8.400 | host1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.281 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69 |
| 8.416 | host2-to-host1 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 37 of 69, access-switch:eth2 0 of 69, host2:eth1 69 of 69, host2:eth2 0 of 69 |
| 8.416 | host1-via-switch1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69 |
| 8.424 | host1-via-switch2-to-host2 | 146 pings lost at one ping every 100 ms, traffic stopped for 15.08 to 15.288 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 16 of 146, access-switch:eth2 0 of 146, host2:eth1 16 of 146, host2:eth2 0 of 146; lost replies seen at access-switch:eth1 0 of 146, access-switch:eth2 16 of 146, host2:eth1 0 of 146, host2:eth2 16 of 146 |
| 8.771 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 11.886 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 11.886 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 11.886 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.307 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 12.307 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 12.307 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.307 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.306 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.789 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 14.848 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.848 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.848 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 14.848 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.848 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.848 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.848 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 14.848 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.848 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.848 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.848 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 14.848 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.848 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.848 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.848 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 14.849 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.849 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.849 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.849 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 14.850 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.850 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.850 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.850 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 14.850 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.850 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.850 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.850 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.311 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.846 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 15.846 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 15.846 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 15.846 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.846 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.846 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 15.846 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 15.846 | access-switch log | bridge,stp uplink:0  learning |
| 15.846 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 15.846 | access-switch log | bridge,stp uplink:0  forwarding |
| 15.846 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 15.846 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.846 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.846 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 15.846 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 15.846 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.846 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 15.846 | access-switch log | bridge,stp ether4:0  learning |
| 15.846 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 15.846 | access-switch log | bridge,stp ether4:0  forwarding |
| 15.846 | access-switch log | interface,info lo link up |
| 15.846 | access-switch log | interface,info mgmt link up |
| 15.846 | access-switch log | interface,info uplink link up |
| 16.306 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.306 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.306 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 16.747 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.747 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.747 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.747 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.747 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.747 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.747 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.888 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.888 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.310 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.310 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.344 | host1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.361 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 60 of 60, access-switch:eth2 0 of 60, host2:eth1 60 of 60, host2:eth2 0 of 60 |
| 17.361 | host1-via-switch1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.135 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.755 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 17.921 | recovery | full lab state after reboot of access-switch: fail |
| 18.748 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.748 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.886 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 21.886 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 21.886 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.307 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 22.307 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 22.307 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.307 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.747 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.215 | recovery | full lab state after reboot of access-switch: fail |
| 24.306 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.307 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.307 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 24.307 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_DISCARD |
| 24.307 | access-switch log | bridge,stp uplink:0  discarding |
| 24.307 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 24.307 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.307 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.307 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.307 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.307 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 24.307 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.307 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.307 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.307 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.307 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.308 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.308 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.308 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.308 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 24.308 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.308 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.308 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.308 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.308 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.308 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.309 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.309 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.309 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 24.309 | access-switch log | bridge,stp uplink:0  learning |
| 24.309 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 24.309 | access-switch log | bridge,stp uplink:0  forwarding |
| 24.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.748 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.748 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.748 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.749 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.749 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.748 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.748 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.748 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.749 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.749 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.451 | recovery | full lab state after reboot of access-switch: pass |
| 30.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.749 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.749 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.749 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.749 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.451 | step | Reboot recovery |
| 46.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.752 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.752 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.752 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.752 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.452 | state | MLAG-state sampling stopped |
| 49.452 | steps | last step ended |
| 50.399 | state | check after the steps: pass |
| 50.399 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.399 | state | All three switches run RSTP. pass |
| 50.399 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 50.399 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.399 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.399 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.399 | streams | measurement ended; captures wait for final replies |
| 50.747 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.747 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.747 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.748 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.748 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.915 | stopped | captures and streams stopped |
| 50.937 | access-switch log | script,info networka access-switch-reboot end |
| 50.972 | switch1 log | script,info networka access-switch-reboot end |
| 51.016 | switch2 log | script,info networka access-switch-reboot end |
| 51.025 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
