# FAIL — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-b2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208012 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:via-secondaries → host2:bond0 | 5 s | 130 at one ping every 100 ms | 8.528 to 8.73599 s | fail |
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

- Uptime before dispatch was 211 s. The switch reported 6 s at +9.36302 s.
- Full lab state was pass at +17.3909 s, against a 60 s limit.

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
- switch-a1:eth1 · 224 frames (112 from 52:54:00:8c:54:01, 112 from 52:54:00:c5:10:01), most in 10 s: 56, from 5.4077 s (Baseline), most in 1 s: 12 · pass.
- switch-a2:eth1 · 224 frames (112 from 52:54:00:8c:54:01, 112 from 52:54:00:c5:10:01), most in 10 s: 56, from 5.4077 s (Baseline), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 185 frames (91 from 52:54:00:b7:47:01, 94 from 52:54:00:f9:ee:01), most in 10 s: 74, from 23.0362 s (Reboot switch-b2), most in 1 s: 31 · pass.
- switch-b2:eth1 · 185 frames (91 from 52:54:00:b7:47:01, 94 from 52:54:00:f9:ee:01), most in 10 s: 74, from 23.0362 s (Reboot switch-b2), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00026 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00017 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00032 s.
- switch-b2 · 39 samples, 2 unreachable, longest interval 5.00747 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.871 s; first unreachable sample: switch-b2 at 8.872 s; traffic back: host1-to-host2 at 18.399 s, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 16.743 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.130 | 3.870 | 142 | 104 |
| switch-a1 | ether2 | -0.130 | 3.870 | 10 | 10 |
| switch-a1 | ether3 | -0.130 | 3.870 | 64 | 63 |
| switch-a1 | ether4 | -0.130 | 3.870 | 63 | 64 |
| switch-a1 | host2 | -0.130 | 3.870 | 63 | 64 |
| switch-a1 | inter-pair | -0.130 | 3.870 | 64 | 63 |
| switch-a1 | mgmt | -0.130 | 3.870 | 141 | 103 |
| switch-a2 | ether1 | -0.130 | 3.870 | 92 | 74 |
| switch-a2 | ether2 | -0.130 | 3.870 | 15 | 10 |
| switch-a2 | ether3 | -0.130 | 3.870 | 40 | 36 |
| switch-a2 | ether4 | -0.130 | 3.870 | 40 | 36 |
| switch-a2 | host2 | -0.130 | 3.870 | 40 | 36 |
| switch-a2 | inter-pair | -0.130 | 3.870 | 40 | 36 |
| switch-a2 | lo | -0.130 | 3.870 | 1 | 1 |
| switch-a2 | mgmt | -0.130 | 3.870 | 93 | 75 |
| switch-b1 | ether1 | -0.130 | 3.871 | 39 | 36 |
| switch-b1 | ether2 | -0.130 | 3.871 | 10 | 14 |
| switch-b1 | ether3 | -0.130 | 3.871 | 78 | 77 |
| switch-b1 | ether4 | -0.130 | 3.871 | 78 | 78 |
| switch-b1 | host1 | -0.130 | 3.871 | 78 | 78 |
| switch-b1 | inter-pair | -0.130 | 3.871 | 78 | 77 |
| switch-b1 | mgmt | -0.130 | 3.871 | 39 | 36 |
| switch-b2 | ether1 | -0.129 | 3.871 | 71 | 58 |
| switch-b2 | ether2 | -0.129 | 3.871 | 14 | 10 |
| switch-b2 | ether3 | -0.129 | 3.871 | 38 | 42 |
| switch-b2 | ether4 | -0.129 | 3.871 | 41 | 38 |
| switch-b2 | host1 | -0.129 | 3.871 | 41 | 38 |
| switch-b2 | inter-pair | -0.129 | 3.871 | 38 | 42 |
| switch-b2 | mgmt | -0.129 | 3.871 | 70 | 57 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.870 | 7.871 | 31 | 28 |
| switch-a1 | ether2 | 3.870 | 7.871 | 10 | 15 |
| switch-a1 | ether3 | 3.870 | 7.871 | 79 | 80 |
| switch-a1 | ether4 | 3.870 | 7.871 | 80 | 80 |
| switch-a1 | host2 | 3.870 | 7.871 | 80 | 80 |
| switch-a1 | inter-pair | 3.870 | 7.871 | 79 | 80 |
| switch-a1 | mgmt | 3.870 | 7.871 | 31 | 28 |
| switch-a2 | ether1 | 3.870 | 7.870 | 30 | 27 |
| switch-a2 | ether2 | 3.870 | 7.870 | 10 | 10 |
| switch-a2 | ether3 | 3.870 | 7.870 | 43 | 43 |
| switch-a2 | ether4 | 3.870 | 7.870 | 43 | 43 |
| switch-a2 | host2 | 3.870 | 7.870 | 43 | 43 |
| switch-a2 | inter-pair | 3.870 | 7.870 | 43 | 43 |
| switch-a2 | mgmt | 3.870 | 7.870 | 30 | 27 |
| switch-b1 | ether1 | 3.871 | 7.871 | 32 | 28 |
| switch-b1 | ether2 | 3.871 | 7.871 | 10 | 10 |
| switch-b1 | ether3 | 3.871 | 7.871 | 79 | 80 |
| switch-b1 | ether4 | 3.871 | 7.871 | 79 | 79 |
| switch-b1 | host1 | 3.871 | 7.871 | 79 | 79 |
| switch-b1 | inter-pair | 3.871 | 7.871 | 79 | 80 |
| switch-b1 | mgmt | 3.871 | 7.871 | 32 | 28 |
| switch-b2 | ether1 | 3.871 | 7.872 | 32 | 30 |
| switch-b2 | ether2 | 3.871 | 7.872 | 10 | 10 |
| switch-b2 | ether3 | 3.871 | 7.872 | 43 | 43 |
| switch-b2 | ether4 | 3.871 | 7.872 | 43 | 43 |
| switch-b2 | host1 | 3.871 | 7.872 | 43 | 43 |
| switch-b2 | inter-pair | 3.871 | 7.872 | 43 | 43 |
| switch-b2 | mgmt | 3.871 | 7.872 | 32 | 30 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.871 | 40.874 | 334 | 287 |
| switch-a1 | ether2 | 7.871 | 40.874 | 89 | 91 |
| switch-a1 | ether3 | 7.871 | 40.874 | 671 | 774 |
| switch-a1 | ether4 | 7.871 | 40.874 | 778 | 667 |
| switch-a1 | host2 | 7.871 | 40.874 | 778 | 667 |
| switch-a1 | inter-pair | 7.871 | 40.874 | 671 | 774 |
| switch-a1 | lo | 7.871 | 40.874 | 1 | 1 |
| switch-a1 | mgmt | 7.871 | 40.874 | 336 | 287 |
| switch-a2 | ether1 | 7.870 | 40.874 | 330 | 275 |
| switch-a2 | ether2 | 7.870 | 40.874 | 91 | 89 |
| switch-a2 | ether3 | 7.870 | 40.874 | 295 | 222 |
| switch-a2 | ether4 | 7.870 | 40.874 | 228 | 319 |
| switch-a2 | host2 | 7.870 | 40.874 | 228 | 319 |
| switch-a2 | inter-pair | 7.870 | 40.874 | 295 | 222 |
| switch-a2 | lo | 7.870 | 40.874 | 1 | 1 |
| switch-a2 | mgmt | 7.870 | 40.874 | 332 | 275 |
| switch-b1 | ether1 | 7.871 | 40.875 | 335 | 292 |
| switch-b1 | ether2 | 7.871 | 40.875 | 85 | 90 |
| switch-b1 | ether3 | 7.871 | 40.875 | 774 | 671 |
| switch-b1 | ether4 | 7.871 | 40.875 | 690 | 786 |
| switch-b1 | bridge | 7.871 | 40.875 | 4 | 0 |
| switch-b1 | host1 | 7.871 | 40.875 | 690 | 786 |
| switch-b1 | inter-pair | 7.871 | 40.875 | 774 | 671 |
| switch-b1 | lo | 7.871 | 40.875 | 1 | 1 |
| switch-b1 | mgmt | 7.871 | 40.875 | 337 | 292 |
| switch-b2 | ether1 | 7.872 | 40.983 | 369 | 304 |
| switch-b2 | ether2 | 7.872 | 40.983 | 81 | 74 |
| switch-b2 | ether3 | 7.872 | 40.983 | 216 | 265 |
| switch-b2 | ether4 | 7.872 | 40.983 | 226 | 196 |
| switch-b2 | bridge | 7.872 | 40.983 | 4 | 0 |
| switch-b2 | host1 | 7.872 | 40.983 | 226 | 196 |
| switch-b2 | inter-pair | 7.872 | 40.983 | 216 | 265 |
| switch-b2 | lo | 7.872 | 40.983 | 1 | 1 |
| switch-b2 | mgmt | 7.872 | 40.983 | 342 | 284 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.874 | 43.875 | 22 | 19 |
| switch-a1 | ether2 | 40.874 | 43.875 | 13 | 8 |
| switch-a1 | ether3 | 40.874 | 43.875 | 65 | 60 |
| switch-a1 | ether4 | 40.874 | 43.875 | 65 | 60 |
| switch-a1 | host2 | 40.874 | 43.875 | 65 | 60 |
| switch-a1 | inter-pair | 40.874 | 43.875 | 65 | 60 |
| switch-a1 | lo | 40.874 | 43.875 | 1 | 1 |
| switch-a1 | mgmt | 40.874 | 43.875 | 24 | 21 |
| switch-a2 | ether1 | 40.874 | 43.874 | 24 | 23 |
| switch-a2 | ether2 | 40.874 | 43.874 | 8 | 13 |
| switch-a2 | ether3 | 40.874 | 43.874 | 32 | 32 |
| switch-a2 | ether4 | 40.874 | 43.874 | 32 | 32 |
| switch-a2 | host2 | 40.874 | 43.874 | 32 | 32 |
| switch-a2 | inter-pair | 40.874 | 43.874 | 32 | 32 |
| switch-a2 | mgmt | 40.874 | 43.874 | 24 | 23 |
| switch-b1 | ether1 | 40.875 | 43.875 | 23 | 23 |
| switch-b1 | ether2 | 40.875 | 43.875 | 12 | 8 |
| switch-b1 | ether3 | 40.875 | 43.875 | 60 | 65 |
| switch-b1 | ether4 | 40.875 | 43.875 | 64 | 60 |
| switch-b1 | host1 | 40.875 | 43.875 | 64 | 60 |
| switch-b1 | inter-pair | 40.875 | 43.875 | 60 | 65 |
| switch-b1 | mgmt | 40.875 | 43.875 | 23 | 23 |
| switch-b2 | ether1 | 40.983 | 43.983 | 27 | 24 |
| switch-b2 | ether2 | 40.983 | 43.983 | 8 | 12 |
| switch-b2 | ether3 | 40.983 | 43.983 | 32 | 32 |
| switch-b2 | ether4 | 40.983 | 43.983 | 32 | 32 |
| switch-b2 | host1 | 40.983 | 43.983 | 32 | 32 |
| switch-b2 | inter-pair | 40.983 | 43.983 | 32 | 32 |
| switch-b2 | mgmt | 40.983 | 43.983 | 27 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00031 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00114 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.129 | 3.872 | 80 | 80 |
| host1 | eth2 | -0.129 | 3.872 | 42 | 46 |
| host2 | eth1 | -0.128 | 3.873 | 80 | 79 |
| host2 | eth2 | -0.128 | 3.873 | 42 | 47 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.872 | 7.872 | 82 | 82 |
| host1 | eth2 | 3.872 | 7.872 | 43 | 43 |
| host2 | eth1 | 3.873 | 7.874 | 81 | 82 |
| host2 | eth2 | 3.873 | 7.874 | 43 | 43 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.872 | 40.876 | 783 | 688 |
| host1 | eth2 | 7.872 | 40.876 | 231 | 233 |
| host2 | eth1 | 7.874 | 40.878 | 666 | 776 |
| host2 | eth2 | 7.874 | 40.878 | 320 | 228 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.876 | 43.876 | 61 | 64 |
| host1 | eth2 | 40.876 | 43.876 | 32 | 32 |
| host2 | eth1 | 40.878 | 43.878 | 61 | 66 |
| host2 | eth2 | 40.878 | 43.878 | 32 | 31 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.512823 to 45.7797 s, switch-a2 -0.46817 to 45.8176 s, switch-b1 -0.42971 to 45.8551 s, switch-b2 -0.401363 to 45.8859 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.079 | test | reboot-b-secondary started in lab two-pair-strict |
| -0.542 | state | lab state before the test, try 1: pass |
| -0.513 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.468 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.430 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.401 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.398 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.131 | state | check before the steps: pass |
| -0.131 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.131 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.131 | state | All four switches run with spanning tree off. pass |
| -0.131 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.131 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.131 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.131 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.131 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.131 | state | watching host bonds on host1, host2 |
| -0.130 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.130 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.130 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.129 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:47:03 |
| -0.129 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:47:03 |
| -0.128 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8c:54:03 |
| -0.128 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8c:54:03 |
| -0.110 | capture | started at host1:bond0 |
| -0.110 | capture | started at host1:eth1 |
| -0.110 | capture | started at host1:eth2 |
| -0.110 | capture | started at host1:via-secondaries |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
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
| 3.915 | quiet window | clean |
| 3.915 | step | Baseline |
| 7.915 | step | Reboot switch-b2 |
| 8.002 | reboot | dispatching the reboot to switch-b2 |
| 8.038 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.038 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.039 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.039 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.045 | reboot | switch-b2 command returned: accepted |
| 8.215 | host1-via-secondaries-to-host2 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.528 to 8.736 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 56 of 83, host1:eth2 27 of 83, host2:eth1 56 of 83, host2:eth2 0 of 83, switch-a1:eth2 56 of 83, switch-a2:eth2 0 of 83; lost replies seen at host1:eth1 0 of 83, host1:eth2 7 of 83, host2:eth1 0 of 83, host2:eth2 56 of 83, switch-a1:eth2 0 of 83, switch-a2:eth2 29 of 83 |
| 8.871 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.872 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 11.873 | host1 eth2 | eligible yes → no; between 10.872 and 11.938 s |
| 14.873 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:b7:47:03 → 00:00:00:00:00:00; between 13.873 and 14.923 s |
| 14.880 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.874 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:f9:ee:03; between 15.873 and 16.923 s |
| 17.054 | switch-b2 log | interface,info lo link up |
| 17.054 | switch-b2 log | interface,info mgmt link up |
| 17.054 | switch-b2 log | interface,info inter-pair link up |
| 17.054 | switch-b2 log | interface,info host1 link up |
| 18.399 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 0 of 1 |
| 18.407 | host1-via-secondaries-to-host2 | 47 pings lost at one ping every 100 ms, traffic stopped for 4.785 to 4.992 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 46 of 47, host1:eth2 1 of 47, host2:eth1 45 of 47, host2:eth2 0 of 47, switch-a1:eth2 45 of 47, switch-a2:eth2 0 of 47; lost replies seen at host1:eth1 0 of 47, host1:eth2 0 of 47, host2:eth1 0 of 47, host2:eth2 45 of 47, switch-a1:eth2 0 of 47, switch-a2:eth2 45 of 47 |
| 18.848 | recovery | full lab state after reboot of switch-b2: fail |
| 21.785 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.041 | switch-b2 log | interface,info inter-pair link down |
| 23.041 | switch-b2 log | interface,info inter-pair link up |
| 23.045 | switch-b2 log | interface,info host1 link down |
| 23.046 | switch-b2 log | interface,info host1 link up |
| 23.873 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.874 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:f9:ee:03 → 52:54:00:b7:47:03; between 22.874 and 23.939 s |
| 23.981 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.393 | recovery | full lab state after reboot of switch-b2: pass |
| 41.393 | step | Reboot recovery |
| 44.394 | state | MLAG-state sampling stopped |
| 44.394 | state | host-bond sampling stopped |
| 44.394 | steps | last step ended |
| 45.243 | state | check after the steps: pass |
| 45.243 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.243 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.243 | state | All four switches run with spanning tree off. pass |
| 45.243 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.243 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 45.243 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.243 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.243 | streams | measurement ended; captures wait for final replies |
| 45.757 | stopped | captures and streams stopped |
| 45.780 | switch-a1 log | script,info networka reboot-b-secondary end |
| 45.818 | switch-a2 log | script,info networka reboot-b-secondary end |
| 45.855 | switch-b1 log | script,info networka reboot-b-secondary end |
| 45.886 | switch-b2 log | script,info networka reboot-b-secondary end |
| 45.893 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
