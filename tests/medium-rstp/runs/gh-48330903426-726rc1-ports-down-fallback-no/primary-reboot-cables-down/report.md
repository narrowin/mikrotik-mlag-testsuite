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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 45 at one ping every 100 ms | 4.36801 to 6.66352 s | error |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 61 at one ping every 100 ms | 6.03101 to 6.23901 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 56 at one ping every 100 ms | 5.51201 to 5.72001 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 54 at one ping every 100 ms | 5.51103 to 5.72002 s | fail |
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

- Uptime before dispatch was 58 s. The switch reported 8 s at +10.7031 s.
- QEMU reported the switch's reset at +0.285838 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.384239 s.
- The switch started its port behind switch1:eth1 at +5.62423 s, and that cable was up at both ends by +5.66914 s.
- The switch started its port behind switch1:eth2 at +5.6247 s, and that cable was up at both ends by +5.66705 s.
- The switch started its port behind switch1:eth3 at +5.63464 s, and that cable was up at both ends by +5.66151 s.
- Full lab state was pass at +25.0294 s, against a 60 s limit.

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

- switch1 · 49 samples, 2 unreachable, longest interval 5.00447 s.
- switch2 · 53 samples, 0 unreachable, longest interval 1.00018 s.
- access-switch · 53 samples, 0 unreachable, longest interval 1.00034 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.750 s; first unreachable sample: switch1 at 8.750 s; traffic back: host1-to-host2 at 27.644 s, host2-to-host1 at 29.308 s, host1-via-switch1-to-host2 at 28.796 s, host1-via-switch2-to-host2 at 28.788 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.251 | 3.749 | 134 | 108 |
| switch1 | ether2 | -0.251 | 3.749 | 30 | 30 |
| switch1 | ether3 | -0.251 | 3.749 | 134 | 51 |
| switch1 | ether4 | -0.251 | 3.749 | 55 | 121 |
| switch1 | access-switch | -0.251 | 3.749 | 134 | 51 |
| switch1 | host2 | -0.251 | 3.749 | 55 | 121 |
| switch1 | lo | -0.251 | 3.749 | 1 | 1 |
| switch1 | mgmt | -0.251 | 3.749 | 136 | 110 |
| switch2 | ether1 | -0.251 | 3.750 | 129 | 106 |
| switch2 | ether2 | -0.251 | 3.750 | 32 | 32 |
| switch2 | ether3 | -0.251 | 3.750 | 52 | 126 |
| switch2 | ether4 | -0.251 | 3.750 | 130 | 48 |
| switch2 | access-switch | -0.251 | 3.750 | 52 | 126 |
| switch2 | host2 | -0.251 | 3.750 | 130 | 48 |
| switch2 | lo | -0.251 | 3.750 | 1 | 1 |
| switch2 | mgmt | -0.251 | 3.750 | 131 | 108 |
| access-switch | ether1 | -0.250 | 3.751 | 140 | 104 |
| access-switch | ether2 | -0.250 | 3.751 | 52 | 135 |
| access-switch | ether3 | -0.250 | 3.751 | 127 | 52 |
| access-switch | ether4 | -0.250 | 3.751 | 165 | 155 |
| access-switch | lo | -0.250 | 3.751 | 1 | 1 |
| access-switch | mgmt | -0.250 | 3.751 | 143 | 105 |
| access-switch | uplink | -0.250 | 3.751 | 179 | 187 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.749 | 7.750 | 34 | 28 |
| switch1 | ether2 | 3.749 | 7.750 | 10 | 10 |
| switch1 | ether3 | 3.749 | 7.750 | 122 | 44 |
| switch1 | ether4 | 3.749 | 7.750 | 44 | 120 |
| switch1 | access-switch | 3.749 | 7.750 | 122 | 44 |
| switch1 | host2 | 3.749 | 7.750 | 44 | 120 |
| switch1 | mgmt | 3.749 | 7.750 | 34 | 28 |
| switch2 | ether1 | 3.750 | 7.750 | 31 | 25 |
| switch2 | ether2 | 3.750 | 7.750 | 10 | 10 |
| switch2 | ether3 | 3.750 | 7.750 | 43 | 121 |
| switch2 | ether4 | 3.750 | 7.750 | 121 | 43 |
| switch2 | access-switch | 3.750 | 7.750 | 43 | 121 |
| switch2 | host2 | 3.750 | 7.750 | 121 | 43 |
| switch2 | mgmt | 3.750 | 7.750 | 31 | 24 |
| access-switch | ether1 | 3.751 | 7.751 | 34 | 29 |
| access-switch | ether2 | 3.751 | 7.751 | 44 | 122 |
| access-switch | ether3 | 3.751 | 7.751 | 121 | 43 |
| access-switch | ether4 | 3.751 | 7.751 | 155 | 157 |
| access-switch | mgmt | 3.751 | 7.751 | 33 | 29 |
| access-switch | uplink | 3.751 | 7.751 | 165 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.750 | 48.947 | 532 | 409 |
| switch1 | ether2 | 7.750 | 48.947 | 143 | 119 |
| switch1 | ether3 | 7.750 | 48.947 | 625 | 234 |
| switch1 | ether4 | 7.750 | 48.947 | 230 | 638 |
| switch1 | access-switch | 7.750 | 48.947 | 625 | 234 |
| switch1 | bridge | 7.750 | 48.947 | 9 | 0 |
| switch1 | host2 | 7.750 | 48.947 | 230 | 638 |
| switch1 | lo | 7.750 | 48.947 | 2 | 2 |
| switch1 | mgmt | 7.750 | 48.947 | 505 | 389 |
| switch2 | ether1 | 7.750 | 48.753 | 498 | 405 |
| switch2 | ether2 | 7.750 | 48.753 | 124 | 151 |
| switch2 | ether3 | 7.750 | 48.753 | 846 | 1204 |
| switch2 | ether4 | 7.750 | 48.753 | 1206 | 832 |
| switch2 | access-switch | 7.750 | 48.753 | 846 | 1204 |
| switch2 | bridge | 7.750 | 48.753 | 4 | 0 |
| switch2 | host2 | 7.750 | 48.753 | 1206 | 832 |
| switch2 | lo | 7.750 | 48.753 | 1 | 1 |
| switch2 | mgmt | 7.750 | 48.753 | 498 | 402 |
| access-switch | ether1 | 7.751 | 48.754 | 522 | 399 |
| access-switch | ether2 | 7.751 | 48.754 | 241 | 641 |
| access-switch | ether3 | 7.751 | 48.754 | 1204 | 846 |
| access-switch | ether4 | 7.751 | 48.754 | 1373 | 1519 |
| access-switch | lo | 7.751 | 48.754 | 1 | 1 |
| access-switch | mgmt | 7.751 | 48.754 | 523 | 397 |
| access-switch | uplink | 7.751 | 48.754 | 1445 | 1487 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 48.947 | 51.947 | 24 | 23 |
| switch1 | ether2 | 48.947 | 51.947 | 8 | 7 |
| switch1 | ether3 | 48.947 | 51.947 | 89 | 31 |
| switch1 | ether4 | 48.947 | 51.947 | 31 | 89 |
| switch1 | access-switch | 48.947 | 51.947 | 89 | 31 |
| switch1 | host2 | 48.947 | 51.947 | 31 | 89 |
| switch1 | mgmt | 48.947 | 51.947 | 24 | 23 |
| switch2 | ether1 | 48.753 | 51.754 | 27 | 20 |
| switch2 | ether2 | 48.753 | 51.754 | 7 | 8 |
| switch2 | ether3 | 48.753 | 51.754 | 32 | 90 |
| switch2 | ether4 | 48.753 | 51.754 | 91 | 32 |
| switch2 | access-switch | 48.753 | 51.754 | 32 | 90 |
| switch2 | host2 | 48.753 | 51.754 | 91 | 32 |
| switch2 | mgmt | 48.753 | 51.754 | 27 | 20 |
| access-switch | ether1 | 48.754 | 51.755 | 30 | 20 |
| access-switch | ether2 | 48.754 | 51.755 | 32 | 92 |
| access-switch | ether3 | 48.754 | 51.755 | 90 | 32 |
| access-switch | ether4 | 48.754 | 51.755 | 117 | 118 |
| access-switch | mgmt | 48.754 | 51.755 | 30 | 20 |
| access-switch | uplink | 48.754 | 51.755 | 122 | 124 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 524 samples, 0 unreachable, longest interval 0.119961 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.049 | 4.055 | 121 | 43 |
| host2 | eth2 | -0.049 | 4.055 | 43 | 126 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.055 | 8.059 | 122 | 45 |
| host2 | eth2 | 4.055 | 8.059 | 43 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.059 | 49.198 | 658 | 241 |
| host2 | eth2 | 8.059 | 49.198 | 833 | 1213 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 49.198 | 52.201 | 91 | 32 |
| host2 | eth2 | 49.198 | 52.201 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.710 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -6.949 | state | lab state before the test, try 1: fail |
| -1.606 | state | lab state before the test, try 2: pass |
| -1.578 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.538 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.508 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.506 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.463 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.462 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.462 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.252 | state | check before the steps: pass |
| -0.252 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.252 | state | All three switches run RSTP. pass |
| -0.252 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.252 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.252 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.252 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.251 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.251 | state | watching host bonds on host2 |
| -0.251 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.251 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.250 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.250 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:be:11:03 |
| -0.250 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:be:11:03 |
| -0.088 | capture | started at access-switch:eth1 |
| -0.088 | capture | started at access-switch:eth2 |
| -0.088 | capture | started at host1:eth1 |
| -0.088 | capture | started at host1:via-switch1 |
| -0.088 | capture | started at host1:via-switch2 |
| -0.088 | capture | started at host2:bond0 |
| -0.088 | capture | started at host2:eth1 |
| -0.088 | capture | started at host2:eth2 |
| -0.088 | capture | started at switch1:eth1 |
| -0.088 | capture | started at switch2:eth1 |
| -0.034 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.031 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.028 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.026 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.537 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.537 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.537 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.534 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.534 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.534 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.088 | quiet window | clean |
| 4.088 | step | Baseline |
| 5.534 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.534 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.535 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.535 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.535 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.535 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.088 | step | Reboot switch1 with its cables down |
| 8.201 | reboot | dispatching the reboot to switch1 |
| 8.235 | reboot | switch1 command returned: accepted |
| 8.236 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.236 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.236 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.236 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.236 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.236 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.236 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.236 | switch2 log | bridge,warning "bridge" peer link down |
| 8.237 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.237 | switch1 log | bridge,warning "bridge" peer link down |
| 8.259 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.259 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.259 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.410 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.106 to 0.31 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.413 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.31 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.420 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.487 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.559 | host2 eth1 | carrier yes → no; between 8.458 and 8.615 s |
| 8.574 | cable | switch1:eth3 set down |
| 8.579 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.583 | cable | switch1:eth1 set down |
| 8.583 | cable | switch1:eth1 down at both ends |
| 8.585 | cable | switch1:eth2 set down |
| 8.585 | cable | switch1:eth2 down at both ends |
| 8.750 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.750 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.759 | host2 eth1 | eligible yes → no; between 8.659 and 8.809 s |
| 9.086 | access-switch log | interface,info ether2 link down |
| 9.555 | switch2 log | interface,info ether2 link down |
| 10.266 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.266 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.266 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 12.275 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.275 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.275 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.825 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.826 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.836 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.860 | cable | switch1:eth3 set up |
| 13.863 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 13.866 | host2 eth1 | carrier no → yes; between 13.764 and 13.921 s |
| 13.868 | cable | switch1:eth2 set up |
| 13.868 | cable | switch1:eth2 up at both ends |
| 13.870 | cable | switch1:eth1 set up |
| 13.870 | cable | switch1:eth1 up at both ends |
| 13.966 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:be:11:03 → 00:00:00:00:00:00; between 13.866 and 14.016 s |
| 14.084 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.285 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.285 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.285 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.581 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.754 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.295 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.295 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.295 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.295 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.295 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.295 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.820 | switch1 log | bridge,warning "bridge" peer link down |
| 20.305 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.305 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.305 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.357 | recovery | full lab state after reboot of switch1: fail |
| 22.315 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.315 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.315 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.240 | switch2 log | bridge,stp ether2:0  learning |
| 23.240 | switch1 log | bridge,stp ether2:0  learning |
| 23.242 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.242 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.242 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 23.242 | access-switch log | bridge,stp uplink:0  discarding |
| 23.242 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.242 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.242 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.242 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.242 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.242 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.243 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.243 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.243 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.243 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 23.244 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.245 | switch1 log | interface,info access-switch link up |
| 23.248 | switch1 log | interface,info host2 link up |
| 23.252 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.253 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.253 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.253 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.253 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.253 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.257 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.257 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.257 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.257 | switch1 log | bridge,stp host2:0  learning |
| 23.257 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.257 | switch1 log | bridge,stp host2:0  forwarding |
| 23.276 | host1-to-host2 | 43 pings lost at one ping every 100 ms, traffic stopped for 4.368 to 6.664 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 43, access-switch:eth2 0 of 43, host2:eth1 0 of 43, host2:eth2 0 of 43, switch1:eth1 0 of 43, switch2:eth1 0 of 43 |
| 23.277 | host1-via-switch2-to-host2 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.511 to 5.72 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 54, access-switch:eth2 0 of 54, host2:eth1 0 of 54, host2:eth2 0 of 54, switch1:eth1 0 of 54, switch2:eth1 0 of 54 |
| 23.277 | host2-to-host1 | 59 pings lost at one ping every 100 ms, traffic stopped for 6.031 to 6.239 s, late reply, request absent at destination; lost requests seen at access-switch:eth1 5 of 59, access-switch:eth2 24 of 59, host2:eth1 35 of 59, host2:eth2 24 of 59, switch1:eth1 59 of 59, switch2:eth1 59 of 59; lost replies seen at access-switch:eth1 0 of 59, access-switch:eth2 5 of 59, host2:eth1 0 of 59, host2:eth2 5 of 59, switch1:eth1 0 of 59, switch2:eth1 0 of 59 |
| 23.284 | host1-via-switch1-to-host2 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.512 to 5.72 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 54, access-switch:eth2 0 of 54, host2:eth1 0 of 54, host2:eth2 0 of 54, switch1:eth1 0 of 54, switch2:eth1 0 of 54 |
| 23.313 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:be:11:03; between 23.213 and 23.378 s |
| 23.413 | host2 eth1 | aggregator 2 → 1; between 23.313 and 23.478 s |
| 23.751 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.815 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.815 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.945 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.856 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.320 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.320 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.715 | host2 eth1 | eligible no → yes; between 25.615 and 25.769 s |
| 25.858 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.787 | recovery | full lab state after reboot of switch1: fail |
| 26.859 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.859 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.859 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 27.856 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 27.856 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 27.856 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 27.856 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 27.856 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.857 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.857 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 27.857 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.857 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 28.858 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.859 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.859 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.859 | access-switch log | bridge,stp uplink:0  becomes Root |
| 28.859 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 28.859 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 28.859 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 28.859 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 28.859 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 28.859 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 28.859 | access-switch log | bridge,stp uplink:0  learning |
| 28.859 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 28.859 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 28.860 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.860 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 28.860 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 28.860 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.860 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 28.860 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 28.860 | switch1 log | bridge,stp access-switch:0  learning |
| 28.860 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 28.860 | switch1 log | bridge,stp access-switch:0  forwarding |
| 28.860 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 28.860 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 28.860 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 28.860 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.860 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 28.860 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 28.860 | access-switch log | bridge,stp uplink:0  forwarding |
| 28.860 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 28.860 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.860 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.860 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.856 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.856 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.856 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.324 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 31.855 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 31.855 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 32.855 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.855 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.855 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.231 | recovery | full lab state after reboot of switch1: pass |
| 34.857 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.857 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.857 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.857 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.857 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.857 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.858 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.858 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.858 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.858 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.859 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.860 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.860 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.858 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.231 | step | Reboot recovery |
| 50.857 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.857 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.857 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 52.231 | state | MLAG-state sampling stopped |
| 52.254 | state | host-bond sampling stopped |
| 52.255 | steps | last step ended |
| 52.859 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.859 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.859 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 54.049 | state | check after the steps: pass |
| 54.049 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 54.049 | state | All three switches run RSTP. pass |
| 54.049 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 54.049 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 54.049 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 54.049 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 54.049 | streams | measurement ended; captures wait for final replies |
| 54.560 | stopped | captures and streams stopped |
| 54.585 | access-switch log | script,info networka primary-reboot-cables-down end |
| 54.609 | switch1 log | script,info networka primary-reboot-cables-down end |
| 54.631 | switch2 log | script,info networka primary-reboot-cables-down end |
| 54.632 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
