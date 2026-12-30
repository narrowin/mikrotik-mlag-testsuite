# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 79 at one ping every 100 ms | 5.30402 to 5.51201 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 79 at one ping every 100 ms | 5.30402 to 5.51201 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 81 at one ping every 100 ms | 5.40801 to 5.61599 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

Reboot switch1 · pass

- Uptime before dispatch was 53 s. The switch reported 5 s at +8.34977 s.
- Full lab state was pass at +22.1392 s, against a 60 s limit.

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
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 222 frames (113 from 52:54:00:01:2e:01, 109 from 52:54:00:07:a4:01), most in 10 s: 86, from 23.2821 s (Reboot switch1), most in 1 s: 43 · pass.
- switch2:eth1 · 222 frames (113 from 52:54:00:01:2e:01, 109 from 52:54:00:07:a4:01), most in 10 s: 86, from 23.2821 s (Reboot switch1), most in 1 s: 43 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 44 samples, 2 unreachable, longest interval 5.99998 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00029 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.857 s; first unreachable sample: switch1 at 8.856 s; traffic back: host1-to-host2 at 23.280 s, host2-to-host1 at 23.280 s, host1-via-switch1-to-host2 at 23.296 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.144 | 3.856 | 81 | 67 |
| switch1 | ether2 | -0.144 | 3.856 | 11 | 10 |
| switch1 | ether3 | -0.144 | 3.856 | 105 | 36 |
| switch1 | ether4 | -0.144 | 3.856 | 36 | 104 |
| switch1 | access-switch | -0.144 | 3.856 | 105 | 36 |
| switch1 | host2 | -0.144 | 3.856 | 36 | 104 |
| switch1 | mgmt | -0.144 | 3.856 | 81 | 66 |
| switch2 | ether1 | -0.143 | 3.857 | 69 | 58 |
| switch2 | ether2 | -0.143 | 3.857 | 10 | 11 |
| switch2 | ether3 | -0.143 | 3.857 | 38 | 108 |
| switch2 | ether4 | -0.143 | 3.857 | 108 | 38 |
| switch2 | access-switch | -0.143 | 3.857 | 38 | 108 |
| switch2 | host2 | -0.143 | 3.857 | 108 | 38 |
| switch2 | mgmt | -0.143 | 3.857 | 69 | 57 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.856 | 7.856 | 34 | 32 |
| switch1 | ether2 | 3.856 | 7.856 | 10 | 10 |
| switch1 | ether3 | 3.856 | 7.856 | 124 | 44 |
| switch1 | ether4 | 3.856 | 7.856 | 44 | 122 |
| switch1 | access-switch | 3.856 | 7.856 | 124 | 44 |
| switch1 | host2 | 3.856 | 7.856 | 44 | 122 |
| switch1 | mgmt | 3.856 | 7.856 | 34 | 32 |
| switch2 | ether1 | 3.857 | 7.857 | 31 | 30 |
| switch2 | ether2 | 3.857 | 7.857 | 10 | 10 |
| switch2 | ether3 | 3.857 | 7.857 | 42 | 119 |
| switch2 | ether4 | 3.857 | 7.857 | 119 | 43 |
| switch2 | access-switch | 3.857 | 7.857 | 42 | 119 |
| switch2 | host2 | 3.857 | 7.857 | 119 | 43 |
| switch2 | mgmt | 3.857 | 7.857 | 31 | 30 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.856 | 45.856 | 524 | 399 |
| switch1 | ether2 | 7.856 | 45.856 | 86 | 77 |
| switch1 | ether3 | 7.856 | 45.856 | 688 | 299 |
| switch1 | ether4 | 7.856 | 45.856 | 252 | 769 |
| switch1 | access-switch | 7.856 | 45.856 | 688 | 299 |
| switch1 | bridge | 7.856 | 45.856 | 10 | 0 |
| switch1 | host2 | 7.856 | 45.856 | 252 | 769 |
| switch1 | lo | 7.856 | 45.856 | 2 | 2 |
| switch1 | mgmt | 7.856 | 45.856 | 500 | 380 |
| switch2 | ether1 | 7.857 | 45.857 | 468 | 393 |
| switch2 | ether2 | 7.857 | 45.857 | 82 | 95 |
| switch2 | ether3 | 7.857 | 45.857 | 620 | 1127 |
| switch2 | ether4 | 7.857 | 45.857 | 1136 | 600 |
| switch2 | access-switch | 7.857 | 45.857 | 620 | 1127 |
| switch2 | bridge | 7.857 | 45.857 | 4 | 0 |
| switch2 | host2 | 7.857 | 45.857 | 1136 | 600 |
| switch2 | lo | 7.857 | 45.857 | 2 | 2 |
| switch2 | mgmt | 7.857 | 45.857 | 472 | 395 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.856 | 48.856 | 25 | 23 |
| switch1 | ether2 | 45.856 | 48.856 | 5 | 4 |
| switch1 | ether3 | 45.856 | 48.856 | 90 | 31 |
| switch1 | ether4 | 45.856 | 48.856 | 31 | 90 |
| switch1 | access-switch | 45.856 | 48.856 | 90 | 31 |
| switch1 | host2 | 45.856 | 48.856 | 31 | 90 |
| switch1 | mgmt | 45.856 | 48.856 | 24 | 22 |
| switch2 | ether1 | 45.857 | 48.857 | 24 | 24 |
| switch2 | ether2 | 45.857 | 48.857 | 8 | 8 |
| switch2 | ether3 | 45.857 | 48.857 | 31 | 89 |
| switch2 | ether4 | 45.857 | 48.857 | 89 | 31 |
| switch2 | access-switch | 45.857 | 48.857 | 31 | 89 |
| switch2 | host2 | 45.857 | 48.857 | 89 | 31 |
| switch2 | mgmt | 45.857 | 48.857 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00062 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00205 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.142 | 3.860 | 119 | 42 |
| host2 | eth2 | -0.142 | 3.860 | 42 | 117 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.860 | 7.860 | 122 | 43 |
| host2 | eth2 | 3.860 | 7.860 | 43 | 121 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.860 | 45.865 | 861 | 268 |
| host2 | eth2 | 7.860 | 45.865 | 600 | 1135 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.865 | 48.865 | 90 | 32 |
| host2 | eth2 | 45.865 | 48.865 | 31 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.564348 to 50.8734 s, switch1 -0.525313 to 50.9142 s, switch2 -0.496162 to 50.9577 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.564348 to 50.8734 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.564348 to 50.8734 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.496162 to 50.9577 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.202 | test | primary-reboot started in lab medium-mlag-rstp |
| -0.586 | state | lab state before the test, try 1: pass |
| -0.564 | access-switch log | script,info networka primary-reboot start |
| -0.525 | switch1 log | script,info networka primary-reboot start |
| -0.496 | switch2 log | script,info networka primary-reboot start |
| -0.493 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.145 | state | check before the steps: pass |
| -0.145 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.145 | state | All three switches run RSTP. pass |
| -0.145 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.145 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.145 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.145 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.144 | state | watching MLAG state on switch1, switch2 |
| -0.144 | state | watching host bonds on host1, host2 |
| -0.144 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.143 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.143 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.142 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:2e:03 |
| -0.142 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:01:2e:03 |
| -0.118 | capture | started at access-switch:eth1 |
| -0.118 | capture | started at access-switch:eth2 |
| -0.118 | capture | started at host1:eth1 |
| -0.117 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.382 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.382 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.382 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.382 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.382 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.382 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.151 | quiet window | clean |
| 4.151 | step | Baseline |
| 4.384 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.384 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.384 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.381 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.382 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.382 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.152 | step | Reboot switch1 |
| 8.249 | reboot | dispatching the reboot to switch1 |
| 8.275 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.275 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.276 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.276 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.276 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.276 | switch2 log | bridge,warning "bridge" peer link down |
| 8.278 | reboot | switch1 command returned: accepted |
| 8.278 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.278 | switch1 log | bridge,warning "bridge" peer link down |
| 8.408 | host1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.914 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 27 of 27; lost replies seen at access-switch:eth1 0 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27 |
| 8.416 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27 |
| 8.424 | host1-via-switch1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.017 s, request absent at destination; lost requests seen at access-switch:eth1 28 of 28, access-switch:eth2 0 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28 |
| 8.856 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.857 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.021 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.021 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.021 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.021 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.861 | host2 eth1 | eligible yes → no; between 10.860 and 11.915 s |
| 13.022 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.022 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.022 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.861 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:01:2e:03 → 00:00:00:00:00:00; between 13.860 and 14.916 s |
| 15.021 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.021 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.856 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.861 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:01:2e:03; between 14.860 and 15.926 s |
| 16.329 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 16.329 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 16.329 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 16.329 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.329 | switch1 log | bridge,stp host2:0  becomes Designated |
| 16.329 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.329 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 16.329 | switch1 log | bridge,stp host2:0  learning |
| 16.329 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 16.329 | switch1 log | bridge,stp host2:0  forwarding |
| 16.329 | switch1 log | interface,info lo link up |
| 16.329 | switch1 log | interface,info mgmt link up |
| 16.329 | switch1 log | interface,info access-switch link up |
| 16.329 | switch1 log | interface,info host2 link up |
| 17.018 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.018 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.018 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.824 | recovery | full lab state after reboot of switch1: fail |
| 17.888 | host1-via-switch1-to-host2 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.408 to 5.616 s, request absent at destination; lost requests seen at access-switch:eth1 53 of 53, access-switch:eth2 0 of 53, host2:eth1 0 of 53, host2:eth2 0 of 53 |
| 17.976 | host1-to-host2 | 52 pings lost at one ping every 100 ms, traffic stopped for 5.304 to 5.512 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 52, access-switch:eth2 52 of 52, host2:eth1 0 of 52, host2:eth2 52 of 52; lost replies seen at access-switch:eth1 0 of 52, access-switch:eth2 0 of 52, host2:eth1 52 of 52, host2:eth2 0 of 52 |
| 17.976 | host2-to-host1 | 52 pings lost at one ping every 100 ms, traffic stopped for 5.304 to 5.512 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 52, access-switch:eth2 0 of 52, host2:eth1 52 of 52, host2:eth2 0 of 52 |
| 19.021 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.021 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.021 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.022 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.022 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.041 | switch1 log | bridge,warning "bridge" peer link down |
| 21.233 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.021 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.021 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.238 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.283 | switch1 log | bridge,stp ether2:0  learning |
| 23.283 | switch2 log | bridge,stp ether2:0  learning |
| 23.284 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.284 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.284 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.285 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.285 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.285 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.285 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.285 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.285 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.289 | switch1 log | interface,info access-switch link down |
| 23.289 | switch1 log | interface,info access-switch link up |
| 23.295 | switch1 log | interface,info host2 link down |
| 23.296 | switch1 log | interface,info host2 link up |
| 23.297 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.302 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.302 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.303 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.303 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.303 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.303 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.303 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.303 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.304 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.304 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.305 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.305 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.305 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.306 | switch1 log | bridge,stp host2:0  learning |
| 23.306 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.306 | switch1 log | bridge,stp host2:0  forwarding |
| 23.309 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.309 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.309 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.309 | switch1 log | bridge,stp access-switch:0  learning |
| 23.309 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.309 | switch1 log | bridge,stp access-switch:0  forwarding |
| 23.309 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.309 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.309 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.310 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.310 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.311 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.856 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.857 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.862 | host2 eth1 | eligible no → yes; between 22.861 and 23.953 s |
| 24.128 | recovery | full lab state after reboot of switch1: fail |
| 25.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.021 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.021 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.231 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.231 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.237 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.237 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.237 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.389 | recovery | full lab state after reboot of switch1: pass |
| 31.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.232 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.232 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.232 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.232 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.234 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.234 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.234 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.389 | step | Reboot recovery |
| 47.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.390 | state | MLAG-state sampling stopped |
| 49.390 | state | host-bond sampling stopped |
| 49.390 | steps | last step ended |
| 50.336 | state | check after the steps: pass |
| 50.336 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.336 | state | All three switches run RSTP. pass |
| 50.336 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 50.336 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 50.336 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.336 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.337 | streams | measurement ended; captures wait for final replies |
| 50.848 | stopped | captures and streams stopped |
| 50.873 | access-switch log | script,info networka primary-reboot end |
| 50.914 | switch1 log | script,info networka primary-reboot end |
| 50.958 | switch2 log | script,info networka primary-reboot end |
| 50.962 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
