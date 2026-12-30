# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 32 at one ping every 100 ms | 2.912 to 3.121 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 32 at one ping every 100 ms | 2.91201 to 3.121 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 32 at one ping every 100 ms | 2.91203 to 3.121 s | pass |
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

- Uptime before dispatch was 226 s. The switch reported 5 s at +8.33621 s.
- Full lab state was pass at +22.0628 s, against a 60 s limit.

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
- switch1:eth1 · 216 frames (106 from 52:54:00:01:2e:01, 110 from 52:54:00:07:a4:01), most in 10 s: 77, from 23.4958 s (Reboot switch2), most in 1 s: 41 · pass.
- switch2:eth1 · 216 frames (106 from 52:54:00:01:2e:01, 110 from 52:54:00:07:a4:01), most in 10 s: 77, from 23.4958 s (Reboot switch2), most in 1 s: 41 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00012 s.
- switch2 · 44 samples, 2 unreachable, longest interval 5.99999 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.850 s; first unreachable sample: switch2 at 8.851 s; traffic back: host1-to-host2 at 11.946 s, host2-to-host1 at 11.954 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.954 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.150 | 3.850 | 186 | 134 |
| switch1 | ether2 | -0.150 | 3.850 | 65 | 9 |
| switch1 | ether3 | -0.150 | 3.850 | 145 | 32 |
| switch1 | ether4 | -0.150 | 3.850 | 31 | 143 |
| switch1 | access-switch | -0.150 | 3.850 | 145 | 32 |
| switch1 | host2 | -0.150 | 3.850 | 31 | 143 |
| switch1 | mgmt | -0.150 | 3.850 | 186 | 134 |
| switch2 | ether1 | -0.149 | 3.852 | 113 | 95 |
| switch2 | ether2 | -0.149 | 3.852 | 10 | 72 |
| switch2 | ether3 | -0.149 | 3.852 | 34 | 97 |
| switch2 | ether4 | -0.149 | 3.852 | 97 | 35 |
| switch2 | access-switch | -0.149 | 3.852 | 34 | 97 |
| switch2 | host2 | -0.149 | 3.852 | 97 | 35 |
| switch2 | mgmt | -0.149 | 3.852 | 113 | 95 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.850 | 7.850 | 34 | 32 |
| switch1 | ether2 | 3.850 | 7.850 | 88 | 10 |
| switch1 | ether3 | 3.850 | 7.850 | 201 | 43 |
| switch1 | ether4 | 3.850 | 7.850 | 43 | 199 |
| switch1 | access-switch | 3.850 | 7.850 | 201 | 43 |
| switch1 | host2 | 3.850 | 7.850 | 43 | 199 |
| switch1 | mgmt | 3.850 | 7.850 | 34 | 32 |
| switch2 | ether1 | 3.852 | 7.851 | 31 | 31 |
| switch2 | ether2 | 3.852 | 7.851 | 10 | 86 |
| switch2 | ether3 | 3.852 | 7.851 | 42 | 117 |
| switch2 | ether4 | 3.852 | 7.851 | 118 | 41 |
| switch2 | access-switch | 3.852 | 7.851 | 42 | 117 |
| switch2 | host2 | 3.852 | 7.851 | 118 | 41 |
| switch2 | mgmt | 3.852 | 7.851 | 31 | 31 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.850 | 45.850 | 484 | 401 |
| switch1 | ether2 | 7.850 | 45.850 | 521 | 89 |
| switch1 | ether3 | 7.850 | 45.850 | 1971 | 753 |
| switch1 | ether4 | 7.850 | 45.850 | 758 | 1949 |
| switch1 | access-switch | 7.850 | 45.850 | 1971 | 753 |
| switch1 | bridge | 7.850 | 45.850 | 4 | 0 |
| switch1 | host2 | 7.850 | 45.850 | 758 | 1949 |
| switch1 | lo | 7.850 | 45.850 | 1 | 1 |
| switch1 | mgmt | 7.850 | 45.850 | 485 | 399 |
| switch2 | ether1 | 7.851 | 45.851 | 513 | 399 |
| switch2 | ether2 | 7.851 | 45.851 | 83 | 491 |
| switch2 | ether3 | 7.851 | 45.851 | 248 | 657 |
| switch2 | ether4 | 7.851 | 45.851 | 658 | 237 |
| switch2 | access-switch | 7.851 | 45.851 | 248 | 657 |
| switch2 | bridge | 7.851 | 45.851 | 9 | 0 |
| switch2 | host2 | 7.851 | 45.851 | 658 | 237 |
| switch2 | lo | 7.851 | 45.851 | 2 | 2 |
| switch2 | mgmt | 7.851 | 45.851 | 487 | 380 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.850 | 48.850 | 26 | 23 |
| switch1 | ether2 | 45.850 | 48.850 | 69 | 11 |
| switch1 | ether3 | 45.850 | 48.850 | 154 | 32 |
| switch1 | ether4 | 45.850 | 48.850 | 36 | 148 |
| switch1 | access-switch | 45.850 | 48.850 | 154 | 32 |
| switch1 | host2 | 45.850 | 48.850 | 36 | 148 |
| switch1 | lo | 45.850 | 48.850 | 1 | 1 |
| switch1 | mgmt | 45.850 | 48.850 | 28 | 25 |
| switch2 | ether1 | 45.851 | 48.851 | 24 | 24 |
| switch2 | ether2 | 45.851 | 48.851 | 6 | 69 |
| switch2 | ether3 | 45.851 | 48.851 | 32 | 90 |
| switch2 | ether4 | 45.851 | 48.851 | 90 | 32 |
| switch2 | access-switch | 45.851 | 48.851 | 32 | 90 |
| switch2 | host2 | 45.851 | 48.851 | 90 | 32 |
| switch2 | mgmt | 45.851 | 48.851 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00137 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.0007 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.148 | 3.852 | 193 | 41 |
| host2 | eth2 | -0.148 | 3.852 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.852 | 7.853 | 199 | 43 |
| host2 | eth2 | 3.852 | 7.853 | 43 | 120 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.853 | 45.857 | 1949 | 758 |
| host2 | eth2 | 7.853 | 45.857 | 260 | 706 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.857 | 48.857 | 148 | 36 |
| host2 | eth2 | 45.857 | 48.857 | 31 | 90 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 488 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 488 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.582718 to 51.3269 s, switch1 -0.544166 to 51.3576 s, switch2 -0.514588 to 51.3947 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.230 | test | secondary-reboot started in lab medium-mlag-rstp |
| -0.607 | state | lab state before the test, try 1: pass |
| -0.583 | access-switch log | script,info networka secondary-reboot start |
| -0.544 | switch1 log | script,info networka secondary-reboot start |
| -0.515 | switch2 log | script,info networka secondary-reboot start |
| -0.512 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.165 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.165 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.165 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.165 | state | check before the steps: pass |
| -0.165 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.165 | state | All three switches run RSTP. pass |
| -0.165 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.165 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.165 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.165 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.151 | state | watching MLAG state on switch1, switch2 |
| -0.151 | state | watching host bonds on host1, host2 |
| -0.150 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.150 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.149 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.148 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:2e:03 |
| -0.148 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:2e:03 |
| -0.120 | capture | started at access-switch:eth1 |
| -0.120 | capture | started at access-switch:eth2 |
| -0.119 | capture | started at host1:eth1 |
| -0.119 | capture | started at host1:via-switch2 |
| -0.119 | capture | started at host2:bond0 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.680 | quiet window | clean |
| 4.680 | step | Baseline |
| 5.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.837 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.837 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.837 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.680 | step | Reboot switch2 |
| 8.784 | reboot | dispatching the reboot to switch2 |
| 8.820 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.820 | switch1 log | bridge,warning "bridge" peer link down |
| 8.821 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.821 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.822 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.822 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.822 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.822 | switch2 log | bridge,warning "bridge" peer link down |
| 8.827 | reboot | switch2 command returned: accepted |
| 8.850 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.851 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 9.034 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.121 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 29, access-switch:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29 |
| 9.042 | host1-via-switch2-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.121 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 29, access-switch:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29 |
| 9.042 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.121 s, reply absent at source; lost requests seen at access-switch:eth1 29 of 29, access-switch:eth2 0 of 29, host2:eth1 29 of 29, host2:eth2 0 of 29; lost replies seen at access-switch:eth1 0 of 29, access-switch:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29 |
| 9.838 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.838 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.838 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.853 | host2 eth2 | eligible yes → no; between 10.853 and 11.901 s |
| 13.835 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.835 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.835 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.854 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:01:2e:03 → 00:00:00:00:00:00; between 13.853 and 14.909 s |
| 15.835 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.851 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.854 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:07:a4:03; between 15.853 and 16.911 s |
| 17.834 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.834 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.834 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.353 | recovery | full lab state after reboot of switch2: fail |
| 18.436 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.835 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.835 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.835 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.437 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.496 | switch2 log | bridge,warning "bridge" peer link down |
| 21.835 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.835 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.835 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 22.436 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.814 | switch2 log | bridge,stp ether2:0  learning |
| 23.814 | switch1 log | bridge,stp ether2:0  learning |
| 23.817 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.817 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.817 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.817 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.817 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.817 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.817 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.819 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.819 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.819 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.819 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.821 | switch2 log | interface,info access-switch link down |
| 23.822 | switch2 log | interface,info access-switch link up |
| 23.827 | switch2 log | interface,info host2 link down |
| 23.829 | switch2 log | interface,info host2 link up |
| 23.831 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.831 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.831 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.832 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.832 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.832 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.833 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.833 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.833 | switch2 log | bridge,stp access-switch:0  learning |
| 23.833 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.833 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.833 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.833 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.833 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.836 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.839 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.839 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.839 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.839 | switch2 log | bridge,stp host2:0  learning |
| 23.839 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.839 | switch2 log | bridge,stp host2:0  forwarding |
| 23.842 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.842 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.850 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.851 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.010 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.018 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.018 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, reply absent at source; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3; lost replies seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.585 | recovery | full lab state after reboot of switch2: fail |
| 24.855 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:07:a4:03 → 52:54:00:01:2e:03; between 23.854 and 24.902 s |
| 25.836 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.836 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.435 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.435 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.835 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.837 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.837 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.837 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.846 | recovery | full lab state after reboot of switch2: pass |
| 31.835 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.837 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.837 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.837 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.835 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.847 | step | Reboot recovery |
| 47.836 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.836 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.834 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.835 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.835 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.847 | state | MLAG-state sampling stopped |
| 49.847 | state | host-bond sampling stopped |
| 49.848 | steps | last step ended |
| 50.781 | state | check after the steps: pass |
| 50.781 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.781 | state | All three switches run RSTP. pass |
| 50.781 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.781 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.781 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.781 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.781 | streams | measurement ended; captures wait for final replies |
| 51.297 | stopped | captures and streams stopped |
| 51.327 | access-switch log | script,info networka secondary-reboot end |
| 51.358 | switch1 log | script,info networka secondary-reboot end |
| 51.395 | switch2 log | script,info networka secondary-reboot end |
| 51.395 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
