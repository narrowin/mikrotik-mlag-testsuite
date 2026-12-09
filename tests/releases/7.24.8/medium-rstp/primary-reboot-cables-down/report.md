# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Not valid: host1-via-switch2-to-host2 sent a ping at least every 450 ms.
- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 135 at one ping every 100 ms | 13.7327 to 16.9212 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 159 at one ping every 100 ms | 16.2285 to 16.433 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 101 at one ping every 100 ms | at least 10.399 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 84 at one ping every 100 ms | at least 8.6355 s | fail |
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

- Uptime before dispatch was 49 s. The switch reported 9 s at +11.5695 s.
- QEMU reported the switch's reset at +0.276216 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.367754 s.
- The switch started its port behind switch1:eth1 at +6.47822 s, and that cable was up at both ends by +6.52385 s.
- The switch started its port behind switch1:eth2 at +6.48069 s, and that cable was up at both ends by +6.52506 s.
- The switch started its port behind switch1:eth3 at +6.48215 s, and that cable was up at both ends by +6.51947 s.
- Full lab state was pass at +19.5021 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 43 samples, 2 unreachable, longest interval 5.00509 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00017 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00022 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 peer port not running at 8.870 s; first unreachable sample: switch1 at 8.869 s; traffic back: host1-to-host2 at 22.458 s, host2-to-host1 at 24.954 s, host1-via-switch1-to-host2 at 18.825 s, host1-via-switch2-to-host2 at 17.265 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.132 | 3.869 | 198 | 144 |
| switch1 | ether2 | -0.132 | 3.869 | 26 | 26 |
| switch1 | ether3 | -0.132 | 3.869 | 129 | 48 |
| switch1 | ether4 | -0.132 | 3.869 | 47 | 124 |
| switch1 | access-switch | -0.132 | 3.869 | 129 | 48 |
| switch1 | host2 | -0.132 | 3.869 | 47 | 124 |
| switch1 | mgmt | -0.132 | 3.869 | 198 | 144 |
| switch2 | ether1 | -0.131 | 3.869 | 242 | 180 |
| switch2 | ether2 | -0.131 | 3.869 | 28 | 28 |
| switch2 | ether3 | -0.131 | 3.869 | 69 | 180 |
| switch2 | ether4 | -0.131 | 3.869 | 180 | 70 |
| switch2 | access-switch | -0.131 | 3.869 | 69 | 180 |
| switch2 | host2 | -0.131 | 3.869 | 180 | 70 |
| switch2 | mgmt | -0.131 | 3.869 | 241 | 179 |
| access-switch | ether1 | -0.130 | 3.871 | 185 | 138 |
| access-switch | ether2 | -0.130 | 3.871 | 45 | 124 |
| access-switch | ether3 | -0.130 | 3.871 | 121 | 44 |
| access-switch | ether4 | -0.130 | 3.871 | 152 | 152 |
| access-switch | mgmt | -0.130 | 3.871 | 185 | 138 |
| access-switch | uplink | -0.130 | 3.871 | 166 | 168 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.869 | 7.869 | 33 | 29 |
| switch1 | ether2 | 3.869 | 7.869 | 10 | 10 |
| switch1 | ether3 | 3.869 | 7.869 | 119 | 41 |
| switch1 | ether4 | 3.869 | 7.869 | 41 | 118 |
| switch1 | access-switch | 3.869 | 7.869 | 119 | 41 |
| switch1 | host2 | 3.869 | 7.869 | 41 | 118 |
| switch1 | mgmt | 3.869 | 7.869 | 33 | 29 |
| switch2 | ether1 | 3.869 | 7.870 | 31 | 23 |
| switch2 | ether2 | 3.869 | 7.870 | 10 | 10 |
| switch2 | ether3 | 3.869 | 7.870 | 42 | 117 |
| switch2 | ether4 | 3.869 | 7.870 | 118 | 42 |
| switch2 | access-switch | 3.869 | 7.870 | 42 | 117 |
| switch2 | host2 | 3.869 | 7.870 | 118 | 42 |
| switch2 | mgmt | 3.869 | 7.870 | 31 | 23 |
| access-switch | ether1 | 3.871 | 7.871 | 42 | 30 |
| access-switch | ether2 | 3.871 | 7.871 | 41 | 119 |
| access-switch | ether3 | 3.871 | 7.871 | 117 | 42 |
| access-switch | ether4 | 3.871 | 7.871 | 152 | 152 |
| access-switch | mgmt | 3.871 | 7.871 | 42 | 30 |
| access-switch | uplink | 3.871 | 7.871 | 158 | 161 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.869 | 43.091 | 453 | 343 |
| switch1 | ether2 | 7.869 | 43.091 | 85 | 85 |
| switch1 | ether3 | 7.869 | 43.091 | 555 | 199 |
| switch1 | ether4 | 7.869 | 43.091 | 199 | 615 |
| switch1 | access-switch | 7.869 | 43.091 | 555 | 199 |
| switch1 | bridge | 7.869 | 43.091 | 6 | 0 |
| switch1 | host2 | 7.869 | 43.091 | 199 | 615 |
| switch1 | mgmt | 7.869 | 43.091 | 424 | 324 |
| switch2 | ether1 | 7.870 | 42.873 | 419 | 335 |
| switch2 | ether2 | 7.870 | 42.873 | 89 | 90 |
| switch2 | ether3 | 7.870 | 42.873 | 312 | 582 |
| switch2 | ether4 | 7.870 | 42.873 | 581 | 305 |
| switch2 | access-switch | 7.870 | 42.873 | 312 | 582 |
| switch2 | bridge | 7.870 | 42.873 | 4 | 0 |
| switch2 | host2 | 7.870 | 42.873 | 581 | 305 |
| switch2 | mgmt | 7.870 | 42.873 | 420 | 333 |
| access-switch | ether1 | 7.871 | 42.874 | 442 | 331 |
| access-switch | ether2 | 7.871 | 42.874 | 209 | 580 |
| access-switch | ether3 | 7.871 | 42.874 | 582 | 312 |
| access-switch | ether4 | 7.871 | 42.874 | 726 | 1067 |
| access-switch | mgmt | 7.871 | 42.874 | 442 | 328 |
| access-switch | uplink | 7.871 | 42.874 | 791 | 892 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.091 | 46.092 | 25 | 23 |
| switch1 | ether2 | 43.091 | 46.092 | 11 | 11 |
| switch1 | ether3 | 43.091 | 46.092 | 95 | 36 |
| switch1 | ether4 | 43.091 | 46.092 | 37 | 90 |
| switch1 | access-switch | 43.091 | 46.092 | 95 | 36 |
| switch1 | host2 | 43.091 | 46.092 | 37 | 90 |
| switch1 | mgmt | 43.091 | 46.092 | 26 | 25 |
| switch2 | ether1 | 42.873 | 45.873 | 24 | 24 |
| switch2 | ether2 | 42.873 | 45.873 | 13 | 13 |
| switch2 | ether3 | 42.873 | 45.873 | 35 | 93 |
| switch2 | ether4 | 42.873 | 45.873 | 95 | 32 |
| switch2 | access-switch | 42.873 | 45.873 | 35 | 93 |
| switch2 | host2 | 42.873 | 45.873 | 95 | 32 |
| switch2 | mgmt | 42.873 | 45.873 | 25 | 26 |
| access-switch | ether1 | 42.874 | 45.874 | 26 | 22 |
| access-switch | ether2 | 42.874 | 45.874 | 36 | 95 |
| access-switch | ether3 | 42.874 | 45.874 | 93 | 35 |
| access-switch | ether4 | 42.874 | 45.874 | 123 | 116 |
| access-switch | mgmt | 42.874 | 45.874 | 27 | 24 |
| access-switch | uplink | 42.874 | 45.874 | 129 | 130 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 467 samples, 0 unreachable, longest interval 0.130131 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.030 | 4.074 | 121 | 42 |
| host2 | eth2 | -0.030 | 4.074 | 43 | 120 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.074 | 8.078 | 121 | 43 |
| host2 | eth2 | 4.074 | 8.078 | 43 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.078 | 43.678 | 657 | 219 |
| host2 | eth2 | 8.078 | 43.678 | 312 | 598 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 43.678 | 46.681 | 89 | 33 |
| host2 | eth2 | 43.678 | 46.681 | 32 | 95 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.098 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -1.503 | state | lab state before the test, try 1: pass |
| -1.471 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.426 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.392 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.390 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.547 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.547 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.547 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.133 | state | check before the steps: pass |
| -0.133 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.133 | state | All three switches run RSTP. pass |
| -0.133 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.133 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.133 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.133 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.133 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.133 | state | watching host bonds on host2 |
| -0.132 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.131 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.130 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:f6:03 |
| -0.130 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:f6:03 |
| -0.130 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.453 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.453 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.453 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.454 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.454 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.454 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.094 | quiet window | clean |
| 4.094 | step | Baseline |
| 5.454 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.454 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.454 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.454 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.454 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.454 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.094 | step | Reboot switch1 with its cables down |
| 8.206 | reboot | dispatching the reboot to switch1 |
| 8.241 | reboot | switch1 command returned: accepted |
| 8.417 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.418 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.426 | host1-via-switch1-to-host2 | 101 pings lost at one ping every 100 ms, traffic stopped for 10.399 to 16.777 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 101, access-switch:eth2 0 of 101, host2:eth1 0 of 101, host2:eth2 0 of 101, switch1:eth1 0 of 101, switch2:eth1 0 of 101 |
| 8.483 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.570 | cable | switch1:eth3 set down |
| 8.572 | cable | switch1:eth2 set down |
| 8.572 | cable | switch1:eth2 down at both ends |
| 8.572 | cable | switch1:eth1 set down |
| 8.572 | cable | switch1:eth1 down at both ends |
| 8.574 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.578 | host2 eth1 | carrier yes → no; between 8.478 and 8.643 s |
| 8.622 | switch2 log | interface,info ether2 link down |
| 8.626 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.626 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.626 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.626 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 8.626 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.626 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.626 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.626 | access-switch log | bridge,stp uplink:0  discarding |
| 8.626 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.626 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.626 | switch2 log | bridge,warning "bridge" peer link down |
| 8.629 | host1-via-switch2-to-host2 | 84 pings lost at one ping every 100 ms, traffic stopped for 8.636 to 17.08 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 84, access-switch:eth2 0 of 84, host2:eth1 0 of 84, host2:eth2 0 of 84, switch1:eth1 0 of 84, switch2:eth1 0 of 84 |
| 8.679 | host2 eth1 | eligible yes → no; between 8.578 and 8.743 s |
| 8.725 | host1-to-host2 | 133 pings lost at one ping every 100 ms, traffic stopped for 13.733 to 16.921 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 133, access-switch:eth2 0 of 133, host2:eth1 0 of 133, host2:eth2 0 of 133, switch1:eth1 0 of 133, switch2:eth1 0 of 133 |
| 8.725 | host2-to-host1 | 157 pings lost at one ping every 100 ms, traffic stopped for 16.229 to 16.433 s, late reply, request absent at destination; lost requests seen at access-switch:eth1 3 of 157, access-switch:eth2 80 of 157, host2:eth1 73 of 157, host2:eth2 84 of 157, switch1:eth1 0 of 157, switch2:eth1 0 of 157; lost replies seen at access-switch:eth1 0 of 157, access-switch:eth2 3 of 157, host2:eth1 0 of 157, host2:eth2 3 of 157, switch1:eth1 0 of 157, switch2:eth1 0 of 157 |
| 8.817 | access-switch log | interface,info ether2 link down |
| 8.869 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.870 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 8.879 | host2 eth2 | eligible yes → no, partner system 52:54:00:7c:f6:03 → 52:54:00:c0:67:03; between 8.778 and 8.928 s |
| 8.979 | host2 eth2 | aggregator 2 → 1; between 8.878 and 9.033 s |
| 9.279 | host2 eth2 | eligible no → yes; between 9.179 and 9.326 s |
| 9.335 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.335 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.335 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 9.335 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 11.334 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.334 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.334 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 11.334 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 13.335 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.335 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.335 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 13.335 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 13.826 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 13.826 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 13.826 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.826 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 13.826 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.826 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.826 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.684 | host2 eth1 | carrier no → yes; between 14.584 and 14.752 s |
| 14.685 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.687 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.689 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.722 | cable | switch1:eth3 set up |
| 14.726 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 14.730 | cable | switch1:eth1 set up |
| 14.730 | cable | switch1:eth1 up at both ends |
| 14.731 | cable | switch1:eth2 set up |
| 14.732 | cable | switch1:eth2 up at both ends |
| 14.784 | host2 eth1 | partner system 52:54:00:7c:f6:03 → 00:00:00:00:00:00; between 14.684 and 14.832 s |
| 14.815 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.826 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.826 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.826 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 14.874 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 14.985 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:7c:f6:03; between 14.884 and 15.049 s |
| 15.334 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.334 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.334 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.334 | access-switch log | bridge,stp uplink:0  becomes Root |
| 15.334 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.334 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 15.334 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.334 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210102 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.334 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.334 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.626 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.627 | switch2 log | bridge,stp ether2:0  becomes Designated |
| 15.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_PROPOSE |
| 15.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.687 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.687 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.687 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 15.688 | switch1 log | bridge,stp ether2:0  becomes Designated |
| 15.688 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_PROPOSE |
| 15.688 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 15.690 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 15.690 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.690 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.690 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.690 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.690 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.690 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.690 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 15.690 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.690 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.691 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.691 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.691 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.691 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.692 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.692 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.870 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.885 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:c0:67:03 → 52:54:00:7c:f6:03; between 15.785 and 15.951 s |
| 16.675 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.334 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.334 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.673 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.673 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.678 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.830 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 20.830 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 20.830 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 20.830 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 20.830 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 20.830 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_RETIRED |
| 20.830 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.830 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.830 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 20.830 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.830 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 21.228 | recovery | full lab state after reboot of switch1: fail |
| 22.683 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.826 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.827 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.827 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 22.827 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.827 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 23.494 | host2 eth1 | eligible no → yes; between 23.394 and 23.559 s |
| 24.684 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.684 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.684 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.684 | access-switch log | bridge,stp uplink:0  becomes Root |
| 24.684 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 24.684 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 24.684 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 24.684 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 24.684 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 24.684 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 24.684 | access-switch log | bridge,stp uplink:0  learning |
| 24.684 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 24.684 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 24.684 | access-switch log | bridge,stp uplink:0  forwarding |
| 24.684 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 24.684 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.684 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.684 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.685 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.685 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.685 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 24.685 | switch1 log | bridge,stp access-switch:0  learning |
| 24.685 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 24.685 | switch1 log | bridge,stp access-switch:0  forwarding |
| 24.685 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 24.685 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 24.685 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.685 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.685 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 24.685 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.686 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.686 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.680 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.680 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.680 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.338 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.680 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.680 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 27.709 | recovery | full lab state after reboot of switch1: pass |
| 28.684 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.684 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.684 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.684 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.684 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.684 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.684 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.684 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.684 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.684 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.684 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.684 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.685 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.685 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.685 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.685 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.685 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.685 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.685 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.685 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.685 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.685 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.685 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.685 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.709 | step | Reboot recovery |
| 44.686 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.686 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.686 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.685 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.685 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.685 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.709 | state | MLAG-state sampling stopped |
| 46.735 | state | host-bond sampling stopped |
| 46.735 | steps | last step ended |
| 48.543 | state | check after the steps: pass |
| 48.543 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.543 | state | All three switches run RSTP. pass |
| 48.543 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 48.543 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 48.543 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.543 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.543 | streams | measurement ended; captures wait for final replies |
| 48.684 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.684 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.684 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.056 | stopped | captures and streams stopped |
| 49.081 | access-switch log | script,info networka primary-reboot-cables-down end |
| 49.115 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.154 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.159 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
