# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:via-secondaries → host2:bond0 | 5 s | 75 at one ping every 100 ms | 4.57701 to 4.78402 s | pass |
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

- Uptime before dispatch was 223 s. The switch reported 6 s at +9.19097 s.
- Full lab state was pass at +17.2365 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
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
- switch-a1:eth1 · 218 frames (109 from 52:54:00:70:25:01, 109 from 52:54:00:b7:af:01), most in 10 s: 56, from 2.01194 s (quiet window), most in 1 s: 14 · pass.
- switch-a2:eth1 · 218 frames (109 from 52:54:00:70:25:01, 109 from 52:54:00:b7:af:01), most in 10 s: 56, from 2.01195 s (quiet window), most in 1 s: 14 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 187 frames (91 from 52:54:00:5b:77:01, 96 from 52:54:00:6b:3b:01), most in 10 s: 76, from 23.1182 s (Reboot switch-b2), most in 1 s: 33 · pass.
- switch-b2:eth1 · 187 frames (91 from 52:54:00:5b:77:01, 96 from 52:54:00:6b:3b:01), most in 10 s: 76, from 23.1182 s (Reboot switch-b2), most in 1 s: 33 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00025 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00022 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00231 s.
- switch-b2 · 40 samples, 2 unreachable, longest interval 5.00653 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.858 s; first unreachable sample: switch-b2 at 8.859 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 23.299 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.144 | 3.857 | 148 | 111 |
| switch-a1 | ether2 | -0.144 | 3.857 | 15 | 14 |
| switch-a1 | ether3 | -0.144 | 3.857 | 65 | 60 |
| switch-a1 | ether4 | -0.144 | 3.857 | 65 | 60 |
| switch-a1 | host2 | -0.144 | 3.857 | 65 | 60 |
| switch-a1 | inter-pair | -0.144 | 3.857 | 65 | 60 |
| switch-a1 | lo | -0.144 | 3.857 | 1 | 1 |
| switch-a1 | mgmt | -0.144 | 3.857 | 150 | 113 |
| switch-a2 | ether1 | -0.144 | 3.856 | 86 | 70 |
| switch-a2 | ether2 | -0.144 | 3.856 | 14 | 16 |
| switch-a2 | ether3 | -0.144 | 3.856 | 35 | 41 |
| switch-a2 | ether4 | -0.144 | 3.856 | 39 | 35 |
| switch-a2 | host2 | -0.144 | 3.856 | 39 | 35 |
| switch-a2 | inter-pair | -0.144 | 3.856 | 35 | 41 |
| switch-a2 | mgmt | -0.144 | 3.856 | 86 | 70 |
| switch-b1 | ether1 | -0.143 | 3.857 | 150 | 103 |
| switch-b1 | ether2 | -0.143 | 3.857 | 14 | 15 |
| switch-b1 | ether3 | -0.143 | 3.857 | 63 | 69 |
| switch-b1 | ether4 | -0.143 | 3.857 | 67 | 63 |
| switch-b1 | host1 | -0.143 | 3.857 | 67 | 63 |
| switch-b1 | inter-pair | -0.143 | 3.857 | 63 | 69 |
| switch-b1 | mgmt | -0.143 | 3.857 | 150 | 103 |
| switch-b2 | ether1 | -0.143 | 3.858 | 33 | 29 |
| switch-b2 | ether2 | -0.143 | 3.858 | 10 | 15 |
| switch-b2 | ether3 | -0.143 | 3.858 | 41 | 41 |
| switch-b2 | ether4 | -0.143 | 3.858 | 40 | 41 |
| switch-b2 | host1 | -0.143 | 3.858 | 40 | 41 |
| switch-b2 | inter-pair | -0.143 | 3.858 | 41 | 41 |
| switch-b2 | mgmt | -0.143 | 3.858 | 33 | 29 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.857 | 7.857 | 31 | 29 |
| switch-a1 | ether2 | 3.857 | 7.857 | 9 | 8 |
| switch-a1 | ether3 | 3.857 | 7.857 | 81 | 83 |
| switch-a1 | ether4 | 3.857 | 7.857 | 82 | 82 |
| switch-a1 | host2 | 3.857 | 7.857 | 82 | 82 |
| switch-a1 | inter-pair | 3.857 | 7.857 | 81 | 83 |
| switch-a1 | mgmt | 3.857 | 7.857 | 30 | 28 |
| switch-a2 | ether1 | 3.856 | 7.857 | 32 | 29 |
| switch-a2 | ether2 | 3.856 | 7.857 | 10 | 10 |
| switch-a2 | ether3 | 3.856 | 7.857 | 43 | 43 |
| switch-a2 | ether4 | 3.856 | 7.857 | 43 | 43 |
| switch-a2 | host2 | 3.856 | 7.857 | 43 | 43 |
| switch-a2 | inter-pair | 3.856 | 7.857 | 43 | 43 |
| switch-a2 | mgmt | 3.856 | 7.857 | 32 | 29 |
| switch-b1 | ether1 | 3.857 | 7.858 | 33 | 30 |
| switch-b1 | ether2 | 3.857 | 7.858 | 11 | 10 |
| switch-b1 | ether3 | 3.857 | 7.858 | 83 | 81 |
| switch-b1 | ether4 | 3.857 | 7.858 | 82 | 83 |
| switch-b1 | host1 | 3.857 | 7.858 | 82 | 83 |
| switch-b1 | inter-pair | 3.857 | 7.858 | 83 | 81 |
| switch-b1 | mgmt | 3.857 | 7.858 | 33 | 30 |
| switch-b2 | ether1 | 3.858 | 7.858 | 30 | 28 |
| switch-b2 | ether2 | 3.858 | 7.858 | 10 | 10 |
| switch-b2 | ether3 | 3.858 | 7.858 | 42 | 43 |
| switch-b2 | ether4 | 3.858 | 7.858 | 43 | 43 |
| switch-b2 | host1 | 3.858 | 7.858 | 43 | 43 |
| switch-b2 | inter-pair | 3.858 | 7.858 | 42 | 43 |
| switch-b2 | mgmt | 3.858 | 7.858 | 30 | 28 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.857 | 40.860 | 336 | 281 |
| switch-a1 | ether2 | 7.857 | 40.860 | 88 | 158 |
| switch-a1 | ether3 | 7.857 | 40.860 | 739 | 792 |
| switch-a1 | ether4 | 7.857 | 40.860 | 796 | 666 |
| switch-a1 | host2 | 7.857 | 40.860 | 796 | 666 |
| switch-a1 | inter-pair | 7.857 | 40.860 | 739 | 792 |
| switch-a1 | lo | 7.857 | 40.860 | 1 | 1 |
| switch-a1 | mgmt | 7.857 | 40.860 | 338 | 281 |
| switch-a2 | ether1 | 7.857 | 40.860 | 333 | 284 |
| switch-a2 | ether2 | 7.857 | 40.860 | 156 | 87 |
| switch-a2 | ether3 | 7.857 | 40.860 | 260 | 206 |
| switch-a2 | ether4 | 7.857 | 40.860 | 211 | 327 |
| switch-a2 | host2 | 7.857 | 40.860 | 211 | 327 |
| switch-a2 | inter-pair | 7.857 | 40.860 | 260 | 206 |
| switch-a2 | lo | 7.857 | 40.860 | 1 | 1 |
| switch-a2 | mgmt | 7.857 | 40.860 | 335 | 284 |
| switch-b1 | ether1 | 7.858 | 40.865 | 339 | 297 |
| switch-b1 | ether2 | 7.858 | 40.865 | 63 | 72 |
| switch-b1 | ether3 | 7.858 | 40.865 | 793 | 739 |
| switch-b1 | ether4 | 7.858 | 40.865 | 743 | 790 |
| switch-b1 | bridge | 7.858 | 40.865 | 4 | 0 |
| switch-b1 | host1 | 7.858 | 40.865 | 743 | 790 |
| switch-b1 | inter-pair | 7.858 | 40.865 | 793 | 739 |
| switch-b1 | lo | 7.858 | 40.865 | 1 | 1 |
| switch-b1 | mgmt | 7.858 | 40.865 | 341 | 297 |
| switch-b2 | ether1 | 7.858 | 41.105 | 381 | 317 |
| switch-b2 | ether2 | 7.858 | 41.105 | 65 | 60 |
| switch-b2 | ether3 | 7.858 | 41.105 | 200 | 243 |
| switch-b2 | ether4 | 7.858 | 41.105 | 205 | 197 |
| switch-b2 | bridge | 7.858 | 41.105 | 8 | 0 |
| switch-b2 | host1 | 7.858 | 41.105 | 205 | 197 |
| switch-b2 | inter-pair | 7.858 | 41.105 | 200 | 243 |
| switch-b2 | lo | 7.858 | 41.105 | 1 | 1 |
| switch-b2 | mgmt | 7.858 | 41.105 | 351 | 295 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.860 | 43.861 | 23 | 18 |
| switch-a1 | ether2 | 40.860 | 43.861 | 9 | 8 |
| switch-a1 | ether3 | 40.860 | 43.861 | 61 | 61 |
| switch-a1 | ether4 | 40.860 | 43.861 | 62 | 61 |
| switch-a1 | host2 | 40.860 | 43.861 | 62 | 61 |
| switch-a1 | inter-pair | 40.860 | 43.861 | 61 | 61 |
| switch-a1 | mgmt | 40.860 | 43.861 | 23 | 18 |
| switch-a2 | ether1 | 40.860 | 43.861 | 23 | 21 |
| switch-a2 | ether2 | 40.860 | 43.861 | 8 | 8 |
| switch-a2 | ether3 | 40.860 | 43.861 | 32 | 32 |
| switch-a2 | ether4 | 40.860 | 43.861 | 32 | 32 |
| switch-a2 | host2 | 40.860 | 43.861 | 32 | 32 |
| switch-a2 | inter-pair | 40.860 | 43.861 | 32 | 32 |
| switch-a2 | mgmt | 40.860 | 43.861 | 23 | 21 |
| switch-b1 | ether1 | 40.865 | 43.865 | 24 | 22 |
| switch-b1 | ether2 | 40.865 | 43.865 | 6 | 6 |
| switch-b1 | ether3 | 40.865 | 43.865 | 60 | 61 |
| switch-b1 | ether4 | 40.865 | 43.865 | 60 | 61 |
| switch-b1 | host1 | 40.865 | 43.865 | 60 | 61 |
| switch-b1 | inter-pair | 40.865 | 43.865 | 60 | 61 |
| switch-b1 | mgmt | 40.865 | 43.865 | 24 | 22 |
| switch-b2 | ether1 | 41.105 | 44.105 | 25 | 24 |
| switch-b2 | ether2 | 41.105 | 44.105 | 7 | 7 |
| switch-b2 | ether3 | 41.105 | 44.105 | 32 | 31 |
| switch-b2 | ether4 | 41.105 | 44.105 | 32 | 32 |
| switch-b2 | host1 | 41.105 | 44.105 | 32 | 32 |
| switch-b2 | inter-pair | 41.105 | 44.105 | 32 | 31 |
| switch-b2 | mgmt | 41.105 | 44.105 | 25 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.0012 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00208 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.142 | 3.859 | 81 | 84 |
| host1 | eth2 | -0.142 | 3.859 | 42 | 41 |
| host2 | eth1 | -0.142 | 3.861 | 80 | 86 |
| host2 | eth2 | -0.142 | 3.861 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.859 | 7.860 | 82 | 82 |
| host1 | eth2 | 3.859 | 7.860 | 43 | 43 |
| host2 | eth1 | 3.861 | 7.862 | 82 | 81 |
| host2 | eth2 | 3.861 | 7.862 | 42 | 42 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.860 | 40.868 | 790 | 743 |
| host1 | eth2 | 7.860 | 40.868 | 225 | 211 |
| host2 | eth1 | 7.862 | 40.867 | 666 | 797 |
| host2 | eth2 | 7.862 | 40.867 | 328 | 212 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.868 | 43.868 | 61 | 60 |
| host1 | eth2 | 40.868 | 43.868 | 32 | 32 |
| host2 | eth1 | 40.867 | 43.867 | 61 | 61 |
| host2 | eth2 | 40.867 | 43.867 | 31 | 31 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.511731 to 45.7337 s, switch-a2 -0.464189 to 45.7654 s, switch-b1 -0.438657 to 45.7916 s, switch-b2 -0.40618 to 45.8308 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.141 | test | reboot-b-secondary started in lab two-pair-strict-min-links-1 |
| -0.546 | state | lab state before the test, try 1: pass |
| -0.512 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.464 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.439 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.406 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.404 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.145 | state | check before the steps: pass |
| -0.145 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.145 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.145 | state | All four switches run with spanning tree off. pass |
| -0.145 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.145 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.145 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.145 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.144 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.144 | state | watching host bonds on host1, host2 |
| -0.144 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.144 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.143 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.143 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.142 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:77:03 |
| -0.142 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:77:03 |
| -0.142 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:25:03 |
| -0.142 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:25:03 |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:eth1 |
| -0.112 | capture | started at host1:eth2 |
| -0.112 | capture | started at host1:via-secondaries |
| -0.112 | capture | started at host2:bond0 |
| -0.112 | capture | started at host2:eth1 |
| -0.112 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a1:eth2 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.983 | quiet window | clean |
| 3.983 | step | Baseline |
| 7.983 | step | Reboot switch-b2 |
| 8.080 | reboot | dispatching the reboot to switch-b2 |
| 8.114 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.114 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.114 | reboot | switch-b2 command returned: accepted |
| 8.116 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.116 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.322 | host1-via-secondaries-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.227 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 9 of 30, host1:eth2 21 of 30, host2:eth1 9 of 30, host2:eth2 0 of 30, switch-a1:eth2 9 of 30, switch-a2:eth2 0 of 30; lost replies seen at host1:eth1 0 of 30, host1:eth2 0 of 30, host2:eth1 0 of 30, host2:eth2 9 of 30, switch-a1:eth2 0 of 30, switch-a2:eth2 9 of 30 |
| 8.858 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.859 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 10.861 | host1 eth2 | eligible yes → no; between 9.861 and 10.916 s |
| 11.340 | switch-a2 log | interface,info inter-pair link down |
| 13.862 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:5b:77:03 → 00:00:00:00:00:00; between 12.861 and 13.927 s |
| 14.865 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.862 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:6b:3b:03; between 15.861 and 16.917 s |
| 18.710 | switch-a2 log | interface,info inter-pair link up |
| 18.722 | host1-via-secondaries-to-host2 | 45 pings lost at one ping every 100 ms, traffic stopped for 4.577 to 4.784 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 44 of 45, host1:eth2 1 of 45, host2:eth1 44 of 45, host2:eth2 0 of 45, switch-a1:eth2 44 of 45, switch-a2:eth2 0 of 45; lost replies seen at host1:eth1 0 of 45, host1:eth2 0 of 45, host2:eth1 0 of 45, host2:eth2 44 of 45, switch-a1:eth2 0 of 45, switch-a2:eth2 44 of 45 |
| 18.761 | recovery | full lab state after reboot of switch-b2: fail |
| 21.128 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.123 | switch-b2 log | interface,info inter-pair link up |
| 23.129 | switch-b2 log | interface,info host1 link down |
| 23.131 | switch-b2 log | interface,info host1 link up |
| 23.862 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.863 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:6b:3b:03 → 52:54:00:5b:77:03; between 22.862 and 23.928 s |
| 24.103 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.317 | recovery | full lab state after reboot of switch-b2: pass |
| 41.317 | step | Reboot recovery |
| 44.318 | state | MLAG-state sampling stopped |
| 44.318 | state | host-bond sampling stopped |
| 44.319 | steps | last step ended |
| 45.192 | state | check after the steps: pass |
| 45.192 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.192 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.192 | state | All four switches run with spanning tree off. pass |
| 45.192 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.192 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 45.192 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.192 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.192 | streams | measurement ended; captures wait for final replies |
| 45.703 | stopped | captures and streams stopped |
| 45.734 | switch-a1 log | script,info networka reboot-b-secondary end |
| 45.765 | switch-a2 log | script,info networka reboot-b-secondary end |
| 45.792 | switch-b1 log | script,info networka reboot-b-secondary end |
| 45.831 | switch-b2 log | script,info networka reboot-b-secondary end |
| 45.839 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
