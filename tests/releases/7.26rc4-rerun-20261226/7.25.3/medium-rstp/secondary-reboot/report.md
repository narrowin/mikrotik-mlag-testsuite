# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.913 to 3.12 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 30 at one ping every 100 ms | 2.91202 to 3.12 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.912 to 3.12 s | pass |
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

- Uptime before dispatch was 42 s. The switch reported 13 s at +15.2629 s.
- Full lab state was pass at +22.7347 s, against a 60 s limit.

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
- switch1:eth1 · 259 frames (108 from 52:54:00:8b:2d:01, 151 from 52:54:00:ac:66:01), most in 10 s: 85, from 20.0734 s (Reboot switch2), most in 1 s: 49 · pass.
- switch2:eth1 · 259 frames (108 from 52:54:00:8b:2d:01, 151 from 52:54:00:ac:66:01), most in 10 s: 85, from 20.0734 s (Reboot switch2), most in 1 s: 49 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 51 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 40 samples, 3 unreachable, longest interval 5.00611 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00048 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.859 s; first unreachable sample: switch2 at 8.859 s; traffic back: host1-to-host2 at 11.734 s, host2-to-host1 at 11.742 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.742 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.142 | 3.858 | 247 | 174 |
| switch1 | ether2 | -0.142 | 3.858 | 104 | 35 |
| switch1 | ether3 | -0.142 | 3.858 | 304 | 84 |
| switch1 | ether4 | -0.142 | 3.858 | 83 | 299 |
| switch1 | access-switch | -0.142 | 3.858 | 304 | 84 |
| switch1 | host2 | -0.142 | 3.858 | 83 | 299 |
| switch1 | mgmt | -0.142 | 3.858 | 246 | 173 |
| switch2 | ether1 | -0.142 | 3.858 | 244 | 176 |
| switch2 | ether2 | -0.142 | 3.858 | 35 | 108 |
| switch2 | ether3 | -0.142 | 3.858 | 86 | 221 |
| switch2 | ether4 | -0.142 | 3.858 | 224 | 84 |
| switch2 | access-switch | -0.142 | 3.858 | 86 | 221 |
| switch2 | host2 | -0.142 | 3.858 | 224 | 84 |
| switch2 | mgmt | -0.142 | 3.858 | 244 | 176 |
| access-switch | ether1 | -0.142 | 3.859 | 212 | 148 |
| access-switch | ether2 | -0.142 | 3.859 | 46 | 204 |
| access-switch | ether3 | -0.142 | 3.859 | 122 | 49 |
| access-switch | ether4 | -0.142 | 3.859 | 230 | 152 |
| access-switch | mgmt | -0.142 | 3.859 | 211 | 147 |
| access-switch | uplink | -0.142 | 3.859 | 168 | 253 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.858 | 7.858 | 33 | 30 |
| switch1 | ether2 | 3.858 | 7.858 | 88 | 10 |
| switch1 | ether3 | 3.858 | 7.858 | 201 | 42 |
| switch1 | ether4 | 3.858 | 7.858 | 43 | 199 |
| switch1 | access-switch | 3.858 | 7.858 | 201 | 42 |
| switch1 | host2 | 3.858 | 7.858 | 43 | 199 |
| switch1 | mgmt | 3.858 | 7.858 | 33 | 30 |
| switch2 | ether1 | 3.858 | 7.859 | 32 | 29 |
| switch2 | ether2 | 3.858 | 7.859 | 10 | 86 |
| switch2 | ether3 | 3.858 | 7.859 | 44 | 119 |
| switch2 | ether4 | 3.858 | 7.859 | 120 | 44 |
| switch2 | access-switch | 3.858 | 7.859 | 44 | 119 |
| switch2 | host2 | 3.858 | 7.859 | 120 | 44 |
| switch2 | mgmt | 3.858 | 7.859 | 32 | 29 |
| access-switch | ether1 | 3.859 | 7.859 | 42 | 30 |
| access-switch | ether2 | 3.859 | 7.859 | 41 | 195 |
| access-switch | ether3 | 3.859 | 7.859 | 119 | 44 |
| access-switch | ether4 | 3.859 | 7.859 | 230 | 154 |
| access-switch | mgmt | 3.859 | 7.859 | 42 | 30 |
| access-switch | uplink | 3.859 | 7.859 | 160 | 239 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.858 | 46.862 | 434 | 363 |
| switch1 | ether2 | 7.858 | 46.862 | 877 | 86 |
| switch1 | ether3 | 7.858 | 46.862 | 2045 | 829 |
| switch1 | ether4 | 7.858 | 46.862 | 830 | 2024 |
| switch1 | access-switch | 7.858 | 46.862 | 2045 | 829 |
| switch1 | bridge | 7.858 | 46.862 | 2 | 0 |
| switch1 | host2 | 7.858 | 46.862 | 830 | 2024 |
| switch1 | mgmt | 7.858 | 46.862 | 434 | 360 |
| switch2 | ether1 | 7.859 | 46.954 | 410 | 318 |
| switch2 | ether2 | 7.859 | 46.954 | 81 | 520 |
| switch2 | ether3 | 7.859 | 46.954 | 229 | 618 |
| switch2 | ether4 | 7.859 | 46.954 | 623 | 223 |
| switch2 | access-switch | 7.859 | 46.954 | 229 | 618 |
| switch2 | bridge | 7.859 | 46.954 | 2 | 0 |
| switch2 | host2 | 7.859 | 46.954 | 623 | 223 |
| switch2 | mgmt | 7.859 | 46.954 | 385 | 301 |
| access-switch | ether1 | 7.859 | 46.862 | 441 | 349 |
| access-switch | ether2 | 7.859 | 46.862 | 829 | 2045 |
| access-switch | ether3 | 7.859 | 46.862 | 752 | 248 |
| access-switch | ether4 | 7.859 | 46.862 | 2211 | 1507 |
| access-switch | mgmt | 7.859 | 46.862 | 441 | 348 |
| access-switch | uplink | 7.859 | 46.862 | 1581 | 2293 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.862 | 49.862 | 29 | 21 |
| switch1 | ether2 | 46.862 | 49.862 | 67 | 8 |
| switch1 | ether3 | 46.862 | 49.862 | 149 | 30 |
| switch1 | ether4 | 46.862 | 49.862 | 33 | 145 |
| switch1 | access-switch | 46.862 | 49.862 | 149 | 30 |
| switch1 | host2 | 46.862 | 49.862 | 33 | 145 |
| switch1 | mgmt | 46.862 | 49.862 | 30 | 23 |
| switch2 | ether1 | 46.954 | 49.954 | 23 | 23 |
| switch2 | ether2 | 46.954 | 49.954 | 7 | 66 |
| switch2 | ether3 | 46.954 | 49.954 | 33 | 88 |
| switch2 | ether4 | 46.954 | 49.954 | 88 | 31 |
| switch2 | access-switch | 46.954 | 49.954 | 33 | 88 |
| switch2 | host2 | 46.954 | 49.954 | 88 | 31 |
| switch2 | mgmt | 46.954 | 49.954 | 23 | 23 |
| access-switch | ether1 | 46.862 | 49.863 | 27 | 19 |
| access-switch | ether2 | 46.862 | 49.863 | 32 | 152 |
| access-switch | ether3 | 46.862 | 49.863 | 90 | 32 |
| access-switch | ether4 | 46.862 | 49.863 | 176 | 116 |
| access-switch | mgmt | 46.862 | 49.863 | 27 | 19 |
| access-switch | uplink | 46.862 | 49.863 | 122 | 184 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00032 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00093 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.141 | 3.860 | 194 | 42 |
| host2 | eth2 | -0.141 | 3.860 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.860 | 7.860 | 199 | 42 |
| host2 | eth2 | 3.860 | 7.860 | 45 | 123 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.860 | 46.866 | 2024 | 830 |
| host2 | eth2 | 7.860 | 46.866 | 244 | 667 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 46.866 | 49.866 | 145 | 33 |
| host2 | eth2 | 46.866 | 49.866 | 32 | 89 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 493 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 494 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.545522 to 51.8503 s, switch1 -0.520951 to 51.879 s, switch2 -0.497573 to 51.9144 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.137 | test | secondary-reboot started in lab medium-mlag-rstp |
| -0.575 | state | lab state before the test, try 1: pass |
| -0.546 | access-switch log | script,info networka secondary-reboot start |
| -0.521 | switch1 log | script,info networka secondary-reboot start |
| -0.498 | switch2 log | script,info networka secondary-reboot start |
| -0.496 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.155 | state | check before the steps: pass |
| -0.155 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.155 | state | All three switches run RSTP. pass |
| -0.155 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.155 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.155 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.155 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.143 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.143 | state | watching host bonds on host1, host2 |
| -0.142 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.142 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.142 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.141 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.141 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ac:66:03 |
| -0.141 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ac:66:03 |
| -0.116 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.115 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.263 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.263 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.536 | quiet window | clean |
| 4.536 | step | Baseline |
| 5.263 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.536 | step | Reboot switch2 |
| 8.613 | reboot | dispatching the reboot to switch2 |
| 8.656 | reboot | switch2 command returned: accepted |
| 8.821 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.913 to 3.12 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 29, access-switch:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29 |
| 8.830 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source; lost requests seen at access-switch:eth1 29 of 29, access-switch:eth2 0 of 29, host2:eth1 29 of 29, host2:eth2 0 of 29; lost replies seen at access-switch:eth1 0 of 29, access-switch:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29 |
| 8.830 | host1-via-switch2-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 29, access-switch:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29 |
| 8.859 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.262 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.263 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.862 | host2 eth2 | eligible yes → no; between 10.862 and 11.908 s |
| 13.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.862 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:ac:66:03 → 00:00:00:00:00:00; between 13.862 and 14.916 s |
| 15.263 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.263 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.263 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.263 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.263 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.866 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 21.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.381 | switch1 log | bridge,warning "bridge" peer disconnected |
| 23.381 | switch1 log | bridge,warning "bridge" peer link down |
| 23.384 | switch1 log | bridge,stp ether2:0  learning |
| 23.384 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.385 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.385 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.385 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.385 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.389 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 23.401 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.864 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:ac:66:03; between 22.863 and 23.928 s |
| 24.265 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.265 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.265 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.404 | switch2 log | interface,info lo link up |
| 24.404 | switch2 log | interface,info mgmt link up |
| 24.404 | switch2 log | bridge,stp ether2:0  learning |
| 24.404 | switch2 log | bridge,stp ether2:0  forwarding |
| 24.404 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 24.404 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 24.404 | switch2 log | interface,info access-switch link up |
| 24.404 | switch2 log | interface,info host2 link up |
| 24.404 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 24.404 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 24.404 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 24.404 | switch2 log | bridge,stp host2:0  becomes Designated |
| 24.404 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.404 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 24.404 | switch2 log | bridge,stp host2:0  learning |
| 24.404 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 24.404 | switch2 log | bridge,stp host2:0  forwarding |
| 24.404 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.404 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 24.404 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 24.404 | switch2 log | bridge,stp access-switch:0  learning |
| 24.404 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 24.404 | switch2 log | bridge,stp access-switch:0  forwarding |
| 24.404 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 24.404 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 24.455 | switch2 log | script,error collector logging could not find the active management route |
| 25.164 | recovery | full lab state after reboot of switch2: fail |
| 25.263 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.543 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.543 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.262 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.262 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.864 | host2 eth2 | eligible no → yes; between 25.864 and 26.918 s |
| 27.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.264 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.264 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.264 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.348 | recovery | full lab state after reboot of switch2: pass |
| 33.265 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.265 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.265 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.265 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.265 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.265 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.265 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.265 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.265 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.265 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.266 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.266 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.266 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.266 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.266 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.265 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.265 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.265 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.265 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.266 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.266 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.266 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.266 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.266 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.348 | step | Reboot recovery |
| 49.267 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.267 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.267 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.348 | state | MLAG-state sampling stopped |
| 50.349 | state | host-bond sampling stopped |
| 50.349 | steps | last step ended |
| 51.262 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.262 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.262 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.298 | state | check after the steps: pass |
| 51.298 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.298 | state | All three switches run RSTP. pass |
| 51.298 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 51.298 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 51.298 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.298 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.299 | streams | measurement ended; captures wait for final replies |
| 51.811 | stopped | captures and streams stopped |
| 51.850 | access-switch log | script,info networka secondary-reboot end |
| 51.879 | switch1 log | script,info networka secondary-reboot end |
| 51.914 | switch2 log | script,info networka secondary-reboot end |
| 51.925 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
