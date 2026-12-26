# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 134 at one ping every 100 ms | 13.832 to 14.04 s | fail. 1 duplicated ping |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 134 at one ping every 100 ms | 13.832 to 14.04 s | fail |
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

- Uptime before dispatch was 221 s. The switch reported 4 s at +7.11223 s.
- Full lab state was pass at +20.6426 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 236 frames (118 from 52:54:00:5e:2c:01, 118 from 52:54:00:d0:78:01), most in 10 s: 56, from 2.0804 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 236 frames (118 from 52:54:00:5e:2c:01, 118 from 52:54:00:d0:78:01), most in 10 s: 56, from 2.08041 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 204 frames (105 from 52:54:00:07:75:01, 99 from 52:54:00:38:e3:01), most in 10 s: 74, from 23.1213 s (Reboot switch-b1), most in 1 s: 31 · pass.
- switch-b2:eth1 · 204 frames (105 from 52:54:00:07:75:01, 99 from 52:54:00:38:e3:01), most in 10 s: 74, from 23.1213 s (Reboot switch-b1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00027 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00069 s.
- switch-b1 · 44 samples, 2 unreachable, longest interval 5.00762 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00113 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.868 s; first unreachable sample: switch-b1 at 8.867 s; traffic back: host1-to-host2 at 22.143 s, host2-to-host1 at 22.151 s, host1-via-secondaries-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-a2 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.134 | 3.866 | 73 | 62 |
| switch-a1 | ether2 | -0.134 | 3.866 | 14 | 10 |
| switch-a1 | ether3 | -0.134 | 3.866 | 67 | 73 |
| switch-a1 | ether4 | -0.134 | 3.866 | 71 | 68 |
| switch-a1 | host2 | -0.134 | 3.866 | 71 | 68 |
| switch-a1 | inter-pair | -0.134 | 3.866 | 67 | 73 |
| switch-a1 | mgmt | -0.134 | 3.866 | 73 | 62 |
| switch-a2 | ether1 | -0.134 | 3.867 | 62 | 50 |
| switch-a2 | ether2 | -0.134 | 3.867 | 10 | 14 |
| switch-a2 | ether3 | -0.134 | 3.867 | 36 | 36 |
| switch-a2 | ether4 | -0.134 | 3.867 | 36 | 37 |
| switch-a2 | host2 | -0.134 | 3.867 | 36 | 37 |
| switch-a2 | inter-pair | -0.134 | 3.867 | 36 | 36 |
| switch-a2 | mgmt | -0.134 | 3.867 | 62 | 50 |
| switch-b1 | ether1 | -0.134 | 3.867 | 65 | 52 |
| switch-b1 | ether2 | -0.134 | 3.867 | 15 | 10 |
| switch-b1 | ether3 | -0.134 | 3.867 | 75 | 69 |
| switch-b1 | ether4 | -0.134 | 3.867 | 75 | 70 |
| switch-b1 | host1 | -0.134 | 3.867 | 75 | 70 |
| switch-b1 | inter-pair | -0.134 | 3.867 | 75 | 69 |
| switch-b1 | lo | -0.134 | 3.867 | 1 | 1 |
| switch-b1 | mgmt | -0.134 | 3.867 | 67 | 54 |
| switch-b2 | ether1 | -0.133 | 3.868 | 122 | 91 |
| switch-b2 | ether2 | -0.133 | 3.868 | 10 | 15 |
| switch-b2 | ether3 | -0.133 | 3.868 | 33 | 33 |
| switch-b2 | ether4 | -0.133 | 3.868 | 33 | 33 |
| switch-b2 | host1 | -0.133 | 3.868 | 33 | 33 |
| switch-b2 | inter-pair | -0.133 | 3.868 | 33 | 33 |
| switch-b2 | mgmt | -0.133 | 3.868 | 122 | 91 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.866 | 7.867 | 31 | 29 |
| switch-a1 | ether2 | 3.866 | 7.867 | 10 | 14 |
| switch-a1 | ether3 | 3.866 | 7.867 | 80 | 79 |
| switch-a1 | ether4 | 3.866 | 7.867 | 80 | 80 |
| switch-a1 | host2 | 3.866 | 7.867 | 80 | 80 |
| switch-a1 | inter-pair | 3.866 | 7.867 | 80 | 79 |
| switch-a1 | mgmt | 3.866 | 7.867 | 31 | 29 |
| switch-a2 | ether1 | 3.867 | 7.867 | 31 | 29 |
| switch-a2 | ether2 | 3.867 | 7.867 | 14 | 10 |
| switch-a2 | ether3 | 3.867 | 7.867 | 42 | 47 |
| switch-a2 | ether4 | 3.867 | 7.867 | 46 | 42 |
| switch-a2 | host2 | 3.867 | 7.867 | 46 | 42 |
| switch-a2 | inter-pair | 3.867 | 7.867 | 42 | 47 |
| switch-a2 | mgmt | 3.867 | 7.867 | 30 | 28 |
| switch-b1 | ether1 | 3.867 | 7.867 | 29 | 28 |
| switch-b1 | ether2 | 3.867 | 7.867 | 10 | 15 |
| switch-b1 | ether3 | 3.867 | 7.867 | 79 | 80 |
| switch-b1 | ether4 | 3.867 | 7.867 | 79 | 80 |
| switch-b1 | host1 | 3.867 | 7.867 | 79 | 80 |
| switch-b1 | inter-pair | 3.867 | 7.867 | 79 | 80 |
| switch-b1 | mgmt | 3.867 | 7.867 | 29 | 28 |
| switch-b2 | ether1 | 3.868 | 7.868 | 28 | 27 |
| switch-b2 | ether2 | 3.868 | 7.868 | 13 | 8 |
| switch-b2 | ether3 | 3.868 | 7.868 | 47 | 41 |
| switch-b2 | ether4 | 3.868 | 7.868 | 47 | 41 |
| switch-b2 | host1 | 3.868 | 7.868 | 47 | 41 |
| switch-b2 | inter-pair | 3.868 | 7.868 | 47 | 41 |
| switch-b2 | lo | 3.868 | 7.868 | 1 | 1 |
| switch-b2 | mgmt | 3.868 | 7.868 | 30 | 29 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.867 | 43.870 | 372 | 314 |
| switch-a1 | ether2 | 7.867 | 43.870 | 95 | 95 |
| switch-a1 | ether3 | 7.867 | 43.870 | 548 | 469 |
| switch-a1 | ether4 | 7.867 | 43.870 | 467 | 648 |
| switch-a1 | host2 | 7.867 | 43.870 | 467 | 648 |
| switch-a1 | inter-pair | 7.867 | 43.870 | 548 | 469 |
| switch-a1 | lo | 7.867 | 43.870 | 1 | 1 |
| switch-a1 | mgmt | 7.867 | 43.870 | 374 | 314 |
| switch-a2 | ether1 | 7.867 | 43.871 | 361 | 316 |
| switch-a2 | ether2 | 7.867 | 43.871 | 95 | 95 |
| switch-a2 | ether3 | 7.867 | 43.871 | 383 | 437 |
| switch-a2 | ether4 | 7.867 | 43.871 | 440 | 380 |
| switch-a2 | host2 | 7.867 | 43.871 | 440 | 380 |
| switch-a2 | inter-pair | 7.867 | 43.871 | 383 | 437 |
| switch-a2 | lo | 7.867 | 43.871 | 1 | 1 |
| switch-a2 | mgmt | 7.867 | 43.871 | 363 | 316 |
| switch-b1 | ether1 | 7.867 | 43.880 | 406 | 333 |
| switch-b1 | ether2 | 7.867 | 43.880 | 79 | 71 |
| switch-b1 | ether3 | 7.867 | 43.880 | 453 | 504 |
| switch-b1 | ether4 | 7.867 | 43.880 | 450 | 499 |
| switch-b1 | bridge | 7.867 | 43.880 | 10 | 0 |
| switch-b1 | host1 | 7.867 | 43.880 | 450 | 499 |
| switch-b1 | inter-pair | 7.867 | 43.880 | 453 | 504 |
| switch-b1 | lo | 7.867 | 43.880 | 2 | 2 |
| switch-b1 | mgmt | 7.867 | 43.880 | 382 | 316 |
| switch-b2 | ether1 | 7.868 | 43.872 | 369 | 320 |
| switch-b2 | ether2 | 7.868 | 43.872 | 76 | 83 |
| switch-b2 | ether3 | 7.868 | 43.872 | 437 | 385 |
| switch-b2 | ether4 | 7.868 | 43.872 | 388 | 434 |
| switch-b2 | bridge | 7.868 | 43.872 | 4 | 0 |
| switch-b2 | host1 | 7.868 | 43.872 | 388 | 434 |
| switch-b2 | inter-pair | 7.868 | 43.872 | 437 | 385 |
| switch-b2 | lo | 7.868 | 43.872 | 1 | 1 |
| switch-b2 | mgmt | 7.868 | 43.872 | 371 | 320 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.870 | 46.870 | 22 | 16 |
| switch-a1 | ether2 | 43.870 | 46.870 | 10 | 6 |
| switch-a1 | ether3 | 43.870 | 46.870 | 60 | 65 |
| switch-a1 | ether4 | 43.870 | 46.870 | 64 | 59 |
| switch-a1 | host2 | 43.870 | 46.870 | 64 | 59 |
| switch-a1 | inter-pair | 43.870 | 46.870 | 60 | 65 |
| switch-a1 | mgmt | 43.870 | 46.870 | 22 | 16 |
| switch-a2 | ether1 | 43.871 | 46.871 | 23 | 20 |
| switch-a2 | ether2 | 43.871 | 46.871 | 6 | 10 |
| switch-a2 | ether3 | 43.871 | 46.871 | 32 | 32 |
| switch-a2 | ether4 | 43.871 | 46.871 | 32 | 32 |
| switch-a2 | host2 | 43.871 | 46.871 | 32 | 32 |
| switch-a2 | inter-pair | 43.871 | 46.871 | 32 | 32 |
| switch-a2 | mgmt | 43.871 | 46.871 | 23 | 20 |
| switch-b1 | ether1 | 43.880 | 46.880 | 23 | 23 |
| switch-b1 | ether2 | 43.880 | 46.880 | 6 | 6 |
| switch-b1 | ether3 | 43.880 | 46.880 | 58 | 58 |
| switch-b1 | ether4 | 43.880 | 46.880 | 58 | 59 |
| switch-b1 | host1 | 43.880 | 46.880 | 58 | 59 |
| switch-b1 | inter-pair | 43.880 | 46.880 | 58 | 58 |
| switch-b1 | mgmt | 43.880 | 46.880 | 23 | 23 |
| switch-b2 | ether1 | 43.872 | 46.872 | 23 | 21 |
| switch-b2 | ether2 | 43.872 | 46.872 | 8 | 13 |
| switch-b2 | ether3 | 43.872 | 46.872 | 31 | 31 |
| switch-b2 | ether4 | 43.872 | 46.872 | 31 | 31 |
| switch-b2 | host1 | 43.872 | 46.872 | 31 | 31 |
| switch-b2 | inter-pair | 43.872 | 46.872 | 31 | 31 |
| switch-b2 | mgmt | 43.872 | 46.872 | 23 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00446 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00093 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.133 | 3.868 | 79 | 79 |
| host1 | eth2 | -0.133 | 3.868 | 42 | 42 |
| host2 | eth1 | -0.132 | 3.868 | 80 | 80 |
| host2 | eth2 | -0.132 | 3.868 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.868 | 7.868 | 82 | 82 |
| host1 | eth2 | 3.868 | 7.868 | 42 | 48 |
| host2 | eth1 | 3.868 | 7.869 | 82 | 81 |
| host2 | eth2 | 3.868 | 7.869 | 42 | 46 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.868 | 43.880 | 543 | 469 |
| host1 | eth2 | 7.868 | 43.880 | 433 | 387 |
| host2 | eth1 | 7.869 | 43.875 | 645 | 470 |
| host2 | eth2 | 7.869 | 43.875 | 381 | 441 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.880 | 46.880 | 61 | 61 |
| host1 | eth2 | 43.880 | 46.880 | 32 | 32 |
| host2 | eth1 | 43.875 | 46.875 | 61 | 61 |
| host2 | eth2 | 43.875 | 46.875 | 32 | 32 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.502299 to 49.1198 s, switch-a2 -0.456998 to 49.1569 s, switch-b1 -0.424774 to 49.2035 s, switch-b2 -0.391525 to 49.2316 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.059 | test | reboot-b-primary started in lab two-pair |
| -0.527 | state | lab state before the test, try 1: pass |
| -0.502 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.457 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.425 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.392 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.387 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.135 | state | check before the steps: pass |
| -0.135 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.135 | state | All four switches run with spanning tree off. pass |
| -0.135 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.135 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.135 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.134 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.134 | state | watching host bonds on host1, host2 |
| -0.134 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.134 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.134 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:75:03 |
| -0.133 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:75:03 |
| -0.132 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:2c:03 |
| -0.132 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:2c:03 |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:eth1 |
| -0.112 | capture | started at host1:eth2 |
| -0.112 | capture | started at host1:via-secondaries |
| -0.112 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a1:eth2 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.001 | quiet window | clean |
| 4.001 | step | Baseline |
| 8.001 | step | Reboot switch-b1 |
| 8.079 | reboot | dispatching the reboot to switch-b1 |
| 8.120 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.120 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.122 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.122 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.122 | reboot | switch-b1 command returned: accepted |
| 8.311 | host1-to-host2 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.832 to 14.04 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 82 of 134, host1:eth2 52 of 134, host2:eth1 0 of 134, host2:eth2 52 of 134, switch-a1:eth2 0 of 134, switch-a2:eth2 52 of 134; lost replies seen at host1:eth1 0 of 134, host1:eth2 0 of 134, host2:eth1 52 of 134, host2:eth2 0 of 134, switch-a1:eth2 0 of 134, switch-a2:eth2 0 of 134 |
| 8.319 | host2-to-host1 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.832 to 14.04 s, request absent at destination; lost requests seen at host1:eth1 0 of 134, host1:eth2 0 of 134, host2:eth1 134 of 134, host2:eth2 0 of 134, switch-a1:eth2 82 of 134, switch-a2:eth2 0 of 134 |
| 8.867 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.868 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.870 | host1 eth1 | eligible yes → no; between 9.869 and 10.935 s |
| 14.875 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.398 | recovery | full lab state after reboot of switch-b1: fail |
| 19.379 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.565 | recovery | full lab state after reboot of switch-b1: fail |
| 22.873 | host1 eth1 | eligible no → yes; between 21.872 and 22.927 s |
| 23.126 | switch-b1 log | interface,info inter-pair link down |
| 23.126 | switch-b1 log | interface,info inter-pair link up |
| 23.130 | switch-b1 log | interface,info host1 link down |
| 23.131 | switch-b1 log | interface,info host1 link up |
| 23.870 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.876 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.722 | recovery | full lab state after reboot of switch-b1: pass |
| 44.722 | step | Reboot recovery |
| 47.723 | state | MLAG-state sampling stopped |
| 47.723 | state | host-bond sampling stopped |
| 47.723 | steps | last step ended |
| 48.566 | state | check after the steps: pass |
| 48.566 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.566 | state | All four switches run with spanning tree off. pass |
| 48.566 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.566 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.566 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.566 | streams | measurement ended; captures wait for final replies |
| 49.080 | stopped | captures and streams stopped |
| 49.120 | switch-a1 log | script,info networka reboot-b-primary end |
| 49.157 | switch-a2 log | script,info networka reboot-b-primary end |
| 49.203 | switch-b1 log | script,info networka reboot-b-primary end |
| 49.232 | switch-b2 log | script,info networka reboot-b-primary end |
| 49.233 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
