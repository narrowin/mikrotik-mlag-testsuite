# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

- After the steps, host1-to-host2: 257 pings lost in total at one ping every 100 ms, longest measured outage at least 26.624 s, 0 duplicated.
- After the steps, host2-to-host1: 257 pings lost in total at one ping every 100 ms, longest measured outage at least 26.623 s, 0 duplicated.
- Step Reboot switch2 is fail.
- Step Reboot recovery is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 283 at one ping every 100 ms | at least 26.624 s | fail |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 284 at one ping every 100 ms | at least 26.623 s | fail |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 41 at one ping every 100 ms | 2.59903 to 2.80799 s | pass |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 257 at one ping every 100 ms | at least 26.624 s | fail |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 257 at one ping every 100 ms | at least 26.623 s | fail |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · fail

- host1:eth1 → host2:bond0 · 257 pings lost in total at one ping every 100 ms, longest measured outage at least 26.624 s · 0 duplicates
- host2:bond0 → host1:eth1 · 257 pings lost in total at one ping every 100 ms, longest measured outage at least 26.623 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 44 s. The switch reported 5 s at +8.39613 s.
- Full lab state was pass at +22.1567 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 237 frames (116 from 52:54:00:5c:d7:01, 121 from 52:54:00:86:ba:01), most in 10 s: 87, from 23.7386 s (Reboot switch2), most in 1 s: 30 · pass.
- switch2:eth1 · 237 frames (116 from 52:54:00:5c:d7:01, 121 from 52:54:00:86:ba:01), most in 10 s: 87, from 23.7386 s (Reboot switch2), most in 1 s: 30 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 51 samples, 0 unreachable, longest interval 1.00259 s.
- switch2 · 45 samples, 2 unreachable, longest interval 5.00771 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00095 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.856 s; first unreachable sample: switch2 at 8.856 s; traffic back: host1-to-host2 at 50.743 s, host2-to-host1 at 50.735 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.543 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.145 | 3.856 | 59 | 48 |
| switch1 | ether2 | -0.145 | 3.856 | 86 | 10 |
| switch1 | ether3 | -0.145 | 3.856 | 194 | 41 |
| switch1 | ether4 | -0.145 | 3.856 | 42 | 194 |
| switch1 | access-switch | -0.145 | 3.856 | 194 | 41 |
| switch1 | host2 | -0.145 | 3.856 | 42 | 194 |
| switch1 | mgmt | -0.145 | 3.856 | 59 | 48 |
| switch2 | ether1 | -0.145 | 3.855 | 238 | 172 |
| switch2 | ether2 | -0.145 | 3.855 | 40 | 107 |
| switch2 | ether3 | -0.145 | 3.855 | 83 | 213 |
| switch2 | ether4 | -0.145 | 3.855 | 206 | 78 |
| switch2 | access-switch | -0.145 | 3.855 | 83 | 213 |
| switch2 | host2 | -0.145 | 3.855 | 206 | 78 |
| switch2 | lo | -0.145 | 3.855 | 1 | 1 |
| switch2 | mgmt | -0.145 | 3.855 | 239 | 173 |
| access-switch | ether1 | -0.144 | 3.857 | 236 | 179 |
| access-switch | ether2 | -0.144 | 3.857 | 58 | 227 |
| access-switch | ether3 | -0.144 | 3.857 | 158 | 64 |
| access-switch | ether4 | -0.144 | 3.857 | 268 | 188 |
| access-switch | mgmt | -0.144 | 3.857 | 236 | 179 |
| access-switch | uplink | -0.144 | 3.857 | 216 | 291 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.856 | 7.856 | 35 | 29 |
| switch1 | ether2 | 3.856 | 7.856 | 91 | 10 |
| switch1 | ether3 | 3.856 | 7.856 | 198 | 42 |
| switch1 | ether4 | 3.856 | 7.856 | 46 | 194 |
| switch1 | access-switch | 3.856 | 7.856 | 198 | 42 |
| switch1 | host2 | 3.856 | 7.856 | 46 | 194 |
| switch1 | lo | 3.856 | 7.856 | 1 | 1 |
| switch1 | mgmt | 3.856 | 7.856 | 37 | 31 |
| switch2 | ether1 | 3.855 | 7.856 | 35 | 28 |
| switch2 | ether2 | 3.855 | 7.856 | 10 | 93 |
| switch2 | ether3 | 3.855 | 7.856 | 43 | 123 |
| switch2 | ether4 | 3.855 | 7.856 | 121 | 43 |
| switch2 | access-switch | 3.855 | 7.856 | 43 | 123 |
| switch2 | host2 | 3.855 | 7.856 | 121 | 43 |
| switch2 | mgmt | 3.855 | 7.856 | 35 | 28 |
| access-switch | ether1 | 3.857 | 7.857 | 39 | 28 |
| access-switch | ether2 | 3.857 | 7.857 | 42 | 198 |
| access-switch | ether3 | 3.857 | 7.857 | 120 | 41 |
| access-switch | ether4 | 3.857 | 7.857 | 232 | 152 |
| access-switch | mgmt | 3.857 | 7.857 | 39 | 28 |
| access-switch | uplink | 3.857 | 7.857 | 162 | 239 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.856 | 45.862 | 512 | 392 |
| switch1 | ether2 | 7.856 | 45.862 | 918 | 99 |
| switch1 | ether3 | 7.856 | 45.862 | 1568 | 779 |
| switch1 | ether4 | 7.856 | 45.862 | 777 | 1950 |
| switch1 | access-switch | 7.856 | 45.862 | 1568 | 779 |
| switch1 | bridge | 7.856 | 45.862 | 4 | 0 |
| switch1 | host2 | 7.856 | 45.862 | 777 | 1950 |
| switch1 | lo | 7.856 | 45.862 | 1 | 1 |
| switch1 | mgmt | 7.856 | 45.862 | 513 | 391 |
| switch2 | ether1 | 7.856 | 46.112 | 556 | 407 |
| switch2 | ether2 | 7.856 | 46.112 | 88 | 867 |
| switch2 | ether3 | 7.856 | 46.112 | 226 | 459 |
| switch2 | ether4 | 7.856 | 46.112 | 417 | 220 |
| switch2 | access-switch | 7.856 | 46.112 | 226 | 459 |
| switch2 | bridge | 7.856 | 46.112 | 9 | 0 |
| switch2 | host2 | 7.856 | 46.112 | 417 | 220 |
| switch2 | lo | 7.856 | 46.112 | 2 | 2 |
| switch2 | mgmt | 7.856 | 46.112 | 534 | 388 |
| access-switch | ether1 | 7.857 | 45.863 | 475 | 386 |
| access-switch | ether2 | 7.857 | 45.863 | 779 | 1568 |
| access-switch | ether3 | 7.857 | 45.863 | 595 | 250 |
| access-switch | ether4 | 7.857 | 45.863 | 1746 | 1279 |
| access-switch | lo | 7.857 | 45.863 | 1 | 1 |
| access-switch | mgmt | 7.857 | 45.863 | 476 | 385 |
| access-switch | uplink | 7.857 | 45.863 | 1374 | 1818 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.862 | 49.863 | 36 | 31 |
| switch1 | ether2 | 45.862 | 49.863 | 171 | 17 |
| switch1 | ether3 | 45.862 | 49.863 | 119 | 46 |
| switch1 | ether4 | 45.862 | 49.863 | 45 | 196 |
| switch1 | access-switch | 45.862 | 49.863 | 119 | 46 |
| switch1 | host2 | 45.862 | 49.863 | 45 | 196 |
| switch1 | mgmt | 45.862 | 49.863 | 36 | 31 |
| switch2 | ether1 | 46.112 | 49.112 | 27 | 23 |
| switch2 | ether2 | 46.112 | 49.112 | 7 | 123 |
| switch2 | ether3 | 46.112 | 49.112 | 32 | 64 |
| switch2 | ether4 | 46.112 | 49.112 | 61 | 33 |
| switch2 | access-switch | 46.112 | 49.112 | 32 | 64 |
| switch2 | host2 | 46.112 | 49.112 | 61 | 33 |
| switch2 | mgmt | 46.112 | 49.112 | 27 | 23 |
| access-switch | ether1 | 45.863 | 49.863 | 34 | 31 |
| access-switch | ether2 | 45.863 | 49.863 | 46 | 119 |
| access-switch | ether3 | 45.863 | 49.863 | 88 | 44 |
| access-switch | ether4 | 45.863 | 49.863 | 160 | 115 |
| access-switch | lo | 45.863 | 49.863 | 1 | 1 |
| access-switch | mgmt | 45.863 | 49.863 | 36 | 33 |
| access-switch | uplink | 45.863 | 49.863 | 134 | 163 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00108 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00063 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.142 | 3.858 | 194 | 42 |
| host2 | eth2 | -0.142 | 3.858 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.858 | 7.859 | 199 | 47 |
| host2 | eth2 | 3.858 | 7.859 | 43 | 120 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.859 | 45.864 | 1947 | 776 |
| host2 | eth2 | 7.859 | 45.864 | 245 | 465 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.864 | 48.864 | 148 | 31 |
| host2 | eth2 | 45.864 | 48.864 | 32 | 61 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 489 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 489 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.585972 to 51.3633 s, switch1 -0.548523 to 51.3911 s, switch2 -0.517001 to 51.4204 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.196 | test | secondary-reboot started in lab medium-mlag-rstp-access-root |
| -0.611 | state | lab state before the test, try 1: pass |
| -0.586 | access-switch log | script,info networka secondary-reboot start |
| -0.549 | switch1 log | script,info networka secondary-reboot start |
| -0.517 | switch2 log | script,info networka secondary-reboot start |
| -0.513 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.442 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.442 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.157 | state | check before the steps: pass |
| -0.157 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.157 | state | All three switches run RSTP. pass |
| -0.157 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.157 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.157 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.157 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.146 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.146 | state | watching host bonds on host1, host2 |
| -0.145 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.145 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.144 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.144 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.142 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5c:d7:03 |
| -0.142 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5c:d7:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.115 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 1.562 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.562 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.562 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.562 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.562 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.563 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.563 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.563 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.563 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.564 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.618 | quiet window | clean |
| 4.618 | step | Baseline |
| 5.563 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.564 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.564 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.564 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.564 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.563 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.563 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.563 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.563 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.563 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.618 | step | Reboot switch2 |
| 8.705 | reboot | dispatching the reboot to switch2 |
| 8.745 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.745 | switch1 log | bridge,warning "bridge" peer link down |
| 8.746 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.746 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 8.747 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.747 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.747 | switch2 log | bridge,warning "bridge" peer link down |
| 8.749 | reboot | switch2 command returned: accepted |
| 8.856 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.856 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.927 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, reply absent at source; lost requests seen at access-switch:eth1 27 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27; lost replies seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.935 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 26, access-switch:eth2 26 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26 |
| 8.944 | host1-via-switch2-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.599 to 2.808 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 26, access-switch:eth2 26 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26 |
| 9.563 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.564 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.859 | host2 eth2 | eligible yes → no; between 10.858 and 11.913 s |
| 13.193 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 13.193 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.193 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.193 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.193 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 13.193 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_DISCARD |
| 13.193 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.193 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.193 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 13.193 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.193 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.193 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.193 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 13.193 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.195 | access-switch log | bridge,stp uplink:0  discarding |
| 13.195 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 13.195 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.195 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.195 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 13.195 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 13.195 | access-switch log | bridge,stp uplink:0  learning |
| 13.195 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 13.196 | access-switch log | bridge,stp uplink:0  forwarding |
| 13.557 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.557 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.557 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.860 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:5c:d7:03 → 00:00:00:00:00:00; between 13.859 and 14.910 s |
| 14.864 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.561 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.561 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.561 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.860 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:86:ba:03; between 14.859 and 15.909 s |
| 16.257 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 16.257 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 16.257 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 16.257 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.257 | switch2 log | bridge,stp host2:0  becomes Designated |
| 16.257 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.257 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 16.257 | switch2 log | bridge,stp host2:0  learning |
| 16.257 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 16.257 | switch2 log | bridge,stp host2:0  forwarding |
| 16.257 | switch2 log | interface,info lo link up |
| 16.257 | switch2 log | interface,info mgmt link up |
| 16.257 | switch2 log | interface,info access-switch link up |
| 16.257 | switch2 log | interface,info host2 link up |
| 17.133 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.563 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.563 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.563 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.333 | recovery | full lab state after reboot of switch2: fail |
| 19.133 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.564 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.565 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.565 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.905 | switch2 log | bridge,warning "bridge" peer link down |
| 21.143 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.565 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.566 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.566 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.153 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210102 cistEpc: 0 cistRegionalRootId: 0x8000:020000210102 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.575 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.739 | switch2 log | bridge,stp ether2:0  learning |
| 23.739 | switch1 log | bridge,stp ether2:0  learning |
| 23.740 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.740 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.740 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.740 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.740 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.740 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.741 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.743 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.743 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.743 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.743 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.745 | switch2 log | interface,info access-switch link down |
| 23.745 | switch2 log | interface,info access-switch link up |
| 23.748 | switch2 log | interface,info host2 link down |
| 23.749 | switch2 log | interface,info host2 link up |
| 23.752 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.752 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.752 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.756 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.756 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.756 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.756 | switch2 log | bridge,stp host2:0  learning |
| 23.756 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.757 | switch2 log | bridge,stp host2:0  forwarding |
| 23.858 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.024 | host1-via-switch2-to-host2 | 15 pings lost at one ping every 100 ms, traffic stopped for 1.455 to 1.664 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 1 of 15, access-switch:eth2 14 of 15, host2:eth1 1 of 15, host2:eth2 0 of 15; lost replies seen at access-switch:eth1 0 of 15, access-switch:eth2 0 of 15, host2:eth1 0 of 15, host2:eth2 1 of 15 |
| 24.109 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.112 | host2-to-host1 | 257 pings lost at one ping every 100 ms, traffic stopped for at least 26.623 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 15 of 257, access-switch:eth2 0 of 257, host2:eth1 257 of 257, host2:eth2 0 of 257; lost replies seen at access-switch:eth1 0 of 257, access-switch:eth2 15 of 257, host2:eth1 0 of 257, host2:eth2 0 of 257 |
| 24.119 | host1-to-host2 | 257 pings lost at one ping every 100 ms, traffic stopped for at least 26.624 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 0 of 257, access-switch:eth2 257 of 257, host2:eth1 0 of 257, host2:eth2 243 of 257; lost replies seen at access-switch:eth1 0 of 257, access-switch:eth2 0 of 257, host2:eth1 243 of 257, host2:eth2 0 of 257 |
| 24.192 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.192 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.192 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.564 | recovery | full lab state after reboot of switch2: fail |
| 24.861 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:86:ba:03 → 52:54:00:5c:d7:03; between 23.860 and 24.926 s |
| 25.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.575 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.575 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.575 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 25.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 25.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 25.575 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 25.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 25.575 | switch2 log | bridge,stp access-switch:0  learning |
| 25.575 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 25.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 25.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 25.576 | switch2 log | bridge,stp access-switch:0  forwarding |
| 25.576 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 25.576 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 25.576 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.576 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.576 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.576 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.576 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 25.576 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 26.144 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.193 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.193 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.193 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.193 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.193 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 27.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.575 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.575 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.575 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.153 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 29.585 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.585 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.585 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.586 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.586 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.862 | recovery | full lab state after reboot of switch2: pass |
| 31.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.597 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.597 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.597 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.597 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.597 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.597 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.597 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.597 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.598 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.598 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.598 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.598 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.598 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.598 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.598 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.599 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.600 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.600 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.600 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.600 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.598 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.598 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.598 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.598 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.598 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.598 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.862 | step | Reboot recovery |
| 47.598 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.598 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.598 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.598 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.598 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.598 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.599 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.599 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.599 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.599 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.871 | state | MLAG-state sampling stopped |
| 49.871 | state | host-bond sampling stopped |
| 49.872 | steps | last step ended |
| 50.818 | state | check after the steps: pass |
| 50.818 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.818 | state | All three switches run RSTP. pass |
| 50.818 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 50.818 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.818 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.818 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.818 | streams | measurement ended; captures wait for final replies |
| 51.332 | stopped | captures and streams stopped |
| 51.363 | access-switch log | script,info networka secondary-reboot end |
| 51.391 | switch1 log | script,info networka secondary-reboot end |
| 51.420 | switch2 log | script,info networka secondary-reboot end |
| 51.425 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
