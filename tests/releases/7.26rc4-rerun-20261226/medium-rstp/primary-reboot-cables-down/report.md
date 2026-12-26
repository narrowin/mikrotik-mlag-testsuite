# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 14 at one ping every 100 ms | 1.04002 to 1.24904 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 13 at one ping every 100 ms | 1.04001 to 1.24801 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 14 at one ping every 100 ms | 1.04001 to 1.24796 s | pass |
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

- Uptime before dispatch was 48 s. The switch reported 9 s at +11.8225 s.
- QEMU reported the switch's reset at +0.297715 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.406977 s.
- The switch started its port behind switch1:eth1 at +6.7451 s, and that cable was up at both ends by +6.78469 s.
- The switch started its port behind switch1:eth2 at +6.7476 s, and that cable was up at both ends by +6.79334 s.
- The switch started its port behind switch1:eth3 at +6.74832 s, and that cable was up at both ends by +6.79154 s.
- Full lab state was pass at +26.1627 s, against a 60 s limit.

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
- switch1:eth1 · 236 frames (120 from 52:54:00:50:40:01, 116 from 52:54:00:5e:de:01), most in 10 s: 90, from 23.2624 s (Reboot switch1 with its cables down), most in 1 s: 35 · pass.
- switch2:eth1 · 236 frames (120 from 52:54:00:50:40:01, 116 from 52:54:00:5e:de:01), most in 10 s: 90, from 23.2624 s (Reboot switch1 with its cables down), most in 1 s: 35 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 49 samples, 2 unreachable, longest interval 5.00513 s.
- switch2 · 54 samples, 0 unreachable, longest interval 1.00029 s.
- access-switch · 54 samples, 0 unreachable, longest interval 1.00032 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.867 s; first unreachable sample: switch1 at 8.866 s; traffic back: host1-to-host2 at 26.903 s, host2-to-host1 at 26.911 s, host1-via-switch1-to-host2 at 26.927 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.135 | 3.866 | 180 | 134 |
| switch1 | ether2 | -0.135 | 3.866 | 21 | 21 |
| switch1 | ether3 | -0.135 | 3.866 | 125 | 51 |
| switch1 | ether4 | -0.135 | 3.866 | 49 | 122 |
| switch1 | access-switch | -0.135 | 3.866 | 125 | 51 |
| switch1 | host2 | -0.135 | 3.866 | 49 | 122 |
| switch1 | mgmt | -0.135 | 3.866 | 180 | 133 |
| switch2 | ether1 | -0.134 | 3.866 | 191 | 149 |
| switch2 | ether2 | -0.134 | 3.866 | 24 | 23 |
| switch2 | ether3 | -0.134 | 3.866 | 46 | 128 |
| switch2 | ether4 | -0.134 | 3.866 | 126 | 47 |
| switch2 | access-switch | -0.134 | 3.866 | 46 | 128 |
| switch2 | host2 | -0.134 | 3.866 | 126 | 47 |
| switch2 | mgmt | -0.134 | 3.866 | 190 | 148 |
| access-switch | ether1 | -0.133 | 3.868 | 203 | 146 |
| access-switch | ether2 | -0.133 | 3.868 | 49 | 124 |
| access-switch | ether3 | -0.133 | 3.868 | 125 | 43 |
| access-switch | ether4 | -0.133 | 3.868 | 157 | 152 |
| access-switch | lo | -0.133 | 3.868 | 1 | 1 |
| access-switch | mgmt | -0.133 | 3.868 | 204 | 147 |
| access-switch | uplink | -0.133 | 3.868 | 174 | 167 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.866 | 7.866 | 32 | 29 |
| switch1 | ether2 | 3.866 | 7.866 | 10 | 10 |
| switch1 | ether3 | 3.866 | 7.866 | 121 | 42 |
| switch1 | ether4 | 3.866 | 7.866 | 43 | 119 |
| switch1 | access-switch | 3.866 | 7.866 | 121 | 42 |
| switch1 | host2 | 3.866 | 7.866 | 43 | 119 |
| switch1 | mgmt | 3.866 | 7.866 | 32 | 29 |
| switch2 | ether1 | 3.866 | 7.866 | 32 | 30 |
| switch2 | ether2 | 3.866 | 7.866 | 10 | 10 |
| switch2 | ether3 | 3.866 | 7.866 | 45 | 120 |
| switch2 | ether4 | 3.866 | 7.866 | 121 | 45 |
| switch2 | access-switch | 3.866 | 7.866 | 45 | 120 |
| switch2 | host2 | 3.866 | 7.866 | 121 | 45 |
| switch2 | mgmt | 3.866 | 7.866 | 32 | 29 |
| access-switch | ether1 | 3.868 | 7.868 | 42 | 30 |
| access-switch | ether2 | 3.868 | 7.868 | 42 | 121 |
| access-switch | ether3 | 3.868 | 7.868 | 120 | 45 |
| access-switch | ether4 | 3.868 | 7.868 | 156 | 156 |
| access-switch | mgmt | 3.868 | 7.868 | 42 | 30 |
| access-switch | uplink | 3.868 | 7.868 | 162 | 166 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.866 | 50.129 | 561 | 426 |
| switch1 | ether2 | 7.866 | 50.129 | 101 | 92 |
| switch1 | ether3 | 7.866 | 50.129 | 717 | 273 |
| switch1 | ether4 | 7.866 | 50.129 | 262 | 721 |
| switch1 | access-switch | 7.866 | 50.129 | 717 | 273 |
| switch1 | bridge | 7.866 | 50.129 | 8 | 0 |
| switch1 | host2 | 7.866 | 50.129 | 262 | 721 |
| switch1 | lo | 7.866 | 50.129 | 2 | 2 |
| switch1 | mgmt | 7.866 | 50.129 | 534 | 406 |
| switch2 | ether1 | 7.866 | 49.870 | 517 | 413 |
| switch2 | ether2 | 7.866 | 49.870 | 96 | 108 |
| switch2 | ether3 | 7.866 | 49.870 | 959 | 1414 |
| switch2 | ether4 | 7.866 | 49.870 | 1418 | 946 |
| switch2 | access-switch | 7.866 | 49.870 | 959 | 1414 |
| switch2 | bridge | 7.866 | 49.870 | 4 | 0 |
| switch2 | host2 | 7.866 | 49.870 | 1418 | 946 |
| switch2 | lo | 7.866 | 49.870 | 1 | 1 |
| switch2 | mgmt | 7.866 | 49.870 | 518 | 412 |
| access-switch | ether1 | 7.868 | 49.872 | 521 | 415 |
| access-switch | ether2 | 7.868 | 49.872 | 279 | 730 |
| access-switch | ether3 | 7.868 | 49.872 | 1414 | 959 |
| access-switch | ether4 | 7.868 | 49.872 | 1599 | 1610 |
| access-switch | lo | 7.868 | 49.872 | 1 | 1 |
| access-switch | mgmt | 7.868 | 49.872 | 523 | 415 |
| access-switch | uplink | 7.868 | 49.872 | 1693 | 1689 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 50.129 | 53.130 | 24 | 22 |
| switch1 | ether2 | 50.129 | 53.130 | 7 | 11 |
| switch1 | ether3 | 50.129 | 53.130 | 90 | 31 |
| switch1 | ether4 | 50.129 | 53.130 | 31 | 90 |
| switch1 | access-switch | 50.129 | 53.130 | 90 | 31 |
| switch1 | host2 | 50.129 | 53.130 | 31 | 90 |
| switch1 | mgmt | 50.129 | 53.130 | 24 | 22 |
| switch2 | ether1 | 49.870 | 52.871 | 24 | 22 |
| switch2 | ether2 | 49.870 | 52.871 | 11 | 7 |
| switch2 | ether3 | 49.870 | 52.871 | 37 | 90 |
| switch2 | ether4 | 49.870 | 52.871 | 95 | 32 |
| switch2 | access-switch | 49.870 | 52.871 | 37 | 90 |
| switch2 | host2 | 49.870 | 52.871 | 95 | 32 |
| switch2 | lo | 49.870 | 52.871 | 1 | 1 |
| switch2 | mgmt | 49.870 | 52.871 | 26 | 24 |
| access-switch | ether1 | 49.872 | 52.872 | 25 | 22 |
| access-switch | ether2 | 49.872 | 52.872 | 32 | 91 |
| access-switch | ether3 | 49.872 | 52.872 | 90 | 37 |
| access-switch | ether4 | 49.872 | 52.872 | 120 | 116 |
| access-switch | mgmt | 49.872 | 52.872 | 25 | 22 |
| access-switch | uplink | 49.872 | 52.872 | 122 | 128 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 534 samples, 0 unreachable, longest interval 0.128244 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.034 | 4.070 | 121 | 47 |
| host2 | eth2 | -0.034 | 4.070 | 43 | 124 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.070 | 8.074 | 122 | 44 |
| host2 | eth2 | 4.070 | 8.074 | 46 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.074 | 50.372 | 744 | 273 |
| host2 | eth2 | 8.074 | 50.372 | 949 | 1428 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 50.372 | 53.375 | 87 | 31 |
| host2 | eth2 | 50.372 | 53.375 | 31 | 91 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.575824 to 54.9146 s, switch1 -0.539666 to 54.9634 s, switch2 -0.491072 to 54.9942 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.575824 to 54.9146 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.575824 to 54.9146 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.491072 to 54.9942 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.207 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -0.606 | state | lab state before the test, try 1: pass |
| -0.576 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.540 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.491 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.482 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.435 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.435 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.435 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.135 | state | check before the steps: pass |
| -0.135 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.135 | state | All three switches run RSTP. pass |
| -0.135 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.135 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.135 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.135 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.135 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.135 | state | watching host bonds on host2 |
| -0.135 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.134 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.134 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:40:03 |
| -0.134 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:40:03 |
| -0.133 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.115 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.572 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.572 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.572 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.571 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.572 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.572 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.122 | quiet window | clean |
| 4.122 | step | Baseline |
| 5.572 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.572 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.572 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.572 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.573 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.573 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.122 | step | Reboot switch1 with its cables down |
| 8.230 | reboot | dispatching the reboot to switch1 |
| 8.266 | reboot | switch1 command returned: accepted |
| 8.267 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.267 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.268 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.268 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.268 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.268 | switch2 log | bridge,warning "bridge" peer link down |
| 8.269 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.269 | switch1 log | bridge,warning "bridge" peer link down |
| 8.395 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.213 to 0.416 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3; lost replies seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.415 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.423 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.528 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.575 | host2 eth1 | carrier yes → no; between 8.474 and 8.642 s |
| 8.625 | cable | switch1:eth3 set down |
| 8.634 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 8 ms |
| 8.636 | cable | switch1:eth2 set down |
| 8.637 | cable | switch1:eth2 down at both ends |
| 8.637 | cable | switch1:eth1 set down |
| 8.637 | cable | switch1:eth1 down at both ends |
| 8.675 | host2 eth1 | eligible yes → no; between 8.574 and 8.740 s |
| 8.866 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.867 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.092 | switch2 log | interface,info ether2 link down |
| 9.597 | access-switch log | interface,info ether2 link down |
| 10.262 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.262 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.262 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 12.263 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.262 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.262 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.262 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.871 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.975 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.978 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.979 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.981 | host2 eth1 | carrier no → yes; between 14.880 and 15.038 s |
| 15.015 | cable | switch1:eth1 set up |
| 15.015 | cable | switch1:eth1 up at both ends |
| 15.019 | cable | switch1:eth3 set up |
| 15.022 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 15.023 | cable | switch1:eth2 set up |
| 15.024 | cable | switch1:eth2 up at both ends |
| 15.081 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:50:40:03 → 00:00:00:00:00:00; between 14.981 and 15.137 s |
| 15.094 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.599 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.262 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.262 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.262 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.262 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.263 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.978 | switch1 log | bridge,warning "bridge" peer link down |
| 21.483 | recovery | full lab state after reboot of switch1: fail |
| 22.263 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.264 | switch1 log | bridge,stp ether2:0  learning |
| 23.264 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.264 | switch2 log | bridge,stp ether2:0  learning |
| 23.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.265 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.266 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.266 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.266 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.266 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.266 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.266 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.270 | switch1 log | interface,info access-switch link up |
| 23.277 | switch1 log | interface,info host2 link up |
| 23.280 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.280 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.280 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.280 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.280 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.286 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.286 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.286 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.286 | switch1 log | bridge,stp host2:0  learning |
| 23.286 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.286 | switch1 log | bridge,stp host2:0  forwarding |
| 23.538 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:50:40:03; between 23.437 and 23.592 s |
| 23.868 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.965 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.965 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.127 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.013 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.840 | host2 eth1 | eligible no → yes; between 25.739 and 25.905 s |
| 25.863 | host1-to-host2 | 11 pings lost at one ping every 100 ms, traffic stopped for 1.04 to 1.249 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 11, access-switch:eth2 11 of 11, host2:eth1 0 of 11, host2:eth2 11 of 11, switch1:eth1 0 of 11, switch2:eth1 0 of 11; lost replies seen at access-switch:eth1 0 of 11, access-switch:eth2 0 of 11, host2:eth1 11 of 11, host2:eth2 0 of 11, switch1:eth1 0 of 11, switch2:eth1 0 of 11 |
| 25.871 | host2-to-host1 | 11 pings lost at one ping every 100 ms, traffic stopped for 1.04 to 1.248 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 11, access-switch:eth2 0 of 11, host2:eth1 11 of 11, host2:eth2 0 of 11, switch1:eth1 0 of 11, switch2:eth1 0 of 11 |
| 25.887 | host1-via-switch1-to-host2 | 11 pings lost at one ping every 100 ms, traffic stopped for 1.04 to 1.248 s, request absent at destination; lost requests seen at access-switch:eth1 11 of 11, access-switch:eth2 0 of 11, host2:eth1 0 of 11, host2:eth2 0 of 11, switch1:eth1 0 of 11, switch2:eth1 0 of 11 |
| 26.013 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.262 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.262 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.005 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.005 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.005 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.005 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 27.005 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.005 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.005 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 27.006 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.006 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 27.006 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 27.006 | switch1 log | bridge,stp access-switch:0  learning |
| 27.006 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 27.006 | switch1 log | bridge,stp access-switch:0  forwarding |
| 27.006 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 27.006 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 27.006 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 27.006 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.006 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.006 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.007 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 27.007 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 27.938 | recovery | full lab state after reboot of switch1: fail |
| 29.013 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.013 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.013 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.262 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 30.013 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 30.013 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 31.013 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.013 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.013 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.015 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.015 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.015 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.393 | recovery | full lab state after reboot of switch1: pass |
| 35.023 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.024 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.024 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.024 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.034 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.034 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.034 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.053 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.054 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.054 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.063 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.064 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.064 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.064 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.064 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.064 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.075 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.075 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.075 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.075 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.075 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.075 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.393 | step | Reboot recovery |
| 51.075 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.075 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.075 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.075 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.075 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.075 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.394 | state | MLAG-state sampling stopped |
| 53.429 | state | host-bond sampling stopped |
| 53.430 | steps | last step ended |
| 54.368 | state | check after the steps: pass |
| 54.368 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 54.368 | state | All three switches run RSTP. pass |
| 54.368 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 54.368 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 54.368 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 54.368 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 54.368 | streams | measurement ended; captures wait for final replies |
| 54.880 | stopped | captures and streams stopped |
| 54.915 | access-switch log | script,info networka primary-reboot-cables-down end |
| 54.963 | switch1 log | script,info networka primary-reboot-cables-down end |
| 54.994 | switch2 log | script,info networka primary-reboot-cables-down end |
| 54.999 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
