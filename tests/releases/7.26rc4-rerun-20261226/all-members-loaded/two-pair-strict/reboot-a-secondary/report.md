# FAIL — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:via-secondaries → host2:bond0 | 5 s | 130 at one ping every 100 ms | 8.52801 to 8.73604 s | fail |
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

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 254 s. The switch reported 6 s at +9.35495 s.
- Full lab state was pass at +17.3416 s, against a 60 s limit.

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
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 186 frames (91 from 52:54:00:8c:54:01, 95 from 52:54:00:c5:10:01), most in 10 s: 70, from 23.4836 s (Reboot switch-a2), most in 1 s: 31 · pass.
- switch-a2:eth1 · 186 frames (91 from 52:54:00:8c:54:01, 95 from 52:54:00:c5:10:01), most in 10 s: 70, from 23.4836 s (Reboot switch-a2), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 220 frames (110 from 52:54:00:b7:47:01, 110 from 52:54:00:f9:ee:01), most in 10 s: 54, from 14.4355 s (Reboot switch-a2), most in 1 s: 12 · pass.
- switch-b2:eth1 · 220 frames (110 from 52:54:00:b7:47:01, 110 from 52:54:00:f9:ee:01), most in 10 s: 54, from 14.4355 s (Reboot switch-a2), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00025 s.
- switch-a2 · 39 samples, 2 unreachable, longest interval 5.00883 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00131 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.0009 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.868 s; first unreachable sample: switch-a2 at 8.868 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 17.145 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.133 | 3.867 | 117 | 91 |
| switch-a1 | ether2 | -0.133 | 3.867 | 75 | 10 |
| switch-a1 | ether3 | -0.133 | 3.867 | 128 | 66 |
| switch-a1 | ether4 | -0.133 | 3.867 | 66 | 128 |
| switch-a1 | host2 | -0.133 | 3.867 | 66 | 128 |
| switch-a1 | inter-pair | -0.133 | 3.867 | 128 | 66 |
| switch-a1 | mgmt | -0.133 | 3.867 | 117 | 91 |
| switch-a2 | ether1 | -0.133 | 3.867 | 65 | 56 |
| switch-a2 | ether2 | -0.133 | 3.867 | 10 | 83 |
| switch-a2 | ether3 | -0.133 | 3.867 | 39 | 39 |
| switch-a2 | ether4 | -0.133 | 3.867 | 38 | 39 |
| switch-a2 | host2 | -0.133 | 3.867 | 38 | 39 |
| switch-a2 | inter-pair | -0.133 | 3.867 | 39 | 39 |
| switch-a2 | mgmt | -0.133 | 3.867 | 65 | 56 |
| switch-b1 | ether1 | -0.132 | 3.868 | 61 | 48 |
| switch-b1 | ether2 | -0.132 | 3.868 | 78 | 8 |
| switch-b1 | ether3 | -0.132 | 3.868 | 74 | 143 |
| switch-b1 | ether4 | -0.132 | 3.868 | 144 | 74 |
| switch-b1 | host1 | -0.132 | 3.868 | 144 | 74 |
| switch-b1 | inter-pair | -0.132 | 3.868 | 74 | 143 |
| switch-b1 | mgmt | -0.132 | 3.868 | 61 | 48 |
| switch-b2 | ether1 | -0.132 | 3.868 | 66 | 54 |
| switch-b2 | ether2 | -0.132 | 3.868 | 8 | 78 |
| switch-b2 | ether3 | -0.132 | 3.868 | 39 | 39 |
| switch-b2 | ether4 | -0.132 | 3.868 | 39 | 39 |
| switch-b2 | host1 | -0.132 | 3.868 | 39 | 39 |
| switch-b2 | inter-pair | -0.132 | 3.868 | 39 | 39 |
| switch-b2 | mgmt | -0.132 | 3.868 | 66 | 54 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.867 | 7.868 | 31 | 24 |
| switch-a1 | ether2 | 3.867 | 7.868 | 86 | 10 |
| switch-a1 | ether3 | 3.867 | 7.868 | 155 | 79 |
| switch-a1 | ether4 | 3.867 | 7.868 | 79 | 156 |
| switch-a1 | host2 | 3.867 | 7.868 | 79 | 156 |
| switch-a1 | inter-pair | 3.867 | 7.868 | 155 | 79 |
| switch-a1 | mgmt | 3.867 | 7.868 | 31 | 24 |
| switch-a2 | ether1 | 3.867 | 7.867 | 30 | 27 |
| switch-a2 | ether2 | 3.867 | 7.867 | 10 | 88 |
| switch-a2 | ether3 | 3.867 | 7.867 | 42 | 42 |
| switch-a2 | ether4 | 3.867 | 7.867 | 43 | 43 |
| switch-a2 | host2 | 3.867 | 7.867 | 43 | 43 |
| switch-a2 | inter-pair | 3.867 | 7.867 | 42 | 42 |
| switch-a2 | mgmt | 3.867 | 7.867 | 30 | 27 |
| switch-b1 | ether1 | 3.868 | 7.869 | 31 | 29 |
| switch-b1 | ether2 | 3.868 | 7.869 | 88 | 10 |
| switch-b1 | ether3 | 3.868 | 7.869 | 82 | 160 |
| switch-b1 | ether4 | 3.868 | 7.869 | 160 | 82 |
| switch-b1 | host1 | 3.868 | 7.869 | 160 | 82 |
| switch-b1 | inter-pair | 3.868 | 7.869 | 82 | 160 |
| switch-b1 | mgmt | 3.868 | 7.869 | 31 | 29 |
| switch-b2 | ether1 | 3.868 | 7.869 | 31 | 29 |
| switch-b2 | ether2 | 3.868 | 7.869 | 10 | 88 |
| switch-b2 | ether3 | 3.868 | 7.869 | 42 | 42 |
| switch-b2 | ether4 | 3.868 | 7.869 | 42 | 43 |
| switch-b2 | host1 | 3.868 | 7.869 | 42 | 43 |
| switch-b2 | inter-pair | 3.868 | 7.869 | 42 | 42 |
| switch-b2 | mgmt | 3.868 | 7.869 | 31 | 29 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.868 | 40.871 | 328 | 279 |
| switch-a1 | ether2 | 7.868 | 40.871 | 717 | 91 |
| switch-a1 | ether3 | 7.868 | 40.871 | 1304 | 670 |
| switch-a1 | ether4 | 7.868 | 40.871 | 689 | 1315 |
| switch-a1 | bridge | 7.868 | 40.871 | 4 | 0 |
| switch-a1 | host2 | 7.868 | 40.871 | 689 | 1315 |
| switch-a1 | inter-pair | 7.868 | 40.871 | 1304 | 670 |
| switch-a1 | lo | 7.868 | 40.871 | 1 | 1 |
| switch-a1 | mgmt | 7.868 | 40.871 | 329 | 278 |
| switch-a2 | ether1 | 7.867 | 40.969 | 347 | 289 |
| switch-a2 | ether2 | 7.867 | 40.969 | 80 | 518 |
| switch-a2 | ether3 | 7.867 | 40.969 | 238 | 258 |
| switch-a2 | ether4 | 7.867 | 40.969 | 246 | 185 |
| switch-a2 | bridge | 7.867 | 40.969 | 10 | 0 |
| switch-a2 | host2 | 7.867 | 40.969 | 246 | 185 |
| switch-a2 | inter-pair | 7.867 | 40.969 | 238 | 258 |
| switch-a2 | lo | 7.867 | 40.969 | 1 | 1 |
| switch-a2 | mgmt | 7.867 | 40.969 | 320 | 268 |
| switch-b1 | ether1 | 7.869 | 40.874 | 334 | 288 |
| switch-b1 | ether2 | 7.869 | 40.874 | 723 | 125 |
| switch-b1 | ether3 | 7.869 | 40.874 | 669 | 1303 |
| switch-b1 | ether4 | 7.869 | 40.874 | 1307 | 665 |
| switch-b1 | host1 | 7.869 | 40.874 | 1307 | 665 |
| switch-b1 | inter-pair | 7.869 | 40.874 | 669 | 1303 |
| switch-b1 | lo | 7.869 | 40.874 | 1 | 1 |
| switch-b1 | mgmt | 7.869 | 40.874 | 336 | 288 |
| switch-b2 | ether1 | 7.869 | 40.873 | 334 | 285 |
| switch-b2 | ether2 | 7.869 | 40.873 | 125 | 723 |
| switch-b2 | ether3 | 7.869 | 40.873 | 322 | 257 |
| switch-b2 | ether4 | 7.869 | 40.873 | 262 | 349 |
| switch-b2 | host1 | 7.869 | 40.873 | 262 | 349 |
| switch-b2 | inter-pair | 7.869 | 40.873 | 322 | 257 |
| switch-b2 | lo | 7.869 | 40.873 | 1 | 1 |
| switch-b2 | mgmt | 7.869 | 40.873 | 336 | 284 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.871 | 43.872 | 23 | 20 |
| switch-a1 | ether2 | 40.871 | 43.872 | 68 | 6 |
| switch-a1 | ether3 | 40.871 | 43.872 | 118 | 65 |
| switch-a1 | ether4 | 40.871 | 43.872 | 64 | 118 |
| switch-a1 | host2 | 40.871 | 43.872 | 64 | 118 |
| switch-a1 | inter-pair | 40.871 | 43.872 | 118 | 65 |
| switch-a1 | mgmt | 40.871 | 43.872 | 23 | 20 |
| switch-a2 | ether1 | 40.969 | 43.969 | 26 | 23 |
| switch-a2 | ether2 | 40.969 | 43.969 | 6 | 68 |
| switch-a2 | ether3 | 40.969 | 43.969 | 32 | 32 |
| switch-a2 | ether4 | 40.969 | 43.969 | 32 | 32 |
| switch-a2 | host2 | 40.969 | 43.969 | 32 | 32 |
| switch-a2 | inter-pair | 40.969 | 43.969 | 32 | 32 |
| switch-a2 | mgmt | 40.969 | 43.969 | 26 | 23 |
| switch-b1 | ether1 | 40.874 | 43.875 | 24 | 21 |
| switch-b1 | ether2 | 40.874 | 43.875 | 69 | 6 |
| switch-b1 | ether3 | 40.874 | 43.875 | 65 | 119 |
| switch-b1 | ether4 | 40.874 | 43.875 | 123 | 61 |
| switch-b1 | host1 | 40.874 | 43.875 | 123 | 61 |
| switch-b1 | inter-pair | 40.874 | 43.875 | 65 | 119 |
| switch-b1 | lo | 40.874 | 43.875 | 1 | 1 |
| switch-b1 | mgmt | 40.874 | 43.875 | 26 | 23 |
| switch-b2 | ether1 | 40.873 | 43.873 | 24 | 24 |
| switch-b2 | ether2 | 40.873 | 43.873 | 6 | 69 |
| switch-b2 | ether3 | 40.873 | 43.873 | 32 | 32 |
| switch-b2 | ether4 | 40.873 | 43.873 | 32 | 32 |
| switch-b2 | host1 | 40.873 | 43.873 | 32 | 32 |
| switch-b2 | inter-pair | 40.873 | 43.873 | 32 | 32 |
| switch-b2 | mgmt | 40.873 | 43.873 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00029 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00196 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.133 | 3.868 | 80 | 155 |
| host1 | eth2 | -0.133 | 3.868 | 42 | 42 |
| host2 | eth1 | -0.132 | 3.870 | 155 | 79 |
| host2 | eth2 | -0.132 | 3.870 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.868 | 7.868 | 82 | 160 |
| host1 | eth2 | 3.868 | 7.868 | 42 | 43 |
| host2 | eth1 | 3.870 | 7.870 | 160 | 82 |
| host2 | eth2 | 3.870 | 7.870 | 43 | 43 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.868 | 40.872 | 666 | 1307 |
| host1 | eth2 | 7.868 | 40.872 | 349 | 262 |
| host2 | eth1 | 7.870 | 40.875 | 1315 | 688 |
| host2 | eth2 | 7.870 | 40.875 | 204 | 266 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.872 | 43.872 | 61 | 124 |
| host1 | eth2 | 40.872 | 43.872 | 32 | 31 |
| host2 | eth1 | 40.875 | 43.875 | 119 | 65 |
| host2 | eth2 | 40.875 | 43.875 | 32 | 31 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 438 frames at one every 100 ms, 16 returned to the sender, 41 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 439 frames at one every 100 ms, 16 returned to the sender, 42 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.521474 to 46.175 s, switch-a2 -0.477235 to 46.2089 s, switch-b1 -0.444844 to 46.2375 s, switch-b2 -0.4145 to 46.2629 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.101 | test | reboot-a-secondary started in lab two-pair-strict |
| -0.557 | state | lab state before the test, try 1: pass |
| -0.521 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.477 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.445 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.414 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.410 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.144 | state | check before the steps: pass |
| -0.144 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.144 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.144 | state | All four switches run with spanning tree off. pass |
| -0.144 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.144 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.144 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.144 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.134 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.134 | state | watching host bonds on host1, host2 |
| -0.133 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:47:03 |
| -0.133 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:47:03 |
| -0.132 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.132 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.132 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8c:54:03 |
| -0.132 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8c:54:03 |
| -0.111 | capture | started at host1:bond0 |
| -0.111 | capture | started at host1:eth1 |
| -0.111 | capture | started at host1:eth2 |
| -0.111 | capture | started at host1:via-secondaries |
| -0.111 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.060 | capture | started at switch-b1:eth1 |
| -0.060 | capture | started at switch-b1:eth2 |
| -0.060 | capture | started at switch-b2:eth1 |
| -0.060 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.357 | quiet window | clean |
| 4.357 | step | Baseline |
| 8.357 | step | Reboot switch-a2 |
| 8.446 | reboot | dispatching the reboot to switch-a2 |
| 8.479 | reboot | switch-a2 command returned: accepted |
| 8.479 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.479 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.481 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.481 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.617 | host1-via-secondaries-to-host2 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.528 to 8.736 s, request absent at destination; lost requests seen at host1:eth1 0 of 83, host1:eth2 83 of 83, host2:eth1 0 of 83, host2:eth2 7 of 83, switch-b1:eth2 0 of 83, switch-b2:eth2 52 of 83 |
| 8.868 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.868 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 11.872 | host2 eth2 | eligible yes → no; between 10.872 and 11.922 s |
| 14.873 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:8c:54:03 → 00:00:00:00:00:00; between 13.872 and 14.920 s |
| 14.877 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.873 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:c5:10:03; between 15.872 and 16.938 s |
| 17.439 | switch-a2 log | interface,info lo link up |
| 17.439 | switch-a2 log | interface,info mgmt link up |
| 17.439 | switch-a2 log | interface,info inter-pair link up |
| 17.439 | switch-a2 log | interface,info host2 link up |
| 18.801 | host1-via-secondaries-to-host2 | 47 pings lost at one ping every 100 ms, traffic stopped for 4.784 to 4.991 s, request absent at destination; lost requests seen at host1:eth1 0 of 47, host1:eth2 47 of 47, host2:eth1 0 of 47, host2:eth2 0 of 47, switch-b1:eth2 0 of 47, switch-b2:eth2 47 of 47 |
| 19.349 | recovery | full lab state after reboot of switch-a2: fail |
| 22.211 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.489 | switch-a2 log | interface,info inter-pair link down |
| 23.489 | switch-a2 log | interface,info inter-pair link up |
| 23.493 | switch-a2 log | interface,info host2 link down |
| 23.494 | switch-a2 log | interface,info host2 link up |
| 23.870 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.874 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:c5:10:03 → 52:54:00:8c:54:03; between 22.873 and 23.938 s |
| 23.967 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.787 | recovery | full lab state after reboot of switch-a2: pass |
| 41.788 | step | Reboot recovery |
| 44.789 | state | MLAG-state sampling stopped |
| 44.789 | state | host-bond sampling stopped |
| 44.789 | steps | last step ended |
| 45.636 | state | check after the steps: pass |
| 45.636 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.636 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.636 | state | All four switches run with spanning tree off. pass |
| 45.636 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.636 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 45.636 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.636 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.636 | streams | measurement ended; captures wait for final replies |
| 46.154 | stopped | captures and streams stopped |
| 46.175 | switch-a1 log | script,info networka reboot-a-secondary end |
| 46.209 | switch-a2 log | script,info networka reboot-a-secondary end |
| 46.238 | switch-b1 log | script,info networka reboot-a-secondary end |
| 46.263 | switch-b2 log | script,info networka reboot-a-secondary end |
| 46.265 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
