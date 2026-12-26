# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 25 at one ping every 100 ms | 2.289 to 2.49501 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 25 at one ping every 100 ms | 2.28801 to 2.49535 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 25 at one ping every 100 ms | 2.289 to 2.49488 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 5 s at +8.37924 s.
- Full lab state was pass at +22.0426 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 213 frames (104 from 52:54:00:5e:92:01, 109 from 52:54:00:7b:07:01), most in 10 s: 74, from 23.3773 s (Reboot switch2), most in 1 s: 38 · pass.
- switch2:eth1 · 213 frames (104 from 52:54:00:5e:92:01, 109 from 52:54:00:7b:07:01), most in 10 s: 74, from 23.3773 s (Reboot switch2), most in 1 s: 38 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00016 s.
- switch2 · 45 samples, 2 unreachable, longest interval 5.00913 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00019 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.851 s; first unreachable sample: switch2 at 8.852 s; traffic back: host1-to-host2 at 11.323 s, host2-to-host1 at 11.323 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.323 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.150 | 3.850 | 195 | 138 |
| switch1 | ether2 | -0.150 | 3.850 | 99 | 18 |
| switch1 | ether3 | -0.150 | 3.850 | 206 | 45 |
| switch1 | ether4 | -0.150 | 3.850 | 50 | 197 |
| switch1 | access-switch | -0.150 | 3.850 | 206 | 45 |
| switch1 | host2 | -0.150 | 3.850 | 50 | 197 |
| switch1 | lo | -0.150 | 3.850 | 1 | 1 |
| switch1 | mgmt | -0.150 | 3.850 | 197 | 140 |
| switch2 | ether1 | -0.149 | 3.851 | 184 | 140 |
| switch2 | ether2 | -0.149 | 3.851 | 16 | 97 |
| switch2 | ether3 | -0.149 | 3.851 | 46 | 123 |
| switch2 | ether4 | -0.149 | 3.851 | 122 | 47 |
| switch2 | access-switch | -0.149 | 3.851 | 46 | 123 |
| switch2 | host2 | -0.149 | 3.851 | 122 | 47 |
| switch2 | mgmt | -0.149 | 3.851 | 184 | 140 |
| access-switch | ether1 | -0.150 | 3.850 | 95 | 74 |
| access-switch | ether2 | -0.150 | 3.850 | 42 | 199 |
| access-switch | ether3 | -0.150 | 3.850 | 119 | 42 |
| access-switch | ether4 | -0.150 | 3.850 | 230 | 152 |
| access-switch | mgmt | -0.150 | 3.850 | 95 | 74 |
| access-switch | uplink | -0.150 | 3.850 | 161 | 241 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.850 | 7.850 | 32 | 29 |
| switch1 | ether2 | 3.850 | 7.850 | 86 | 10 |
| switch1 | ether3 | 3.850 | 7.850 | 196 | 42 |
| switch1 | ether4 | 3.850 | 7.850 | 42 | 194 |
| switch1 | access-switch | 3.850 | 7.850 | 196 | 42 |
| switch1 | host2 | 3.850 | 7.850 | 42 | 194 |
| switch1 | mgmt | 3.850 | 7.850 | 32 | 29 |
| switch2 | ether1 | 3.851 | 7.852 | 33 | 29 |
| switch2 | ether2 | 3.851 | 7.852 | 10 | 86 |
| switch2 | ether3 | 3.851 | 7.852 | 42 | 118 |
| switch2 | ether4 | 3.851 | 7.852 | 118 | 43 |
| switch2 | access-switch | 3.851 | 7.852 | 42 | 118 |
| switch2 | host2 | 3.851 | 7.852 | 118 | 43 |
| switch2 | mgmt | 3.851 | 7.852 | 33 | 28 |
| access-switch | ether1 | 3.850 | 7.851 | 44 | 33 |
| access-switch | ether2 | 3.850 | 7.851 | 42 | 198 |
| access-switch | ether3 | 3.850 | 7.851 | 118 | 42 |
| access-switch | ether4 | 3.850 | 7.851 | 231 | 153 |
| access-switch | mgmt | 3.850 | 7.851 | 44 | 33 |
| access-switch | uplink | 3.850 | 7.851 | 160 | 240 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.850 | 45.854 | 483 | 400 |
| switch1 | ether2 | 7.850 | 45.854 | 517 | 91 |
| switch1 | ether3 | 7.850 | 45.854 | 1988 | 775 |
| switch1 | ether4 | 7.850 | 45.854 | 780 | 1966 |
| switch1 | access-switch | 7.850 | 45.854 | 1988 | 775 |
| switch1 | bridge | 7.850 | 45.854 | 4 | 0 |
| switch1 | host2 | 7.850 | 45.854 | 780 | 1966 |
| switch1 | lo | 7.850 | 45.854 | 1 | 1 |
| switch1 | mgmt | 7.850 | 45.854 | 484 | 398 |
| switch2 | ether1 | 7.852 | 46.135 | 540 | 411 |
| switch2 | ether2 | 7.852 | 46.135 | 80 | 488 |
| switch2 | ether3 | 7.852 | 46.135 | 246 | 653 |
| switch2 | ether4 | 7.852 | 46.135 | 658 | 239 |
| switch2 | access-switch | 7.852 | 46.135 | 246 | 653 |
| switch2 | bridge | 7.852 | 46.135 | 8 | 0 |
| switch2 | host2 | 7.852 | 46.135 | 658 | 239 |
| switch2 | lo | 7.852 | 46.135 | 2 | 2 |
| switch2 | mgmt | 7.852 | 46.135 | 514 | 392 |
| access-switch | ether1 | 7.851 | 45.854 | 470 | 378 |
| access-switch | ether2 | 7.851 | 45.854 | 775 | 1987 |
| access-switch | ether3 | 7.851 | 45.854 | 770 | 266 |
| access-switch | ether4 | 7.851 | 45.854 | 2167 | 1470 |
| access-switch | lo | 7.851 | 45.854 | 1 | 1 |
| access-switch | mgmt | 7.851 | 45.854 | 471 | 377 |
| access-switch | uplink | 7.851 | 45.854 | 1545 | 2253 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.854 | 48.854 | 26 | 23 |
| switch1 | ether2 | 45.854 | 48.854 | 70 | 12 |
| switch1 | ether3 | 45.854 | 48.854 | 148 | 37 |
| switch1 | ether4 | 45.854 | 48.854 | 36 | 146 |
| switch1 | access-switch | 45.854 | 48.854 | 148 | 37 |
| switch1 | host2 | 45.854 | 48.854 | 36 | 146 |
| switch1 | mgmt | 45.854 | 48.854 | 26 | 23 |
| switch2 | ether1 | 46.135 | 49.135 | 24 | 24 |
| switch2 | ether2 | 46.135 | 49.135 | 12 | 70 |
| switch2 | ether3 | 46.135 | 49.135 | 33 | 95 |
| switch2 | ether4 | 46.135 | 49.135 | 93 | 32 |
| switch2 | access-switch | 46.135 | 49.135 | 33 | 95 |
| switch2 | host2 | 46.135 | 49.135 | 93 | 32 |
| switch2 | mgmt | 46.135 | 49.135 | 24 | 24 |
| access-switch | ether1 | 45.854 | 48.855 | 28 | 23 |
| access-switch | ether2 | 45.854 | 48.855 | 37 | 149 |
| access-switch | ether3 | 45.854 | 48.855 | 93 | 35 |
| access-switch | ether4 | 45.854 | 48.855 | 178 | 115 |
| access-switch | lo | 45.854 | 48.855 | 1 | 1 |
| access-switch | mgmt | 45.854 | 48.855 | 30 | 25 |
| access-switch | uplink | 45.854 | 48.855 | 130 | 184 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00172 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00118 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.148 | 3.853 | 193 | 46 |
| host2 | eth2 | -0.148 | 3.853 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.853 | 7.853 | 197 | 43 |
| host2 | eth2 | 3.853 | 7.853 | 44 | 121 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.853 | 45.859 | 1966 | 780 |
| host2 | eth2 | 7.853 | 45.859 | 259 | 703 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.859 | 48.859 | 148 | 36 |
| host2 | eth2 | 45.859 | 48.859 | 32 | 94 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 488 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 488 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.588682 to 51.3202 s, switch1 -0.551618 to 51.347 s, switch2 -0.509712 to 51.3758 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.236 | test | secondary-reboot started in lab medium-mlag-rstp |
| -0.620 | state | lab state before the test, try 1: pass |
| -0.589 | access-switch log | script,info networka secondary-reboot start |
| -0.552 | switch1 log | script,info networka secondary-reboot start |
| -0.510 | switch2 log | script,info networka secondary-reboot start |
| -0.501 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.165 | state | check before the steps: pass |
| -0.165 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.165 | state | All three switches run RSTP. pass |
| -0.165 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.165 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.165 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.165 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.151 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.151 | state | watching host bonds on host1, host2 |
| -0.150 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.150 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.149 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.149 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.148 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:92:03 |
| -0.148 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:92:03 |
| -0.120 | capture | started at access-switch:eth1 |
| -0.120 | capture | started at access-switch:eth2 |
| -0.120 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.008 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.004 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.066 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.067 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.067 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.066 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.066 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.066 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.068 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.068 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.700 | quiet window | clean |
| 4.700 | step | Baseline |
| 6.066 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.066 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.066 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.070 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.070 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.070 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.700 | step | Reboot switch2 |
| 8.786 | reboot | dispatching the reboot to switch2 |
| 8.828 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.828 | switch1 log | bridge,warning "bridge" peer link down |
| 8.830 | reboot | switch2 command returned: accepted |
| 8.830 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.830 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.831 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.831 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.832 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.832 | switch2 log | bridge,warning "bridge" peer link down |
| 8.851 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.852 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.034 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.495 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 23, access-switch:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23 |
| 9.034 | host1-via-switch2-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.495 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 23, access-switch:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23 |
| 9.035 | host2-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.495 s, reply absent at source; lost requests seen at access-switch:eth1 23 of 23, access-switch:eth2 0 of 23, host2:eth1 23 of 23, host2:eth2 0 of 23; lost replies seen at access-switch:eth1 0 of 23, access-switch:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23 |
| 10.068 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.068 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.855 | host2 eth2 | eligible yes → no; between 10.854 and 11.904 s |
| 12.066 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.066 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.066 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.067 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.067 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.067 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.856 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:5e:92:03 → 00:00:00:00:00:00; between 13.855 and 14.921 s |
| 14.861 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.856 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:7b:07:03; between 14.855 and 15.911 s |
| 16.066 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.066 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.066 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.638 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 16.638 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 16.638 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 16.638 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.638 | switch2 log | bridge,stp host2:0  becomes Designated |
| 16.638 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.638 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 16.638 | switch2 log | bridge,stp host2:0  learning |
| 16.638 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 16.638 | switch2 log | bridge,stp host2:0  forwarding |
| 16.638 | switch2 log | interface,info lo link up |
| 16.638 | switch2 log | interface,info mgmt link up |
| 16.638 | switch2 log | interface,info access-switch link up |
| 16.638 | switch2 log | interface,info host2 link up |
| 17.555 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.065 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.066 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.066 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.390 | recovery | full lab state after reboot of switch2: fail |
| 19.557 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.067 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.067 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.067 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.377 | switch2 log | bridge,warning "bridge" peer link down |
| 21.559 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.067 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.067 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.067 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.558 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.828 | switch2 log | bridge,stp ether2:0  learning |
| 23.829 | switch1 log | bridge,stp ether2:0  learning |
| 23.830 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.830 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.830 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.830 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.830 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.830 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.831 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.833 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.833 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.833 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.833 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.834 | switch2 log | interface,info access-switch link down |
| 23.834 | switch2 log | interface,info access-switch link up |
| 23.838 | switch2 log | interface,info host2 link down |
| 23.838 | switch2 log | interface,info host2 link up |
| 23.841 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.841 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.841 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.847 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.847 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.847 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.848 | switch2 log | bridge,stp host2:0  learning |
| 23.848 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.848 | switch2 log | bridge,stp host2:0  forwarding |
| 23.850 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.850 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.850 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.850 | switch2 log | bridge,stp access-switch:0  learning |
| 23.850 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.850 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.850 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.851 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.852 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.853 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.854 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.854 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 24.070 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.070 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.070 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.106 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2 |
| 24.115 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.311 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2 |
| 24.115 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2 |
| 24.133 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.609 | recovery | full lab state after reboot of switch2: fail |
| 24.857 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:7b:07:03 → 52:54:00:5e:92:03; between 23.856 and 24.924 s |
| 26.067 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.067 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.067 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.067 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.557 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.557 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 28.067 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.068 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.067 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.067 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.067 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.829 | recovery | full lab state after reboot of switch2: pass |
| 32.068 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.068 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.068 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.068 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.068 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.068 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.068 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.068 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.068 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.068 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.068 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.069 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.069 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.069 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.068 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.069 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.069 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.070 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.070 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.070 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.829 | step | Reboot recovery |
| 48.069 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.069 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.069 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.830 | state | MLAG-state sampling stopped |
| 49.830 | state | host-bond sampling stopped |
| 49.830 | steps | last step ended |
| 50.071 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.071 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.071 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.778 | state | check after the steps: pass |
| 50.778 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.778 | state | All three switches run RSTP. pass |
| 50.778 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.778 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.778 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.778 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.778 | streams | measurement ended; captures wait for final replies |
| 51.290 | stopped | captures and streams stopped |
| 51.320 | access-switch log | script,info networka secondary-reboot end |
| 51.347 | switch1 log | script,info networka secondary-reboot end |
| 51.376 | switch2 log | script,info networka secondary-reboot end |
| 51.383 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
