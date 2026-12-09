# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

- Step Reboot switch2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 58 at one ping every 100 ms | 5.824 to 6.03301 s | fail |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 59 at one ping every 100 ms | 5.92703 to 6.137 s | fail |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 58 at one ping every 100 ms | 5.92803 to 6.13497 s | fail |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 58 at one ping every 100 ms | 5.82404 to 6.03564 s | fail |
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

- Uptime before dispatch was 59 s. The switch reported 5 s at +8.33719 s.
- Full lab state was pass at +21.9552 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00017 s.
- switch2 · 45 samples, 2 unreachable, longest interval 5.00676 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00038 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.855 s; first unreachable sample: switch2 at 8.855 s; traffic back: host1-to-host2 at 14.727 s, host2-to-host1 at 14.759 s, host1-via-switch1-to-host2 at 14.767 s, host1-via-switch2-to-host2 at 14.759 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.146 | 3.854 | 181 | 133 |
| switch1 | ether2 | -0.146 | 3.854 | 78 | 22 |
| switch1 | ether3 | -0.146 | 3.854 | 155 | 43 |
| switch1 | ether4 | -0.146 | 3.854 | 42 | 150 |
| switch1 | access-switch | -0.146 | 3.854 | 155 | 43 |
| switch1 | host2 | -0.146 | 3.854 | 42 | 150 |
| switch1 | mgmt | -0.146 | 3.854 | 181 | 133 |
| switch2 | ether1 | -0.146 | 3.855 | 197 | 137 |
| switch2 | ether2 | -0.146 | 3.855 | 26 | 102 |
| switch2 | ether3 | -0.146 | 3.855 | 50 | 131 |
| switch2 | ether4 | -0.146 | 3.855 | 130 | 51 |
| switch2 | access-switch | -0.146 | 3.855 | 50 | 131 |
| switch2 | host2 | -0.146 | 3.855 | 130 | 51 |
| switch2 | mgmt | -0.146 | 3.855 | 197 | 137 |
| access-switch | ether1 | -0.144 | 3.856 | 190 | 135 |
| access-switch | ether2 | -0.144 | 3.856 | 48 | 198 |
| access-switch | ether3 | -0.144 | 3.856 | 124 | 44 |
| access-switch | ether4 | -0.144 | 3.856 | 233 | 152 |
| access-switch | lo | -0.144 | 3.856 | 1 | 1 |
| access-switch | mgmt | -0.144 | 3.856 | 192 | 137 |
| access-switch | uplink | -0.144 | 3.856 | 172 | 242 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.854 | 7.855 | 31 | 29 |
| switch1 | ether2 | 3.854 | 7.855 | 86 | 10 |
| switch1 | ether3 | 3.854 | 7.855 | 198 | 42 |
| switch1 | ether4 | 3.854 | 7.855 | 42 | 197 |
| switch1 | access-switch | 3.854 | 7.855 | 198 | 42 |
| switch1 | host2 | 3.854 | 7.855 | 53 | 246 |
| switch1 | mgmt | 3.854 | 7.855 | 40 | 37 |
| switch2 | ether1 | 3.855 | 7.855 | 32 | 31 |
| switch2 | ether2 | 3.855 | 7.855 | 8 | 84 |
| switch2 | ether3 | 3.855 | 7.855 | 41 | 118 |
| switch2 | ether4 | 3.855 | 7.855 | 117 | 41 |
| switch2 | access-switch | 3.855 | 7.855 | 41 | 118 |
| switch2 | host2 | 3.855 | 7.855 | 117 | 41 |
| switch2 | mgmt | 3.855 | 7.855 | 32 | 31 |
| access-switch | ether1 | 3.856 | 7.856 | 35 | 24 |
| access-switch | ether2 | 3.856 | 7.856 | 32 | 148 |
| access-switch | ether3 | 3.856 | 7.856 | 90 | 31 |
| access-switch | ether4 | 3.856 | 7.856 | 172 | 116 |
| access-switch | mgmt | 3.856 | 7.856 | 43 | 31 |
| access-switch | uplink | 3.856 | 7.856 | 161 | 238 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.855 | 45.858 | 487 | 400 |
| switch1 | ether2 | 7.855 | 45.858 | 543 | 99 |
| switch1 | ether3 | 7.855 | 45.858 | 1912 | 626 |
| switch1 | ether4 | 7.855 | 45.858 | 632 | 1888 |
| switch1 | access-switch | 7.855 | 45.858 | 1912 | 626 |
| switch1 | bridge | 7.855 | 45.858 | 4 | 0 |
| switch1 | host2 | 7.855 | 45.858 | 621 | 1839 |
| switch1 | lo | 7.855 | 45.858 | 1 | 1 |
| switch1 | mgmt | 7.855 | 45.858 | 479 | 390 |
| switch2 | ether1 | 7.855 | 46.142 | 521 | 401 |
| switch2 | ether2 | 7.855 | 46.142 | 84 | 494 |
| switch2 | ether3 | 7.855 | 46.142 | 254 | 667 |
| switch2 | ether4 | 7.855 | 46.142 | 675 | 242 |
| switch2 | access-switch | 7.855 | 46.142 | 254 | 667 |
| switch2 | bridge | 7.855 | 46.142 | 7 | 0 |
| switch2 | host2 | 7.855 | 46.142 | 675 | 242 |
| switch2 | lo | 7.855 | 46.142 | 2 | 2 |
| switch2 | mgmt | 7.855 | 46.142 | 494 | 382 |
| access-switch | ether1 | 7.856 | 45.860 | 495 | 393 |
| access-switch | ether2 | 7.856 | 45.860 | 627 | 1912 |
| access-switch | ether3 | 7.856 | 45.860 | 734 | 284 |
| access-switch | ether4 | 7.856 | 45.860 | 1926 | 1451 |
| access-switch | lo | 7.856 | 45.860 | 1 | 1 |
| access-switch | mgmt | 7.856 | 45.860 | 488 | 384 |
| access-switch | uplink | 7.856 | 45.860 | 1322 | 2137 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.858 | 48.859 | 25 | 22 |
| switch1 | ether2 | 45.858 | 48.859 | 66 | 8 |
| switch1 | ether3 | 45.858 | 48.859 | 149 | 31 |
| switch1 | ether4 | 45.858 | 48.859 | 32 | 147 |
| switch1 | access-switch | 45.858 | 48.859 | 149 | 31 |
| switch1 | host2 | 45.858 | 48.859 | 32 | 147 |
| switch1 | mgmt | 45.858 | 48.859 | 25 | 22 |
| switch2 | ether1 | 46.142 | 49.142 | 22 | 22 |
| switch2 | ether2 | 46.142 | 49.142 | 6 | 62 |
| switch2 | ether3 | 46.142 | 49.142 | 31 | 89 |
| switch2 | ether4 | 46.142 | 49.142 | 89 | 32 |
| switch2 | access-switch | 46.142 | 49.142 | 31 | 89 |
| switch2 | host2 | 46.142 | 49.142 | 89 | 32 |
| switch2 | mgmt | 46.142 | 49.142 | 22 | 22 |
| access-switch | ether1 | 45.860 | 48.860 | 28 | 23 |
| access-switch | ether2 | 45.860 | 48.860 | 30 | 149 |
| access-switch | ether3 | 45.860 | 48.860 | 87 | 30 |
| access-switch | ether4 | 45.860 | 48.860 | 172 | 113 |
| access-switch | mgmt | 45.860 | 48.860 | 28 | 23 |
| access-switch | uplink | 45.860 | 48.860 | 117 | 179 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00094 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00178 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.142 | 3.859 | 194 | 42 |
| host2 | eth2 | -0.142 | 3.859 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.859 | 7.859 | 200 | 43 |
| host2 | eth2 | 3.859 | 7.859 | 42 | 120 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.859 | 45.866 | 1837 | 621 |
| host2 | eth2 | 7.859 | 45.866 | 260 | 710 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.866 | 48.866 | 148 | 32 |
| host2 | eth2 | 45.866 | 48.866 | 32 | 89 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 496 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 496 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.069 | test | secondary-reboot started in lab medium-mlag-rstp |
| -1.470 | state | lab state before the test, try 1: pass |
| -1.439 | access-switch log | script,info networka secondary-reboot start |
| -1.412 | switch1 log | script,info networka secondary-reboot start |
| -1.370 | switch2 log | script,info networka secondary-reboot start |
| -1.366 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -1.239 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.239 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -1.239 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.159 | state | check before the steps: pass |
| -0.159 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.159 | state | All three switches run RSTP. pass |
| -0.159 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.159 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.159 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.159 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.147 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.147 | state | watching host bonds on host1, host2 |
| -0.146 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.146 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.145 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.144 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.142 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:7e:59:03 |
| -0.142 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:7e:59:03 |
| -0.119 | capture | started at access-switch:eth1 |
| -0.118 | capture | started at access-switch:eth2 |
| -0.117 | capture | started at host1:eth1 |
| -0.117 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.762 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.763 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.763 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.761 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.762 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.762 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.698 | quiet window | clean |
| 4.698 | step | Baseline |
| 4.762 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.762 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.762 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.761 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.762 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.762 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.698 | step | Reboot switch2 |
| 8.762 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.762 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.762 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.792 | reboot | dispatching the reboot to switch2 |
| 8.827 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.829 | switch1 log | bridge,warning "bridge" peer link down |
| 8.830 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.830 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.830 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.830 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.831 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.831 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.831 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.831 | access-switch log | bridge,stp uplink:0  discarding |
| 8.831 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.831 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.831 | switch2 log | bridge,warning "bridge" peer link down |
| 8.832 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_AGREE |
| 8.832 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.832 | host2-to-host1 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.927 to 6.137 s, request absent at destination; lost requests seen at access-switch:eth1 58 of 58, access-switch:eth2 0 of 58, host2:eth1 58 of 58, host2:eth2 0 of 58 |
| 8.833 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.833 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 8.833 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 8.835 | reboot | switch2 command returned: accepted |
| 8.839 | host1-via-switch1-to-host2 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.135 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 58, access-switch:eth2 0 of 58, host2:eth1 0 of 58, host2:eth2 0 of 58 |
| 8.855 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.855 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.903 | host1-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.824 to 6.033 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 57, access-switch:eth2 0 of 57, host2:eth1 0 of 57, host2:eth2 0 of 57 |
| 8.935 | host1-via-switch2-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.824 to 6.036 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 57, access-switch:eth2 0 of 57, host2:eth1 0 of 57, host2:eth2 0 of 57 |
| 10.763 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.763 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.763 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.859 | host2 eth2 | eligible yes → no; between 10.859 and 11.914 s |
| 12.771 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.771 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.771 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.771 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.772 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.772 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.772 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 14.772 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 14.772 | access-switch log | bridge,stp uplink:0  learning |
| 14.772 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 14.772 | access-switch log | bridge,stp uplink:0  forwarding |
| 14.772 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 14.860 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:7e:59:03 → 00:00:00:00:00:00; between 13.859 and 14.907 s |
| 14.862 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.771 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.771 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.771 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.860 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:c6:16:03; between 15.859 and 16.915 s |
| 17.736 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.331 | recovery | full lab state after reboot of switch2: fail |
| 18.771 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.771 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.771 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 19.745 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.772 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.772 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.772 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.795 | switch2 log | bridge,warning "bridge" peer link down |
| 21.745 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.771 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.772 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.772 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.744 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.823 | switch2 log | bridge,stp ether2:0  learning |
| 23.823 | switch1 log | bridge,stp ether2:0  learning |
| 23.823 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.824 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.824 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.824 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.824 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.824 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.824 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.826 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.826 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.826 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.826 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.828 | switch2 log | interface,info access-switch link down |
| 23.828 | switch2 log | interface,info access-switch link up |
| 23.829 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.829 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.832 | switch2 log | interface,info host2 link down |
| 23.832 | switch2 log | interface,info host2 link up |
| 23.839 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 23.839 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.839 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.843 | switch2 log | bridge,stp host2:0  becomes Designated |
| 23.843 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.843 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.843 | switch2 log | bridge,stp host2:0  learning |
| 23.843 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.843 | switch2 log | bridge,stp host2:0  forwarding |
| 23.845 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.845 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.845 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.846 | switch2 log | bridge,stp access-switch:0  learning |
| 23.846 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.846 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.846 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.846 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.848 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.848 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.849 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.856 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.983 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 24.007 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 24.015 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 24.140 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.527 | recovery | full lab state after reboot of switch2: fail |
| 24.773 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.774 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.774 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.861 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:c6:16:03 → 52:54:00:7e:59:03; between 23.860 and 24.910 s |
| 26.745 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.745 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.772 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.772 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.772 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.773 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.773 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.777 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.777 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.777 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.747 | recovery | full lab state after reboot of switch2: pass |
| 30.772 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.772 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.772 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.773 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.773 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.774 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.773 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.773 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.773 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 36.773 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.773 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.773 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.773 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.773 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.773 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.773 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.773 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.773 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.774 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.774 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.774 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.774 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.774 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.774 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.747 | step | Reboot recovery |
| 46.775 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.775 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.775 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.774 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.774 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.774 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.748 | state | MLAG-state sampling stopped |
| 49.748 | state | host-bond sampling stopped |
| 49.748 | steps | last step ended |
| 50.774 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.774 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.774 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.601 | state | check after the steps: pass |
| 51.601 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.601 | state | All three switches run RSTP. pass |
| 51.601 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 51.601 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 51.601 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.601 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.601 | streams | measurement ended; captures wait for final replies |
| 52.116 | stopped | captures and streams stopped |
| 52.155 | access-switch log | script,info networka secondary-reboot end |
| 52.184 | switch1 log | script,info networka secondary-reboot end |
| 52.216 | switch2 log | script,info networka secondary-reboot end |
| 52.219 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
