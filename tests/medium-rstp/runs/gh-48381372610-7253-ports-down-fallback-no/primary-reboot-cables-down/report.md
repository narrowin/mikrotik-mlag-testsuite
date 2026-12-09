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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 69 at one ping every 100 ms | 6.86401 to 7.07201 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 70 at one ping every 100 ms | 6.86502 to 7.07199 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 70 at one ping every 100 ms | 6.864 to 7.071 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 67 at one ping every 100 ms | 6.86302 to 7.072 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +12.1039 s.
- QEMU reported the switch's reset at +0.315891 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.399467 s.
- The switch started its port behind switch1:eth1 at +7.00241 s, and that cable was up at both ends by +7.05509 s.
- The switch started its port behind switch1:eth2 at +7.00939 s, and that cable was up at both ends by +7.0567 s.
- The switch started its port behind switch1:eth3 at +7.01748 s, and that cable was up at both ends by +7.05824 s.
- Full lab state was pass at +19.9495 s, against a 60 s limit.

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

- switch1 · 43 samples, 2 unreachable, longest interval 5.00468 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.0015 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 peer port not running at 8.865 s; first unreachable sample: switch1 at 8.864 s; traffic back: host1-to-host2 at 23.283 s, host2-to-host1 at 23.276 s, host1-via-switch1-to-host2 at 23.283 s, host1-via-switch2-to-host2 at 23.291 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.137 | 3.864 | 201 | 140 |
| switch1 | ether2 | -0.137 | 3.864 | 27 | 27 |
| switch1 | ether3 | -0.137 | 3.864 | 130 | 52 |
| switch1 | ether4 | -0.137 | 3.864 | 53 | 123 |
| switch1 | access-switch | -0.137 | 3.864 | 130 | 52 |
| switch1 | host2 | -0.137 | 3.864 | 53 | 123 |
| switch1 | mgmt | -0.137 | 3.864 | 202 | 141 |
| switch2 | ether1 | -0.135 | 3.865 | 185 | 141 |
| switch2 | ether2 | -0.135 | 3.865 | 25 | 25 |
| switch2 | ether3 | -0.135 | 3.865 | 53 | 128 |
| switch2 | ether4 | -0.135 | 3.865 | 130 | 48 |
| switch2 | access-switch | -0.135 | 3.865 | 53 | 128 |
| switch2 | host2 | -0.135 | 3.865 | 130 | 48 |
| switch2 | mgmt | -0.135 | 3.865 | 186 | 142 |
| access-switch | ether1 | -0.134 | 3.867 | 198 | 146 |
| access-switch | ether2 | -0.134 | 3.867 | 52 | 130 |
| access-switch | ether3 | -0.134 | 3.867 | 129 | 53 |
| access-switch | ether4 | -0.134 | 3.867 | 164 | 159 |
| access-switch | mgmt | -0.134 | 3.867 | 199 | 147 |
| access-switch | uplink | -0.134 | 3.867 | 181 | 183 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.864 | 7.864 | 31 | 26 |
| switch1 | ether2 | 3.864 | 7.864 | 12 | 12 |
| switch1 | ether3 | 3.864 | 7.864 | 122 | 43 |
| switch1 | ether4 | 3.864 | 7.864 | 44 | 120 |
| switch1 | access-switch | 3.864 | 7.864 | 122 | 43 |
| switch1 | host2 | 3.864 | 7.864 | 44 | 120 |
| switch1 | mgmt | 3.864 | 7.864 | 31 | 25 |
| switch2 | ether1 | 3.865 | 7.865 | 32 | 31 |
| switch2 | ether2 | 3.865 | 7.865 | 12 | 12 |
| switch2 | ether3 | 3.865 | 7.865 | 45 | 120 |
| switch2 | ether4 | 3.865 | 7.865 | 121 | 43 |
| switch2 | access-switch | 3.865 | 7.865 | 45 | 120 |
| switch2 | host2 | 3.865 | 7.865 | 121 | 43 |
| switch2 | mgmt | 3.865 | 7.865 | 32 | 31 |
| access-switch | ether1 | 3.867 | 7.867 | 41 | 26 |
| access-switch | ether2 | 3.867 | 7.867 | 43 | 122 |
| access-switch | ether3 | 3.867 | 7.867 | 120 | 45 |
| access-switch | ether4 | 3.867 | 7.867 | 155 | 157 |
| access-switch | mgmt | 3.867 | 7.867 | 41 | 26 |
| access-switch | uplink | 3.867 | 7.867 | 163 | 167 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.864 | 44.158 | 456 | 346 |
| switch1 | ether2 | 7.864 | 44.158 | 98 | 99 |
| switch1 | ether3 | 7.864 | 44.158 | 665 | 227 |
| switch1 | ether4 | 7.864 | 44.158 | 225 | 651 |
| switch1 | access-switch | 7.864 | 44.158 | 665 | 228 |
| switch1 | bridge | 7.864 | 44.158 | 6 | 0 |
| switch1 | host2 | 7.864 | 44.158 | 225 | 652 |
| switch1 | mgmt | 7.864 | 44.158 | 425 | 325 |
| switch2 | ether1 | 7.865 | 43.869 | 412 | 349 |
| switch2 | ether2 | 7.865 | 43.869 | 102 | 102 |
| switch2 | ether3 | 7.865 | 43.869 | 568 | 948 |
| switch2 | ether4 | 7.865 | 43.869 | 949 | 560 |
| switch2 | access-switch | 7.865 | 43.869 | 568 | 948 |
| switch2 | bridge | 7.865 | 43.869 | 4 | 0 |
| switch2 | host2 | 7.865 | 43.869 | 949 | 560 |
| switch2 | mgmt | 7.865 | 43.869 | 412 | 346 |
| access-switch | ether1 | 7.867 | 43.873 | 432 | 349 |
| access-switch | ether2 | 7.867 | 43.873 | 243 | 701 |
| access-switch | ether3 | 7.867 | 43.873 | 948 | 568 |
| access-switch | ether4 | 7.867 | 43.873 | 1120 | 1328 |
| access-switch | mgmt | 7.867 | 43.873 | 432 | 346 |
| access-switch | uplink | 7.867 | 43.873 | 1191 | 1269 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.158 | 47.158 | 26 | 24 |
| switch1 | ether2 | 44.158 | 47.158 | 11 | 8 |
| switch1 | ether3 | 44.158 | 47.158 | 95 | 33 |
| switch1 | ether4 | 44.158 | 47.158 | 36 | 91 |
| switch1 | access-switch | 44.158 | 47.158 | 95 | 33 |
| switch1 | host2 | 44.158 | 47.158 | 36 | 91 |
| switch1 | mgmt | 44.158 | 47.158 | 27 | 26 |
| switch2 | ether1 | 43.869 | 46.869 | 24 | 22 |
| switch2 | ether2 | 43.869 | 46.869 | 8 | 11 |
| switch2 | ether3 | 43.869 | 46.869 | 34 | 93 |
| switch2 | ether4 | 43.869 | 46.869 | 93 | 34 |
| switch2 | access-switch | 43.869 | 46.869 | 34 | 93 |
| switch2 | host2 | 43.869 | 46.869 | 93 | 34 |
| switch2 | mgmt | 43.869 | 46.869 | 24 | 22 |
| access-switch | ether1 | 43.873 | 46.873 | 26 | 19 |
| access-switch | ether2 | 43.873 | 46.873 | 33 | 95 |
| access-switch | ether3 | 43.873 | 46.873 | 93 | 34 |
| access-switch | ether4 | 43.873 | 46.873 | 122 | 120 |
| access-switch | mgmt | 43.873 | 46.873 | 26 | 19 |
| access-switch | uplink | 43.873 | 46.873 | 126 | 129 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 473 samples, 0 unreachable, longest interval 0.13137 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.035 | 4.169 | 124 | 48 |
| host2 | eth2 | -0.035 | 4.169 | 44 | 128 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.169 | 8.173 | 123 | 45 |
| host2 | eth2 | 4.169 | 8.173 | 44 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.173 | 44.256 | 693 | 241 |
| host2 | eth2 | 8.173 | 44.256 | 562 | 952 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 44.256 | 47.259 | 90 | 35 |
| host2 | eth2 | 44.256 | 47.259 | 34 | 92 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.228 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -1.479 | state | lab state before the test, try 1: pass |
| -1.452 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.409 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.378 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.376 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.707 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.706 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.706 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.137 | state | check before the steps: pass |
| -0.137 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.137 | state | All three switches run RSTP. pass |
| -0.137 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.137 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.137 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.137 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.137 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.137 | state | watching host bonds on host2 |
| -0.137 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.135 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.135 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:b9:03 |
| -0.135 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:df:b9:03 |
| -0.134 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.071 | capture | started at access-switch:eth1 |
| -0.071 | capture | started at access-switch:eth2 |
| -0.071 | capture | started at host1:eth1 |
| -0.071 | capture | started at host1:via-switch1 |
| -0.071 | capture | started at host1:via-switch2 |
| -0.071 | capture | started at host2:bond0 |
| -0.071 | capture | started at host2:eth1 |
| -0.070 | capture | started at host2:eth2 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch2:eth1 |
| -0.016 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.009 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.294 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.295 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.295 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.300 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.300 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.300 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.195 | quiet window | clean |
| 4.195 | step | Baseline |
| 5.302 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.302 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.302 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.293 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.293 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.293 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.195 | step | Reboot switch1 with its cables down |
| 8.337 | reboot | dispatching the reboot to switch1 |
| 8.393 | reboot | switch1 command returned: accepted |
| 8.507 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.515 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.21 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.519 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.653 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.674 | host2 eth1 | carrier yes → no; between 8.573 and 8.735 s |
| 8.731 | cable | switch1:eth3 set down |
| 8.734 | cable | switch1:eth2 set down |
| 8.734 | cable | switch1:eth2 down at both ends |
| 8.735 | cable | switch1:eth1 set down |
| 8.736 | cable | switch1:eth1 down at both ends |
| 8.737 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.774 | host2 eth1 | eligible yes → no; between 8.673 and 8.839 s |
| 8.787 | switch2 log | interface,info ether2 link down |
| 8.789 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.789 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.790 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.790 | switch2 log | bridge,warning "bridge" peer link down |
| 8.864 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.865 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 9.113 | access-switch log | interface,info ether2 link down |
| 10.741 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.742 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.742 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 12.742 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.742 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.742 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.745 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.746 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.746 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.869 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.340 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.347 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.355 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.380 | host2 eth1 | carrier no → yes; between 15.280 and 15.447 s |
| 15.386 | cable | switch1:eth3 set up |
| 15.392 | cable | switch1:eth1 set up |
| 15.392 | cable | switch1:eth1 up at both ends |
| 15.394 | cable | switch1:eth2 set up |
| 15.394 | cable | switch1:eth2 up at both ends |
| 15.395 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 9 ms |
| 15.480 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:df:b9:03 → 00:00:00:00:00:00; between 15.380 and 15.528 s |
| 15.786 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.866 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.114 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.342 | switch2 log | bridge,stp ether2:0  learning |
| 16.343 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.343 | switch2 log | bridge,stp ether2:0  forwarding |
| 16.343 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 16.343 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 16.343 | access-switch log | bridge,stp uplink:0  discarding |
| 16.343 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.343 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.343 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 16.344 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.344 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.348 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.348 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.348 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.349 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.356 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 16.411 | host2-to-host1 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.865 to 7.072 s, request absent at destination; lost requests seen at access-switch:eth1 38 of 67, access-switch:eth2 25 of 67, host2:eth1 42 of 67, host2:eth2 25 of 67, switch1:eth1 0 of 67, switch2:eth1 0 of 67 |
| 16.419 | host1-to-host2 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.864 to 7.072 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 67, access-switch:eth2 0 of 67, host2:eth1 0 of 67, host2:eth2 0 of 67, switch1:eth1 0 of 67, switch2:eth1 0 of 67 |
| 16.419 | host1-via-switch1-to-host2 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.864 to 7.071 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 67, access-switch:eth2 0 of 67, host2:eth1 0 of 67, host2:eth2 0 of 67, switch1:eth1 0 of 67, switch2:eth1 0 of 67 |
| 16.428 | host1-via-switch2-to-host2 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.863 to 7.072 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 67, access-switch:eth2 0 of 67, host2:eth1 0 of 67, host2:eth2 0 of 67, switch1:eth1 0 of 67, switch2:eth1 0 of 67 |
| 16.581 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:df:b9:03; between 16.481 and 16.630 s |
| 16.866 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 17.342 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 17.342 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 17.372 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.372 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.743 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.743 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.884 | host2 eth1 | eligible no → yes; between 18.783 and 18.949 s |
| 19.371 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.372 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.372 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.372 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 19.372 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.372 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.372 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 19.372 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 19.372 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.372 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 19.372 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 19.373 | switch1 log | bridge,stp access-switch:0  learning |
| 19.373 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 19.373 | switch1 log | bridge,stp access-switch:0  forwarding |
| 19.373 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 19.373 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.373 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.373 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 19.373 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 19.374 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.374 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 19.374 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 21.369 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.369 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.369 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.749 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 21.886 | recovery | full lab state after reboot of switch1: fail |
| 22.373 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 22.373 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 23.373 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.373 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.373 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.373 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 23.373 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 23.373 | access-switch log | bridge,stp uplink:0  learning |
| 23.373 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 23.375 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.375 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 25.371 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.371 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.371 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 27.364 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.364 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.364 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.287 | recovery | full lab state after reboot of switch1: pass |
| 29.373 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.373 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.373 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.367 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.367 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.367 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.373 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.374 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.374 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.374 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.374 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.374 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.374 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.374 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.374 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.383 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.384 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.384 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.384 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.384 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.384 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.384 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.384 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.384 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.287 | step | Reboot recovery |
| 45.384 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.384 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.384 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.288 | state | MLAG-state sampling stopped |
| 47.323 | state | host-bond sampling stopped |
| 47.324 | steps | last step ended |
| 47.384 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.385 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.385 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.143 | state | check after the steps: pass |
| 49.143 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.143 | state | All three switches run RSTP. pass |
| 49.143 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 49.143 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.143 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.143 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.143 | streams | measurement ended; captures wait for final replies |
| 49.390 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.390 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.390 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.656 | stopped | captures and streams stopped |
| 49.679 | access-switch log | script,info networka primary-reboot-cables-down end |
| 49.703 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.741 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.743 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
