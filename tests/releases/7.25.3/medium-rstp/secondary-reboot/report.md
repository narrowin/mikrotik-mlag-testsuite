# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 22 at one ping every 100 ms | 2.18402 to 2.393 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 23 at one ping every 100 ms | 2.183 to 2.391 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 22 at one ping every 100 ms | 2.18296 to 2.39198 s | pass |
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

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 90 s. The switch reported 5 s at +8.35317 s.
- Full lab state was pass at +15.8158 s, against a 60 s limit.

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

- switch1 · 44 samples, 0 unreachable, longest interval 1.00014 s.
- switch2 · 39 samples, 2 unreachable, longest interval 5.00813 s.
- access-switch · 44 samples, 0 unreachable, longest interval 1.00185 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.866 s; first unreachable sample: switch2 at 8.865 s; traffic back: host1-to-host2 at 11.013 s, host2-to-host1 at 11.021 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.021 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.135 | 3.865 | 136 | 113 |
| switch1 | ether2 | -0.135 | 3.865 | 105 | 26 |
| switch1 | ether3 | -0.135 | 3.865 | 208 | 48 |
| switch1 | ether4 | -0.135 | 3.865 | 51 | 201 |
| switch1 | access-switch | -0.135 | 3.865 | 208 | 48 |
| switch1 | host2 | -0.135 | 3.865 | 51 | 201 |
| switch1 | mgmt | -0.135 | 3.865 | 137 | 115 |
| switch2 | ether1 | -0.135 | 3.865 | 124 | 97 |
| switch2 | ether2 | -0.135 | 3.865 | 22 | 81 |
| switch2 | ether3 | -0.135 | 3.865 | 36 | 92 |
| switch2 | ether4 | -0.135 | 3.865 | 92 | 37 |
| switch2 | access-switch | -0.135 | 3.865 | 36 | 92 |
| switch2 | host2 | -0.135 | 3.865 | 92 | 37 |
| switch2 | mgmt | -0.135 | 3.865 | 124 | 97 |
| access-switch | ether1 | -0.135 | 3.866 | 126 | 94 |
| access-switch | ether2 | -0.135 | 3.866 | 45 | 204 |
| access-switch | ether3 | -0.135 | 3.866 | 121 | 45 |
| access-switch | ether4 | -0.135 | 3.866 | 230 | 152 |
| access-switch | mgmt | -0.135 | 3.866 | 125 | 93 |
| access-switch | uplink | -0.135 | 3.866 | 166 | 249 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.865 | 7.866 | 38 | 28 |
| switch1 | ether2 | 3.865 | 7.866 | 87 | 11 |
| switch1 | ether3 | 3.865 | 7.866 | 198 | 46 |
| switch1 | ether4 | 3.865 | 7.866 | 46 | 196 |
| switch1 | access-switch | 3.865 | 7.866 | 198 | 46 |
| switch1 | host2 | 3.865 | 7.866 | 46 | 196 |
| switch1 | mgmt | 3.865 | 7.866 | 37 | 26 |
| switch2 | ether1 | 3.865 | 7.865 | 38 | 35 |
| switch2 | ether2 | 3.865 | 7.865 | 13 | 109 |
| switch2 | ether3 | 3.865 | 7.865 | 57 | 155 |
| switch2 | ether4 | 3.865 | 7.865 | 155 | 57 |
| switch2 | access-switch | 3.865 | 7.865 | 57 | 155 |
| switch2 | host2 | 3.865 | 7.865 | 155 | 57 |
| switch2 | mgmt | 3.865 | 7.865 | 37 | 34 |
| access-switch | ether1 | 3.866 | 7.866 | 36 | 29 |
| access-switch | ether2 | 3.866 | 7.866 | 46 | 198 |
| access-switch | ether3 | 3.866 | 7.866 | 124 | 46 |
| access-switch | ether4 | 3.866 | 7.866 | 237 | 158 |
| access-switch | mgmt | 3.866 | 7.866 | 37 | 30 |
| access-switch | uplink | 3.866 | 7.866 | 170 | 244 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.866 | 39.869 | 375 | 311 |
| switch1 | ether2 | 7.866 | 39.869 | 711 | 88 |
| switch1 | ether3 | 7.866 | 39.869 | 1636 | 549 |
| switch1 | ether4 | 7.866 | 39.869 | 552 | 1618 |
| switch1 | access-switch | 7.866 | 39.869 | 1636 | 549 |
| switch1 | bridge | 7.866 | 39.869 | 2 | 0 |
| switch1 | host2 | 7.866 | 39.869 | 552 | 1618 |
| switch1 | mgmt | 7.866 | 39.869 | 376 | 310 |
| switch2 | ether1 | 7.865 | 39.971 | 367 | 316 |
| switch2 | ether2 | 7.865 | 39.971 | 81 | 541 |
| switch2 | ether3 | 7.865 | 39.971 | 239 | 645 |
| switch2 | ether4 | 7.865 | 39.971 | 646 | 231 |
| switch2 | access-switch | 7.865 | 39.971 | 238 | 645 |
| switch2 | bridge | 7.865 | 39.971 | 6 | 0 |
| switch2 | host2 | 7.865 | 39.971 | 646 | 231 |
| switch2 | mgmt | 7.865 | 39.971 | 336 | 294 |
| access-switch | ether1 | 7.866 | 39.871 | 373 | 304 |
| access-switch | ether2 | 7.866 | 39.871 | 549 | 1636 |
| access-switch | ether3 | 7.866 | 39.871 | 747 | 252 |
| access-switch | ether4 | 7.866 | 39.871 | 1811 | 1232 |
| access-switch | mgmt | 7.866 | 39.871 | 373 | 302 |
| access-switch | uplink | 7.866 | 39.871 | 1296 | 1888 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 39.869 | 42.869 | 26 | 21 |
| switch1 | ether2 | 39.869 | 42.869 | 66 | 8 |
| switch1 | ether3 | 39.869 | 42.869 | 149 | 32 |
| switch1 | ether4 | 39.869 | 42.869 | 31 | 148 |
| switch1 | access-switch | 39.869 | 42.869 | 149 | 32 |
| switch1 | host2 | 39.869 | 42.869 | 31 | 148 |
| switch1 | mgmt | 39.869 | 42.869 | 26 | 21 |
| switch2 | ether1 | 39.971 | 42.971 | 24 | 24 |
| switch2 | ether2 | 39.971 | 42.971 | 8 | 65 |
| switch2 | ether3 | 39.971 | 42.971 | 33 | 91 |
| switch2 | ether4 | 39.971 | 42.971 | 91 | 33 |
| switch2 | access-switch | 39.971 | 42.971 | 33 | 91 |
| switch2 | host2 | 39.971 | 42.971 | 91 | 33 |
| switch2 | mgmt | 39.971 | 42.971 | 24 | 24 |
| access-switch | ether1 | 39.871 | 42.871 | 31 | 23 |
| access-switch | ether2 | 39.871 | 42.871 | 32 | 149 |
| access-switch | ether3 | 39.871 | 42.871 | 91 | 33 |
| access-switch | ether4 | 39.871 | 42.871 | 175 | 117 |
| access-switch | mgmt | 39.871 | 42.871 | 31 | 23 |
| access-switch | uplink | 39.871 | 42.871 | 123 | 182 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00064 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00087 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.134 | 3.866 | 194 | 42 |
| host2 | eth2 | -0.134 | 3.866 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.866 | 7.867 | 201 | 47 |
| host2 | eth2 | 3.866 | 7.867 | 47 | 127 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.867 | 39.872 | 1614 | 551 |
| host2 | eth2 | 7.867 | 39.872 | 247 | 677 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 39.872 | 42.872 | 147 | 31 |
| host2 | eth2 | 39.872 | 42.872 | 33 | 90 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 436 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 436 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -47.902 | test | secondary-reboot started in lab medium-mlag-rstp |
| -12.323 | state | lab state before the test, try 1: fail |
| -6.833 | state | lab state before the test, try 2: error |
| -1.495 | state | lab state before the test, try 3: pass |
| -1.463 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.463 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.463 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -1.460 | access-switch log | script,info networka secondary-reboot start |
| -1.414 | switch1 log | script,info networka secondary-reboot start |
| -1.386 | switch2 log | script,info networka secondary-reboot start |
| -1.385 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.146 | state | check before the steps: pass |
| -0.146 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.146 | state | All three switches run RSTP. pass |
| -0.146 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.146 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.146 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.146 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.136 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.136 | state | watching host bonds on host1, host2 |
| -0.135 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.135 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.135 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.134 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:69:03 |
| -0.134 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:69:03 |
| -0.134 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.113 | capture | started at access-switch:eth1 |
| -0.113 | capture | started at access-switch:eth2 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:via-switch1 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.000 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.541 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.541 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.541 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.535 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.535 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.535 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.537 | quiet window | clean |
| 4.537 | step | Baseline |
| 4.544 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.544 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.544 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.551 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.551 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.551 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.538 | step | Reboot switch2 |
| 8.553 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.553 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.553 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.608 | reboot | dispatching the reboot to switch2 |
| 8.651 | reboot | switch2 command returned: accepted |
| 8.829 | host1-to-host2 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.393 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 22, access-switch:eth2 22 of 22, host2:eth1 0 of 22, host2:eth2 0 of 22 |
| 8.838 | host2-to-host1 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.183 to 2.391 s, reply absent at source; lost requests seen at access-switch:eth1 22 of 22, access-switch:eth2 0 of 22, host2:eth1 22 of 22, host2:eth2 0 of 22; lost replies seen at access-switch:eth1 0 of 22, access-switch:eth2 22 of 22, host2:eth1 0 of 22, host2:eth2 0 of 22 |
| 8.838 | host1-via-switch2-to-host2 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.183 to 2.392 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 22, access-switch:eth2 22 of 22, host2:eth1 0 of 22, host2:eth2 0 of 22 |
| 8.865 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 10.553 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.554 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.554 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.868 | host2 eth2 | eligible yes → no; between 10.867 and 11.915 s |
| 12.551 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.551 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.551 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.551 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.552 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.552 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.869 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:5e:69:03 → 00:00:00:00:00:00; between 13.868 and 14.923 s |
| 14.874 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.766 | switch1 log | bridge,warning "bridge" peer disconnected |
| 15.767 | switch1 log | bridge,warning "bridge" peer link down |
| 15.770 | switch1 log | bridge,stp ether2:0  learning |
| 15.770 | switch1 log | bridge,stp ether2:0  forwarding |
| 15.772 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 15.772 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.773 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.773 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.798 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 15.801 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 16.553 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.554 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.554 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.869 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:5e:69:03; between 15.868 and 16.919 s |
| 18.202 | recovery | full lab state after reboot of switch2: fail |
| 18.561 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.561 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.561 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.561 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.561 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.743 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 18.743 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.870 | host2 eth2 | eligible no → yes; between 17.869 and 18.914 s |
| 20.562 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.562 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.563 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.561 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.562 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.562 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.423 | recovery | full lab state after reboot of switch2: pass |
| 24.561 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.562 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.562 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.562 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.562 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.562 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.563 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.563 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.563 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.562 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.563 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.563 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.563 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.563 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.563 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.562 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.563 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.563 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.563 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.563 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.563 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.563 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.563 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.563 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.424 | step | Reboot recovery |
| 40.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.573 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.573 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.583 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.583 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.583 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.424 | state | MLAG-state sampling stopped |
| 43.425 | state | host-bond sampling stopped |
| 43.425 | steps | last step ended |
| 44.602 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.602 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.602 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.264 | state | check after the steps: pass |
| 45.264 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 45.264 | state | All three switches run RSTP. pass |
| 45.264 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 45.264 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 45.264 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 45.264 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 45.264 | streams | measurement ended; captures wait for final replies |
| 45.776 | stopped | captures and streams stopped |
| 45.806 | access-switch log | script,info networka secondary-reboot end |
| 45.835 | switch1 log | script,info networka secondary-reboot end |
| 45.878 | switch2 log | script,info networka secondary-reboot end |
| 45.879 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
