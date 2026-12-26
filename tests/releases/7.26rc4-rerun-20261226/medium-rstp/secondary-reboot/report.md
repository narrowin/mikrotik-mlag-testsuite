# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

- After the steps, host1-to-host2: 259 pings lost in total at one ping every 100 ms, longest measured outage at least 26.833 s, 0 duplicated.
- After the steps, host2-to-host1: 259 pings lost in total at one ping every 100 ms, longest measured outage at least 26.832 s, 0 duplicated.
- Step Reboot switch2 is fail.
- Step Reboot recovery is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 284 at one ping every 100 ms | at least 26.833 s | fail |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 284 at one ping every 100 ms | at least 26.832 s | fail |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 27 at one ping every 100 ms | 2.656 to 2.86417 s | pass |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 259 at one ping every 100 ms | at least 26.833 s | fail |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 259 at one ping every 100 ms | at least 26.832 s | fail |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · fail

- host1:eth1 → host2:bond0 · 259 pings lost in total at one ping every 100 ms, longest measured outage at least 26.833 s · 0 duplicates
- host2:bond0 → host1:eth1 · 259 pings lost in total at one ping every 100 ms, longest measured outage at least 26.832 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 49 s. The switch reported 5 s at +8.38011 s.
- Full lab state was pass at +22.1066 s, against a 60 s limit.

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
- switch1:eth1 · 215 frames (105 from 52:54:00:50:40:01, 110 from 52:54:00:5e:de:01), most in 10 s: 83, from 23.7576 s (Reboot switch2), most in 1 s: 40 · pass.
- switch2:eth1 · 215 frames (105 from 52:54:00:50:40:01, 110 from 52:54:00:5e:de:01), most in 10 s: 83, from 23.7576 s (Reboot switch2), most in 1 s: 40 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00012 s.
- switch2 · 45 samples, 2 unreachable, longest interval 5.00744 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00019 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.857 s; first unreachable sample: switch2 at 8.858 s; traffic back: host1-to-host2 at 50.701 s, host2-to-host1 at 50.700 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.596 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.144 | 3.856 | 185 | 143 |
| switch1 | ether2 | -0.144 | 3.856 | 96 | 20 |
| switch1 | ether3 | -0.144 | 3.856 | 204 | 47 |
| switch1 | ether4 | -0.144 | 3.856 | 47 | 200 |
| switch1 | access-switch | -0.144 | 3.856 | 204 | 47 |
| switch1 | host2 | -0.144 | 3.856 | 47 | 200 |
| switch1 | mgmt | -0.144 | 3.856 | 184 | 141 |
| switch2 | ether1 | -0.143 | 3.858 | 201 | 148 |
| switch2 | ether2 | -0.143 | 3.858 | 20 | 96 |
| switch2 | ether3 | -0.143 | 3.858 | 47 | 126 |
| switch2 | ether4 | -0.143 | 3.858 | 123 | 48 |
| switch2 | access-switch | -0.143 | 3.858 | 47 | 126 |
| switch2 | host2 | -0.143 | 3.858 | 123 | 48 |
| switch2 | mgmt | -0.143 | 3.858 | 201 | 148 |
| access-switch | ether1 | -0.144 | 3.857 | 192 | 140 |
| access-switch | ether2 | -0.144 | 3.857 | 44 | 199 |
| access-switch | ether3 | -0.144 | 3.857 | 121 | 45 |
| access-switch | ether4 | -0.144 | 3.857 | 231 | 155 |
| access-switch | mgmt | -0.144 | 3.857 | 192 | 140 |
| access-switch | uplink | -0.144 | 3.857 | 165 | 244 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.856 | 7.857 | 32 | 29 |
| switch1 | ether2 | 3.856 | 7.857 | 91 | 10 |
| switch1 | ether3 | 3.856 | 7.857 | 202 | 43 |
| switch1 | ether4 | 3.856 | 7.857 | 48 | 194 |
| switch1 | access-switch | 3.856 | 7.857 | 202 | 43 |
| switch1 | host2 | 3.856 | 7.857 | 48 | 194 |
| switch1 | lo | 3.856 | 7.857 | 1 | 1 |
| switch1 | mgmt | 3.856 | 7.857 | 34 | 31 |
| switch2 | ether1 | 3.858 | 7.858 | 32 | 30 |
| switch2 | ether2 | 3.858 | 7.858 | 10 | 91 |
| switch2 | ether3 | 3.858 | 7.858 | 43 | 119 |
| switch2 | ether4 | 3.858 | 7.858 | 119 | 43 |
| switch2 | access-switch | 3.858 | 7.858 | 43 | 119 |
| switch2 | host2 | 3.858 | 7.858 | 119 | 43 |
| switch2 | mgmt | 3.858 | 7.858 | 32 | 30 |
| access-switch | ether1 | 3.857 | 7.857 | 42 | 29 |
| access-switch | ether2 | 3.857 | 7.857 | 43 | 202 |
| access-switch | ether3 | 3.857 | 7.857 | 119 | 43 |
| access-switch | ether4 | 3.857 | 7.857 | 234 | 154 |
| access-switch | mgmt | 3.857 | 7.857 | 42 | 29 |
| access-switch | uplink | 3.857 | 7.857 | 162 | 245 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.857 | 45.860 | 479 | 390 |
| switch1 | ether2 | 7.857 | 45.860 | 946 | 94 |
| switch1 | ether3 | 7.857 | 45.860 | 1551 | 757 |
| switch1 | ether4 | 7.857 | 45.860 | 762 | 1949 |
| switch1 | access-switch | 7.857 | 45.860 | 1551 | 757 |
| switch1 | bridge | 7.857 | 45.860 | 4 | 0 |
| switch1 | host2 | 7.857 | 45.860 | 762 | 1949 |
| switch1 | lo | 7.857 | 45.860 | 1 | 1 |
| switch1 | mgmt | 7.857 | 45.860 | 480 | 389 |
| switch2 | ether1 | 7.858 | 46.115 | 508 | 395 |
| switch2 | ether2 | 7.858 | 46.115 | 83 | 917 |
| switch2 | ether3 | 7.858 | 46.115 | 252 | 454 |
| switch2 | ether4 | 7.858 | 46.115 | 463 | 243 |
| switch2 | access-switch | 7.858 | 46.115 | 252 | 454 |
| switch2 | bridge | 7.858 | 46.115 | 11 | 0 |
| switch2 | host2 | 7.858 | 46.115 | 463 | 243 |
| switch2 | lo | 7.858 | 46.115 | 2 | 2 |
| switch2 | mgmt | 7.858 | 46.115 | 483 | 376 |
| access-switch | ether1 | 7.857 | 45.861 | 477 | 384 |
| access-switch | ether2 | 7.857 | 45.861 | 757 | 1551 |
| access-switch | ether3 | 7.857 | 45.861 | 569 | 270 |
| access-switch | ether4 | 7.857 | 45.861 | 1731 | 1251 |
| access-switch | lo | 7.857 | 45.861 | 1 | 1 |
| access-switch | mgmt | 7.857 | 45.861 | 478 | 382 |
| access-switch | uplink | 7.857 | 45.861 | 1326 | 1821 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.860 | 48.861 | 25 | 22 |
| switch1 | ether2 | 45.860 | 48.861 | 124 | 8 |
| switch1 | ether3 | 45.860 | 48.861 | 91 | 32 |
| switch1 | ether4 | 45.860 | 48.861 | 31 | 148 |
| switch1 | access-switch | 45.860 | 48.861 | 91 | 32 |
| switch1 | host2 | 45.860 | 48.861 | 31 | 148 |
| switch1 | mgmt | 45.860 | 48.861 | 25 | 22 |
| switch2 | ether1 | 46.115 | 49.116 | 22 | 22 |
| switch2 | ether2 | 46.115 | 49.116 | 6 | 122 |
| switch2 | ether3 | 46.115 | 49.116 | 31 | 61 |
| switch2 | ether4 | 46.115 | 49.116 | 60 | 32 |
| switch2 | access-switch | 46.115 | 49.116 | 31 | 61 |
| switch2 | host2 | 46.115 | 49.116 | 60 | 32 |
| switch2 | mgmt | 46.115 | 49.116 | 22 | 22 |
| access-switch | ether1 | 45.861 | 48.861 | 28 | 27 |
| access-switch | ether2 | 45.861 | 48.861 | 32 | 91 |
| access-switch | ether3 | 45.861 | 48.861 | 60 | 32 |
| access-switch | ether4 | 45.861 | 48.861 | 116 | 87 |
| access-switch | mgmt | 45.861 | 48.861 | 28 | 27 |
| access-switch | uplink | 45.861 | 48.861 | 92 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00187 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00118 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.141 | 3.859 | 194 | 41 |
| host2 | eth2 | -0.141 | 3.859 | 42 | 117 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.859 | 7.860 | 199 | 49 |
| host2 | eth2 | 3.859 | 7.860 | 44 | 122 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.860 | 45.866 | 1948 | 762 |
| host2 | eth2 | 7.860 | 45.866 | 261 | 498 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.866 | 48.866 | 144 | 31 |
| host2 | eth2 | 45.866 | 48.866 | 32 | 61 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 487 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 486 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.586347 to 51.3287 s, switch1 -0.555322 to 51.3598 s, switch2 -0.521817 to 51.3829 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.212 | test | secondary-reboot started in lab medium-mlag-rstp |
| -0.620 | state | lab state before the test, try 1: pass |
| -0.586 | access-switch log | script,info networka secondary-reboot start |
| -0.555 | switch1 log | script,info networka secondary-reboot start |
| -0.522 | switch2 log | script,info networka secondary-reboot start |
| -0.511 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.157 | state | check before the steps: pass |
| -0.157 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.157 | state | All three switches run RSTP. pass |
| -0.157 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.157 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.157 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.157 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.145 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.145 | state | watching host bonds on host1, host2 |
| -0.144 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.144 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.143 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.142 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.141 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:40:03 |
| -0.141 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:40:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.021 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.022 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.022 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.021 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.021 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.631 | quiet window | clean |
| 4.631 | step | Baseline |
| 5.022 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.022 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.022 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.023 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.632 | step | Reboot switch2 |
| 8.723 | reboot | dispatching the reboot to switch2 |
| 8.753 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.754 | switch1 log | bridge,warning "bridge" peer link down |
| 8.755 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.755 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.755 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.755 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.755 | switch2 log | bridge,warning "bridge" peer link down |
| 8.756 | reboot | switch2 command returned: accepted |
| 8.857 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.858 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.932 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.664 to 2.872 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 8.940 | host1-via-switch2-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.656 to 2.864 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 8.941 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.655 to 2.864 s, reply absent at source; lost requests seen at access-switch:eth1 25 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25; lost replies seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 9.024 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.024 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.024 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.022 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.862 | host2 eth2 | eligible yes → no; between 10.861 and 11.926 s |
| 13.022 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.022 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.022 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.862 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:50:40:03 → 00:00:00:00:00:00; between 13.861 and 14.910 s |
| 14.866 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.023 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.862 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:5e:de:03; between 15.862 and 16.909 s |
| 17.022 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.704 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.334 | recovery | full lab state after reboot of switch2: fail |
| 19.023 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.708 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.023 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.428 | switch2 log | bridge,warning "bridge" peer link down |
| 21.711 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.022 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.706 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.758 | switch2 log | bridge,stp ether2:0  learning |
| 23.758 | switch1 log | bridge,stp ether2:0  learning |
| 23.761 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.761 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.761 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.761 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.761 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.761 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.761 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.763 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.763 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.763 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.763 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.765 | switch2 log | interface,info access-switch link down |
| 23.765 | switch2 log | interface,info access-switch link up |
| 23.769 | switch2 log | interface,info host2 link down |
| 23.769 | switch2 log | interface,info host2 link up |
| 23.772 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.772 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.772 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.774 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.775 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.775 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.775 | switch2 log | bridge,stp access-switch:0  learning |
| 23.775 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.775 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.775 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.775 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.778 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.778 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.778 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.778 | switch2 log | bridge,stp host2:0  learning |
| 23.778 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.779 | switch2 log | bridge,stp host2:0  forwarding |
| 23.779 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.779 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.782 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.858 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.863 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:5e:de:03 → 52:54:00:50:40:03; between 22.863 and 23.928 s |
| 23.868 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2 |
| 23.868 | host2-to-host1 | 259 pings lost at one ping every 100 ms, traffic stopped for at least 26.832 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 259, access-switch:eth2 0 of 259, host2:eth1 259 of 259, host2:eth2 0 of 259 |
| 23.869 | host1-to-host2 | 259 pings lost at one ping every 100 ms, traffic stopped for at least 26.833 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 0 of 259, access-switch:eth2 259 of 259, host2:eth1 0 of 259, host2:eth2 257 of 259; lost replies seen at access-switch:eth1 0 of 259, access-switch:eth2 0 of 259, host2:eth1 257 of 259, host2:eth2 0 of 259 |
| 24.024 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.024 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.024 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.113 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.583 | recovery | full lab state after reboot of switch2: fail |
| 24.863 | host2 eth2 | eligible no → yes; between 23.863 and 24.928 s |
| 25.023 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.023 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.023 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.023 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.023 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.708 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.708 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.023 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.024 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.024 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.025 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.025 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.025 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.830 | recovery | full lab state after reboot of switch2: pass |
| 31.025 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.025 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.025 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.024 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.024 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.024 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.024 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.025 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.025 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.025 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.025 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.025 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.025 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.025 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.025 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.026 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.026 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.026 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.026 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.026 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.026 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.026 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.026 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.026 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.830 | step | Reboot recovery |
| 47.025 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.025 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.025 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.026 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.027 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.027 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.831 | state | MLAG-state sampling stopped |
| 49.831 | state | host-bond sampling stopped |
| 49.832 | steps | last step ended |
| 50.788 | state | check after the steps: pass |
| 50.788 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.788 | state | All three switches run RSTP. pass |
| 50.788 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.788 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.788 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.788 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.788 | streams | measurement ended; captures wait for final replies |
| 51.024 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.024 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.024 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.302 | stopped | captures and streams stopped |
| 51.329 | access-switch log | script,info networka secondary-reboot end |
| 51.360 | switch1 log | script,info networka secondary-reboot end |
| 51.383 | switch2 log | script,info networka secondary-reboot end |
| 51.384 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
