# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.80703 to 3.01608 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 29 at one ping every 100 ms | 2.807 to 3.01605 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.80798 to 3.01703 s | pass |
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

- Uptime before dispatch was 42 s. The switch reported 4 s at +7.16375 s.
- Full lab state was pass at +20.8747 s, against a 60 s limit.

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

- switch1 · 49 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 45 samples, 2 unreachable, longest interval 5.00696 s.
- access-switch · 49 samples, 0 unreachable, longest interval 1.00107 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.869 s; first unreachable sample: switch2 at 8.870 s; traffic back: host1-to-host2 at 11.538 s, host2-to-host1 at 11.537 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.545 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.132 | 3.869 | 243 | 177 |
| switch1 | ether2 | -0.132 | 3.869 | 100 | 39 |
| switch1 | ether3 | -0.132 | 3.869 | 316 | 95 |
| switch1 | ether4 | -0.132 | 3.869 | 93 | 311 |
| switch1 | access-switch | -0.132 | 3.869 | 316 | 95 |
| switch1 | host2 | -0.132 | 3.869 | 93 | 311 |
| switch1 | mgmt | -0.132 | 3.869 | 242 | 175 |
| switch2 | ether1 | -0.131 | 3.869 | 261 | 191 |
| switch2 | ether2 | -0.131 | 3.869 | 39 | 104 |
| switch2 | ether3 | -0.131 | 3.869 | 97 | 251 |
| switch2 | ether4 | -0.131 | 3.869 | 251 | 90 |
| switch2 | access-switch | -0.131 | 3.869 | 97 | 251 |
| switch2 | host2 | -0.131 | 3.869 | 251 | 90 |
| switch2 | lo | -0.131 | 3.869 | 1 | 1 |
| switch2 | mgmt | -0.131 | 3.869 | 262 | 191 |
| access-switch | ether1 | -0.131 | 3.870 | 224 | 169 |
| access-switch | ether2 | -0.131 | 3.870 | 57 | 218 |
| access-switch | ether3 | -0.131 | 3.870 | 145 | 61 |
| access-switch | ether4 | -0.131 | 3.870 | 257 | 172 |
| access-switch | lo | -0.131 | 3.870 | 1 | 1 |
| access-switch | mgmt | -0.131 | 3.870 | 226 | 170 |
| access-switch | uplink | -0.131 | 3.870 | 202 | 279 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.869 | 7.869 | 31 | 27 |
| switch1 | ether2 | 3.869 | 7.869 | 86 | 10 |
| switch1 | ether3 | 3.869 | 7.869 | 196 | 42 |
| switch1 | ether4 | 3.869 | 7.869 | 42 | 194 |
| switch1 | access-switch | 3.869 | 7.869 | 196 | 42 |
| switch1 | host2 | 3.869 | 7.869 | 42 | 194 |
| switch1 | mgmt | 3.869 | 7.869 | 31 | 27 |
| switch2 | ether1 | 3.869 | 7.869 | 31 | 29 |
| switch2 | ether2 | 3.869 | 7.869 | 10 | 86 |
| switch2 | ether3 | 3.869 | 7.869 | 45 | 121 |
| switch2 | ether4 | 3.869 | 7.869 | 121 | 45 |
| switch2 | access-switch | 3.869 | 7.869 | 45 | 121 |
| switch2 | host2 | 3.869 | 7.869 | 121 | 45 |
| switch2 | mgmt | 3.869 | 7.869 | 31 | 29 |
| access-switch | ether1 | 3.870 | 7.870 | 33 | 22 |
| access-switch | ether2 | 3.870 | 7.870 | 32 | 150 |
| access-switch | ether3 | 3.870 | 7.870 | 93 | 34 |
| access-switch | ether4 | 3.870 | 7.870 | 177 | 119 |
| access-switch | mgmt | 3.870 | 7.870 | 41 | 29 |
| access-switch | uplink | 3.870 | 7.870 | 163 | 240 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.869 | 44.872 | 460 | 374 |
| switch1 | ether2 | 7.869 | 44.872 | 508 | 96 |
| switch1 | ether3 | 7.869 | 44.872 | 1934 | 747 |
| switch1 | ether4 | 7.869 | 44.872 | 757 | 1906 |
| switch1 | access-switch | 7.869 | 44.872 | 1934 | 747 |
| switch1 | bridge | 7.869 | 44.872 | 4 | 0 |
| switch1 | host2 | 7.869 | 44.872 | 757 | 1906 |
| switch1 | lo | 7.869 | 44.872 | 2 | 2 |
| switch1 | mgmt | 7.869 | 44.872 | 462 | 373 |
| switch2 | ether1 | 7.869 | 44.880 | 508 | 404 |
| switch2 | ether2 | 7.869 | 44.880 | 87 | 482 |
| switch2 | ether3 | 7.869 | 44.880 | 245 | 639 |
| switch2 | ether4 | 7.869 | 44.880 | 647 | 233 |
| switch2 | access-switch | 7.869 | 44.880 | 245 | 639 |
| switch2 | bridge | 7.869 | 44.880 | 13 | 0 |
| switch2 | host2 | 7.869 | 44.880 | 647 | 233 |
| switch2 | lo | 7.869 | 44.880 | 2 | 2 |
| switch2 | mgmt | 7.869 | 44.880 | 483 | 384 |
| access-switch | ether1 | 7.870 | 44.874 | 465 | 371 |
| access-switch | ether2 | 7.870 | 44.874 | 756 | 1980 |
| access-switch | ether3 | 7.870 | 44.874 | 791 | 273 |
| access-switch | ether4 | 7.870 | 44.874 | 2160 | 1467 |
| access-switch | lo | 7.870 | 44.874 | 1 | 1 |
| access-switch | mgmt | 7.870 | 44.874 | 458 | 363 |
| access-switch | uplink | 7.870 | 44.874 | 1509 | 2197 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.872 | 47.873 | 24 | 20 |
| switch1 | ether2 | 44.872 | 47.873 | 64 | 9 |
| switch1 | ether3 | 44.872 | 47.873 | 149 | 31 |
| switch1 | ether4 | 44.872 | 47.873 | 31 | 148 |
| switch1 | access-switch | 44.872 | 47.873 | 149 | 31 |
| switch1 | host2 | 44.872 | 47.873 | 31 | 148 |
| switch1 | mgmt | 44.872 | 47.873 | 24 | 20 |
| switch2 | ether1 | 44.880 | 47.880 | 23 | 23 |
| switch2 | ether2 | 44.880 | 47.880 | 8 | 64 |
| switch2 | ether3 | 44.880 | 47.880 | 31 | 90 |
| switch2 | ether4 | 44.880 | 47.880 | 89 | 32 |
| switch2 | access-switch | 44.880 | 47.880 | 31 | 90 |
| switch2 | host2 | 44.880 | 47.880 | 89 | 32 |
| switch2 | mgmt | 44.880 | 47.880 | 23 | 23 |
| access-switch | ether1 | 44.874 | 47.874 | 26 | 23 |
| access-switch | ether2 | 44.874 | 47.874 | 32 | 149 |
| access-switch | ether3 | 44.874 | 47.874 | 89 | 32 |
| access-switch | ether4 | 44.874 | 47.874 | 174 | 116 |
| access-switch | mgmt | 44.874 | 47.874 | 26 | 23 |
| access-switch | uplink | 44.874 | 47.874 | 121 | 181 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.0015 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00052 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.130 | 3.871 | 194 | 46 |
| host2 | eth2 | -0.130 | 3.871 | 42 | 122 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.871 | 7.871 | 199 | 43 |
| host2 | eth2 | 3.871 | 7.871 | 46 | 123 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.871 | 44.875 | 1902 | 755 |
| host2 | eth2 | 7.871 | 44.875 | 250 | 683 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 44.875 | 47.876 | 148 | 32 |
| host2 | eth2 | 44.875 | 47.876 | 32 | 90 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 474 frames at one every 100 ms, 0 returned to the sender, 42 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 475 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.144 | test | secondary-reboot started in lab medium-mlag-rstp |
| -0.591 | state | lab state before the test, try 1: pass |
| -0.562 | access-switch log | script,info networka secondary-reboot start |
| -0.518 | switch1 log | script,info networka secondary-reboot start |
| -0.492 | switch2 log | script,info networka secondary-reboot start |
| -0.491 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.143 | state | check before the steps: pass |
| -0.143 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.143 | state | All three switches run RSTP. pass |
| -0.143 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.143 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.143 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.143 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.132 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.132 | state | watching host bonds on host1, host2 |
| -0.132 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.131 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.131 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.131 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.130 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e2:8c:03 |
| -0.130 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e2:8c:03 |
| -0.113 | capture | started at access-switch:eth1 |
| -0.113 | capture | started at access-switch:eth2 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:via-switch1 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.392 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.392 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.392 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.392 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.393 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.393 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.393 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.394 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.394 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.433 | quiet window | clean |
| 4.433 | step | Baseline |
| 6.393 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.393 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.393 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.392 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.393 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.393 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.433 | step | Reboot switch2 |
| 8.503 | reboot | dispatching the reboot to switch2 |
| 8.546 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.546 | switch1 log | bridge,warning "bridge" peer link down |
| 8.546 | reboot | switch2 command returned: accepted |
| 8.547 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.547 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.547 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.547 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.547 | switch2 log | bridge,warning "bridge" peer link down |
| 8.730 | host2-to-host1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.807 to 3.016 s, reply absent at source; lost requests seen at access-switch:eth1 28 of 28, access-switch:eth2 0 of 28, host2:eth1 28 of 28, host2:eth2 0 of 28; lost replies seen at access-switch:eth1 0 of 28, access-switch:eth2 28 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28 |
| 8.730 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.807 to 3.016 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 28, access-switch:eth2 28 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28 |
| 8.738 | host1-via-switch2-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.017 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 28, access-switch:eth2 28 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28 |
| 8.869 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.870 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 10.387 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.387 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.387 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.872 | host2 eth2 | eligible yes → no; between 10.871 and 11.937 s |
| 12.393 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.394 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.394 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.393 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.394 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.394 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.872 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:e2:8c:03 → 52:54:00:10:b4:03; between 13.872 and 14.927 s |
| 14.877 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.393 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.393 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.393 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.555 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.895 | recovery | full lab state after reboot of switch2: fail |
| 18.393 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.394 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.394 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.550 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.571 | switch2 log | bridge,warning "bridge" peer link down |
| 20.394 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.394 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.394 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.551 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.388 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.389 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.389 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.546 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.162 | recovery | full lab state after reboot of switch2: fail |
| 23.555 | switch1 log | bridge,stp ether2:0  learning |
| 23.555 | switch2 log | bridge,stp ether2:0  learning |
| 23.555 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.555 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.555 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.555 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.555 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.555 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.555 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.558 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.558 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.558 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.558 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.559 | switch2 log | interface,info access-switch link down |
| 23.559 | switch2 log | interface,info access-switch link up |
| 23.563 | switch2 log | interface,info host2 link down |
| 23.563 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.563 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.563 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.564 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.564 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.564 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.564 | switch2 log | bridge,stp access-switch:0  learning |
| 23.564 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.564 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.564 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.564 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.564 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.564 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.564 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.564 | switch2 log | interface,info host2 link up |
| 23.568 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.568 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.568 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.568 | switch2 log | bridge,stp host2:0  learning |
| 23.568 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.568 | switch2 log | bridge,stp host2:0  forwarding |
| 23.705 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 23.705 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 23.713 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 23.871 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.873 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:10:b4:03 → 52:54:00:e2:8c:03; between 22.873 and 23.928 s |
| 23.878 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.395 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.395 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.395 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.874 | host2 eth2 | eligible no → yes; between 23.873 and 24.928 s |
| 26.395 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.395 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.395 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.395 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.395 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.551 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.551 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 28.392 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.392 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.392 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.378 | recovery | full lab state after reboot of switch2: pass |
| 30.395 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.395 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.395 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.395 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.395 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.395 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.415 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.415 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.415 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.415 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.415 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.415 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.425 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.425 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.425 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.436 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.436 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.436 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.436 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.436 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.436 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.436 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.436 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.436 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.378 | step | Reboot recovery |
| 46.437 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.437 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.437 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.379 | state | MLAG-state sampling stopped |
| 48.379 | state | host-bond sampling stopped |
| 48.379 | steps | last step ended |
| 48.436 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.437 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.437 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.310 | state | check after the steps: pass |
| 49.310 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.310 | state | All three switches run RSTP. pass |
| 49.310 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 49.310 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 49.310 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.310 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.310 | streams | measurement ended; captures wait for final replies |
| 49.825 | stopped | captures and streams stopped |
| 49.860 | access-switch log | script,info networka secondary-reboot end |
| 49.904 | switch1 log | script,info networka secondary-reboot end |
| 49.945 | switch2 log | script,info networka secondary-reboot end |
| 49.954 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
