# PASS — access-switch-reboot

Reboot the access switch and measure how long traffic between host1 and host2 needs to return. In the lab with the access switch as RSTP root, the MLAG pair loses its root bridge and must agree to it again before the uplink forwards.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the access switch | host1:eth1 → host2:bond0 | 20 s | 129 at one ping every 100 ms | 7.072 to 7.27901 s | pass |
| Reboot the access switch | host2:bond0 → host1:eth1 | 20 s | 128 at one ping every 100 ms | 6.96801 to 7.17507 s | pass |
| Reboot the access switch | host1:via-switch1 → host2:bond0 | 20 s | 129 at one ping every 100 ms | 7.072 to 7.28 s | pass |
| Reboot the access switch | host1:via-switch2 → host2:bond0 | 20 s | 145 at one ping every 100 ms | 14.976 to 15.1876 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 5 s at +8.18828 s.
- Full lab state was pass at +22.0052 s, against a 60 s limit.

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
- switch1:eth1 · 280 frames (140 from 52:54:00:5c:d7:01, 140 from 52:54:00:86:ba:01), most in 10 s: 70, from 10.1975 s (Reboot the access switch), most in 1 s: 22 · pass.
- switch2:eth1 · 280 frames (140 from 52:54:00:5c:d7:01, 140 from 52:54:00:86:ba:01), most in 10 s: 70, from 10.1975 s (Reboot the access switch), most in 1 s: 22 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00013 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00036 s.
- access-switch · 46 samples, 2 unreachable, longest interval 5.01743 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot the access switch**: first state other than connected: access-switch None at 14.870 s; first unreachable sample: access-switch at 8.852 s; traffic back: host1-to-host2 at 15.382 s, host2-to-host1 at 15.374 s, host1-via-switch1-to-host2 at 15.382 s, host1-via-switch2-to-host2 at 23.294 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.150 | 3.850 | 207 | 144 |
| switch1 | ether2 | -0.150 | 3.850 | 28 | 27 |
| switch1 | ether3 | -0.150 | 3.850 | 126 | 50 |
| switch1 | ether4 | -0.150 | 3.850 | 54 | 122 |
| switch1 | access-switch | -0.150 | 3.850 | 126 | 50 |
| switch1 | host2 | -0.150 | 3.850 | 54 | 122 |
| switch1 | lo | -0.150 | 3.850 | 1 | 1 |
| switch1 | mgmt | -0.150 | 3.850 | 209 | 145 |
| switch2 | ether1 | -0.150 | 3.851 | 208 | 148 |
| switch2 | ether2 | -0.150 | 3.851 | 27 | 28 |
| switch2 | ether3 | -0.150 | 3.851 | 50 | 130 |
| switch2 | ether4 | -0.150 | 3.851 | 131 | 46 |
| switch2 | access-switch | -0.150 | 3.851 | 50 | 130 |
| switch2 | host2 | -0.150 | 3.851 | 131 | 46 |
| switch2 | lo | -0.150 | 3.851 | 1 | 1 |
| switch2 | mgmt | -0.150 | 3.851 | 210 | 149 |
| access-switch | ether1 | -0.149 | 3.852 | 189 | 140 |
| access-switch | ether2 | -0.149 | 3.852 | 51 | 127 |
| access-switch | ether3 | -0.149 | 3.852 | 130 | 51 |
| access-switch | ether4 | -0.149 | 3.852 | 167 | 158 |
| access-switch | lo | -0.149 | 3.852 | 1 | 1 |
| access-switch | mgmt | -0.149 | 3.852 | 191 | 141 |
| access-switch | uplink | -0.149 | 3.852 | 181 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.850 | 7.851 | 35 | 25 |
| switch1 | ether2 | 3.850 | 7.851 | 11 | 12 |
| switch1 | ether3 | 3.850 | 7.851 | 119 | 43 |
| switch1 | ether4 | 3.850 | 7.851 | 43 | 120 |
| switch1 | access-switch | 3.850 | 7.851 | 119 | 43 |
| switch1 | host2 | 3.850 | 7.851 | 43 | 120 |
| switch1 | mgmt | 3.850 | 7.851 | 36 | 25 |
| switch2 | ether1 | 3.851 | 7.851 | 34 | 29 |
| switch2 | ether2 | 3.851 | 7.851 | 12 | 11 |
| switch2 | ether3 | 3.851 | 7.851 | 43 | 124 |
| switch2 | ether4 | 3.851 | 7.851 | 122 | 44 |
| switch2 | access-switch | 3.851 | 7.851 | 43 | 124 |
| switch2 | host2 | 3.851 | 7.851 | 122 | 44 |
| switch2 | mgmt | 3.851 | 7.851 | 34 | 29 |
| access-switch | ether1 | 3.852 | 7.852 | 39 | 28 |
| access-switch | ether2 | 3.852 | 7.852 | 43 | 119 |
| access-switch | ether3 | 3.852 | 7.852 | 124 | 43 |
| access-switch | ether4 | 3.852 | 7.852 | 156 | 157 |
| access-switch | mgmt | 3.852 | 7.852 | 39 | 28 |
| access-switch | uplink | 3.852 | 7.852 | 167 | 162 |

