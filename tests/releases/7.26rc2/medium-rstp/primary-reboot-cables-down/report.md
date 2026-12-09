# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 120 at one ping every 100 ms | 10.919 to 11.128 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 120 at one ping every 100 ms | 10.9111 to 11.119 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 120 at one ping every 100 ms | 10.92 to 11.127 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 106 at one ping every 100 ms | 10.92 to 11.129 s | fail |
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

- Uptime before dispatch was 97 s. The switch reported 9 s at +12.0886 s.
- QEMU reported the switch's reset at +0.2905 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.358046 s.
- The switch started its port behind switch1:eth1 at +7.01246 s, and that cable was up at both ends by +7.05494 s.
- The switch started its port behind switch1:eth2 at +7.01523 s, and that cable was up at both ends by +7.05924 s.
- The switch started its port behind switch1:eth3 at +7.01818 s, and that cable was up at both ends by +7.05452 s.
- Full lab state was pass at +26.3616 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 2 unreachable, longest interval 5.00553 s.
- switch2 · 54 samples, 0 unreachable, longest interval 1.0003 s.
- access-switch · 54 samples, 0 unreachable, longest interval 1.00054 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.868 s; first unreachable sample: switch1 at 8.867 s; traffic back: host1-to-host2 at 19.228 s, host2-to-host1 at 19.220 s, host1-via-switch1-to-host2 at 19.236 s, host1-via-switch2-to-host2 at 19.244 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.134 | 3.867 | 127 | 101 |
| switch1 | ether2 | -0.134 | 3.867 | 16 | 16 |
| switch1 | ether3 | -0.134 | 3.867 | 93 | 33 |
| switch1 | ether4 | -0.134 | 3.867 | 34 | 90 |
| switch1 | access-switch | -0.134 | 3.867 | 93 | 33 |
| switch1 | host2 | -0.134 | 3.867 | 45 | 121 |
| switch1 | mgmt | -0.134 | 3.867 | 135 | 106 |
| switch2 | ether1 | -0.133 | 3.867 | 136 | 111 |
| switch2 | ether2 | -0.133 | 3.867 | 18 | 18 |
| switch2 | ether3 | -0.133 | 3.867 | 44 | 120 |
| switch2 | ether4 | -0.133 | 3.867 | 121 | 45 |
| switch2 | access-switch | -0.133 | 3.867 | 44 | 120 |
| switch2 | host2 | -0.133 | 3.867 | 121 | 45 |
| switch2 | mgmt | -0.133 | 3.867 | 135 | 110 |
| access-switch | ether1 | -0.133 | 3.868 | 70 | 56 |
| access-switch | ether2 | -0.133 | 3.868 | 42 | 121 |
| access-switch | ether3 | -0.133 | 3.868 | 117 | 41 |
| access-switch | ether4 | -0.133 | 3.868 | 152 | 152 |
| access-switch | mgmt | -0.133 | 3.868 | 70 | 56 |
| access-switch | uplink | -0.133 | 3.868 | 159 | 162 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.867 | 7.867 | 34 | 28 |
| switch1 | ether2 | 3.867 | 7.867 | 15 | 10 |
| switch1 | ether3 | 3.867 | 7.867 | 129 | 45 |
| switch1 | ether4 | 3.867 | 7.867 | 49 | 123 |
| switch1 | access-switch | 3.867 | 7.867 | 129 | 45 |
| switch1 | host2 | 3.867 | 7.867 | 48 | 120 |
| switch1 | lo | 3.867 | 7.867 | 1 | 1 |
| switch1 | mgmt | 3.867 | 7.867 | 36 | 31 |
| switch2 | ether1 | 3.867 | 7.867 | 32 | 29 |
| switch2 | ether2 | 3.867 | 7.867 | 10 | 15 |
| switch2 | ether3 | 3.867 | 7.867 | 46 | 122 |
| switch2 | ether4 | 3.867 | 7.867 | 122 | 46 |
| switch2 | access-switch | 3.867 | 7.867 | 46 | 122 |
| switch2 | host2 | 3.867 | 7.867 | 122 | 46 |
| switch2 | mgmt | 3.867 | 7.867 | 32 | 29 |
| access-switch | ether1 | 3.868 | 7.868 | 36 | 28 |
| access-switch | ether2 | 3.868 | 7.868 | 44 | 126 |
| access-switch | ether3 | 3.868 | 7.868 | 122 | 46 |
| access-switch | ether4 | 3.868 | 7.868 | 162 | 158 |
| access-switch | mgmt | 3.868 | 7.868 | 36 | 28 |
| access-switch | uplink | 3.868 | 7.868 | 166 | 172 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.867 | 50.091 | 553 | 417 |
| switch1 | ether2 | 7.867 | 50.091 | 99 | 93 |
| switch1 | ether3 | 7.867 | 50.091 | 687 | 262 |
| switch1 | ether4 | 7.867 | 50.091 | 249 | 698 |
| switch1 | access-switch | 7.867 | 50.091 | 687 | 262 |
| switch1 | bridge | 7.867 | 50.091 | 9 | 0 |
| switch1 | host2 | 7.867 | 50.091 | 249 | 698 |
| switch1 | lo | 7.867 | 50.091 | 2 | 2 |
| switch1 | mgmt | 7.867 | 50.091 | 525 | 397 |
| switch2 | ether1 | 7.867 | 49.872 | 516 | 409 |
| switch2 | ether2 | 7.867 | 49.872 | 98 | 108 |
| switch2 | ether3 | 7.867 | 49.872 | 644 | 994 |
| switch2 | ether4 | 7.867 | 49.872 | 996 | 632 |
| switch2 | access-switch | 7.867 | 49.872 | 644 | 994 |
| switch2 | bridge | 7.867 | 49.872 | 4 | 0 |
| switch2 | host2 | 7.867 | 49.872 | 996 | 632 |
| switch2 | lo | 7.867 | 49.872 | 1 | 1 |
| switch2 | mgmt | 7.867 | 49.872 | 517 | 407 |
| access-switch | ether1 | 7.868 | 49.873 | 544 | 422 |
| access-switch | ether2 | 7.868 | 49.873 | 273 | 724 |
| access-switch | ether3 | 7.868 | 49.873 | 994 | 644 |
| access-switch | ether4 | 7.868 | 49.873 | 1173 | 1504 |
| access-switch | lo | 7.868 | 49.873 | 1 | 1 |
| access-switch | mgmt | 7.868 | 49.873 | 545 | 419 |
| access-switch | uplink | 7.868 | 49.873 | 1267 | 1368 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 50.091 | 53.091 | 25 | 23 |
| switch1 | ether2 | 50.091 | 53.091 | 6 | 7 |
| switch1 | ether3 | 50.091 | 53.091 | 90 | 32 |
| switch1 | ether4 | 50.091 | 53.091 | 32 | 89 |
| switch1 | access-switch | 50.091 | 53.091 | 90 | 32 |
| switch1 | host2 | 50.091 | 53.091 | 32 | 89 |
| switch1 | mgmt | 50.091 | 53.091 | 25 | 23 |
| switch2 | ether1 | 49.872 | 52.872 | 24 | 23 |
| switch2 | ether2 | 49.872 | 52.872 | 7 | 6 |
| switch2 | ether3 | 49.872 | 52.872 | 33 | 92 |
| switch2 | ether4 | 49.872 | 52.872 | 92 | 33 |
| switch2 | access-switch | 49.872 | 52.872 | 33 | 92 |
| switch2 | host2 | 49.872 | 52.872 | 92 | 33 |
| switch2 | mgmt | 49.872 | 52.872 | 24 | 23 |
| access-switch | ether1 | 49.873 | 52.873 | 23 | 19 |
| access-switch | ether2 | 49.873 | 52.873 | 32 | 90 |
| access-switch | ether3 | 49.873 | 52.873 | 92 | 33 |
| access-switch | ether4 | 49.873 | 52.873 | 117 | 118 |
| access-switch | mgmt | 49.873 | 52.873 | 23 | 19 |
| access-switch | uplink | 49.873 | 52.873 | 124 | 123 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 537 samples, 0 unreachable, longest interval 0.133496 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.033 | 4.071 | 121 | 43 |
| host2 | eth2 | -0.033 | 4.071 | 43 | 120 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.071 | 8.076 | 123 | 49 |
| host2 | eth2 | 4.071 | 8.076 | 47 | 125 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.076 | 50.597 | 748 | 271 |
| host2 | eth2 | 8.076 | 50.597 | 635 | 1012 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 50.597 | 53.600 | 88 | 31 |
| host2 | eth2 | 50.597 | 53.600 | 33 | 94 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -47.935 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -12.348 | state | lab state before the test, try 1: fail |
| -6.838 | state | lab state before the test, try 2: error |
| -1.496 | state | lab state before the test, try 3: pass |
| -1.470 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.447 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.409 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.400 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.400 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.400 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.400 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.135 | state | check before the steps: pass |
| -0.135 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.135 | state | All three switches run RSTP. pass |
| -0.135 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.135 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.135 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.135 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.134 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.134 | state | watching host bonds on host2 |
| -0.134 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.133 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:7e:59:03 |
| -0.133 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:7e:59:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.064 | capture | started at access-switch:eth2 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.593 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 1.593 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.593 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.135 | quiet window | clean |
| 4.135 | step | Baseline |
| 5.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.593 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.135 | step | Reboot switch1 with its cables down |
| 8.256 | reboot | dispatching the reboot to switch1 |
| 8.291 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.291 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.291 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.291 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.291 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 8.292 | reboot | switch1 command returned: accepted |
| 8.292 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.292 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.292 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.292 | access-switch log | bridge,stp uplink:0  discarding |
| 8.293 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.293 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.293 | switch2 log | bridge,warning "bridge" peer link down |
| 8.294 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.295 | switch1 log | bridge,warning "bridge" peer link down |
| 8.309 | host1-to-host2 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.919 to 11.128 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 106, access-switch:eth2 0 of 106, host2:eth1 0 of 106, host2:eth2 0 of 106, switch1:eth1 0 of 106, switch2:eth1 0 of 106 |
| 8.309 | host2-to-host1 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.911 to 11.119 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 106, access-switch:eth2 99 of 106, host2:eth1 3 of 106, host2:eth2 101 of 106, switch1:eth1 0 of 106, switch2:eth1 0 of 106 |
| 8.316 | host1-via-switch1-to-host2 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.92 to 11.127 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 106, access-switch:eth2 0 of 106, host2:eth1 0 of 106, host2:eth2 0 of 106, switch1:eth1 0 of 106, switch2:eth1 0 of 106 |
| 8.324 | host1-via-switch2-to-host2 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.92 to 11.129 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 106, access-switch:eth2 0 of 106, host2:eth1 0 of 106, host2:eth2 0 of 106, switch1:eth1 0 of 106, switch2:eth1 0 of 106 |
| 8.547 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.577 | host2 eth1 | carrier yes → no; between 8.476 and 8.626 s |
| 8.577 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:7e:59:03 → 52:54:00:c6:16:03; between 8.476 and 8.626 s |
| 8.602 | cable | switch1:eth3 set down |
| 8.607 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.612 | cable | switch1:eth1 set down |
| 8.612 | cable | switch1:eth1 down at both ends |
| 8.614 | cable | switch1:eth2 set down |
| 8.614 | cable | switch1:eth2 down at both ends |
| 8.677 | host2 eth1 | eligible yes → no; between 8.576 and 8.722 s |
| 8.777 | host2 eth2 | eligible no → yes; between 8.676 and 8.842 s |
| 8.867 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.868 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.877 | host2 eth2 | eligible yes → no; between 8.776 and 8.942 s |
| 9.177 | host2 eth2 | eligible no → yes; between 9.077 and 9.232 s |
| 9.293 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.294 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.294 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 9.294 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 9.308 | switch2 log | interface,info ether2 link down |
| 9.394 | access-switch log | interface,info ether2 link down |
| 11.293 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.293 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.293 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 11.293 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 13.293 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.294 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.294 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 13.294 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 13.324 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 13.324 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 13.324 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.324 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 13.324 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.324 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.324 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.324 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.325 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.325 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.873 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 15.269 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.271 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.274 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.283 | host2 eth1 | carrier no → yes; between 15.182 and 15.339 s |
| 15.294 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.295 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.295 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.295 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.295 | access-switch log | bridge,stp uplink:0  becomes Root |
| 15.295 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 15.295 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.295 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.295 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.295 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.307 | cable | switch1:eth3 set up |
| 15.311 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 15.311 | cable | switch1:eth1 set up |
| 15.311 | cable | switch1:eth1 up at both ends |
| 15.315 | cable | switch1:eth2 set up |
| 15.315 | cable | switch1:eth2 up at both ends |
| 15.397 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.483 | host2 eth1 | partner system 52:54:00:7e:59:03 → 00:00:00:00:00:00; between 15.382 and 15.530 s |
| 16.273 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.305 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.088 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 17.293 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.293 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.293 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.294 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.294 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.294 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.294 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 19.294 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 19.294 | access-switch log | bridge,stp uplink:0  learning |
| 19.294 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 19.296 | access-switch log | bridge,stp uplink:0  forwarding |
| 19.296 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 21.272 | switch1 log | bridge,warning "bridge" peer link down |
| 21.293 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.293 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.294 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.753 | recovery | full lab state after reboot of switch1: fail |
| 23.295 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.296 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.296 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.296 | switch1 log | bridge,stp ether2:0  learning |
| 23.296 | switch2 log | bridge,stp ether2:0  learning |
| 23.297 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.297 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.297 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.297 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.298 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.298 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.298 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.298 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.298 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.298 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.299 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.299 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.299 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.300 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.302 | switch1 log | interface,info access-switch link up |
| 23.308 | switch1 log | interface,info host2 link up |
| 23.309 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.310 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.310 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.310 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.310 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.310 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.315 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.315 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.315 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.315 | switch1 log | bridge,stp host2:0  learning |
| 23.315 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.315 | switch1 log | bridge,stp host2:0  forwarding |
| 23.419 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:7e:59:03; between 23.318 and 23.465 s |
| 23.419 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:c6:16:03 → 52:54:00:7e:59:03; between 23.318 and 23.465 s |
| 23.869 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.088 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.273 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.273 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.182 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.721 | host2 eth1 | eligible no → yes; between 25.620 and 25.766 s |
| 25.772 | host2-to-host1 | 14 pings lost at one ping every 100 ms, traffic stopped for 1.352 to 1.559 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 14, access-switch:eth2 0 of 14, host2:eth1 14 of 14, host2:eth2 0 of 14, switch1:eth1 0 of 14, switch2:eth1 0 of 14 |
| 25.780 | host1-to-host2 | 14 pings lost at one ping every 100 ms, traffic stopped for 1.352 to 1.56 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 14, access-switch:eth2 14 of 14, host2:eth1 0 of 14, host2:eth2 14 of 14, switch1:eth1 0 of 14, switch2:eth1 0 of 14; lost replies seen at access-switch:eth1 0 of 14, access-switch:eth2 0 of 14, host2:eth1 14 of 14, host2:eth2 0 of 14, switch1:eth1 0 of 14, switch2:eth1 0 of 14 |
| 25.788 | host1-via-switch1-to-host2 | 14 pings lost at one ping every 100 ms, traffic stopped for 1.353 to 1.56 s, request absent at destination; lost requests seen at access-switch:eth1 14 of 14, access-switch:eth2 0 of 14, host2:eth1 0 of 14, host2:eth2 0 of 14, switch1:eth1 0 of 14, switch2:eth1 0 of 14 |
| 26.182 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.295 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.295 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.185 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.185 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.185 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.185 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 27.185 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.185 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.185 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 27.185 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.185 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 27.186 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 27.186 | switch1 log | bridge,stp access-switch:0  learning |
| 27.186 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 27.186 | switch1 log | bridge,stp access-switch:0  forwarding |
| 27.186 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 27.186 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 27.186 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 27.186 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.186 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 27.186 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 27.186 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.186 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.188 | recovery | full lab state after reboot of switch1: fail |
| 29.183 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.184 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.184 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.294 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 30.183 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 30.183 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 31.183 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.183 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.183 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.184 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.184 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.184 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.618 | recovery | full lab state after reboot of switch1: pass |
| 35.183 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.183 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.183 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.184 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.185 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.185 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.184 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.184 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.184 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.184 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.184 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.184 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.185 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.185 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.185 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.185 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.185 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.185 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.185 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.185 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.185 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.185 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.185 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.185 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.618 | step | Reboot recovery |
| 51.185 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.185 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.185 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.185 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.185 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.185 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.619 | state | MLAG-state sampling stopped |
| 53.645 | state | host-bond sampling stopped |
| 53.645 | steps | last step ended |
| 55.186 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.186 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.186 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 55.475 | state | check after the steps: pass |
| 55.475 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 55.475 | state | All three switches run RSTP. pass |
| 55.475 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 55.475 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 55.475 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 55.475 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 55.475 | streams | measurement ended; captures wait for final replies |
| 55.988 | stopped | captures and streams stopped |
| 56.014 | access-switch log | script,info networka primary-reboot-cables-down end |
| 56.063 | switch1 log | script,info networka primary-reboot-cables-down end |
| 56.097 | switch2 log | script,info networka primary-reboot-cables-down end |
| 56.107 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
