# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 128 at one ping every 100 ms | 8.32101 to 8.52803 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 128 at one ping every 100 ms | 8.32001 to 8.52898 s | fail |
| Reboot switch-b1 | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 233 s. The switch reported 5 s at +9.16362 s.
- Full lab state was pass at +17.0879 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 214 frames (107 from 52:54:00:8c:54:01, 107 from 52:54:00:c5:10:01), most in 10 s: 52, from 11.4273 s (Reboot switch-b1), most in 1 s: 10 · pass.
- switch-a2:eth1 · 214 frames (107 from 52:54:00:8c:54:01, 107 from 52:54:00:c5:10:01), most in 10 s: 52, from 11.4273 s (Reboot switch-b1), most in 1 s: 10 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 182 frames (93 from 52:54:00:b7:47:01, 89 from 52:54:00:f9:ee:01), most in 10 s: 67, from 22.5751 s (Reboot switch-b1), most in 1 s: 31 · pass.
- switch-b2:eth1 · 182 frames (93 from 52:54:00:b7:47:01, 89 from 52:54:00:f9:ee:01), most in 10 s: 67, from 22.5751 s (Reboot switch-b1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00016 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.0002 s.
- switch-b1 · 39 samples, 2 unreachable, longest interval 5.00681 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00035 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.873 s; first unreachable sample: switch-b1 at 8.873 s; traffic back: host1-to-host2 at 16.532 s, host2-to-host1 at 16.531 s, host1-via-secondaries-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.130 | 3.871 | 150 | 107 |
| switch-a1 | ether2 | -0.130 | 3.871 | 15 | 14 |
| switch-a1 | ether3 | -0.130 | 3.871 | 68 | 64 |
| switch-a1 | ether4 | -0.130 | 3.871 | 68 | 64 |
| switch-a1 | host2 | -0.130 | 3.871 | 68 | 64 |
| switch-a1 | inter-pair | -0.130 | 3.871 | 68 | 64 |
| switch-a1 | lo | -0.130 | 3.871 | 1 | 1 |
| switch-a1 | mgmt | -0.130 | 3.871 | 151 | 108 |
| switch-a2 | ether1 | -0.129 | 3.871 | 77 | 67 |
| switch-a2 | ether2 | -0.129 | 3.871 | 14 | 15 |
| switch-a2 | ether3 | -0.129 | 3.871 | 36 | 41 |
| switch-a2 | ether4 | -0.129 | 3.871 | 40 | 36 |
| switch-a2 | host2 | -0.129 | 3.871 | 40 | 36 |
| switch-a2 | inter-pair | -0.129 | 3.871 | 36 | 41 |
| switch-a2 | mgmt | -0.129 | 3.871 | 77 | 67 |
| switch-b1 | ether1 | -0.129 | 3.872 | 69 | 61 |
| switch-b1 | ether2 | -0.129 | 3.872 | 14 | 15 |
| switch-b1 | ether3 | -0.129 | 3.872 | 73 | 79 |
| switch-b1 | ether4 | -0.129 | 3.872 | 77 | 74 |
| switch-b1 | host1 | -0.129 | 3.872 | 77 | 74 |
| switch-b1 | inter-pair | -0.129 | 3.872 | 73 | 79 |
| switch-b1 | mgmt | -0.129 | 3.872 | 69 | 61 |
| switch-b2 | ether1 | -0.128 | 3.872 | 73 | 60 |
| switch-b2 | ether2 | -0.128 | 3.872 | 15 | 14 |
| switch-b2 | ether3 | -0.128 | 3.872 | 44 | 38 |
| switch-b2 | ether4 | -0.128 | 3.872 | 43 | 39 |
| switch-b2 | host1 | -0.128 | 3.872 | 43 | 39 |
| switch-b2 | inter-pair | -0.128 | 3.872 | 44 | 38 |
| switch-b2 | lo | -0.128 | 3.872 | 1 | 1 |
| switch-b2 | mgmt | -0.128 | 3.872 | 75 | 62 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.871 | 7.871 | 29 | 26 |
| switch-a1 | ether2 | 3.871 | 7.871 | 10 | 10 |
| switch-a1 | ether3 | 3.871 | 7.871 | 82 | 82 |
| switch-a1 | ether4 | 3.871 | 7.871 | 82 | 82 |
| switch-a1 | host2 | 3.871 | 7.871 | 82 | 82 |
| switch-a1 | inter-pair | 3.871 | 7.871 | 82 | 82 |
| switch-a1 | mgmt | 3.871 | 7.871 | 29 | 26 |
| switch-a2 | ether1 | 3.871 | 7.872 | 32 | 29 |
| switch-a2 | ether2 | 3.871 | 7.872 | 10 | 10 |
| switch-a2 | ether3 | 3.871 | 7.872 | 42 | 42 |
| switch-a2 | ether4 | 3.871 | 7.872 | 42 | 42 |
| switch-a2 | host2 | 3.871 | 7.872 | 42 | 42 |
| switch-a2 | inter-pair | 3.871 | 7.872 | 42 | 42 |
| switch-a2 | mgmt | 3.871 | 7.872 | 32 | 29 |
| switch-b1 | ether1 | 3.872 | 7.872 | 30 | 28 |
| switch-b1 | ether2 | 3.872 | 7.872 | 10 | 10 |
| switch-b1 | ether3 | 3.872 | 7.872 | 80 | 79 |
| switch-b1 | ether4 | 3.872 | 7.872 | 80 | 80 |
| switch-b1 | host1 | 3.872 | 7.872 | 80 | 80 |
| switch-b1 | inter-pair | 3.872 | 7.872 | 80 | 79 |
| switch-b1 | mgmt | 3.872 | 7.872 | 30 | 28 |
| switch-b2 | ether1 | 3.872 | 7.873 | 31 | 30 |
| switch-b2 | ether2 | 3.872 | 7.873 | 10 | 10 |
| switch-b2 | ether3 | 3.872 | 7.873 | 41 | 42 |
| switch-b2 | ether4 | 3.872 | 7.873 | 42 | 42 |
| switch-b2 | host1 | 3.872 | 7.873 | 42 | 42 |
| switch-b2 | inter-pair | 3.872 | 7.873 | 41 | 42 |
| switch-b2 | mgmt | 3.872 | 7.873 | 31 | 30 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.871 | 40.875 | 333 | 280 |
| switch-a1 | ether2 | 7.871 | 40.875 | 90 | 86 |
| switch-a1 | ether3 | 7.871 | 40.875 | 542 | 419 |
| switch-a1 | ether4 | 7.871 | 40.875 | 425 | 603 |
| switch-a1 | host2 | 7.871 | 40.875 | 425 | 603 |
| switch-a1 | inter-pair | 7.871 | 40.875 | 542 | 419 |
| switch-a1 | lo | 7.871 | 40.875 | 1 | 1 |
| switch-a1 | mgmt | 7.871 | 40.875 | 335 | 280 |
| switch-a2 | ether1 | 7.872 | 40.875 | 335 | 288 |
| switch-a2 | ether2 | 7.872 | 40.875 | 86 | 90 |
| switch-a2 | ether3 | 7.872 | 40.875 | 352 | 415 |
| switch-a2 | ether4 | 7.872 | 40.875 | 418 | 349 |
| switch-a2 | host2 | 7.872 | 40.875 | 418 | 349 |
| switch-a2 | inter-pair | 7.872 | 40.875 | 352 | 415 |
| switch-a2 | lo | 7.872 | 40.875 | 1 | 1 |
| switch-a2 | mgmt | 7.872 | 40.875 | 337 | 288 |
| switch-b1 | ether1 | 7.872 | 40.093 | 355 | 291 |
| switch-b1 | ether2 | 7.872 | 40.093 | 95 | 95 |
| switch-b1 | ether3 | 7.872 | 40.093 | 388 | 443 |
| switch-b1 | ether4 | 7.872 | 40.093 | 398 | 390 |
| switch-b1 | bridge | 7.872 | 40.093 | 10 | 0 |
| switch-b1 | host1 | 7.872 | 40.093 | 398 | 390 |
| switch-b1 | inter-pair | 7.872 | 40.093 | 388 | 443 |
| switch-b1 | lo | 7.872 | 40.093 | 1 | 1 |
| switch-b1 | mgmt | 7.872 | 40.093 | 327 | 270 |
| switch-b2 | ether1 | 7.873 | 40.876 | 333 | 295 |
| switch-b2 | ether2 | 7.873 | 40.876 | 100 | 104 |
| switch-b2 | ether3 | 7.873 | 40.876 | 415 | 352 |
| switch-b2 | ether4 | 7.873 | 40.876 | 387 | 445 |
| switch-b2 | bridge | 7.873 | 40.876 | 4 | 0 |
| switch-b2 | host1 | 7.873 | 40.876 | 387 | 445 |
| switch-b2 | inter-pair | 7.873 | 40.876 | 415 | 352 |
| switch-b2 | lo | 7.873 | 40.876 | 1 | 1 |
| switch-b2 | mgmt | 7.873 | 40.876 | 335 | 295 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.875 | 43.875 | 23 | 18 |
| switch-a1 | ether2 | 40.875 | 43.875 | 8 | 8 |
| switch-a1 | ether3 | 40.875 | 43.875 | 61 | 61 |
| switch-a1 | ether4 | 40.875 | 43.875 | 61 | 61 |
| switch-a1 | host2 | 40.875 | 43.875 | 61 | 61 |
| switch-a1 | inter-pair | 40.875 | 43.875 | 61 | 61 |
| switch-a1 | mgmt | 40.875 | 43.875 | 23 | 18 |
| switch-a2 | ether1 | 40.875 | 43.875 | 23 | 23 |
| switch-a2 | ether2 | 40.875 | 43.875 | 8 | 8 |
| switch-a2 | ether3 | 40.875 | 43.875 | 32 | 32 |
| switch-a2 | ether4 | 40.875 | 43.875 | 32 | 32 |
| switch-a2 | host2 | 40.875 | 43.875 | 32 | 32 |
| switch-a2 | inter-pair | 40.875 | 43.875 | 32 | 32 |
| switch-a2 | mgmt | 40.875 | 43.875 | 23 | 23 |
| switch-b1 | ether1 | 40.093 | 43.093 | 28 | 22 |
| switch-b1 | ether2 | 40.093 | 43.093 | 6 | 6 |
| switch-b1 | ether3 | 40.093 | 43.093 | 61 | 61 |
| switch-b1 | ether4 | 40.093 | 43.093 | 61 | 61 |
| switch-b1 | host1 | 40.093 | 43.093 | 61 | 61 |
| switch-b1 | inter-pair | 40.093 | 43.093 | 61 | 61 |
| switch-b1 | mgmt | 40.093 | 43.093 | 28 | 22 |
| switch-b2 | ether1 | 40.876 | 43.876 | 24 | 22 |
| switch-b2 | ether2 | 40.876 | 43.876 | 8 | 8 |
| switch-b2 | ether3 | 40.876 | 43.876 | 32 | 31 |
| switch-b2 | ether4 | 40.876 | 43.876 | 31 | 32 |
| switch-b2 | host1 | 40.876 | 43.876 | 31 | 32 |
| switch-b2 | inter-pair | 40.876 | 43.876 | 32 | 31 |
| switch-b2 | mgmt | 40.876 | 43.876 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00096 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00111 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.128 | 3.873 | 80 | 84 |
| host1 | eth2 | -0.128 | 3.873 | 42 | 46 |
| host2 | eth1 | -0.127 | 3.874 | 80 | 85 |
| host2 | eth2 | -0.127 | 3.874 | 42 | 45 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.873 | 7.874 | 82 | 81 |
| host1 | eth2 | 3.873 | 7.874 | 42 | 43 |
| host2 | eth1 | 3.874 | 7.874 | 81 | 81 |
| host2 | eth2 | 3.874 | 7.874 | 43 | 43 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.874 | 40.879 | 441 | 430 |
| host1 | eth2 | 7.874 | 40.879 | 445 | 387 |
| host2 | eth1 | 7.874 | 40.879 | 604 | 425 |
| host2 | eth2 | 7.874 | 40.879 | 349 | 418 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.879 | 43.879 | 61 | 61 |
| host1 | eth2 | 40.879 | 43.879 | 32 | 32 |
| host2 | eth1 | 40.879 | 43.879 | 61 | 61 |
| host2 | eth2 | 40.879 | 43.879 | 32 | 32 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.488451 to 45.4798 s, switch-a2 -0.454827 to 45.5128 s, switch-b1 -0.417856 to 45.5506 s, switch-b2 -0.379513 to 45.5887 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.068 | test | reboot-b-primary started in lab two-pair-strict |
| -0.522 | state | lab state before the test, try 1: pass |
| -0.488 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.455 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.418 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.380 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.376 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.130 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.130 | state | All four switches run with spanning tree off. pass |
| -0.130 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.130 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.130 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.130 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.130 | state | watching host bonds on host1, host2 |
| -0.130 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.129 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.128 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:47:03 |
| -0.128 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:47:03 |
| -0.127 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8c:54:03 |
| -0.127 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8c:54:03 |
| -0.110 | capture | started at host1:bond0 |
| -0.109 | capture | started at host1:eth1 |
| -0.109 | capture | started at host1:eth2 |
| -0.109 | capture | started at host1:via-secondaries |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a1:eth2 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-a2:eth2 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.914 | quiet window | clean |
| 3.914 | step | Baseline |
| 7.914 | step | Reboot switch-b1 |
| 7.979 | reboot | dispatching the reboot to switch-b1 |
| 8.019 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.019 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.021 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.021 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.022 | reboot | switch-b1 command returned: accepted |
| 8.211 | host1-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.321 to 8.528 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 18 of 81, host1:eth2 63 of 81, host2:eth1 0 of 81, host2:eth2 63 of 81, switch-a1:eth2 0 of 81, switch-a2:eth2 63 of 81; lost replies seen at host1:eth1 7 of 81, host1:eth2 0 of 81, host2:eth1 63 of 81, host2:eth2 0 of 81, switch-a1:eth2 31 of 81, switch-a2:eth2 0 of 81 |
| 8.211 | host2-to-host1 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.32 to 8.529 s, request absent at destination; lost requests seen at host1:eth1 7 of 81, host1:eth2 0 of 81, host2:eth1 81 of 81, host2:eth2 0 of 81, switch-a1:eth2 49 of 81, switch-a2:eth2 0 of 81 |
| 8.873 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.873 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.875 | host1 eth1 | eligible yes → no; between 9.875 and 10.921 s |
| 13.876 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:b7:47:03 → 00:00:00:00:00:00; between 12.875 and 13.925 s |
| 14.880 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.850 | switch-b1 log | interface,info lo link up |
| 16.850 | switch-b1 log | interface,info mgmt link up |
| 16.850 | switch-b1 log | interface,info inter-pair link up |
| 16.850 | switch-b1 log | interface,info host1 link up |
| 16.876 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:b7:47:03; between 15.876 and 16.931 s |
| 18.195 | host1-to-host2 | 47 pings lost at one ping every 100 ms, traffic stopped for 4.784 to 4.992 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 44 of 47, host1:eth2 3 of 47, host2:eth1 0 of 47, host2:eth2 3 of 47, switch-a1:eth2 0 of 47, switch-a2:eth2 3 of 47; lost replies seen at host1:eth1 0 of 47, host1:eth2 0 of 47, host2:eth1 3 of 47, host2:eth2 0 of 47, switch-a1:eth2 3 of 47, switch-a2:eth2 0 of 47 |
| 18.195 | host2-to-host1 | 47 pings lost at one ping every 100 ms, traffic stopped for 4.784 to 4.996 s, request absent at destination; lost requests seen at host1:eth1 0 of 47, host1:eth2 0 of 47, host2:eth1 47 of 47, host2:eth2 0 of 47, switch-a1:eth2 47 of 47, switch-a2:eth2 0 of 47 |
| 18.570 | recovery | full lab state after reboot of switch-b1: fail |
| 21.575 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.034 | switch-b1 log | interface,info inter-pair link down |
| 23.034 | switch-b1 log | interface,info inter-pair link up |
| 23.039 | switch-b1 log | interface,info host1 link down |
| 23.040 | switch-b1 log | interface,info host1 link up |
| 23.091 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.874 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.877 | host1 eth1 | eligible no → yes; between 22.877 and 23.942 s |
| 25.067 | recovery | full lab state after reboot of switch-b1: pass |
| 41.067 | step | Reboot recovery |
| 44.068 | state | MLAG-state sampling stopped |
| 44.068 | state | host-bond sampling stopped |
| 44.068 | steps | last step ended |
| 44.925 | state | check after the steps: pass |
| 44.925 | state | All four switches run RouterOS 7.26rc4. pass |
| 44.925 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.925 | state | All four switches run with spanning tree off. pass |
| 44.925 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 44.925 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 44.925 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.925 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.925 | streams | measurement ended; captures wait for final replies |
| 45.443 | stopped | captures and streams stopped |
| 45.480 | switch-a1 log | script,info networka reboot-b-primary end |
| 45.513 | switch-a2 log | script,info networka reboot-b-primary end |
| 45.551 | switch-b1 log | script,info networka reboot-b-primary end |
| 45.589 | switch-b2 log | script,info networka reboot-b-primary end |
| 45.594 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
