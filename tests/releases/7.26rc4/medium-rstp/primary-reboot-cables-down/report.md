# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 11 at one ping every 100 ms | 0.728021 to 0.939314 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 11 at one ping every 100 ms | 0.728022 to 0.939027 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 11 at one ping every 100 ms | 0.728021 to 0.939183 s | pass |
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

- Uptime before dispatch was 41 s. The switch reported 8 s at +10.2195 s.
- QEMU reported the switch's reset at +0.282633 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.37423 s.
- The switch started its port behind switch1:eth1 at +5.14003 s, and that cable was up at both ends by +5.18543 s.
- The switch started its port behind switch1:eth2 at +5.14045 s, and that cable was up at both ends by +5.18284 s.
- The switch started its port behind switch1:eth3 at +5.14174 s, and that cable was up at both ends by +5.17622 s.
- Full lab state was pass at +24.4637 s, against a 60 s limit.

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

- switch1 · 48 samples, 2 unreachable, longest interval 5.00501 s.
- switch2 · 52 samples, 0 unreachable, longest interval 1.00019 s.
- access-switch · 52 samples, 0 unreachable, longest interval 1.00016 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.871 s; first unreachable sample: switch1 at 8.871 s; traffic back: host1-to-host2 at 26.300 s, host2-to-host1 at 26.300 s, host1-via-switch1-to-host2 at 26.300 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.130 | 3.870 | 254 | 177 |
| switch1 | ether2 | -0.130 | 3.870 | 38 | 38 |
| switch1 | ether3 | -0.130 | 3.870 | 229 | 88 |
| switch1 | ether4 | -0.130 | 3.870 | 87 | 216 |
| switch1 | access-switch | -0.130 | 3.870 | 229 | 88 |
| switch1 | host2 | -0.130 | 3.870 | 87 | 216 |
| switch1 | lo | -0.130 | 3.870 | 1 | 1 |
| switch1 | mgmt | -0.130 | 3.870 | 256 | 178 |
| switch2 | ether1 | -0.130 | 3.871 | 241 | 181 |
| switch2 | ether2 | -0.130 | 3.871 | 40 | 40 |
| switch2 | ether3 | -0.130 | 3.871 | 91 | 237 |
| switch2 | ether4 | -0.130 | 3.871 | 240 | 86 |
| switch2 | access-switch | -0.130 | 3.871 | 91 | 237 |
| switch2 | host2 | -0.130 | 3.871 | 240 | 86 |
| switch2 | lo | -0.130 | 3.871 | 1 | 1 |
| switch2 | mgmt | -0.130 | 3.871 | 243 | 183 |
| access-switch | ether1 | -0.129 | 3.871 | 188 | 139 |
| access-switch | ether2 | -0.129 | 3.871 | 55 | 134 |
| access-switch | ether3 | -0.129 | 3.871 | 128 | 52 |
| access-switch | ether4 | -0.129 | 3.871 | 166 | 153 |
| access-switch | lo | -0.129 | 3.871 | 1 | 1 |
| access-switch | mgmt | -0.129 | 3.871 | 190 | 141 |
| access-switch | uplink | -0.129 | 3.871 | 183 | 186 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.870 | 7.871 | 33 | 30 |
| switch1 | ether2 | 3.870 | 7.871 | 10 | 11 |
| switch1 | ether3 | 3.870 | 7.871 | 121 | 43 |
| switch1 | ether4 | 3.870 | 7.871 | 43 | 119 |
| switch1 | access-switch | 3.870 | 7.871 | 121 | 43 |
| switch1 | host2 | 3.870 | 7.871 | 43 | 119 |
| switch1 | mgmt | 3.870 | 7.871 | 33 | 30 |
| switch2 | ether1 | 3.871 | 7.871 | 31 | 28 |
| switch2 | ether2 | 3.871 | 7.871 | 11 | 10 |
| switch2 | ether3 | 3.871 | 7.871 | 42 | 118 |
| switch2 | ether4 | 3.871 | 7.871 | 119 | 43 |
| switch2 | access-switch | 3.871 | 7.871 | 42 | 118 |
| switch2 | host2 | 3.871 | 7.871 | 119 | 43 |
| switch2 | mgmt | 3.871 | 7.871 | 31 | 28 |
| access-switch | ether1 | 3.871 | 7.872 | 36 | 25 |
| access-switch | ether2 | 3.871 | 7.872 | 33 | 92 |
| access-switch | ether3 | 3.871 | 7.872 | 91 | 32 |
| access-switch | ether4 | 3.871 | 7.872 | 118 | 118 |
| access-switch | mgmt | 3.871 | 7.872 | 43 | 30 |
| access-switch | uplink | 3.871 | 7.872 | 161 | 163 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.871 | 48.093 | 559 | 425 |
| switch1 | ether2 | 7.871 | 48.093 | 95 | 90 |
| switch1 | ether3 | 7.871 | 48.093 | 653 | 246 |
| switch1 | ether4 | 7.871 | 48.093 | 240 | 653 |
| switch1 | access-switch | 7.871 | 48.093 | 653 | 246 |
| switch1 | bridge | 7.871 | 48.093 | 8 | 0 |
| switch1 | host2 | 7.871 | 48.093 | 240 | 653 |
| switch1 | lo | 7.871 | 48.093 | 2 | 2 |
| switch1 | mgmt | 7.871 | 48.093 | 533 | 405 |
| switch2 | ether1 | 7.871 | 47.874 | 485 | 399 |
| switch2 | ether2 | 7.871 | 47.874 | 93 | 102 |
| switch2 | ether3 | 7.871 | 47.874 | 934 | 1357 |
| switch2 | ether4 | 7.871 | 47.874 | 1360 | 919 |
| switch2 | access-switch | 7.871 | 47.874 | 934 | 1357 |
| switch2 | bridge | 7.871 | 47.874 | 4 | 0 |
| switch2 | host2 | 7.871 | 47.874 | 1360 | 919 |
| switch2 | lo | 7.871 | 47.874 | 1 | 1 |
| switch2 | mgmt | 7.871 | 47.874 | 486 | 398 |
| access-switch | ether1 | 7.872 | 47.875 | 498 | 392 |
| access-switch | ether2 | 7.872 | 47.875 | 269 | 716 |
| access-switch | ether3 | 7.872 | 47.875 | 1384 | 944 |
| access-switch | ether4 | 7.872 | 47.875 | 1568 | 1573 |
| access-switch | lo | 7.872 | 47.875 | 1 | 1 |
| access-switch | mgmt | 7.872 | 47.875 | 492 | 386 |
| access-switch | uplink | 7.872 | 47.875 | 1616 | 1621 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 48.093 | 51.093 | 25 | 24 |
| switch1 | ether2 | 48.093 | 51.093 | 8 | 8 |
| switch1 | ether3 | 48.093 | 51.093 | 88 | 31 |
| switch1 | ether4 | 48.093 | 51.093 | 31 | 87 |
| switch1 | access-switch | 48.093 | 51.093 | 88 | 31 |
| switch1 | host2 | 48.093 | 51.093 | 31 | 87 |
| switch1 | mgmt | 48.093 | 51.093 | 25 | 24 |
| switch2 | ether1 | 47.874 | 50.875 | 23 | 21 |
| switch2 | ether2 | 47.874 | 50.875 | 8 | 8 |
| switch2 | ether3 | 47.874 | 50.875 | 31 | 89 |
| switch2 | ether4 | 47.874 | 50.875 | 90 | 32 |
| switch2 | access-switch | 47.874 | 50.875 | 31 | 89 |
| switch2 | host2 | 47.874 | 50.875 | 90 | 32 |
| switch2 | mgmt | 47.874 | 50.875 | 23 | 21 |
| access-switch | ether1 | 47.875 | 50.875 | 28 | 23 |
| access-switch | ether2 | 47.875 | 50.875 | 32 | 91 |
| access-switch | ether3 | 47.875 | 50.875 | 89 | 31 |
| access-switch | ether4 | 47.875 | 50.875 | 116 | 116 |
| access-switch | mgmt | 47.875 | 50.875 | 28 | 23 |
| access-switch | uplink | 47.875 | 50.875 | 121 | 122 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 517 samples, 0 unreachable, longest interval 0.117861 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.029 | 3.975 | 118 | 42 |
| host2 | eth2 | -0.029 | 3.975 | 42 | 117 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.975 | 7.979 | 122 | 43 |
| host2 | eth2 | 3.975 | 7.979 | 44 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.979 | 48.594 | 702 | 262 |
| host2 | eth2 | 7.979 | 48.594 | 925 | 1376 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 48.594 | 51.597 | 90 | 31 |
| host2 | eth2 | 48.594 | 51.597 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.124 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -0.564 | state | lab state before the test, try 1: pass |
| -0.534 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.510 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.483 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.482 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.254 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.254 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.254 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.131 | state | check before the steps: pass |
| -0.131 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.131 | state | All three switches run RSTP. pass |
| -0.131 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.131 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.131 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.131 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.130 | state | watching host bonds on host2 |
| -0.130 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.130 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e2:8c:03 |
| -0.129 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e2:8c:03 |
| -0.129 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.115 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at access-switch:eth1 |
| -0.064 | capture | started at access-switch:eth2 |
| -0.064 | capture | started at host1:eth1 |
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
| 1.745 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.745 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.745 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.745 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.746 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.746 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.069 | quiet window | clean |
| 4.069 | step | Baseline |
| 5.745 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.746 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.746 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.745 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.746 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.746 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.069 | step | Reboot switch1 with its cables down |
| 8.167 | reboot | dispatching the reboot to switch1 |
| 8.201 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.201 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.202 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.202 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.202 | switch2 log | bridge,warning "bridge" peer link down |
| 8.202 | reboot | switch1 command returned: accepted |
| 8.203 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.203 | switch1 log | bridge,warning "bridge" peer link down |
| 8.316 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3; lost replies seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.316 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.316 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.450 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.479 | host2 eth1 | carrier yes → no; between 8.379 and 8.545 s |
| 8.529 | cable | switch1:eth3 set down |
| 8.532 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.540 | cable | switch1:eth1 set down |
| 8.540 | cable | switch1:eth1 down at both ends |
| 8.541 | cable | switch1:eth2 set down |
| 8.541 | cable | switch1:eth2 down at both ends |
| 8.557 | switch2 log | interface,info ether2 link down |
| 8.680 | host2 eth1 | eligible yes → no; between 8.579 and 8.734 s |
| 8.871 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.871 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.165 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.165 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.165 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.439 | access-switch log | interface,info ether2 link down |
| 11.166 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.166 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.166 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.166 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.166 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.166 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.284 | host2 eth1 | carrier no → yes; between 13.183 and 13.351 s |
| 13.307 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.307 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.309 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.340 | cable | switch1:eth3 set up |
| 13.343 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 13.350 | cable | switch1:eth2 set up |
| 13.350 | cable | switch1:eth2 up at both ends |
| 13.352 | cable | switch1:eth1 set up |
| 13.352 | cable | switch1:eth1 up at both ends |
| 13.448 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.484 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:e2:8c:03 → 00:00:00:00:00:00; between 13.384 and 13.539 s |
| 13.563 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.876 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.165 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.166 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.166 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.165 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.165 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.165 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.167 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.167 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.167 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.314 | switch1 log | bridge,warning "bridge" peer link down |
| 19.793 | recovery | full lab state after reboot of switch1: fail |
| 21.166 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.166 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.166 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.166 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.167 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.167 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.207 | switch1 log | bridge,stp ether2:0  learning |
| 23.207 | switch2 log | bridge,stp ether2:0  learning |
| 23.209 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.209 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.209 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.209 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.209 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.209 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.209 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.209 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.209 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.211 | switch1 log | interface,info access-switch link up |
| 23.215 | switch1 log | interface,info host2 link up |
| 23.216 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.216 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.216 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.216 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.216 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.216 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.219 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.219 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.219 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.219 | switch1 log | bridge,stp host2:0  learning |
| 23.219 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.219 | switch1 log | bridge,stp host2:0  forwarding |
| 23.250 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:e2:8c:03; between 23.149 and 23.314 s |
| 23.322 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.322 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.872 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.091 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.325 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.334 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.572 | host2-to-host1 | 8 pings lost at one ping every 100 ms, traffic stopped for 0.728 to 0.939 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 8, access-switch:eth2 0 of 8, host2:eth1 8 of 8, host2:eth2 0 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8 |
| 25.572 | host1-via-switch1-to-host2 | 8 pings lost at one ping every 100 ms, traffic stopped for 0.728 to 0.939 s, request absent at destination; lost requests seen at access-switch:eth1 8 of 8, access-switch:eth2 0 of 8, host2:eth1 0 of 8, host2:eth2 0 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8 |
| 25.572 | host1-to-host2 | 8 pings lost at one ping every 100 ms, traffic stopped for 0.728 to 0.939 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 8, access-switch:eth2 8 of 8, host2:eth1 0 of 8, host2:eth2 8 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8; lost replies seen at access-switch:eth1 0 of 8, access-switch:eth2 0 of 8, host2:eth1 8 of 8, host2:eth2 0 of 8, switch1:eth1 0 of 8, switch2:eth1 0 of 8 |
| 25.852 | host2 eth1 | eligible no → yes; between 25.752 and 25.923 s |
| 26.166 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.166 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.214 | recovery | full lab state after reboot of switch1: fail |
| 26.335 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.335 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.335 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.335 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 26.335 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.335 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.335 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.335 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.335 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 26.335 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 26.335 | switch1 log | bridge,stp access-switch:0  learning |
| 26.335 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 26.336 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.336 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.336 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 26.336 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 26.336 | switch1 log | bridge,stp access-switch:0  forwarding |
| 26.336 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 26.336 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 26.336 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 26.336 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.335 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.335 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.335 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.159 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.344 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 29.344 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 30.345 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.345 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.345 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.345 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.345 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.345 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.631 | recovery | full lab state after reboot of switch1: pass |
| 34.338 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.338 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.338 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.338 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.338 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.338 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.336 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.336 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.336 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.336 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.336 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.336 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.338 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.338 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.338 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.337 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.337 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.337 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.336 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.336 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.336 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.347 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.347 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.347 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.631 | step | Reboot recovery |
| 50.347 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.347 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.347 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.632 | state | MLAG-state sampling stopped |
| 51.650 | state | host-bond sampling stopped |
| 51.651 | steps | last step ended |
| 52.346 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.346 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.346 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 52.581 | state | check after the steps: pass |
| 52.581 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 52.581 | state | All three switches run RSTP. pass |
| 52.581 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 52.581 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 52.581 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 52.581 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 52.581 | streams | measurement ended; captures wait for final replies |
| 53.095 | stopped | captures and streams stopped |
| 53.136 | access-switch log | script,info networka primary-reboot-cables-down end |
| 53.165 | switch1 log | script,info networka primary-reboot-cables-down end |
| 53.191 | switch2 log | script,info networka primary-reboot-cables-down end |
| 53.193 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