**Reboot the access switch**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.851 | 45.855 | 504 | 386 |
| switch1 | ether2 | 7.851 | 45.855 | 132 | 120 |
| switch1 | ether3 | 7.851 | 45.855 | 855 | 337 |
| switch1 | ether4 | 7.851 | 45.855 | 337 | 877 |
| switch1 | access-switch | 7.851 | 45.855 | 855 | 337 |
| switch1 | host2 | 7.851 | 45.855 | 337 | 877 |
| switch1 | lo | 7.851 | 45.855 | 1 | 1 |
| switch1 | mgmt | 7.851 | 45.855 | 504 | 384 |
| switch2 | ether1 | 7.851 | 45.855 | 499 | 399 |
| switch2 | ether2 | 7.851 | 45.855 | 120 | 132 |
| switch2 | ether3 | 7.851 | 45.855 | 279 | 722 |
| switch2 | ether4 | 7.851 | 45.855 | 714 | 275 |
| switch2 | access-switch | 7.851 | 45.855 | 279 | 722 |
| switch2 | host2 | 7.851 | 45.855 | 714 | 275 |
| switch2 | lo | 7.851 | 45.855 | 1 | 1 |
| switch2 | mgmt | 7.851 | 45.855 | 500 | 397 |
| access-switch | ether1 | 7.852 | 46.128 | 517 | 398 |
| access-switch | ether2 | 7.852 | 46.128 | 326 | 799 |
| access-switch | ether3 | 7.852 | 46.128 | 698 | 265 |
| access-switch | ether4 | 7.852 | 46.128 | 923 | 1110 |
| access-switch | bridge | 7.852 | 46.128 | 5 | 0 |
| access-switch | lo | 7.852 | 46.128 | 2 | 2 |
| access-switch | mgmt | 7.852 | 46.128 | 492 | 381 |
| access-switch | uplink | 7.852 | 46.128 | 1024 | 1064 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.855 | 48.855 | 27 | 22 |
| switch1 | ether2 | 45.855 | 48.855 | 8 | 8 |
| switch1 | ether3 | 45.855 | 48.855 | 88 | 32 |
| switch1 | ether4 | 45.855 | 48.855 | 32 | 89 |
| switch1 | access-switch | 45.855 | 48.855 | 88 | 32 |
| switch1 | host2 | 45.855 | 48.855 | 32 | 89 |
| switch1 | mgmt | 45.855 | 48.855 | 27 | 22 |
| switch2 | ether1 | 45.855 | 48.855 | 28 | 21 |
| switch2 | ether2 | 45.855 | 48.855 | 8 | 8 |
| switch2 | ether3 | 45.855 | 48.855 | 31 | 91 |
| switch2 | ether4 | 45.855 | 48.855 | 89 | 32 |
| switch2 | access-switch | 45.855 | 48.855 | 31 | 91 |
| switch2 | host2 | 45.855 | 48.855 | 89 | 32 |
| switch2 | mgmt | 45.855 | 48.855 | 28 | 21 |
| access-switch | ether1 | 46.128 | 49.128 | 28 | 23 |
| access-switch | ether2 | 46.128 | 49.128 | 31 | 90 |
| access-switch | ether3 | 46.128 | 49.128 | 90 | 32 |
| access-switch | ether4 | 46.128 | 49.128 | 116 | 116 |
| access-switch | mgmt | 46.128 | 49.128 | 28 | 23 |
| access-switch | uplink | 46.128 | 49.128 | 121 | 122 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.568574 to 50.66 s, switch1 -0.545629 to 50.7006 s, switch2 -0.500123 to 50.7373 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.329 | test | access-switch-reboot started in lab medium-mlag-rstp-access-root |
| -0.591 | state | lab state before the test, try 1: pass |
| -0.569 | access-switch log | script,info networka access-switch-reboot start |
| -0.546 | switch1 log | script,info networka access-switch-reboot start |
| -0.500 | switch2 log | script,info networka access-switch-reboot start |
| -0.495 | switch log | marker 'networka access-switch-reboot start' written on access-switch, switch1, switch2 |
| -0.151 | state | check before the steps: pass |
| -0.151 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.151 | state | All three switches run RSTP. pass |
| -0.151 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.151 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.151 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.151 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.150 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.150 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.150 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.149 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.066 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.446 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.446 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.446 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.446 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.446 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.447 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.447 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.447 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.448 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.448 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.083 | quiet window | clean |
| 4.083 | step | Baseline |
| 4.447 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.447 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.447 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.447 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.447 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.447 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.447 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.447 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.447 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.447 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.083 | step | Reboot the access switch |
| 8.156 | reboot | dispatching the reboot to access-switch |
| 8.199 | reboot | access-switch command returned: accepted |
| 8.310 | host1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.279 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69 |
| 8.310 | host1-via-switch1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69 |
| 8.318 | host1-via-switch2-to-host2 | 145 pings lost at one ping every 100 ms, traffic stopped for 14.976 to 15.188 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 15 of 145, access-switch:eth2 0 of 145, host2:eth1 15 of 145, host2:eth2 0 of 145; lost replies seen at access-switch:eth1 0 of 145, access-switch:eth2 15 of 145, host2:eth1 0 of 145, host2:eth2 15 of 145 |
| 8.406 | host2-to-host1 | 68 pings lost at one ping every 100 ms, traffic stopped for 6.968 to 7.175 s, request absent at destination; lost requests seen at access-switch:eth1 36 of 68, access-switch:eth2 0 of 68, host2:eth1 68 of 68, host2:eth2 0 of 68 |
| 8.852 | access-switch MLAG | unreachable: Device did not acknowledge the command |
| 11.834 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 11.834 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 11.834 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.186 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 12.186 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 12.186 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.186 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.666 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.666 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.666 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.666 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 14.666 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.666 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.666 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.666 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.666 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 14.666 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.667 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.667 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.667 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.667 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 14.667 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.667 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.667 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.667 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.667 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 14.667 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.667 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.667 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.667 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 14.668 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.668 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.668 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.668 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 14.668 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.668 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.668 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.668 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.870 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 15.186 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.639 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 15.639 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 15.639 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 15.639 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.639 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.639 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 15.639 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 15.639 | access-switch log | bridge,stp uplink:0  learning |
| 15.639 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 15.639 | access-switch log | bridge,stp uplink:0  forwarding |
| 15.639 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 15.639 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.639 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.639 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 15.639 | access-switch log | bridge,stp ether4:0  becomes Designated |
| 15.639 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.639 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| 15.639 | access-switch log | bridge,stp ether4:0  learning |
| 15.639 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| 15.639 | access-switch log | bridge,stp ether4:0  forwarding |
| 15.639 | access-switch log | interface,info lo link up |
| 15.639 | access-switch log | interface,info mgmt link up |
| 15.639 | access-switch log | interface,info uplink link up |
| 16.549 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.549 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.549 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.549 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 16.549 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.549 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.549 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 16.858 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.858 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.142 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 60 of 60, access-switch:eth2 0 of 60, host2:eth1 60 of 60, host2:eth2 0 of 60 |
| 17.150 | host1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.150 | host1-via-switch1-to-host2 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 60, access-switch:eth2 0 of 60, host2:eth1 0 of 60, host2:eth2 0 of 60 |
| 17.188 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.188 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.547 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 17.618 | recovery | full lab state after reboot of access-switch: fail |
| 18.550 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.550 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.857 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 21.857 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 21.857 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.187 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 22.187 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 22.187 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.187 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.548 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.183 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.888 | recovery | full lab state after reboot of access-switch: fail |
| 24.550 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.550 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.550 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.550 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 24.550 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.550 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.550 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.550 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 24.550 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 24.550 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.550 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 24.550 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.551 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.551 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 26.550 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.550 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.550 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.551 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.551 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.550 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.550 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.550 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.551 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.551 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.161 | recovery | full lab state after reboot of access-switch: pass |
| 30.550 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.551 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.551 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.551 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.551 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.541 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.541 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.541 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.542 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.542 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.561 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.561 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.561 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.561 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.561 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.571 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.571 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.571 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.571 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.571 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.591 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.591 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.591 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.591 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.591 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.602 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.602 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.602 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.602 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.602 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.602 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.602 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.602 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.603 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.603 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.602 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.602 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.602 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.603 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.603 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.161 | step | Reboot recovery |
| 46.602 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.602 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.602 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.603 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.603 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.602 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.603 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.603 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.603 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.603 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.162 | state | MLAG-state sampling stopped |
| 49.162 | steps | last step ended |
| 50.106 | state | check after the steps: pass |
| 50.106 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.106 | state | All three switches run RSTP. pass |
| 50.106 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 50.106 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.106 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.106 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.107 | streams | measurement ended; captures wait for final replies |
| 50.610 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.611 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.611 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.611 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.611 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.621 | stopped | captures and streams stopped |
| 50.660 | access-switch log | script,info networka access-switch-reboot end |
| 50.701 | switch1 log | script,info networka access-switch-reboot end |
| 50.737 | switch2 log | script,info networka access-switch-reboot end |
| 50.739 | switch log | marker 'networka access-switch-reboot end' written on access-switch, switch1, switch2 |
