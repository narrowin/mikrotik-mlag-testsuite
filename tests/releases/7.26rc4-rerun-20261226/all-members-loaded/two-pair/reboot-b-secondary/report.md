# FAIL — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-b2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:via-secondaries → host2:bond0 | 5 s | 135 at one ping every 100 ms | 13.728 to 13.9397 s | fail |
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

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 209 s. The switch reported 4 s at +7.16025 s.
- Full lab state was pass at +20.7071 s, against a 60 s limit.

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
- switch-a1:eth1 · 234 frames (117 from 52:54:00:5e:2c:01, 117 from 52:54:00:d0:78:01), most in 10 s: 52, from 12.4632 s (Reboot switch-b2), most in 1 s: 12 · pass.
- switch-a2:eth1 · 234 frames (117 from 52:54:00:5e:2c:01, 117 from 52:54:00:d0:78:01), most in 10 s: 52, from 12.4632 s (Reboot switch-b2), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 201 frames (97 from 52:54:00:07:75:01, 104 from 52:54:00:38:e3:01), most in 10 s: 67, from 23.0296 s (Reboot switch-b2), most in 1 s: 31 · pass.
- switch-b2:eth1 · 201 frames (97 from 52:54:00:07:75:01, 104 from 52:54:00:38:e3:01), most in 10 s: 67, from 23.0296 s (Reboot switch-b2), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00044 s.
- switch-a2 · 48 samples, 0 unreachable, longest interval 1.00109 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00058 s.
- switch-b2 · 44 samples, 2 unreachable, longest interval 5.00697 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.868 s; first unreachable sample: switch-b2 at 8.870 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 21.945 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.133 | 3.867 | 48 | 36 |
| switch-a1 | ether2 | -0.133 | 3.867 | 10 | 10 |
| switch-a1 | ether3 | -0.133 | 3.867 | 75 | 75 |
| switch-a1 | ether4 | -0.133 | 3.867 | 75 | 76 |
| switch-a1 | host2 | -0.133 | 3.867 | 75 | 76 |
| switch-a1 | inter-pair | -0.133 | 3.867 | 75 | 75 |
| switch-a1 | mgmt | -0.133 | 3.867 | 48 | 36 |
| switch-a2 | ether1 | -0.133 | 3.868 | 38 | 32 |
| switch-a2 | ether2 | -0.133 | 3.868 | 10 | 10 |
| switch-a2 | ether3 | -0.133 | 3.868 | 39 | 39 |
| switch-a2 | ether4 | -0.133 | 3.868 | 39 | 40 |
| switch-a2 | host2 | -0.133 | 3.868 | 39 | 40 |
| switch-a2 | inter-pair | -0.133 | 3.868 | 39 | 39 |
| switch-a2 | mgmt | -0.133 | 3.868 | 38 | 32 |
| switch-b1 | ether1 | -0.133 | 3.868 | 30 | 28 |
| switch-b1 | ether2 | -0.133 | 3.868 | 10 | 10 |
| switch-b1 | ether3 | -0.133 | 3.868 | 79 | 79 |
| switch-b1 | ether4 | -0.133 | 3.868 | 79 | 79 |
| switch-b1 | host1 | -0.133 | 3.868 | 79 | 79 |
| switch-b1 | inter-pair | -0.133 | 3.868 | 79 | 79 |
| switch-b1 | mgmt | -0.133 | 3.868 | 30 | 28 |
| switch-b2 | ether1 | -0.131 | 3.869 | 66 | 52 |
| switch-b2 | ether2 | -0.131 | 3.869 | 8 | 8 |
| switch-b2 | ether3 | -0.131 | 3.869 | 36 | 37 |
| switch-b2 | ether4 | -0.131 | 3.869 | 36 | 37 |
| switch-b2 | host1 | -0.131 | 3.869 | 36 | 37 |
| switch-b2 | inter-pair | -0.131 | 3.869 | 36 | 37 |
| switch-b2 | mgmt | -0.131 | 3.869 | 65 | 51 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.867 | 7.868 | 28 | 24 |
| switch-a1 | ether2 | 3.867 | 7.868 | 10 | 10 |
| switch-a1 | ether3 | 3.867 | 7.868 | 80 | 80 |
| switch-a1 | ether4 | 3.867 | 7.868 | 80 | 80 |
| switch-a1 | host2 | 3.867 | 7.868 | 80 | 80 |
| switch-a1 | inter-pair | 3.867 | 7.868 | 80 | 80 |
| switch-a1 | mgmt | 3.867 | 7.868 | 28 | 24 |
| switch-a2 | ether1 | 3.868 | 7.868 | 31 | 29 |
| switch-a2 | ether2 | 3.868 | 7.868 | 10 | 10 |
| switch-a2 | ether3 | 3.868 | 7.868 | 43 | 43 |
| switch-a2 | ether4 | 3.868 | 7.868 | 43 | 43 |
| switch-a2 | host2 | 3.868 | 7.868 | 43 | 43 |
| switch-a2 | inter-pair | 3.868 | 7.868 | 43 | 43 |
| switch-a2 | mgmt | 3.868 | 7.868 | 31 | 29 |
| switch-b1 | ether1 | 3.868 | 7.868 | 31 | 30 |
| switch-b1 | ether2 | 3.868 | 7.868 | 8 | 8 |
| switch-b1 | ether3 | 3.868 | 7.868 | 80 | 80 |
| switch-b1 | ether4 | 3.868 | 7.868 | 80 | 80 |
| switch-b1 | host1 | 3.868 | 7.868 | 80 | 80 |
| switch-b1 | inter-pair | 3.868 | 7.868 | 80 | 80 |
| switch-b1 | mgmt | 3.868 | 7.868 | 31 | 30 |
| switch-b2 | ether1 | 3.869 | 7.869 | 30 | 27 |
| switch-b2 | ether2 | 3.869 | 7.869 | 10 | 10 |
| switch-b2 | ether3 | 3.869 | 7.869 | 42 | 42 |
| switch-b2 | ether4 | 3.869 | 7.869 | 42 | 41 |
| switch-b2 | host1 | 3.869 | 7.869 | 42 | 41 |
| switch-b2 | inter-pair | 3.869 | 7.869 | 42 | 42 |
| switch-b2 | mgmt | 3.869 | 7.869 | 30 | 27 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.868 | 43.871 | 366 | 309 |
| switch-a1 | ether2 | 7.868 | 43.871 | 98 | 98 |
| switch-a1 | ether3 | 7.868 | 43.871 | 730 | 852 |
| switch-a1 | ether4 | 7.868 | 43.871 | 855 | 726 |
| switch-a1 | host2 | 7.868 | 43.871 | 855 | 726 |
| switch-a1 | inter-pair | 7.868 | 43.871 | 730 | 852 |
| switch-a1 | lo | 7.868 | 43.871 | 1 | 1 |
| switch-a1 | mgmt | 7.868 | 43.871 | 368 | 309 |
| switch-a2 | ether1 | 7.868 | 43.873 | 366 | 304 |
| switch-a2 | ether2 | 7.868 | 43.873 | 98 | 98 |
| switch-a2 | ether3 | 7.868 | 43.873 | 312 | 255 |
| switch-a2 | ether4 | 7.868 | 43.873 | 253 | 358 |
| switch-a2 | host2 | 7.868 | 43.873 | 253 | 358 |
| switch-a2 | inter-pair | 7.868 | 43.873 | 312 | 255 |
| switch-a2 | lo | 7.868 | 43.873 | 1 | 1 |
| switch-a2 | mgmt | 7.868 | 43.873 | 368 | 304 |
| switch-b1 | ether1 | 7.868 | 43.872 | 368 | 314 |
| switch-b1 | ether2 | 7.868 | 43.872 | 75 | 96 |
| switch-b1 | ether3 | 7.868 | 43.872 | 852 | 730 |
| switch-b1 | ether4 | 7.868 | 43.872 | 749 | 850 |
| switch-b1 | bridge | 7.868 | 43.872 | 4 | 0 |
| switch-b1 | host1 | 7.868 | 43.872 | 749 | 850 |
| switch-b1 | inter-pair | 7.868 | 43.872 | 852 | 730 |
| switch-b1 | lo | 7.868 | 43.872 | 1 | 1 |
| switch-b1 | mgmt | 7.868 | 43.872 | 370 | 313 |
| switch-b2 | ether1 | 7.869 | 43.881 | 411 | 338 |
| switch-b2 | ether2 | 7.869 | 43.881 | 89 | 72 |
| switch-b2 | ether3 | 7.869 | 43.881 | 241 | 295 |
| switch-b2 | ether4 | 7.869 | 43.881 | 231 | 224 |
| switch-b2 | bridge | 7.869 | 43.881 | 10 | 0 |
| switch-b2 | host1 | 7.869 | 43.881 | 231 | 224 |
| switch-b2 | inter-pair | 7.869 | 43.881 | 241 | 295 |
| switch-b2 | lo | 7.869 | 43.881 | 2 | 2 |
| switch-b2 | mgmt | 7.869 | 43.881 | 386 | 320 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.871 | 46.872 | 23 | 21 |
| switch-a1 | ether2 | 43.871 | 46.872 | 6 | 6 |
| switch-a1 | ether3 | 43.871 | 46.872 | 60 | 60 |
| switch-a1 | ether4 | 43.871 | 46.872 | 60 | 61 |
| switch-a1 | host2 | 43.871 | 46.872 | 60 | 61 |
| switch-a1 | inter-pair | 43.871 | 46.872 | 60 | 60 |
| switch-a1 | mgmt | 43.871 | 46.872 | 23 | 21 |
| switch-a2 | ether1 | 43.873 | 46.873 | 22 | 19 |
| switch-a2 | ether2 | 43.873 | 46.873 | 6 | 6 |
| switch-a2 | ether3 | 43.873 | 46.873 | 31 | 32 |
| switch-a2 | ether4 | 43.873 | 46.873 | 31 | 32 |
| switch-a2 | host2 | 43.873 | 46.873 | 31 | 32 |
| switch-a2 | inter-pair | 43.873 | 46.873 | 31 | 32 |
| switch-a2 | mgmt | 43.873 | 46.873 | 22 | 19 |
| switch-b1 | ether1 | 43.872 | 46.872 | 24 | 22 |
| switch-b1 | ether2 | 43.872 | 46.872 | 6 | 6 |
| switch-b1 | ether3 | 43.872 | 46.872 | 61 | 61 |
| switch-b1 | ether4 | 43.872 | 46.872 | 61 | 61 |
| switch-b1 | host1 | 43.872 | 46.872 | 61 | 61 |
| switch-b1 | inter-pair | 43.872 | 46.872 | 61 | 61 |
| switch-b1 | mgmt | 43.872 | 46.872 | 24 | 22 |
| switch-b2 | ether1 | 43.881 | 46.881 | 23 | 23 |
| switch-b2 | ether2 | 43.881 | 46.881 | 6 | 6 |
| switch-b2 | ether3 | 43.881 | 46.881 | 31 | 32 |
| switch-b2 | ether4 | 43.881 | 46.881 | 31 | 32 |
| switch-b2 | host1 | 43.881 | 46.881 | 31 | 32 |
| switch-b2 | inter-pair | 43.881 | 46.881 | 31 | 32 |
| switch-b2 | mgmt | 43.881 | 46.881 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00501 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00231 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.131 | 3.869 | 80 | 80 |
| host1 | eth2 | -0.131 | 3.869 | 42 | 42 |
| host2 | eth1 | -0.132 | 3.869 | 80 | 79 |
| host2 | eth2 | -0.132 | 3.869 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.869 | 7.871 | 81 | 81 |
| host1 | eth2 | 3.869 | 7.871 | 43 | 42 |
| host2 | eth1 | 3.869 | 7.869 | 82 | 82 |
| host2 | eth2 | 3.869 | 7.869 | 43 | 43 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.871 | 43.881 | 850 | 749 |
| host1 | eth2 | 7.871 | 43.881 | 260 | 245 |
| host2 | eth1 | 7.869 | 43.876 | 727 | 855 |
| host2 | eth2 | 7.869 | 43.876 | 359 | 253 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.881 | 46.881 | 61 | 61 |
| host1 | eth2 | 43.881 | 46.881 | 32 | 32 |
| host2 | eth1 | 43.876 | 46.876 | 61 | 61 |
| host2 | eth2 | 43.876 | 46.876 | 31 | 32 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.487098 to 49.1151 s, switch-a2 -0.448442 to 49.1558 s, switch-b1 -0.419547 to 49.1954 s, switch-b2 -0.38301 to 49.2294 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.070 | test | reboot-b-secondary started in lab two-pair |
| -0.524 | state | lab state before the test, try 1: pass |
| -0.487 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.448 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.420 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.383 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.375 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.133 | state | check before the steps: pass |
| -0.133 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.133 | state | All four switches run with spanning tree off. pass |
| -0.133 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.133 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.133 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.133 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.133 | state | watching host bonds on host1, host2 |
| -0.133 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.132 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:2c:03 |
| -0.132 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:2c:03 |
| -0.131 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.131 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:75:03 |
| -0.131 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:75:03 |
| -0.110 | capture | started at host1:bond0 |
| -0.110 | capture | started at host1:eth1 |
| -0.110 | capture | started at host1:eth2 |
| -0.110 | capture | started at host1:via-secondaries |
| -0.110 | capture | started at host2:bond0 |
| -0.110 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at switch-a1:eth1 |
| -0.060 | capture | started at switch-a1:eth2 |
| -0.060 | capture | started at switch-a2:eth1 |
| -0.060 | capture | started at switch-a2:eth2 |
| -0.060 | capture | started at switch-b1:eth1 |
| -0.060 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.900 | quiet window | clean |
| 3.900 | step | Baseline |
| 7.900 | step | Reboot switch-b2 |
| 8.010 | reboot | dispatching the reboot to switch-b2 |
| 8.045 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.045 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.046 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.046 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.053 | reboot | switch-b2 command returned: accepted |
| 8.217 | host1-via-secondaries-to-host2 | 133 pings lost at one ping every 100 ms, traffic stopped for 13.728 to 13.94 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 113 of 133, host1:eth2 20 of 133, host2:eth1 113 of 133, host2:eth2 0 of 133, switch-a1:eth2 113 of 133, switch-a2:eth2 0 of 133; lost replies seen at host1:eth1 0 of 133, host1:eth2 0 of 133, host2:eth1 0 of 133, host2:eth2 113 of 133, switch-a1:eth2 0 of 133, switch-a2:eth2 61 of 133 |
| 8.868 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.870 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.872 | host1 eth2 | eligible yes → no; between 9.871 and 10.926 s |
| 13.872 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:07:75:03 → 52:54:00:38:e3:03; between 12.872 and 13.921 s |
| 14.298 | switch-b2 log | interface,info lo link up |
| 14.298 | switch-b2 log | interface,info mgmt link up |
| 14.298 | switch-b2 log | interface,info inter-pair link up |
| 14.298 | switch-b2 log | interface,info host1 link up |
| 14.877 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.399 | recovery | full lab state after reboot of switch-b2: fail |
| 19.030 | switch-b2 log | bridge,warning "bridge" peer link down |
| 22.563 | recovery | full lab state after reboot of switch-b2: fail |
| 23.048 | switch-b2 log | interface,info inter-pair link down |
| 23.051 | switch-b2 log | interface,info inter-pair link up |
| 23.061 | switch-b2 log | interface,info host1 link down |
| 23.062 | switch-b2 log | interface,info host1 link up |
| 23.089 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-a1:eth2 0 of 2, switch-a2:eth2 0 of 2 |
| 23.870 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.873 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:38:e3:03 → 52:54:00:07:75:03; between 22.873 and 23.939 s |
| 23.877 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.717 | recovery | full lab state after reboot of switch-b2: pass |
| 44.717 | step | Reboot recovery |
| 47.718 | state | MLAG-state sampling stopped |
| 47.718 | state | host-bond sampling stopped |
| 47.718 | steps | last step ended |
| 48.564 | state | check after the steps: pass |
| 48.564 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.564 | state | All four switches run with spanning tree off. pass |
| 48.564 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.564 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.564 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.564 | streams | measurement ended; captures wait for final replies |
| 49.081 | stopped | captures and streams stopped |
| 49.115 | switch-a1 log | script,info networka reboot-b-secondary end |
| 49.156 | switch-a2 log | script,info networka reboot-b-secondary end |
| 49.195 | switch-b1 log | script,info networka reboot-b-secondary end |
| 49.229 | switch-b2 log | script,info networka reboot-b-secondary end |
| 49.232 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
