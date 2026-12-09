# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2.

- After the steps, host1-to-host2: 216 pings lost in total at one ping every 100 ms, longest measured outage at least 22.3599 s, 0 duplicated.
- After the steps, host2-to-host1: 215 pings lost in total at one ping every 100 ms, longest measured outage at least 22.2597 s, 0 duplicated.
- Step Reboot switch2 is fail.
- Step Reboot recovery is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 277 at one ping every 100 ms | at least 22.3599 s | fail |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 276 at one ping every 100 ms | at least 22.2597 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 216 at one ping every 100 ms | at least 22.3599 s | fail |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 215 at one ping every 100 ms | at least 22.2597 s | fail |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · fail

- host1:eth1 → host2:bond0 · 216 pings lost in total at one ping every 100 ms, longest measured outage at least 22.3599 s · 0 duplicates
- host2:bond0 → host1:eth1 · 215 pings lost in total at one ping every 100 ms, longest measured outage at least 22.2597 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 114 s. The switch reported 6 s at +9.16661 s.
- Full lab state was pass at +16.6268 s, against a 60 s limit.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 45 samples, 0 unreachable, longest interval 1.00015 s.
- switch2 · 40 samples, 2 unreachable, longest interval 5.00712 s.
- access-switch · 45 samples, 0 unreachable, longest interval 1.00117 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.868 s; first unreachable sample: switch2 at 8.869 s; traffic back: host1-to-host2 at 45.958 s, host2-to-host1 at 45.958 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.132 | 3.868 | 44 | 38 |
| switch1 | ether2 | -0.132 | 3.868 | 68 | 10 |
| switch1 | ether3 | -0.132 | 3.868 | 121 | 4 |
| switch1 | ether4 | -0.132 | 3.868 | 3 | 119 |
| switch1 | access-switch | -0.132 | 3.868 | 121 | 4 |
| switch1 | host2 | -0.132 | 3.868 | 3 | 119 |
| switch1 | mgmt | -0.132 | 3.868 | 44 | 38 |
| switch2 | ether1 | -0.132 | 3.868 | 34 | 33 |
| switch2 | ether2 | -0.132 | 3.868 | 17 | 85 |
| switch2 | ether3 | -0.132 | 3.868 | 8 | 80 |
| switch2 | ether4 | -0.132 | 3.868 | 83 | 3 |
| switch2 | access-switch | -0.132 | 3.868 | 8 | 80 |
| switch2 | host2 | -0.132 | 3.868 | 83 | 3 |
| switch2 | lo | -0.132 | 3.868 | 1 | 1 |
| switch2 | mgmt | -0.132 | 3.868 | 35 | 34 |
| access-switch | ether1 | -0.132 | 3.869 | 34 | 26 |
| access-switch | ether2 | -0.132 | 3.869 | 8 | 150 |
| access-switch | ether3 | -0.132 | 3.869 | 80 | 8 |
| access-switch | ether4 | -0.132 | 3.869 | 152 | 72 |
| access-switch | lo | -0.132 | 3.869 | 1 | 1 |
| access-switch | mgmt | -0.132 | 3.869 | 36 | 28 |
| access-switch | uplink | -0.132 | 3.869 | 88 | 158 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.868 | 7.868 | 33 | 28 |
| switch1 | ether2 | 3.868 | 7.868 | 88 | 15 |
| switch1 | ether3 | 3.868 | 7.868 | 159 | 8 |
| switch1 | ether4 | 3.868 | 7.868 | 7 | 157 |
| switch1 | access-switch | 3.868 | 7.868 | 159 | 8 |
| switch1 | host2 | 3.868 | 7.868 | 7 | 157 |
| switch1 | mgmt | 3.868 | 7.868 | 33 | 28 |
| switch2 | ether1 | 3.868 | 7.869 | 30 | 28 |
| switch2 | ether2 | 3.868 | 7.869 | 10 | 87 |
| switch2 | ether3 | 3.868 | 7.869 | 4 | 81 |
| switch2 | ether4 | 3.868 | 7.869 | 81 | 5 |
| switch2 | access-switch | 3.868 | 7.869 | 4 | 81 |
| switch2 | host2 | 3.868 | 7.869 | 81 | 5 |
| switch2 | mgmt | 3.868 | 7.869 | 30 | 28 |
| access-switch | ether1 | 3.869 | 7.870 | 40 | 28 |
| access-switch | ether2 | 3.869 | 7.870 | 4 | 159 |
| access-switch | ether3 | 3.869 | 7.870 | 81 | 4 |
| access-switch | ether4 | 3.869 | 7.870 | 154 | 77 |
| access-switch | mgmt | 3.869 | 7.870 | 40 | 28 |
| access-switch | uplink | 3.869 | 7.870 | 85 | 163 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.868 | 40.872 | 395 | 320 |
| switch1 | ether2 | 7.868 | 40.872 | 724 | 76 |
| switch1 | ether3 | 7.868 | 40.872 | 946 | 202 |
| switch1 | ether4 | 7.868 | 40.872 | 206 | 1237 |
| switch1 | access-switch | 7.868 | 40.872 | 946 | 202 |
| switch1 | bridge | 7.868 | 40.872 | 4 | 0 |
| switch1 | host2 | 7.868 | 40.872 | 206 | 1237 |
| switch1 | lo | 7.868 | 40.872 | 1 | 1 |
| switch1 | mgmt | 7.868 | 40.872 | 396 | 317 |
| switch2 | ether1 | 7.869 | 41.114 | 434 | 318 |
| switch2 | ether2 | 7.869 | 41.114 | 64 | 707 |
| switch2 | ether3 | 7.869 | 41.114 | 33 | 191 |
| switch2 | ether4 | 7.869 | 41.114 | 194 | 26 |
| switch2 | access-switch | 7.869 | 41.114 | 33 | 191 |
| switch2 | bridge | 7.869 | 41.114 | 9 | 0 |
| switch2 | host2 | 7.869 | 41.114 | 194 | 26 |
| switch2 | lo | 7.869 | 41.114 | 1 | 1 |
| switch2 | mgmt | 7.869 | 41.114 | 405 | 297 |
| access-switch | ether1 | 7.870 | 40.875 | 396 | 322 |
| access-switch | ether2 | 7.870 | 40.875 | 202 | 932 |
| access-switch | ether3 | 7.870 | 40.875 | 218 | 41 |
| access-switch | ether4 | 7.870 | 40.875 | 713 | 412 |
| access-switch | lo | 7.870 | 40.875 | 1 | 1 |
| access-switch | mgmt | 7.870 | 40.875 | 397 | 319 |
| access-switch | uplink | 7.870 | 40.875 | 420 | 973 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 40.872 | 43.872 | 26 | 22 |
| switch1 | ether2 | 40.872 | 43.872 | 122 | 6 |
| switch1 | ether3 | 40.872 | 43.872 | 63 | 3 |
| switch1 | ether4 | 40.872 | 43.872 | 3 | 119 |
| switch1 | access-switch | 40.872 | 43.872 | 63 | 3 |
| switch1 | host2 | 40.872 | 43.872 | 3 | 119 |
| switch1 | mgmt | 40.872 | 43.872 | 26 | 22 |
| switch2 | ether1 | 41.114 | 44.115 | 23 | 21 |
| switch2 | ether2 | 41.114 | 44.115 | 6 | 122 |
| switch2 | ether3 | 41.114 | 44.115 | 3 | 32 |
| switch2 | ether4 | 41.114 | 44.115 | 32 | 3 |
| switch2 | access-switch | 41.114 | 44.115 | 3 | 32 |
| switch2 | host2 | 41.114 | 44.115 | 32 | 3 |
| switch2 | mgmt | 41.114 | 44.115 | 23 | 21 |
| access-switch | ether1 | 40.875 | 43.875 | 28 | 21 |
| access-switch | ether2 | 40.875 | 43.875 | 2 | 63 |
| access-switch | ether3 | 40.875 | 43.875 | 32 | 3 |
| access-switch | ether4 | 40.875 | 43.875 | 58 | 29 |
| access-switch | mgmt | 40.875 | 43.875 | 28 | 21 |
| access-switch | uplink | 40.875 | 43.875 | 34 | 66 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00049 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.001 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.129 | 3.872 | 155 | 6 |
| host2 | eth2 | -0.129 | 3.872 | 4 | 88 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.872 | 7.872 | 161 | 4 |
| host2 | eth2 | 3.872 | 7.872 | 5 | 82 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.872 | 40.876 | 1237 | 206 |
| host2 | eth2 | 7.872 | 40.876 | 34 | 217 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 40.876 | 43.876 | 119 | 3 |
| host2 | eth2 | 40.876 | 43.876 | 3 | 31 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 442 frames at one every 100 ms, 0 returned to the sender, 42 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 443 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.039 | test | secondary-reboot started in lab medium-mlag-rstp |
| -1.453 | state | lab state before the test, try 1: pass |
| -1.432 | access-switch log | script,info networka secondary-reboot start |
| -1.388 | switch1 log | script,info networka secondary-reboot start |
| -1.353 | switch2 log | script,info networka secondary-reboot start |
| -1.352 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -1.136 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.136 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.136 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.148 | state | check before the steps: pass |
| -0.148 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.148 | state | All three switches run RSTP. pass |
| -0.148 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.148 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.148 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.148 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.133 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.133 | state | watching host bonds on host1, host2 |
| -0.132 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.132 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.132 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.130 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.129 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f6:ba:03 |
| -0.129 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f6:ba:03 |
| -0.111 | capture | started at host1:eth1 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.007 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.866 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.866 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.866 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.866 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.866 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.866 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.453 | quiet window | clean |
| 4.453 | step | Baseline |
| 4.867 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.867 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.867 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.864 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.865 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.865 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.454 | step | Reboot switch2 |
| 8.551 | reboot | dispatching the reboot to switch2 |
| 8.592 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.593 | switch1 log | bridge,warning "bridge" peer link down |
| 8.594 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.594 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.594 | reboot | switch2 command returned: accepted |
| 8.595 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.595 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.595 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 8.595 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.595 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.595 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.595 | access-switch log | bridge,stp uplink:0  discarding |
| 8.596 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.596 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.596 | switch2 log | bridge,warning "bridge" peer link down |
| 8.622 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.241 to 6.447 s, request absent at destination |
| 8.622 | host2-to-host1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.241 to 6.448 s, request absent at destination |
| 8.860 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.860 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.860 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.868 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.869 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 10.867 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.867 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.867 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.873 | host2 eth2 | eligible yes → no |
| 12.864 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.864 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.864 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.865 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.865 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.865 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.865 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 14.865 | access-switch log | bridge,stp uplink:0  learning |
| 14.865 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 14.865 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 14.865 | access-switch log | bridge,stp uplink:0  forwarding |
| 14.865 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 14.873 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:f6:ba:03 → 00:00:00:00:00:00 |
| 14.876 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.862 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.862 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.862 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.873 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:5b:c4:03 |
| 18.487 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.861 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.862 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.862 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.934 | recovery | full lab state after reboot of switch2: fail |
| 20.486 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.864 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.865 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.865 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.537 | switch2 log | bridge,warning "bridge" peer link down |
| 22.487 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.863 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.863 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.863 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.595 | switch2 log | bridge,stp ether2:0  learning |
| 23.595 | switch1 log | bridge,stp ether2:0  learning |
| 23.596 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.596 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.596 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.596 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.596 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.597 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.598 | host1-to-host2 | 216 pings lost at one ping every 100 ms, traffic stopped for at least 22.36 s, reply absent at source, request absent at destination |
| 23.600 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.600 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.600 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.600 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.601 | switch2 log | interface,info access-switch link down |
| 23.602 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.602 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.604 | switch2 log | interface,info access-switch link up |
| 23.608 | switch2 log | interface,info host2 link down |
| 23.610 | switch2 log | interface,info host2 link up |
| 23.612 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.612 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.612 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.614 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.614 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.614 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.614 | switch2 log | bridge,stp host2:0  learning |
| 23.614 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.614 | switch2 log | bridge,stp host2:0  forwarding |
| 23.616 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.617 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.617 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.617 | switch2 log | bridge,stp access-switch:0  learning |
| 23.617 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.617 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.618 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.618 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.618 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.618 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.619 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.698 | host2-to-host1 | 215 pings lost at one ping every 100 ms, traffic stopped for at least 22.26 s, request absent at destination |
| 23.861 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.862 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.862 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.870 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.874 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:5b:c4:03 → 52:54:00:f6:ba:03 |
| 24.113 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.859 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.860 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.860 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.874 | host2 eth2 | eligible no → yes |
| 25.178 | recovery | full lab state after reboot of switch2: pass |
| 25.868 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.868 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.487 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.487 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.874 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.874 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.874 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.874 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.874 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.874 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.874 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.874 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.874 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.874 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.874 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.874 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.874 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.874 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.874 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.875 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.875 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.875 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.875 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.875 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.876 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.874 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.875 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.875 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.178 | step | Reboot recovery |
| 42.875 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.875 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.875 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.179 | state | MLAG-state sampling stopped |
| 44.179 | state | host-bond sampling stopped |
| 44.179 | steps | last step ended |
| 44.876 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.877 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.877 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.989 | state | check after the steps: pass |
| 45.989 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 45.989 | state | All three switches run RSTP. pass |
| 45.989 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 45.989 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 45.989 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 45.989 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 45.989 | streams | measurement ended; captures wait for final replies |
| 46.499 | stopped | captures and streams stopped |
| 46.521 | access-switch log | script,info networka secondary-reboot end |
| 46.546 | switch1 log | script,info networka secondary-reboot end |
| 46.578 | switch2 log | script,info networka secondary-reboot end |
| 46.580 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
