# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Log rule must\_not 'uplink:0  becomes' on access-switch is fail: access-switch logged it.
- Log rule must\_not 'uplink:0  discarding' on access-switch is fail: access-switch logged it.
- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 100 at one ping every 100 ms | 10.192 to 10.4 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 101 at one ping every 100 ms | 10.296 to 10.5079 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 101 at one ping every 100 ms | 10.296 to 10.5076 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 100 at one ping every 100 ms | 10.296 to 10.5078 s | fail |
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

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 55 s. The switch reported 7 s at +10.0474 s.
- QEMU reported the switch's reset at +0.282856 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.365561 s.
- The switch started its port behind switch1:eth1 at +4.95771 s, and that cable was up at both ends by +5.00322 s.
- The switch started its port behind switch1:eth2 at +4.95815 s, and that cable was up at both ends by +5.00184 s.
- The switch started its port behind switch1:eth3 at +4.95922 s, and that cable was up at both ends by +4.99842 s.
- Full lab state was pass at +17.9381 s, against a 60 s limit.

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
- switch1:eth1 · 226 frames (114 from 52:54:00:8b:2d:01, 112 from 52:54:00:ac:66:01), most in 10 s: 86, from 14.1498 s (Reboot switch1 with its cables down), most in 1 s: 43 · pass.
- switch2:eth1 · 226 frames (114 from 52:54:00:8b:2d:01, 112 from 52:54:00:ac:66:01), most in 10 s: 86, from 14.1499 s (Reboot switch1 with its cables down), most in 1 s: 43 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 42 samples, 2 unreachable, longest interval 5.00466 s.
- switch2 · 46 samples, 0 unreachable, longest interval 1.00026 s.
- access-switch · 46 samples, 0 unreachable, longest interval 1.00019 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 peer port not running at 8.874 s; first unreachable sample: switch1 at 8.873 s; traffic back: host1-to-host2 at 19.127 s, host2-to-host1 at 19.135 s, host1-via-switch1-to-host2 at 19.135 s, host1-via-switch2-to-host2 at 19.135 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.128 | 3.873 | 209 | 137 |
| switch1 | ether2 | -0.128 | 3.873 | 19 | 20 |
| switch1 | ether3 | -0.128 | 3.873 | 125 | 48 |
| switch1 | ether4 | -0.128 | 3.873 | 47 | 121 |
| switch1 | access-switch | -0.128 | 3.873 | 125 | 48 |
| switch1 | host2 | -0.128 | 3.873 | 47 | 121 |
| switch1 | mgmt | -0.128 | 3.873 | 209 | 137 |
| switch2 | ether1 | -0.128 | 3.873 | 179 | 131 |
| switch2 | ether2 | -0.128 | 3.873 | 20 | 19 |
| switch2 | ether3 | -0.128 | 3.873 | 46 | 126 |
| switch2 | ether4 | -0.128 | 3.873 | 125 | 46 |
| switch2 | access-switch | -0.128 | 3.873 | 46 | 126 |
| switch2 | host2 | -0.128 | 3.873 | 125 | 46 |
| switch2 | mgmt | -0.128 | 3.873 | 178 | 129 |
| access-switch | ether1 | -0.127 | 3.874 | 248 | 181 |
| access-switch | ether2 | -0.127 | 3.874 | 90 | 243 |
| access-switch | ether3 | -0.127 | 3.874 | 242 | 88 |
| access-switch | ether4 | -0.127 | 3.874 | 304 | 302 |
| access-switch | mgmt | -0.127 | 3.874 | 248 | 182 |
| access-switch | uplink | -0.127 | 3.874 | 332 | 331 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.873 | 7.873 | 34 | 32 |
| switch1 | ether2 | 3.873 | 7.873 | 9 | 9 |
| switch1 | ether3 | 3.873 | 7.873 | 120 | 43 |
| switch1 | ether4 | 3.873 | 7.873 | 42 | 119 |
| switch1 | access-switch | 3.873 | 7.873 | 120 | 43 |
| switch1 | host2 | 3.873 | 7.873 | 42 | 119 |
| switch1 | mgmt | 3.873 | 7.873 | 33 | 30 |
| switch2 | ether1 | 3.873 | 7.873 | 31 | 27 |
| switch2 | ether2 | 3.873 | 7.873 | 9 | 9 |
| switch2 | ether3 | 3.873 | 7.873 | 44 | 120 |
| switch2 | ether4 | 3.873 | 7.873 | 119 | 44 |
| switch2 | access-switch | 3.873 | 7.873 | 44 | 120 |
| switch2 | host2 | 3.873 | 7.873 | 119 | 44 |
| switch2 | mgmt | 3.873 | 7.873 | 31 | 27 |
| access-switch | ether1 | 3.874 | 7.874 | 37 | 25 |
| access-switch | ether2 | 3.874 | 7.874 | 33 | 92 |
| access-switch | ether3 | 3.874 | 7.874 | 92 | 34 |
| access-switch | ether4 | 3.874 | 7.874 | 119 | 119 |
| access-switch | mgmt | 3.874 | 7.874 | 37 | 25 |
| access-switch | uplink | 3.874 | 7.874 | 125 | 126 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.873 | 41.881 | 437 | 348 |
| switch1 | ether2 | 7.873 | 41.881 | 94 | 92 |
| switch1 | ether3 | 7.873 | 41.881 | 712 | 247 |
| switch1 | ether4 | 7.873 | 41.881 | 246 | 693 |
| switch1 | access-switch | 7.873 | 41.881 | 712 | 248 |
| switch1 | bridge | 7.873 | 41.881 | 6 | 0 |
| switch1 | host2 | 7.873 | 41.881 | 246 | 694 |
| switch1 | mgmt | 7.873 | 41.881 | 408 | 328 |
| switch2 | ether1 | 7.873 | 41.876 | 401 | 321 |
| switch2 | ether2 | 7.873 | 41.876 | 94 | 97 |
| switch2 | ether3 | 7.873 | 41.876 | 354 | 724 |
| switch2 | ether4 | 7.873 | 41.876 | 725 | 348 |
| switch2 | access-switch | 7.873 | 41.876 | 354 | 724 |
| switch2 | bridge | 7.873 | 41.876 | 4 | 0 |
| switch2 | host2 | 7.873 | 41.876 | 725 | 348 |
| switch2 | mgmt | 7.873 | 41.876 | 402 | 320 |
| access-switch | ether1 | 7.874 | 41.877 | 406 | 309 |
| access-switch | ether2 | 7.874 | 41.877 | 262 | 748 |
| access-switch | ether3 | 7.874 | 41.877 | 724 | 355 |
| access-switch | ether4 | 7.874 | 41.877 | 918 | 1214 |
| access-switch | mgmt | 7.874 | 41.877 | 406 | 306 |
| access-switch | uplink | 7.874 | 41.877 | 986 | 1103 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.881 | 44.881 | 24 | 23 |
| switch1 | ether2 | 41.881 | 44.881 | 11 | 8 |
| switch1 | ether3 | 41.881 | 44.881 | 94 | 32 |
| switch1 | ether4 | 41.881 | 44.881 | 35 | 90 |
| switch1 | access-switch | 41.881 | 44.881 | 94 | 32 |
| switch1 | host2 | 41.881 | 44.881 | 35 | 90 |
| switch1 | mgmt | 41.881 | 44.881 | 25 | 25 |
| switch2 | ether1 | 41.876 | 44.877 | 24 | 23 |
| switch2 | ether2 | 41.876 | 44.877 | 8 | 11 |
| switch2 | ether3 | 41.876 | 44.877 | 32 | 89 |
| switch2 | ether4 | 41.876 | 44.877 | 90 | 32 |
| switch2 | access-switch | 41.876 | 44.877 | 32 | 89 |
| switch2 | host2 | 41.876 | 44.877 | 90 | 32 |
| switch2 | mgmt | 41.876 | 44.877 | 24 | 23 |
| access-switch | ether1 | 41.877 | 44.877 | 28 | 23 |
| access-switch | ether2 | 41.877 | 44.877 | 31 | 94 |
| access-switch | ether3 | 41.877 | 44.877 | 89 | 31 |
| access-switch | ether4 | 41.877 | 44.877 | 118 | 116 |
| access-switch | mgmt | 41.877 | 44.877 | 28 | 23 |
| access-switch | uplink | 41.877 | 44.877 | 120 | 125 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 451 samples, 0 unreachable, longest interval 0.12993 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.026 | 4.078 | 121 | 43 |
| host2 | eth2 | -0.026 | 4.078 | 43 | 121 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.078 | 8.081 | 121 | 43 |
| host2 | eth2 | 4.078 | 8.081 | 44 | 123 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.081 | 42.091 | 731 | 261 |
| host2 | eth2 | 8.081 | 42.091 | 348 | 725 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.091 | 45.093 | 90 | 34 |
| host2 | eth2 | 42.091 | 45.093 | 32 | 89 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.523538 to 46.5983 s, switch1 -0.4957 to 46.6318 s, switch2 -0.472876 to 46.6652 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.523538 to 46.5983 s | must\_not uplink:0  becomes | fail | access-switch logged it<br>2026-12-26T12:32:10.769899+00:00 access-switch bridge,stp uplink:0  becomes Designated<br>2026-12-26T12:32:10.983246+00:00 access-switch bridge,stp uplink:0  becomes Root |
| Whole test | access-switch -0.523538 to 46.5983 s | must\_not uplink:0  discarding | fail | access-switch logged it<br>2026-12-26T12:32:05.669689+00:00 access-switch bridge,stp uplink:0  discarding |
| Whole test | switch2 -0.472876 to 46.6652 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.104 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -0.549 | state | lab state before the test, try 1: pass |
| -0.524 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.496 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.473 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.471 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.128 | state | All three switches run RSTP. pass |
| -0.128 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.128 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.128 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.128 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.128 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.128 | state | watching host bonds on host2 |
| -0.128 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.127 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ac:66:03 |
| -0.127 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ac:66:03 |
| -0.113 | capture | started at access-switch:eth1 |
| -0.113 | capture | started at access-switch:eth2 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:via-switch2 |
| -0.062 | capture | started at host1:via-switch1 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch2:eth1 |
| -0.009 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.446 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.447 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.447 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.457 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.457 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.457 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.082 | quiet window | clean |
| 4.082 | step | Baseline |
| 4.458 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.458 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.458 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.457 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.457 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.457 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.082 | step | Reboot switch1 with its cables down |
| 8.192 | reboot | dispatching the reboot to switch1 |
| 8.238 | reboot | switch1 command returned: accepted |
| 8.415 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.423 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.424 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.475 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.482 | host2 eth1 | carrier yes → no; between 8.381 and 8.531 s |
| 8.554 | cable | switch1:eth3 set down |
| 8.556 | cable | switch1:eth2 set down |
| 8.556 | cable | switch1:eth2 down at both ends |
| 8.556 | cable | switch1:eth1 set down |
| 8.556 | cable | switch1:eth1 down at both ends |
| 8.558 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.582 | host2 eth1 | eligible yes → no; between 8.481 and 8.636 s |
| 8.788 | access-switch log | interface,info ether2 link down |
| 8.834 | switch2 log | interface,info ether2 link down |
| 8.837 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.837 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.837 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.837 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.837 | switch2 log | bridge,warning "bridge" peer link down |
| 8.837 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.837 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 8.838 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.838 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.838 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.838 | access-switch log | bridge,stp uplink:0  discarding |
| 8.839 | host2-to-host1 | 100 pings lost at one ping every 100 ms, traffic stopped for 10.296 to 10.508 s, request absent at destination; lost requests seen at access-switch:eth1 25 of 100, access-switch:eth2 74 of 100, host2:eth1 26 of 100, host2:eth2 74 of 100, switch1:eth1 0 of 100, switch2:eth1 0 of 100 |
| 8.839 | host1-via-switch1-to-host2 | 100 pings lost at one ping every 100 ms, traffic stopped for 10.296 to 10.508 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 100, access-switch:eth2 0 of 100, host2:eth1 0 of 100, host2:eth2 0 of 100, switch1:eth1 0 of 100, switch2:eth1 0 of 100 |
| 8.839 | host1-via-switch2-to-host2 | 100 pings lost at one ping every 100 ms, traffic stopped for 10.296 to 10.508 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 100, access-switch:eth2 0 of 100, host2:eth1 0 of 100, host2:eth2 0 of 100, switch1:eth1 0 of 100, switch2:eth1 0 of 100 |
| 8.873 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.874 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 8.935 | host1-to-host2 | 99 pings lost at one ping every 100 ms, traffic stopped for 10.192 to 10.4 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 99, access-switch:eth2 0 of 99, host2:eth1 0 of 99, host2:eth2 0 of 99, switch1:eth1 0 of 99, switch2:eth1 0 of 99 |
| 10.460 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.462 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.462 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 10.462 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 12.459 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.459 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.459 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 12.459 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 13.150 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.150 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.152 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.185 | cable | switch1:eth3 set up |
| 13.186 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:ac:66:03 → 00:00:00:00:00:00; between 13.086 and 13.243 s |
| 13.191 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 13.194 | cable | switch1:eth2 set up |
| 13.194 | cable | switch1:eth2 up at both ends |
| 13.195 | cable | switch1:eth1 set up |
| 13.196 | cable | switch1:eth1 up at both ends |
| 13.799 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.836 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.874 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 13.938 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 13.938 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 13.938 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.938 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 13.938 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.938 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.938 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.151 | switch2 log | bridge,stp ether2:0  learning |
| 14.151 | switch2 log | bridge,stp ether2:0  forwarding |
| 14.151 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.151 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.151 | access-switch log | bridge,stp uplink:0  becomes Root |
| 14.151 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.151 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 14.151 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.151 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.151 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.151 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.151 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.151 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.153 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.153 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 14.153 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 14.153 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 14.153 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.153 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.153 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.154 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.159 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.160 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.187 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:ac:66:03; between 14.086 and 14.252 s |
| 14.874 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 14.878 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.154 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.154 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 15.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.189 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.189 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 16.469 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 16.469 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 16.789 | host2 eth1 | eligible no → yes; between 16.689 and 16.838 s |
| 17.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.188 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.188 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.188 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.188 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.188 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 19.188 | access-switch log | bridge,stp uplink:0  learning |
| 19.188 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 19.188 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 19.189 | access-switch log | bridge,stp uplink:0  forwarding |
| 19.189 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 19.642 | recovery | full lab state after reboot of switch1: fail |
| 21.191 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.192 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.192 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.189 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.189 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.189 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.188 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.188 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.130 | recovery | full lab state after reboot of switch1: pass |
| 27.189 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.189 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.189 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.189 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.189 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.189 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.189 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.189 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.189 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.189 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.191 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.191 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.191 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.191 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.191 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.191 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.131 | step | Reboot recovery |
| 43.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.131 | state | MLAG-state sampling stopped |
| 45.138 | state | host-bond sampling stopped |
| 45.138 | steps | last step ended |
| 45.190 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.190 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.190 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.065 | state | check after the steps: pass |
| 46.065 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.065 | state | All three switches run RSTP. pass |
| 46.065 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 46.065 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 46.065 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.065 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.065 | streams | measurement ended; captures wait for final replies |
| 46.576 | stopped | captures and streams stopped |
| 46.598 | access-switch log | script,info networka primary-reboot-cables-down end |
| 46.632 | switch1 log | script,info networka primary-reboot-cables-down end |
| 46.665 | switch2 log | script,info networka primary-reboot-cables-down end |
| 46.666 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
