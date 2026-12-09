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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 166 at one ping every 100 ms | 9.67102 to 9.87901 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 166 at one ping every 100 ms | 9.67102 to 9.88001 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 166 at one ping every 100 ms | 9.67202 to 9.87901 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 157 at one ping every 100 ms | at least 9.67102 s | fail |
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

- Uptime before dispatch was 55 s. The switch reported 18 s at +21.5793 s.
- QEMU reported the switch's reset at +0.289105 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.39905 s.
- The switch started its port behind switch1:eth1 at +16.498 s, and that cable was up at both ends by +16.5431 s.
- The switch started its port behind switch1:eth2 at +16.5016 s, and that cable was up at both ends by +16.545 s.
- The switch started its port behind switch1:eth3 at +16.505 s, and that cable was up at both ends by +16.5434 s.
- Full lab state was pass at +29.3797 s, against a 60 s limit.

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

- switch1 · 45 samples, 4 unreachable, longest interval 5.00528 s.
- switch2 · 58 samples, 0 unreachable, longest interval 1.00032 s.
- access-switch · 58 samples, 0 unreachable, longest interval 1.00141 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: access-switch None at 8.612 s; first unreachable sample: switch1 at 8.611 s; traffic back: host1-to-host2 at 19.014 s, host2-to-host1 at 19.006 s, host1-via-switch1-to-host2 at 19.030 s, host1-via-switch2-to-host2 at 19.014 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.390 | 3.610 | 175 | 132 |
| switch1 | ether2 | -0.390 | 3.610 | 24 | 24 |
| switch1 | ether3 | -0.390 | 3.610 | 121 | 47 |
| switch1 | ether4 | -0.390 | 3.610 | 48 | 114 |
| switch1 | access-switch | -0.390 | 3.610 | 121 | 47 |
| switch1 | host2 | -0.390 | 3.610 | 48 | 114 |
| switch1 | mgmt | -0.390 | 3.610 | 176 | 134 |
| switch2 | ether1 | -0.390 | 3.610 | 187 | 133 |
| switch2 | ether2 | -0.390 | 3.610 | 19 | 22 |
| switch2 | ether3 | -0.390 | 3.610 | 33 | 89 |
| switch2 | ether4 | -0.390 | 3.610 | 89 | 34 |
| switch2 | access-switch | -0.390 | 3.610 | 33 | 89 |
| switch2 | host2 | -0.390 | 3.610 | 89 | 34 |
| switch2 | mgmt | -0.390 | 3.610 | 187 | 133 |
| access-switch | ether1 | -0.390 | 3.611 | 204 | 148 |
| access-switch | ether2 | -0.390 | 3.611 | 48 | 122 |
| access-switch | ether3 | -0.390 | 3.611 | 119 | 47 |
| access-switch | ether4 | -0.390 | 3.611 | 152 | 147 |
| access-switch | mgmt | -0.390 | 3.611 | 205 | 149 |
| access-switch | uplink | -0.390 | 3.611 | 167 | 169 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.610 | 7.611 | 34 | 30 |
| switch1 | ether2 | 3.610 | 7.611 | 12 | 11 |
| switch1 | ether3 | 3.610 | 7.611 | 125 | 45 |
| switch1 | ether4 | 3.610 | 7.611 | 45 | 121 |
| switch1 | access-switch | 3.610 | 7.611 | 125 | 45 |
| switch1 | host2 | 3.610 | 7.611 | 45 | 121 |
| switch1 | mgmt | 3.610 | 7.611 | 34 | 30 |
| switch2 | ether1 | 3.610 | 7.610 | 32 | 29 |
| switch2 | ether2 | 3.610 | 7.610 | 11 | 9 |
| switch2 | ether3 | 3.610 | 7.610 | 46 | 119 |
| switch2 | ether4 | 3.610 | 7.610 | 121 | 42 |
| switch2 | access-switch | 3.610 | 7.610 | 46 | 119 |
| switch2 | host2 | 3.610 | 7.610 | 121 | 42 |
| switch2 | mgmt | 3.610 | 7.610 | 33 | 31 |
| access-switch | ether1 | 3.611 | 7.611 | 41 | 28 |
| access-switch | ether2 | 3.611 | 7.611 | 45 | 126 |
| access-switch | ether3 | 3.611 | 7.611 | 123 | 44 |
| access-switch | ether4 | 3.611 | 7.611 | 159 | 160 |
| access-switch | mgmt | 3.611 | 7.611 | 41 | 27 |
| access-switch | uplink | 3.611 | 7.611 | 168 | 170 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.611 | 52.887 | 469 | 350 |
| switch1 | ether2 | 7.611 | 52.887 | 139 | 116 |
| switch1 | ether3 | 7.611 | 52.887 | 662 | 225 |
| switch1 | ether4 | 7.611 | 52.887 | 227 | 649 |
| switch1 | access-switch | 7.611 | 52.887 | 662 | 225 |
| switch1 | bridge | 7.611 | 52.887 | 2 | 0 |
| switch1 | host2 | 7.611 | 52.887 | 227 | 649 |
| switch1 | mgmt | 7.611 | 52.887 | 439 | 331 |
| switch2 | ether1 | 7.610 | 53.615 | 508 | 419 |
| switch2 | ether2 | 7.610 | 53.615 | 125 | 149 |
| switch2 | ether3 | 7.610 | 53.615 | 683 | 989 |
| switch2 | ether4 | 7.610 | 53.615 | 991 | 671 |
| switch2 | access-switch | 7.610 | 53.615 | 683 | 989 |
| switch2 | bridge | 7.610 | 53.615 | 4 | 0 |
| switch2 | host2 | 7.610 | 53.615 | 991 | 671 |
| switch2 | mgmt | 7.610 | 53.615 | 508 | 416 |
| access-switch | ether1 | 7.611 | 53.616 | 541 | 410 |
| access-switch | ether2 | 7.611 | 53.616 | 243 | 713 |
| access-switch | ether3 | 7.611 | 53.616 | 957 | 672 |
| access-switch | ether4 | 7.611 | 53.616 | 1126 | 1613 |
| access-switch | mgmt | 7.611 | 53.616 | 539 | 406 |
| access-switch | uplink | 7.611 | 53.616 | 1200 | 1385 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 52.887 | 55.887 | 27 | 24 |
| switch1 | ether2 | 52.887 | 55.887 | 7 | 7 |
| switch1 | ether3 | 52.887 | 55.887 | 92 | 32 |
| switch1 | ether4 | 52.887 | 55.887 | 32 | 90 |
| switch1 | access-switch | 52.887 | 55.887 | 92 | 32 |
| switch1 | host2 | 52.887 | 55.887 | 32 | 90 |
| switch1 | mgmt | 52.887 | 55.887 | 27 | 24 |
| switch2 | ether1 | 53.615 | 56.615 | 24 | 23 |
| switch2 | ether2 | 53.615 | 56.615 | 7 | 7 |
| switch2 | ether3 | 53.615 | 56.615 | 32 | 90 |
| switch2 | ether4 | 53.615 | 56.615 | 90 | 31 |
| switch2 | access-switch | 53.615 | 56.615 | 32 | 90 |
| switch2 | host2 | 53.615 | 56.615 | 90 | 31 |
| switch2 | mgmt | 53.615 | 56.615 | 24 | 23 |
| access-switch | ether1 | 53.616 | 56.617 | 25 | 23 |
| access-switch | ether2 | 53.616 | 56.617 | 32 | 90 |
| access-switch | ether3 | 53.616 | 56.617 | 90 | 32 |
| access-switch | ether4 | 53.616 | 56.617 | 116 | 116 |
| access-switch | mgmt | 53.616 | 56.617 | 25 | 23 |
| access-switch | uplink | 53.616 | 56.617 | 122 | 122 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 569 samples, 0 unreachable, longest interval 0.131077 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.089 | 4.116 | 128 | 52 |
| host2 | eth2 | -0.089 | 4.116 | 48 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.116 | 8.120 | 120 | 44 |
| host2 | eth2 | 4.116 | 8.120 | 43 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.120 | 53.604 | 688 | 241 |
| host2 | eth2 | 8.120 | 53.604 | 654 | 945 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 53.604 | 56.607 | 89 | 31 |
| host2 | eth2 | 53.604 | 56.607 | 32 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.466 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -1.744 | state | lab state before the test, try 1: pass |
| -1.711 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.670 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.634 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.626 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.980 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.980 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.980 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.392 | state | check before the steps: pass |
| -0.392 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.392 | state | All three switches run RSTP. pass |
| -0.392 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.392 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.392 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.392 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.392 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.392 | state | watching host bonds on host2 |
| -0.390 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.390 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.390 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.389 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fa:0e:03 |
| -0.389 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fa:0e:03 |
| -0.070 | capture | started at access-switch:eth1 |
| -0.070 | capture | started at access-switch:eth2 |
| -0.070 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:via-switch1 |
| -0.070 | capture | started at host1:via-switch2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.016 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.013 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.010 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.016 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.016 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.016 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.016 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.017 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.017 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.134 | quiet window | clean |
| 4.134 | step | Baseline |
| 5.016 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.016 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.016 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.018 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.019 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.019 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.134 | step | Reboot switch1 with its cables down |
| 8.245 | reboot | dispatching the reboot to switch1 |
| 8.284 | reboot | switch1 command returned: accepted |
| 8.398 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.406 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.42 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3; lost replies seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.423 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.534 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.611 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.621 | host2 eth1 | carrier yes → no; between 8.520 and 8.678 s |
| 8.633 | cable | switch1:eth3 set down |
| 8.638 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.639 | cable | switch1:eth1 set down |
| 8.639 | cable | switch1:eth1 down at both ends |
| 8.644 | cable | switch1:eth2 set down |
| 8.644 | cable | switch1:eth2 down at both ends |
| 8.721 | host2 eth1 | eligible yes → no; between 8.620 and 8.776 s |
| 8.731 | access-switch log | interface,info ether2 link down |
| 9.287 | switch2 log | interface,info ether2 link down |
| 9.291 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.291 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.291 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.291 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 9.291 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 9.291 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.291 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_AGREE |
| 9.291 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.291 | switch2 log | bridge,warning "bridge" peer link down |
| 9.291 | access-switch log | bridge,stp uplink:0  discarding |
| 9.335 | host2-to-host1 | 94 pings lost at one ping every 100 ms, traffic stopped for 9.671 to 9.88 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 94, access-switch:eth2 94 of 94, host2:eth1 0 of 94, host2:eth2 94 of 94, switch1:eth1 0 of 94, switch2:eth1 0 of 94 |
| 9.343 | host1-to-host2 | 94 pings lost at one ping every 100 ms, traffic stopped for 9.671 to 9.879 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 94, access-switch:eth2 0 of 94, host2:eth1 0 of 94, host2:eth2 0 of 94, switch1:eth1 0 of 94, switch2:eth1 0 of 94 |
| 9.343 | host1-via-switch2-to-host2 | 94 pings lost at one ping every 100 ms, traffic stopped for 9.671 to 9.879 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 94, access-switch:eth2 0 of 94, host2:eth1 0 of 94, host2:eth2 0 of 94, switch1:eth1 0 of 94, switch2:eth1 0 of 94 |
| 9.358 | host1-via-switch1-to-host2 | 94 pings lost at one ping every 100 ms, traffic stopped for 9.672 to 9.879 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 94, access-switch:eth2 0 of 94, host2:eth1 0 of 94, host2:eth2 0 of 94, switch1:eth1 0 of 94, switch2:eth1 0 of 94 |
| 9.611 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 11.106 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.106 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.106 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 11.106 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 13.106 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.106 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.106 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 13.106 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.628 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 14.628 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 14.628 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 14.628 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 14.628 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.629 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.629 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.099 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.100 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.100 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.100 | access-switch log | bridge,stp uplink:0  becomes Root |
| 15.100 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.100 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 15.100 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.100 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.100 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 15.100 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 17.106 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.106 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.107 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.107 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.107 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.107 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.107 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 19.107 | access-switch log | bridge,stp uplink:0  learning |
| 19.107 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 19.107 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 19.107 | access-switch log | bridge,stp uplink:0  forwarding |
| 19.107 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 21.107 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.107 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.107 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.107 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.107 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.107 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.626 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.736 | host2 eth1 | carrier no → yes; between 24.636 and 24.803 s |
| 24.743 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 24.747 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 24.750 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 24.783 | cable | switch1:eth3 set up |
| 24.787 | cable | switch1:eth1 set up |
| 24.788 | cable | switch1:eth1 up at both ends |
| 24.788 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 24.790 | cable | switch1:eth2 set up |
| 24.790 | cable | switch1:eth2 up at both ends |
| 24.937 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:fa:0e:03 → 00:00:00:00:00:00; between 24.836 and 24.983 s |
| 25.107 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.107 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.107 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.284 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.612 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 25.729 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.749 | switch1 log | interface,info lo link up |
| 25.749 | switch1 log | interface,info mgmt link up |
| 25.749 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.753 | switch1 log | bridge,stp ether2:0  learning |
| 25.753 | switch1 log | bridge,stp ether2:0  forwarding |
| 25.753 | switch2 log | bridge,stp ether2:0  learning |
| 25.754 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.754 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 25.754 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 25.754 | access-switch log | bridge,stp uplink:0  discarding |
| 25.756 | switch2 log | bridge,stp ether2:0  forwarding |
| 25.756 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.756 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 25.756 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 25.756 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 25.756 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.756 | switch1 log | script,error collector logging could not find the active management route |
| 25.757 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.757 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.757 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.758 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.759 | switch1 log | interface,info access-switch link up |
| 25.766 | switch1 log | interface,info host2 link up |
| 25.766 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 25.767 | host2-to-host1 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.071 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 38 of 69, access-switch:eth2 25 of 69, host2:eth1 44 of 69, host2:eth2 25 of 69, switch1:eth1 69 of 69, switch2:eth1 69 of 69 |
| 25.768 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 25.768 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 25.768 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 25.768 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 25.768 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.775 | switch1 log | bridge,stp host2:0  becomes Designated |
| 25.775 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.775 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 25.775 | switch1 log | bridge,stp host2:0  learning |
| 25.775 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 25.775 | host1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.071 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69, switch1:eth1 0 of 69, switch2:eth1 0 of 69 |
| 25.775 | host1-via-switch2-to-host2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.447 to 7.697 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 63, access-switch:eth2 0 of 63, host2:eth1 0 of 63, host2:eth2 0 of 63, switch1:eth1 0 of 63, switch2:eth1 0 of 63 |
| 25.776 | switch1 log | bridge,stp host2:0  forwarding |
| 25.790 | host1-via-switch1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69, switch1:eth1 0 of 69, switch2:eth1 0 of 69 |
| 25.938 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:fa:0e:03; between 25.837 and 26.002 s |
| 26.038 | host2 eth1 | aggregator 1 → 2; between 25.937 and 26.102 s |
| 26.612 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.746 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.746 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.919 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.918 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 28.112 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 28.112 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 28.340 | host2 eth1 | eligible no → yes; between 28.239 and 28.405 s |
| 28.918 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.919 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.919 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.919 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 28.919 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.919 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.919 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 28.919 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 28.919 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.919 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 28.919 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 28.920 | switch1 log | bridge,stp access-switch:0  learning |
| 28.920 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 28.920 | switch1 log | bridge,stp access-switch:0  forwarding |
| 28.920 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 28.920 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 28.920 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 28.920 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.920 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.920 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 28.920 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 28.920 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.919 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.919 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.919 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.113 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 31.239 | recovery | full lab state after reboot of switch1: fail |
| 31.919 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 31.919 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 32.919 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.919 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.919 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.919 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 32.919 | access-switch log | bridge,stp uplink:0  learning |
| 32.919 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 32.919 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 32.919 | access-switch log | bridge,stp uplink:0  forwarding |
| 32.919 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 34.919 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.919 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.919 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.919 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.919 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.919 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.625 | recovery | full lab state after reboot of switch1: pass |
| 38.919 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.919 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.919 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.920 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.920 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.920 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.920 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.920 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.920 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.921 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.921 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.921 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.930 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.930 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.931 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.930 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.931 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.931 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.930 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.931 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.931 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 52.930 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.931 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.931 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.625 | step | Reboot recovery |
| 54.931 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.931 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.931 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 56.626 | state | MLAG-state sampling stopped |
| 56.662 | state | host-bond sampling stopped |
| 56.662 | steps | last step ended |
| 56.931 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.931 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.931 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 58.465 | state | check after the steps: pass |
| 58.465 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 58.465 | state | All three switches run RSTP. pass |
| 58.465 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 58.465 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 58.465 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 58.465 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 58.465 | streams | measurement ended; captures wait for final replies |
| 58.933 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.934 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.934 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 58.981 | stopped | captures and streams stopped |
| 59.006 | access-switch log | script,info networka primary-reboot-cables-down end |
| 59.037 | switch1 log | script,info networka primary-reboot-cables-down end |
| 59.067 | switch2 log | script,info networka primary-reboot-cables-down end |
| 59.069 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
