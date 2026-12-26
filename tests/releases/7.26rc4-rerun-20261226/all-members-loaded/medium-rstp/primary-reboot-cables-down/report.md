# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 7 at one ping every 100 ms | 0.416034 to 0.624021 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 7 at one ping every 100 ms | 0.416001 to 0.625017 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 7 at one ping every 100 ms | 0.416004 to 0.624026 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +12.1519 s.
- QEMU reported the switch's reset at +0.287246 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.381391 s.
- The switch started its port behind switch1:eth1 at +7.0552 s, and that cable was up at both ends by +7.11316 s.
- The switch started its port behind switch1:eth2 at +7.05595 s, and that cable was up at both ends by +7.11798 s.
- The switch started its port behind switch1:eth3 at +7.06464 s, and that cable was up at both ends by +7.11364 s.
- Full lab state was pass at +19.9686 s, against a 60 s limit.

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
- switch1:eth1 · 215 frames (109 from 52:54:00:5e:92:01, 106 from 52:54:00:7b:07:01), most in 10 s: 87, from 23.2722 s (Reboot switch1 with its cables down), most in 1 s: 37 · pass.
- switch2:eth1 · 215 frames (109 from 52:54:00:5e:92:01, 106 from 52:54:00:7b:07:01), most in 10 s: 87, from 23.2722 s (Reboot switch1 with its cables down), most in 1 s: 37 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 43 samples, 2 unreachable, longest interval 5.00469 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00035 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00059 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.865 s; first unreachable sample: switch1 at 8.865 s; traffic back: host1-to-host2 at 26.292 s, host2-to-host1 at 26.308 s, host1-via-switch1-to-host2 at 26.308 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.136 | 3.864 | 197 | 148 |
| switch1 | ether2 | -0.136 | 3.864 | 18 | 19 |
| switch1 | ether3 | -0.136 | 3.864 | 125 | 45 |
| switch1 | ether4 | -0.136 | 3.864 | 45 | 122 |
| switch1 | access-switch | -0.136 | 3.864 | 125 | 45 |
| switch1 | host2 | -0.136 | 3.864 | 45 | 122 |
| switch1 | mgmt | -0.136 | 3.864 | 197 | 148 |
| switch2 | ether1 | -0.135 | 3.865 | 178 | 136 |
| switch2 | ether2 | -0.135 | 3.865 | 17 | 16 |
| switch2 | ether3 | -0.135 | 3.865 | 45 | 121 |
| switch2 | ether4 | -0.135 | 3.865 | 121 | 45 |
| switch2 | access-switch | -0.135 | 3.865 | 45 | 121 |
| switch2 | host2 | -0.135 | 3.865 | 121 | 45 |
| switch2 | mgmt | -0.135 | 3.865 | 177 | 135 |
| access-switch | ether1 | -0.135 | 3.866 | 122 | 93 |
| access-switch | ether2 | -0.135 | 3.866 | 32 | 90 |
| access-switch | ether3 | -0.135 | 3.866 | 87 | 31 |
| access-switch | ether4 | -0.135 | 3.866 | 112 | 112 |
| access-switch | mgmt | -0.135 | 3.866 | 122 | 93 |
| access-switch | uplink | -0.135 | 3.866 | 119 | 121 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.864 | 7.865 | 35 | 31 |
| switch1 | ether2 | 3.864 | 7.865 | 10 | 10 |
| switch1 | ether3 | 3.864 | 7.865 | 119 | 42 |
| switch1 | ether4 | 3.864 | 7.865 | 41 | 117 |
| switch1 | access-switch | 3.864 | 7.865 | 119 | 42 |
| switch1 | host2 | 3.864 | 7.865 | 41 | 117 |
| switch1 | mgmt | 3.864 | 7.865 | 34 | 30 |
| switch2 | ether1 | 3.865 | 7.865 | 32 | 31 |
| switch2 | ether2 | 3.865 | 7.865 | 10 | 10 |
| switch2 | ether3 | 3.865 | 7.865 | 42 | 118 |
| switch2 | ether4 | 3.865 | 7.865 | 118 | 42 |
| switch2 | access-switch | 3.865 | 7.865 | 42 | 118 |
| switch2 | host2 | 3.865 | 7.865 | 118 | 42 |
| switch2 | mgmt | 3.865 | 7.865 | 32 | 31 |
| access-switch | ether1 | 3.866 | 7.867 | 47 | 32 |
| access-switch | ether2 | 3.866 | 7.867 | 52 | 151 |
| access-switch | ether3 | 3.866 | 7.867 | 150 | 53 |
| access-switch | ether4 | 3.866 | 7.867 | 192 | 193 |
| access-switch | mgmt | 3.866 | 7.867 | 49 | 32 |
| access-switch | uplink | 3.866 | 7.867 | 202 | 204 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.865 | 44.150 | 464 | 349 |
| switch1 | ether2 | 7.865 | 44.150 | 79 | 82 |
| switch1 | ether3 | 7.865 | 44.150 | 525 | 192 |
| switch1 | ether4 | 7.865 | 44.150 | 189 | 529 |
| switch1 | access-switch | 7.865 | 44.150 | 525 | 192 |
| switch1 | bridge | 7.865 | 44.150 | 8 | 0 |
| switch1 | host2 | 7.865 | 44.150 | 189 | 529 |
| switch1 | lo | 7.865 | 44.150 | 1 | 1 |
| switch1 | mgmt | 7.865 | 44.150 | 436 | 328 |
| switch2 | ether1 | 7.865 | 43.869 | 416 | 344 |
| switch2 | ether2 | 7.865 | 43.869 | 85 | 86 |
| switch2 | ether3 | 7.865 | 43.869 | 904 | 1247 |
| switch2 | ether4 | 7.865 | 43.869 | 1256 | 887 |
| switch2 | access-switch | 7.865 | 43.869 | 904 | 1247 |
| switch2 | bridge | 7.865 | 43.869 | 4 | 0 |
| switch2 | host2 | 7.865 | 43.869 | 1256 | 887 |
| switch2 | lo | 7.865 | 43.869 | 2 | 2 |
| switch2 | mgmt | 7.865 | 43.869 | 420 | 346 |
| access-switch | ether1 | 7.867 | 43.870 | 422 | 347 |
| access-switch | ether2 | 7.867 | 43.870 | 204 | 559 |
| access-switch | ether3 | 7.867 | 43.870 | 1247 | 904 |
| access-switch | ether4 | 7.867 | 43.870 | 1390 | 1388 |
| access-switch | lo | 7.867 | 43.870 | 1 | 1 |
| access-switch | mgmt | 7.867 | 43.870 | 421 | 346 |
| access-switch | uplink | 7.867 | 43.870 | 1451 | 1463 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.150 | 47.150 | 26 | 23 |
| switch1 | ether2 | 44.150 | 47.150 | 13 | 9 |
| switch1 | ether3 | 44.150 | 47.150 | 97 | 32 |
| switch1 | ether4 | 44.150 | 47.150 | 37 | 90 |
| switch1 | access-switch | 44.150 | 47.150 | 97 | 32 |
| switch1 | host2 | 44.150 | 47.150 | 37 | 90 |
| switch1 | lo | 44.150 | 47.150 | 1 | 1 |
| switch1 | mgmt | 44.150 | 47.150 | 28 | 25 |
| switch2 | ether1 | 43.869 | 46.869 | 24 | 21 |
| switch2 | ether2 | 43.869 | 46.869 | 9 | 13 |
| switch2 | ether3 | 43.869 | 46.869 | 34 | 90 |
| switch2 | ether4 | 43.869 | 46.869 | 90 | 33 |
| switch2 | access-switch | 43.869 | 46.869 | 34 | 90 |
| switch2 | host2 | 43.869 | 46.869 | 90 | 33 |
| switch2 | mgmt | 43.869 | 46.869 | 24 | 21 |
| access-switch | ether1 | 43.870 | 46.870 | 31 | 23 |
| access-switch | ether2 | 43.870 | 46.870 | 33 | 97 |
| access-switch | ether3 | 43.870 | 46.870 | 90 | 34 |
| access-switch | ether4 | 43.870 | 46.870 | 122 | 118 |
| access-switch | mgmt | 43.870 | 46.870 | 31 | 23 |
| access-switch | uplink | 43.870 | 46.870 | 123 | 131 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 473 samples, 0 unreachable, longest interval 0.121212 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.035 | 4.068 | 121 | 43 |
| host2 | eth2 | -0.035 | 4.068 | 43 | 122 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.068 | 8.072 | 121 | 42 |
| host2 | eth2 | 4.068 | 8.072 | 43 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.072 | 44.176 | 563 | 205 |
| host2 | eth2 | 8.072 | 44.176 | 888 | 1258 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 44.176 | 47.179 | 91 | 38 |
| host2 | eth2 | 44.176 | 47.179 | 34 | 92 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.585907 to 48.7149 s, switch1 -0.544253 to 48.7499 s, switch2 -0.500992 to 48.7911 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.585907 to 48.7149 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.585907 to 48.7149 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.500992 to 48.7911 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.225 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -0.616 | state | lab state before the test, try 1: pass |
| -0.586 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.544 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.501 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.497 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.137 | state | check before the steps: pass |
| -0.137 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.137 | state | All three switches run RSTP. pass |
| -0.137 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.137 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.137 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.137 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.136 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.136 | state | watching host bonds on host2 |
| -0.136 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.135 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.135 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:92:03 |
| -0.135 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:92:03 |
| -0.135 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.116 | capture | started at access-switch:eth1 |
| -0.066 | capture | started at access-switch:eth2 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.179 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.179 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.179 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.179 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.179 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.179 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.122 | quiet window | clean |
| 4.122 | step | Baseline |
| 5.179 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.180 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.180 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.179 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.180 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.180 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.122 | step | Reboot switch1 with its cables down |
| 8.241 | reboot | dispatching the reboot to switch1 |
| 8.271 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.271 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.272 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.272 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.272 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.272 | switch2 log | bridge,warning "bridge" peer link down |
| 8.273 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.273 | switch1 log | bridge,warning "bridge" peer link down |
| 8.276 | reboot | switch1 command returned: accepted |
| 8.412 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.421 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.316 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.421 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.313 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.528 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.572 | host2 eth1 | carrier yes → no; between 8.471 and 8.655 s |
| 8.598 | cable | switch1:eth3 set down |
| 8.606 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 7 ms |
| 8.620 | cable | switch1:eth1 set down |
| 8.621 | cable | switch1:eth1 down at both ends |
| 8.622 | cable | switch1:eth2 set down |
| 8.622 | cable | switch1:eth2 down at both ends |
| 8.710 | switch2 log | interface,info ether2 link down |
| 8.772 | host2 eth1 | eligible yes → no; between 8.672 and 8.827 s |
| 8.865 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.865 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.132 | access-switch log | interface,info ether2 link down |
| 9.512 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.512 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.512 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.510 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.511 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.511 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.512 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.512 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.512 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.869 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.296 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.297 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.305 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.348 | cable | switch1:eth3 set up |
| 15.353 | cable | switch1:eth1 set up |
| 15.354 | cable | switch1:eth1 up at both ends |
| 15.354 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 6 ms |
| 15.359 | cable | switch1:eth2 set up |
| 15.359 | cable | switch1:eth2 up at both ends |
| 15.378 | host2 eth1 | carrier no → yes; between 15.277 and 15.443 s |
| 15.478 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:5e:92:03 → 00:00:00:00:00:00; between 15.377 and 15.533 s |
| 15.512 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.512 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.512 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.711 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.132 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.511 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.511 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.511 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.511 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.511 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.511 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.313 | switch1 log | bridge,warning "bridge" peer link down |
| 21.509 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.510 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.510 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.858 | recovery | full lab state after reboot of switch1: fail |
| 23.273 | switch2 log | bridge,stp ether2:0  learning |
| 23.273 | switch1 log | bridge,stp ether2:0  learning |
| 23.273 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.273 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.273 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.273 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.273 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.273 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.273 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.273 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.273 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.278 | switch1 log | interface,info access-switch link up |
| 23.286 | switch1 log | interface,info host2 link up |
| 23.287 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.288 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.288 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.288 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.288 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.288 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.294 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.294 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.294 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.294 | switch1 log | bridge,stp host2:0  learning |
| 23.294 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.295 | switch1 log | bridge,stp host2:0  forwarding |
| 23.308 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.308 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.513 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:5e:92:03; between 23.412 and 23.577 s |
| 23.867 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.148 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.362 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.362 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.515 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.515 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.814 | host2 eth1 | eligible no → yes; between 25.714 and 25.869 s |
| 25.876 | host1-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 5, access-switch:eth2 5 of 5, host2:eth1 0 of 5, host2:eth2 5 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5; lost replies seen at access-switch:eth1 0 of 5, access-switch:eth2 0 of 5, host2:eth1 5 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 25.892 | host2-to-host1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.625 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 5, access-switch:eth2 0 of 5, host2:eth1 5 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 25.892 | host1-via-switch1-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination; lost requests seen at access-switch:eth1 5 of 5, access-switch:eth2 0 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 26.362 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.362 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.362 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.363 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 26.363 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.363 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.363 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.363 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.363 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.363 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 26.363 | switch1 log | bridge,stp access-switch:0  learning |
| 26.363 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 26.364 | switch1 log | bridge,stp access-switch:0  forwarding |
| 26.364 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 26.364 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 26.364 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 26.364 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.364 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 26.364 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 26.364 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.364 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.209 | recovery | full lab state after reboot of switch1: pass |
| 28.362 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.363 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.363 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.512 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.362 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 29.362 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 30.362 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.363 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.363 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.362 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.363 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.363 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.363 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.363 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.363 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.363 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.363 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.363 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.363 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.364 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.364 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.364 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.364 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.364 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.364 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.364 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.364 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.210 | step | Reboot recovery |
| 44.364 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.365 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.365 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.364 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.364 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.364 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.210 | state | MLAG-state sampling stopped |
| 47.243 | state | host-bond sampling stopped |
| 47.243 | steps | last step ended |
| 48.180 | state | check after the steps: pass |
| 48.180 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.180 | state | All three switches run RSTP. pass |
| 48.180 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 48.180 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 48.180 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.180 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.180 | streams | measurement ended; captures wait for final replies |
| 48.364 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.364 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.364 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.694 | stopped | captures and streams stopped |
| 48.715 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.750 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.791 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.793 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
