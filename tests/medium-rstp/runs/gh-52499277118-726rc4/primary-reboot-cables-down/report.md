# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 10 at one ping every 100 ms | 0.727997 to 0.936016 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 10 at one ping every 100 ms | 0.728005 to 0.936001 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 10 at one ping every 100 ms | 0.727994 to 0.936012 s | pass |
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

- Uptime before dispatch was 113 s. The switch reported 9 s at +12.2193 s.
- QEMU reported the switch's reset at +0.299204 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.415564 s.
- The switch started its port behind switch1:eth1 at +7.12931 s, and that cable was up at both ends by +7.18684 s.
- The switch started its port behind switch1:eth2 at +7.1313 s, and that cable was up at both ends by +7.19039 s.
- The switch started its port behind switch1:eth3 at +7.13851 s, and that cable was up at both ends by +7.17842 s.
- Full lab state was pass at +20.0913 s, against a 60 s limit.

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
- switch1:eth1 · 223 frames (113 from 52:54:00:01:2e:01, 110 from 52:54:00:07:a4:01), most in 10 s: 97, from 23.3112 s (Reboot switch1 with its cables down), most in 1 s: 44 · pass.
- switch2:eth1 · 223 frames (113 from 52:54:00:01:2e:01, 110 from 52:54:00:07:a4:01), most in 10 s: 97, from 23.3112 s (Reboot switch1 with its cables down), most in 1 s: 44 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 42 samples, 2 unreachable, longest interval 6 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00009 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.866 s; first unreachable sample: switch1 at 8.866 s; traffic back: host1-to-host2 at 26.393 s, host2-to-host1 at 26.409 s, host1-via-switch1-to-host2 at 26.385 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.134 | 3.866 | 65 | 52 |
| switch1 | ether2 | -0.134 | 3.866 | 8 | 8 |
| switch1 | ether3 | -0.134 | 3.866 | 111 | 39 |
| switch1 | ether4 | -0.134 | 3.866 | 39 | 109 |
| switch1 | access-switch | -0.134 | 3.866 | 111 | 39 |
| switch1 | host2 | -0.134 | 3.866 | 39 | 109 |
| switch1 | mgmt | -0.134 | 3.866 | 65 | 52 |
| switch2 | ether1 | -0.134 | 3.866 | 63 | 53 |
| switch2 | ether2 | -0.134 | 3.866 | 8 | 8 |
| switch2 | ether3 | -0.134 | 3.866 | 39 | 109 |
| switch2 | ether4 | -0.134 | 3.866 | 109 | 39 |
| switch2 | access-switch | -0.134 | 3.866 | 39 | 109 |
| switch2 | host2 | -0.134 | 3.866 | 109 | 39 |
| switch2 | mgmt | -0.134 | 3.866 | 63 | 53 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.866 | 7.866 | 34 | 32 |
| switch1 | ether2 | 3.866 | 7.866 | 15 | 15 |
| switch1 | ether3 | 3.866 | 7.866 | 126 | 44 |
| switch1 | ether4 | 3.866 | 7.866 | 49 | 121 |
| switch1 | access-switch | 3.866 | 7.866 | 126 | 44 |
| switch1 | host2 | 3.866 | 7.866 | 49 | 121 |
| switch1 | lo | 3.866 | 7.866 | 1 | 1 |
| switch1 | mgmt | 3.866 | 7.866 | 36 | 34 |
| switch2 | ether1 | 3.866 | 7.866 | 32 | 32 |
| switch2 | ether2 | 3.866 | 7.866 | 15 | 15 |
| switch2 | ether3 | 3.866 | 7.866 | 46 | 122 |
| switch2 | ether4 | 3.866 | 7.866 | 127 | 43 |
| switch2 | access-switch | 3.866 | 7.866 | 46 | 122 |
| switch2 | host2 | 3.866 | 7.866 | 127 | 43 |
| switch2 | lo | 3.866 | 7.866 | 1 | 1 |
| switch2 | mgmt | 3.866 | 7.866 | 34 | 34 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.866 | 43.866 | 462 | 342 |
| switch1 | ether2 | 7.866 | 43.866 | 84 | 84 |
| switch1 | ether3 | 7.866 | 43.866 | 525 | 194 |
| switch1 | ether4 | 7.866 | 43.866 | 191 | 538 |
| switch1 | access-switch | 7.866 | 43.866 | 525 | 194 |
| switch1 | bridge | 7.866 | 43.866 | 8 | 0 |
| switch1 | host2 | 7.866 | 43.866 | 191 | 538 |
| switch1 | lo | 7.866 | 43.866 | 1 | 1 |
| switch1 | mgmt | 7.866 | 43.866 | 434 | 321 |
| switch2 | ether1 | 7.866 | 43.866 | 418 | 344 |
| switch2 | ether2 | 7.866 | 43.866 | 89 | 92 |
| switch2 | ether3 | 7.866 | 43.866 | 885 | 1235 |
| switch2 | ether4 | 7.866 | 43.866 | 1238 | 871 |
| switch2 | access-switch | 7.866 | 43.866 | 885 | 1235 |
| switch2 | bridge | 7.866 | 43.866 | 4 | 0 |
| switch2 | host2 | 7.866 | 43.866 | 1238 | 871 |
| switch2 | lo | 7.866 | 43.866 | 1 | 1 |
| switch2 | mgmt | 7.866 | 43.866 | 420 | 343 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.866 | 46.866 | 26 | 24 |
| switch1 | ether2 | 43.866 | 46.866 | 11 | 6 |
| switch1 | ether3 | 43.866 | 46.866 | 96 | 33 |
| switch1 | ether4 | 43.866 | 46.866 | 37 | 90 |
| switch1 | access-switch | 43.866 | 46.866 | 96 | 33 |
| switch1 | host2 | 43.866 | 46.866 | 37 | 90 |
| switch1 | lo | 43.866 | 46.866 | 1 | 1 |
| switch1 | mgmt | 43.866 | 46.866 | 28 | 26 |
| switch2 | ether1 | 43.866 | 46.866 | 24 | 23 |
| switch2 | ether2 | 43.866 | 46.866 | 6 | 11 |
| switch2 | ether3 | 43.866 | 46.866 | 32 | 89 |
| switch2 | ether4 | 43.866 | 46.866 | 90 | 32 |
| switch2 | access-switch | 43.866 | 46.866 | 32 | 89 |
| switch2 | host2 | 43.866 | 46.866 | 90 | 32 |
| switch2 | mgmt | 43.866 | 46.866 | 24 | 23 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 474 samples, 0 unreachable, longest interval 0.128104 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.034 | 4.070 | 121 | 43 |
| host2 | eth2 | -0.034 | 4.070 | 43 | 121 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.070 | 8.073 | 121 | 48 |
| host2 | eth2 | 4.070 | 8.073 | 43 | 126 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.073 | 44.335 | 578 | 210 |
| host2 | eth2 | 8.073 | 44.335 | 874 | 1245 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 44.335 | 47.338 | 91 | 37 |
| host2 | eth2 | 44.335 | 47.338 | 36 | 94 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.544845 to 48.8811 s, switch1 -0.511902 to 48.9207 s, switch2 -0.483107 to 48.9585 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.544845 to 48.8811 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.544845 to 48.8811 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.483107 to 48.9585 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.188 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -0.574 | state | lab state before the test, try 1: pass |
| -0.545 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.512 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.483 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.482 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.135 | state | check before the steps: pass |
| -0.135 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.135 | state | All three switches run RSTP. pass |
| -0.135 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.135 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.135 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.135 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.135 | state | watching MLAG state on switch1, switch2 |
| -0.135 | state | watching host bonds on host2 |
| -0.134 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.134 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.134 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:2e:03 |
| -0.134 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:2e:03 |
| -0.118 | capture | started at access-switch:eth1 |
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
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.782 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.782 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.782 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.782 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.782 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.782 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.161 | quiet window | clean |
| 4.161 | step | Baseline |
| 4.783 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.783 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.783 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.782 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.782 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.782 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.161 | step | Reboot switch1 with its cables down |
| 8.278 | reboot | dispatching the reboot to switch1 |
| 8.313 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.313 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.314 | reboot | switch1 command returned: accepted |
| 8.315 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.315 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.315 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.315 | switch2 log | bridge,warning "bridge" peer link down |
| 8.316 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.316 | switch1 log | bridge,warning "bridge" peer link down |
| 8.513 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.513 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.521 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.317 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.577 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.674 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.573 and 8.723 s |
| 8.675 | cable | switch1:eth3 set down |
| 8.679 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.692 | cable | switch1:eth2 set down |
| 8.692 | cable | switch1:eth2 down at both ends |
| 8.693 | cable | switch1:eth1 set down |
| 8.693 | cable | switch1:eth1 down at both ends |
| 8.851 | access-switch log | interface,info ether2 link down |
| 8.866 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.866 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.091 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.091 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.091 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.262 | switch2 log | interface,info ether2 link down |
| 11.090 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.090 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.090 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.091 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.091 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.091 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.092 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.092 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.092 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.407 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.409 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.416 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.452 | cable | switch1:eth3 set up |
| 15.456 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 15.464 | cable | switch1:eth1 set up |
| 15.465 | cable | switch1:eth1 up at both ends |
| 15.468 | cable | switch1:eth2 set up |
| 15.468 | cable | switch1:eth2 up at both ends |
| 15.480 | host2 eth1 | carrier no → yes; between 15.379 and 15.544 s |
| 15.580 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:01:2e:03 → 00:00:00:00:00:00; between 15.479 and 15.646 s |
| 15.851 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.866 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.260 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.090 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.090 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.090 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.091 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.091 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.091 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.091 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.091 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.091 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.400 | switch1 log | bridge,warning "bridge" peer link down |
| 21.924 | recovery | full lab state after reboot of switch1: fail |
| 23.090 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.091 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.091 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.312 | switch2 log | bridge,stp ether2:0  learning |
| 23.312 | switch1 log | bridge,stp ether2:0  learning |
| 23.312 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.313 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.313 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.314 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.314 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.314 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.314 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.314 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.314 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.317 | switch1 log | interface,info access-switch link up |
| 23.325 | switch1 log | interface,info host2 link up |
| 23.325 | switch1 log | interface,info host2 link down |
| 23.326 | switch1 log | interface,info host2 link up |
| 23.326 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.328 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.328 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.328 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.328 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.328 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.332 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.332 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.332 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.333 | switch1 log | bridge,stp host2:0  learning |
| 23.333 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.333 | switch1 log | bridge,stp host2:0  forwarding |
| 23.340 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.341 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.341 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.341 | switch1 log | bridge,stp host2:0  learning |
| 23.341 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.341 | switch1 log | bridge,stp host2:0  forwarding |
| 23.378 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:01:2e:03; between 23.278 and 23.427 s |
| 23.402 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.402 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.866 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.866 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.441 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.657 | host1-via-switch1-to-host2 | 8 pings lost at one ping every 100 ms, traffic stopped for 0.728 to 0.936 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 5 of 8, access-switch:eth2 3 of 8, host2:eth1 0 of 8, host2:eth2 3 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8; lost replies seen at access-switch:eth1 0 of 8, access-switch:eth2 0 of 8, host2:eth1 3 of 8, host2:eth2 0 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8 |
| 25.665 | host1-to-host2 | 8 pings lost at one ping every 100 ms, traffic stopped for 0.728 to 0.936 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 8, access-switch:eth2 8 of 8, host2:eth1 0 of 8, host2:eth2 8 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8; lost replies seen at access-switch:eth1 0 of 8, access-switch:eth2 0 of 8, host2:eth1 8 of 8, host2:eth2 0 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8 |
| 25.681 | host2-to-host1 | 8 pings lost at one ping every 100 ms, traffic stopped for 0.728 to 0.936 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 8, access-switch:eth2 0 of 8, host2:eth1 8 of 8, host2:eth2 0 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8 |
| 25.880 | host2 eth1 | eligible no → yes; between 25.780 and 25.934 s |
| 26.091 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.091 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.442 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.442 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 26.442 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.442 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.442 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.442 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.442 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 26.442 | switch1 log | bridge,stp access-switch:0  learning |
| 26.442 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 26.443 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.443 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 26.443 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 26.443 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.444 | switch1 log | bridge,stp access-switch:0  forwarding |
| 26.444 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 26.444 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 26.444 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 26.444 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.369 | recovery | full lab state after reboot of switch1: pass |
| 28.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.441 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.441 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.091 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.441 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 29.441 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 30.442 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.442 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.442 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.442 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.442 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.442 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.442 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.442 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.441 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.441 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.441 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.369 | step | Reboot recovery |
| 44.444 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.445 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.445 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.442 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.442 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.442 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.370 | state | MLAG-state sampling stopped |
| 47.402 | state | host-bond sampling stopped |
| 47.403 | steps | last step ended |
| 48.341 | state | check after the steps: pass |
| 48.341 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.341 | state | All three switches run RSTP. pass |
| 48.341 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 48.341 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 48.341 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.341 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.341 | streams | measurement ended; captures wait for final replies |
| 48.446 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.446 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.446 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.857 | stopped | captures and streams stopped |
| 48.881 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.921 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.958 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.960 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
