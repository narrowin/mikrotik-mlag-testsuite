# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 133 at one ping every 100 ms | 13.727 to 13.937 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 133 at one ping every 100 ms | 13.728 to 13.937 s | fail. 1 duplicated ping |
| Reboot switch-a1 | host1:via-secondaries → host2:bond0 | 0 s | 26 at one ping every 100 ms | 2.6 to 2.80801 s | fail |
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

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 241 s. The switch reported 4 s at +7.13002 s.
- Full lab state was pass at +20.6673 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 202 frames (104 from 52:54:00:5e:2c:01, 98 from 52:54:00:d0:78:01), most in 10 s: 74, from 23.5413 s (Reboot switch-a1), most in 1 s: 31 · pass.
- switch-a2:eth1 · 202 frames (104 from 52:54:00:5e:2c:01, 98 from 52:54:00:d0:78:01), most in 10 s: 74, from 23.5413 s (Reboot switch-a1), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 240 frames (120 from 52:54:00:07:75:01, 120 from 52:54:00:38:e3:01), most in 10 s: 56, from 9.4674 s (Reboot switch-a1), most in 1 s: 12 · pass.
- switch-b2:eth1 · 240 frames (120 from 52:54:00:07:75:01, 120 from 52:54:00:38:e3:01), most in 10 s: 56, from 9.46741 s (Reboot switch-a1), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 2 unreachable, longest interval 5.00902 s.
- switch-a2 · 49 samples, 0 unreachable, longest interval 1.00101 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00031 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00113 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.861 s; first unreachable sample: switch-a1 at 8.861 s; traffic back: host1-to-host2 at 22.460 s, host2-to-host1 at 22.460 s, host1-via-secondaries-to-host2 at 11.333 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.140 | 3.861 | 144 | 102 |
| switch-a1 | ether2 | -0.140 | 3.861 | 89 | 17 |
| switch-a1 | ether3 | -0.140 | 3.861 | 158 | 82 |
| switch-a1 | ether4 | -0.140 | 3.861 | 81 | 158 |
| switch-a1 | host2 | -0.140 | 3.861 | 81 | 158 |
| switch-a1 | inter-pair | -0.140 | 3.861 | 158 | 82 |
| switch-a1 | mgmt | -0.140 | 3.861 | 143 | 101 |
| switch-a2 | ether1 | -0.139 | 3.861 | 162 | 116 |
| switch-a2 | ether2 | -0.139 | 3.861 | 26 | 98 |
| switch-a2 | ether3 | -0.139 | 3.861 | 47 | 52 |
| switch-a2 | ether4 | -0.139 | 3.861 | 51 | 47 |
| switch-a2 | host2 | -0.139 | 3.861 | 51 | 47 |
| switch-a2 | inter-pair | -0.139 | 3.861 | 47 | 52 |
| switch-a2 | mgmt | -0.139 | 3.861 | 161 | 115 |
| switch-b1 | ether1 | -0.139 | 3.861 | 40 | 35 |
| switch-b1 | ether2 | -0.139 | 3.861 | 84 | 8 |
| switch-b1 | ether3 | -0.139 | 3.861 | 80 | 156 |
| switch-b1 | ether4 | -0.139 | 3.861 | 156 | 80 |
| switch-b1 | host1 | -0.139 | 3.861 | 156 | 80 |
| switch-b1 | inter-pair | -0.139 | 3.861 | 80 | 156 |
| switch-b1 | mgmt | -0.139 | 3.861 | 40 | 35 |
| switch-b2 | ether1 | -0.138 | 3.862 | 168 | 125 |
| switch-b2 | ether2 | -0.138 | 3.862 | 39 | 107 |
| switch-b2 | ether3 | -0.138 | 3.862 | 81 | 77 |
| switch-b2 | ether4 | -0.138 | 3.862 | 81 | 77 |
| switch-b2 | host1 | -0.138 | 3.862 | 81 | 77 |
| switch-b2 | inter-pair | -0.138 | 3.862 | 81 | 77 |
| switch-b2 | lo | -0.138 | 3.862 | 1 | 1 |
| switch-b2 | mgmt | -0.138 | 3.862 | 170 | 126 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.861 | 7.861 | 30 | 26 |
| switch-a1 | ether2 | 3.861 | 7.861 | 86 | 10 |
| switch-a1 | ether3 | 3.861 | 7.861 | 155 | 80 |
| switch-a1 | ether4 | 3.861 | 7.861 | 80 | 156 |
| switch-a1 | host2 | 3.861 | 7.861 | 80 | 156 |
| switch-a1 | inter-pair | 3.861 | 7.861 | 155 | 80 |
| switch-a1 | mgmt | 3.861 | 7.861 | 30 | 26 |
| switch-a2 | ether1 | 3.861 | 7.861 | 31 | 28 |
| switch-a2 | ether2 | 3.861 | 7.861 | 10 | 86 |
| switch-a2 | ether3 | 3.861 | 7.861 | 42 | 41 |
| switch-a2 | ether4 | 3.861 | 7.861 | 41 | 42 |
| switch-a2 | host2 | 3.861 | 7.861 | 41 | 42 |
| switch-a2 | inter-pair | 3.861 | 7.861 | 42 | 41 |
| switch-a2 | mgmt | 3.861 | 7.861 | 31 | 28 |
| switch-b1 | ether1 | 3.861 | 7.862 | 32 | 28 |
| switch-b1 | ether2 | 3.861 | 7.862 | 86 | 10 |
| switch-b1 | ether3 | 3.861 | 7.862 | 80 | 155 |
| switch-b1 | ether4 | 3.861 | 7.862 | 156 | 80 |
| switch-b1 | host1 | 3.861 | 7.862 | 156 | 80 |
| switch-b1 | inter-pair | 3.861 | 7.862 | 80 | 155 |
| switch-b1 | mgmt | 3.861 | 7.862 | 32 | 28 |
| switch-b2 | ether1 | 3.862 | 7.862 | 28 | 27 |
| switch-b2 | ether2 | 3.862 | 7.862 | 10 | 86 |
| switch-b2 | ether3 | 3.862 | 7.862 | 42 | 42 |
| switch-b2 | ether4 | 3.862 | 7.862 | 42 | 42 |
| switch-b2 | host1 | 3.862 | 7.862 | 42 | 42 |
| switch-b2 | inter-pair | 3.862 | 7.862 | 42 | 42 |
| switch-b2 | mgmt | 3.862 | 7.862 | 28 | 27 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.861 | 44.873 | 421 | 346 |
| switch-a1 | ether2 | 7.861 | 44.873 | 505 | 111 |
| switch-a1 | ether3 | 7.861 | 44.873 | 930 | 522 |
| switch-a1 | ether4 | 7.861 | 44.873 | 508 | 1064 |
| switch-a1 | bridge | 7.861 | 44.873 | 10 | 0 |
| switch-a1 | host2 | 7.861 | 44.873 | 508 | 1064 |
| switch-a1 | inter-pair | 7.861 | 44.873 | 930 | 522 |
| switch-a1 | lo | 7.861 | 44.873 | 2 | 2 |
| switch-a1 | mgmt | 7.861 | 44.873 | 397 | 329 |
| switch-a2 | ether1 | 7.861 | 44.865 | 376 | 313 |
| switch-a2 | ether2 | 7.861 | 44.865 | 204 | 532 |
| switch-a2 | ether3 | 7.861 | 44.865 | 537 | 395 |
| switch-a2 | ether4 | 7.861 | 44.865 | 387 | 510 |
| switch-a2 | bridge | 7.861 | 44.865 | 4 | 0 |
| switch-a2 | host2 | 7.861 | 44.865 | 387 | 510 |
| switch-a2 | inter-pair | 7.861 | 44.865 | 537 | 395 |
| switch-a2 | lo | 7.861 | 44.865 | 1 | 1 |
| switch-a2 | mgmt | 7.861 | 44.865 | 378 | 313 |
| switch-b1 | ether1 | 7.862 | 44.865 | 375 | 310 |
| switch-b1 | ether2 | 7.862 | 44.865 | 549 | 217 |
| switch-b1 | ether3 | 7.862 | 44.865 | 571 | 972 |
| switch-b1 | ether4 | 7.862 | 44.865 | 938 | 664 |
| switch-b1 | host1 | 7.862 | 44.865 | 938 | 664 |
| switch-b1 | inter-pair | 7.862 | 44.865 | 571 | 972 |
| switch-b1 | lo | 7.862 | 44.865 | 1 | 1 |
| switch-b1 | mgmt | 7.862 | 44.865 | 377 | 309 |
| switch-b2 | ether1 | 7.862 | 44.868 | 372 | 326 |
| switch-b2 | ether2 | 7.862 | 44.868 | 215 | 547 |
| switch-b2 | ether3 | 7.862 | 44.868 | 395 | 536 |
| switch-b2 | ether4 | 7.862 | 44.868 | 540 | 391 |
| switch-b2 | host1 | 7.862 | 44.868 | 540 | 391 |
| switch-b2 | inter-pair | 7.862 | 44.868 | 395 | 536 |
| switch-b2 | lo | 7.862 | 44.868 | 1 | 1 |
| switch-b2 | mgmt | 7.862 | 44.868 | 374 | 325 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.873 | 47.873 | 23 | 22 |
| switch-a1 | ether2 | 44.873 | 47.873 | 66 | 11 |
| switch-a1 | ether3 | 44.873 | 47.873 | 118 | 61 |
| switch-a1 | ether4 | 44.873 | 47.873 | 60 | 119 |
| switch-a1 | host2 | 44.873 | 47.873 | 60 | 119 |
| switch-a1 | inter-pair | 44.873 | 47.873 | 118 | 61 |
| switch-a1 | mgmt | 44.873 | 47.873 | 23 | 22 |
| switch-a2 | ether1 | 44.865 | 47.867 | 24 | 20 |
| switch-a2 | ether2 | 44.865 | 47.867 | 11 | 66 |
| switch-a2 | ether3 | 44.865 | 47.867 | 36 | 32 |
| switch-a2 | ether4 | 44.865 | 47.867 | 37 | 32 |
| switch-a2 | host2 | 44.865 | 47.867 | 37 | 32 |
| switch-a2 | inter-pair | 44.865 | 47.867 | 36 | 32 |
| switch-a2 | lo | 44.865 | 47.867 | 1 | 1 |
| switch-a2 | mgmt | 44.865 | 47.867 | 26 | 22 |
| switch-b1 | ether1 | 44.865 | 47.866 | 25 | 21 |
| switch-b1 | ether2 | 44.865 | 47.866 | 64 | 10 |
| switch-b1 | ether3 | 44.865 | 47.866 | 61 | 118 |
| switch-b1 | ether4 | 44.865 | 47.866 | 119 | 60 |
| switch-b1 | host1 | 44.865 | 47.866 | 119 | 60 |
| switch-b1 | inter-pair | 44.865 | 47.866 | 61 | 118 |
| switch-b1 | mgmt | 44.865 | 47.866 | 25 | 21 |
| switch-b2 | ether1 | 44.868 | 47.868 | 24 | 22 |
| switch-b2 | ether2 | 44.868 | 47.868 | 12 | 66 |
| switch-b2 | ether3 | 44.868 | 47.868 | 31 | 37 |
| switch-b2 | ether4 | 44.868 | 47.868 | 35 | 32 |
| switch-b2 | host1 | 44.868 | 47.868 | 35 | 32 |
| switch-b2 | inter-pair | 44.868 | 47.868 | 31 | 37 |
| switch-b2 | mgmt | 44.868 | 47.868 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00137 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00115 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.138 | 3.863 | 80 | 155 |
| host1 | eth2 | -0.138 | 3.863 | 41 | 42 |
| host2 | eth1 | -0.137 | 3.863 | 155 | 79 |
| host2 | eth2 | -0.137 | 3.863 | 41 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.863 | 7.863 | 82 | 160 |
| host1 | eth2 | 3.863 | 7.863 | 43 | 42 |
| host2 | eth1 | 3.863 | 7.864 | 160 | 82 |
| host2 | eth2 | 3.863 | 7.864 | 43 | 42 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.863 | 44.871 | 664 | 937 |
| host1 | eth2 | 7.863 | 44.871 | 392 | 540 |
| host2 | eth1 | 7.864 | 44.871 | 1184 | 532 |
| host2 | eth2 | 7.864 | 44.871 | 510 | 387 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.871 | 47.872 | 59 | 116 |
| host1 | eth2 | 44.871 | 47.872 | 31 | 35 |
| host2 | eth1 | 44.871 | 47.872 | 116 | 58 |
| host2 | eth2 | 44.871 | 47.872 | 31 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 471 frames at one every 100 ms, 26 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 472 frames at one every 100 ms, 26 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.500097 to 49.5501 s, switch-a2 -0.462173 to 49.5789 s, switch-b1 -0.421035 to 49.6333 s, switch-b2 -0.396834 to 49.66 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.059 | test | reboot-a-primary started in lab two-pair |
| -0.529 | state | lab state before the test, try 1: pass |
| -0.500 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.462 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.421 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.397 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.395 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.154 | state | check before the steps: pass |
| -0.154 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.154 | state | All four switches run with spanning tree off. pass |
| -0.154 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.154 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.154 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.140 | state | watching host bonds on host1, host2 |
| -0.140 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.139 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.138 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.138 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:75:03 |
| -0.138 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:75:03 |
| -0.137 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:2c:03 |
| -0.137 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:2c:03 |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.114 | capture | started at host1:eth2 |
| -0.114 | capture | started at host1:via-secondaries |
| -0.114 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch-a1:eth1 |
| -0.063 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b1:eth2 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.431 | quiet window | clean |
| 4.432 | step | Baseline |
| 8.432 | step | Reboot switch-a1 |
| 8.500 | reboot | dispatching the reboot to switch-a1 |
| 8.539 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.539 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.540 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.540 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.543 | reboot | switch-a1 command returned: accepted |
| 8.732 | host2-to-host1 | 133 pings lost at one ping every 100 ms, traffic stopped for 13.728 to 13.937 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 133, host1:eth2 48 of 133, host2:eth1 85 of 133, host2:eth2 48 of 133, switch-b1:eth2 0 of 133, switch-b2:eth2 48 of 133; lost replies seen at host1:eth1 48 of 133, host1:eth2 0 of 133, host2:eth1 0 of 133, host2:eth2 0 of 133, switch-b1:eth2 0 of 133, switch-b2:eth2 0 of 133 |
| 8.733 | host1-via-secondaries-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination; lost requests seen at host1:eth1 0 of 26, host1:eth2 26 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, switch-b1:eth2 0 of 26, switch-b2:eth2 26 of 26 |
| 8.733 | host1-to-host2 | 133 pings lost at one ping every 100 ms, traffic stopped for 13.727 to 13.937 s, request absent at destination; lost requests seen at host1:eth1 133 of 133, host1:eth2 0 of 133, host2:eth1 0 of 133, host2:eth2 0 of 133, switch-b1:eth2 84 of 133, switch-b2:eth2 0 of 133 |
| 8.861 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.861 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.865 | host2 eth1 | eligible yes → no; between 10.865 and 11.931 s |
| 14.848 | switch-a1 log | interface,info lo link up |
| 14.848 | switch-a1 log | interface,info mgmt link up |
| 14.848 | switch-a1 log | interface,info inter-pair link up |
| 14.848 | switch-a1 log | interface,info host2 link up |
| 14.870 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.781 | recovery | full lab state after reboot of switch-a1: fail |
| 19.625 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.867 | host2 eth1 | eligible no → yes; between 21.867 and 22.926 s |
| 22.991 | recovery | full lab state after reboot of switch-a1: fail |
| 23.546 | switch-a1 log | interface,info inter-pair link down |
| 23.546 | switch-a1 log | interface,info inter-pair link up |
| 23.550 | switch-a1 log | interface,info host2 link down |
| 23.551 | switch-a1 log | interface,info host2 link up |
| 23.864 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.871 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.167 | recovery | full lab state after reboot of switch-a1: pass |
| 45.167 | step | Reboot recovery |
| 48.168 | state | MLAG-state sampling stopped |
| 48.168 | state | host-bond sampling stopped |
| 48.169 | steps | last step ended |
| 49.010 | state | check after the steps: pass |
| 49.010 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.010 | state | All four switches run with spanning tree off. pass |
| 49.010 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.010 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.010 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.011 | streams | measurement ended; captures wait for final replies |
| 49.523 | stopped | captures and streams stopped |
| 49.550 | switch-a1 log | script,info networka reboot-a-primary end |
| 49.579 | switch-a2 log | script,info networka reboot-a-primary end |
| 49.633 | switch-b1 log | script,info networka reboot-a-primary end |
| 49.660 | switch-b2 log | script,info networka reboot-a-primary end |
| 49.664 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
