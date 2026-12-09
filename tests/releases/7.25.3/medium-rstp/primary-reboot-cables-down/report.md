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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 107 at one ping every 100 ms | 10.815 to 11.025 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 108 at one ping every 100 ms | 10.92 to 11.1289 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 108 at one ping every 100 ms | 10.9239 to 11.128 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 106 at one ping every 100 ms | 10.921 to 11.128 s | fail |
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

- Uptime before dispatch was 50 s. The switch reported 8 s at +11.3083 s.
- QEMU reported the switch's reset at +0.291036 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.381142 s.
- The switch started its port behind switch1:eth1 at +6.21714 s, and that cable was up at both ends by +6.2608 s.
- The switch started its port behind switch1:eth2 at +6.21799 s, and that cable was up at both ends by +6.26411 s.
- The switch started its port behind switch1:eth3 at +6.2193 s, and that cable was up at both ends by +6.25817 s.
- Full lab state was pass at +19.1884 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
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

- switch1 · 43 samples, 2 unreachable, longest interval 5.00522 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00031 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00025 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: access-switch None at 8.870 s; first unreachable sample: switch1 at 8.869 s; traffic back: host1-to-host2 at 20.366 s, host2-to-host1 at 20.382 s, host1-via-switch1-to-host2 at 20.382 s, host1-via-switch2-to-host2 at 20.383 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.132 | 3.868 | 218 | 161 |
| switch1 | ether2 | -0.132 | 3.868 | 26 | 26 |
| switch1 | ether3 | -0.132 | 3.868 | 137 | 51 |
| switch1 | ether4 | -0.132 | 3.868 | 50 | 133 |
| switch1 | access-switch | -0.132 | 3.868 | 137 | 51 |
| switch1 | host2 | -0.132 | 3.868 | 50 | 133 |
| switch1 | mgmt | -0.132 | 3.868 | 217 | 160 |
| switch2 | ether1 | -0.132 | 3.869 | 226 | 172 |
| switch2 | ether2 | -0.132 | 3.869 | 26 | 26 |
| switch2 | ether3 | -0.132 | 3.869 | 55 | 147 |
| switch2 | ether4 | -0.132 | 3.869 | 147 | 57 |
| switch2 | access-switch | -0.132 | 3.869 | 55 | 147 |
| switch2 | host2 | -0.132 | 3.869 | 147 | 57 |
| switch2 | mgmt | -0.132 | 3.869 | 225 | 171 |
| access-switch | ether1 | -0.131 | 3.870 | 180 | 141 |
| access-switch | ether2 | -0.131 | 3.870 | 45 | 125 |
| access-switch | ether3 | -0.131 | 3.870 | 121 | 45 |
| access-switch | ether4 | -0.131 | 3.870 | 152 | 152 |
| access-switch | mgmt | -0.131 | 3.870 | 179 | 140 |
| access-switch | uplink | -0.131 | 3.870 | 166 | 170 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.868 | 7.869 | 33 | 28 |
| switch1 | ether2 | 3.868 | 7.869 | 10 | 10 |
| switch1 | ether3 | 3.868 | 7.869 | 121 | 43 |
| switch1 | ether4 | 3.868 | 7.869 | 43 | 119 |
| switch1 | access-switch | 3.868 | 7.869 | 121 | 43 |
| switch1 | host2 | 3.868 | 7.869 | 43 | 119 |
| switch1 | mgmt | 3.868 | 7.869 | 33 | 28 |
| switch2 | ether1 | 3.869 | 7.869 | 32 | 31 |
| switch2 | ether2 | 3.869 | 7.869 | 10 | 10 |
| switch2 | ether3 | 3.869 | 7.869 | 43 | 118 |
| switch2 | ether4 | 3.869 | 7.869 | 119 | 43 |
| switch2 | access-switch | 3.869 | 7.869 | 43 | 118 |
| switch2 | host2 | 3.869 | 7.869 | 119 | 43 |
| switch2 | mgmt | 3.869 | 7.869 | 32 | 31 |
| access-switch | ether1 | 3.870 | 7.870 | 41 | 30 |
| access-switch | ether2 | 3.870 | 7.870 | 43 | 121 |
| access-switch | ether3 | 3.870 | 7.870 | 118 | 43 |
| access-switch | ether4 | 3.870 | 7.870 | 154 | 154 |
| access-switch | mgmt | 3.870 | 7.870 | 41 | 30 |
| access-switch | uplink | 3.870 | 7.870 | 161 | 164 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.869 | 43.120 | 443 | 350 |
| switch1 | ether2 | 7.869 | 43.120 | 90 | 90 |
| switch1 | ether3 | 7.869 | 43.120 | 709 | 241 |
| switch1 | ether4 | 7.869 | 43.120 | 243 | 689 |
| switch1 | access-switch | 7.869 | 43.120 | 709 | 242 |
| switch1 | bridge | 7.869 | 43.120 | 6 | 0 |
| switch1 | host2 | 7.869 | 43.120 | 243 | 690 |
| switch1 | mgmt | 7.869 | 43.120 | 413 | 329 |
| switch2 | ether1 | 7.869 | 42.872 | 407 | 331 |
| switch2 | ether2 | 7.869 | 42.872 | 92 | 93 |
| switch2 | ether3 | 7.869 | 42.872 | 389 | 738 |
| switch2 | ether4 | 7.869 | 42.872 | 740 | 378 |
| switch2 | access-switch | 7.869 | 42.872 | 389 | 738 |
| switch2 | bridge | 7.869 | 42.872 | 4 | 0 |
| switch2 | host2 | 7.869 | 42.872 | 740 | 378 |
| switch2 | mgmt | 7.869 | 42.872 | 408 | 330 |
| access-switch | ether1 | 7.870 | 42.873 | 422 | 326 |
| access-switch | ether2 | 7.870 | 42.873 | 252 | 736 |
| access-switch | ether3 | 7.870 | 42.873 | 738 | 389 |
| access-switch | ether4 | 7.870 | 42.873 | 929 | 1248 |
| access-switch | mgmt | 7.870 | 42.873 | 422 | 323 |
| access-switch | uplink | 7.870 | 42.873 | 990 | 1125 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.120 | 46.120 | 24 | 22 |
| switch1 | ether2 | 43.120 | 46.120 | 13 | 10 |
| switch1 | ether3 | 43.120 | 46.120 | 92 | 34 |
| switch1 | ether4 | 43.120 | 46.120 | 36 | 88 |
| switch1 | access-switch | 43.120 | 46.120 | 92 | 34 |
| switch1 | host2 | 43.120 | 46.120 | 36 | 88 |
| switch1 | mgmt | 43.120 | 46.120 | 25 | 24 |
| switch2 | ether1 | 42.872 | 45.873 | 24 | 22 |
| switch2 | ether2 | 42.872 | 45.873 | 10 | 13 |
| switch2 | ether3 | 42.872 | 45.873 | 32 | 93 |
| switch2 | ether4 | 42.872 | 45.873 | 91 | 32 |
| switch2 | access-switch | 42.872 | 45.873 | 32 | 93 |
| switch2 | host2 | 42.872 | 45.873 | 91 | 32 |
| switch2 | mgmt | 42.872 | 45.873 | 24 | 22 |
| access-switch | ether1 | 42.873 | 45.874 | 29 | 22 |
| access-switch | ether2 | 42.873 | 45.874 | 35 | 94 |
| access-switch | ether3 | 42.873 | 45.874 | 93 | 32 |
| access-switch | ether4 | 42.873 | 45.874 | 121 | 116 |
| access-switch | mgmt | 42.873 | 45.874 | 30 | 24 |
| access-switch | uplink | 42.873 | 45.874 | 128 | 126 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 464 samples, 0 unreachable, longest interval 0.120532 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.030 | 3.974 | 118 | 41 |
| host2 | eth2 | -0.030 | 3.974 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.974 | 7.978 | 122 | 44 |
| host2 | eth2 | 3.974 | 7.978 | 44 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.978 | 43.306 | 727 | 257 |
| host2 | eth2 | 7.978 | 43.306 | 381 | 747 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 43.306 | 46.309 | 90 | 37 |
| host2 | eth2 | 43.306 | 46.309 | 32 | 95 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.052 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -1.480 | state | lab state before the test, try 1: pass |
| -1.453 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.421 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.382 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.372 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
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
| -0.132 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.131 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.130 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5e:69:03 |
| -0.130 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5e:69:03 |
| -0.114 | capture | started at access-switch:eth1 |
| -0.113 | capture | started at host1:eth1 |
| -0.063 | capture | started at access-switch:eth2 |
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
| 0.324 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.324 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.324 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.333 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.334 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.334 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.054 | quiet window | clean |
| 4.054 | step | Baseline |
| 4.334 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.334 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.334 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.333 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.333 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.333 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.054 | step | Reboot switch1 with its cables down |
| 8.150 | reboot | dispatching the reboot to switch1 |
| 8.195 | reboot | switch1 command returned: accepted |
| 8.303 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.311 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.318 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.318 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.441 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.479 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.378 and 8.529 s |
| 8.528 | cable | switch1:eth1 set down |
| 8.528 | cable | switch1:eth1 down at both ends |
| 8.529 | cable | switch1:eth3 set down |
| 8.530 | cable | switch1:eth2 set down |
| 8.530 | cable | switch1:eth2 down at both ends |
| 8.531 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 2 ms |
| 8.869 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.155 | access-switch log | interface,info ether2 link down |
| 9.455 | switch2 log | interface,info ether2 link down |
| 9.458 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.458 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.458 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.458 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 9.458 | host1-via-switch1-to-host2 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.924 to 11.128 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 106, access-switch:eth2 0 of 106, host2:eth1 0 of 106, host2:eth2 0 of 106, switch1:eth1 0 of 106, switch2:eth1 0 of 106 |
| 9.459 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.459 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.459 | switch2 log | bridge,warning "bridge" peer link down |
| 9.459 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.459 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 9.459 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 9.459 | access-switch log | bridge,stp uplink:0  discarding |
| 9.462 | host2-to-host1 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.92 to 11.129 s, request absent at destination; lost requests seen at access-switch:eth1 24 of 106, access-switch:eth2 82 of 106, host2:eth1 24 of 106, host2:eth2 82 of 106, switch1:eth1 1 of 106, switch2:eth1 1 of 106 |
| 9.462 | host1-via-switch2-to-host2 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.921 to 11.128 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 106, access-switch:eth2 0 of 106, host2:eth1 0 of 106, host2:eth2 0 of 106, switch1:eth1 0 of 106, switch2:eth1 0 of 106 |
| 9.551 | host1-to-host2 | 105 pings lost at one ping every 100 ms, traffic stopped for 10.815 to 11.025 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 105, access-switch:eth2 0 of 105, host2:eth1 0 of 105, host2:eth2 0 of 105, switch1:eth1 0 of 105, switch2:eth1 0 of 105 |
| 9.580 | host2 eth2 | partner system 52:54:00:5e:69:03 → 52:54:00:ff:fc:03; between 9.479 and 9.626 s |
| 9.680 | host2 eth2 | aggregator 2 → 1; between 9.579 and 9.734 s |
| 9.869 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 10.125 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.125 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.125 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 10.125 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 12.125 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.125 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.125 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 12.125 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.124 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.124 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.124 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.124 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.367 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.368 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.369 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.385 | host2 eth1 | carrier no → yes; between 14.284 and 14.443 s |
| 14.405 | cable | switch1:eth3 set up |
| 14.408 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 14.410 | cable | switch1:eth1 set up |
| 14.411 | cable | switch1:eth1 up at both ends |
| 14.414 | cable | switch1:eth2 set up |
| 14.414 | cable | switch1:eth2 up at both ends |
| 14.451 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.586 | host2 eth1 | partner system 52:54:00:5e:69:03 → 00:00:00:00:00:00; between 14.485 and 14.650 s |
| 14.870 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.874 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 14.925 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.925 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 14.925 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 14.925 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 14.925 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.925 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.925 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.157 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.378 | switch2 log | bridge,stp ether2:0  learning |
| 15.378 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.378 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.378 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.378 | access-switch log | bridge,stp uplink:0  becomes Root |
| 15.378 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 15.378 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.380 | switch2 log | bridge,stp ether2:0  forwarding |
| 15.380 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.380 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.380 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.380 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.380 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.381 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 15.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 15.381 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.381 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.381 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.382 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.391 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.391 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.486 | host2 eth2 | partner system 52:54:00:ff:fc:03 → 52:54:00:5e:69:03; between 15.386 and 15.551 s |
| 15.586 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:5e:69:03; between 15.486 and 15.632 s |
| 15.687 | host2 eth1 | aggregator 2 → 1; between 15.586 and 15.736 s |
| 15.870 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.376 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.376 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 16.405 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.405 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.405 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.989 | host2 eth1 | eligible no → yes; between 17.888 and 18.038 s |
| 18.125 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.125 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.406 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.406 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.406 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.406 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.406 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.406 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.406 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 20.406 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 20.406 | access-switch log | bridge,stp uplink:0  learning |
| 20.406 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 20.408 | access-switch log | bridge,stp uplink:0  forwarding |
| 20.408 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 20.885 | recovery | full lab state after reboot of switch1: fail |
| 22.416 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.416 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.416 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.416 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.425 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.425 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.425 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.338 | recovery | full lab state after reboot of switch1: pass |
| 28.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.416 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.416 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.416 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.417 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.417 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.417 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.418 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.418 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.418 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.339 | step | Reboot recovery |
| 44.418 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.418 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.418 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.339 | state | MLAG-state sampling stopped |
| 46.373 | state | host-bond sampling stopped |
| 46.373 | steps | last step ended |
| 46.418 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.418 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.418 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.142 | state | check after the steps: pass |
| 48.142 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.142 | state | All three switches run RSTP. pass |
| 48.142 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 48.142 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 48.142 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.142 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.142 | streams | measurement ended; captures wait for final replies |
| 48.416 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.416 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.416 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.661 | stopped | captures and streams stopped |
| 48.698 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.741 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.785 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.790 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
