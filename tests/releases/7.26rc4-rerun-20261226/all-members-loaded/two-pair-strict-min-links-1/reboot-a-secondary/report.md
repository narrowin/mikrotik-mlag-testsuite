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
| Reboot switch-a2 | host1:via-secondaries → host2:bond0 | 5 s | 76 at one ping every 100 ms | 5.20004 to 5.40802 s | fail |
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

- Uptime before dispatch was 260 s. The switch reported 6 s at +9.38132 s.
- Full lab state was pass at +17.383 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 185 frames (90 from 52:54:00:70:25:01, 95 from 52:54:00:b7:af:01), most in 10 s: 73, from 23.6549 s (Reboot switch-a2), most in 1 s: 34 · pass.
- switch-a2:eth1 · 185 frames (90 from 52:54:00:70:25:01, 95 from 52:54:00:b7:af:01), most in 10 s: 73, from 23.6549 s (Reboot switch-a2), most in 1 s: 34 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 230 frames (115 from 52:54:00:5b:77:01, 115 from 52:54:00:6b:3b:01), most in 10 s: 58, from 6.13419 s (Baseline), most in 1 s: 14 · pass.
- switch-b2:eth1 · 230 frames (115 from 52:54:00:5b:77:01, 115 from 52:54:00:6b:3b:01), most in 10 s: 58, from 6.1342 s (Baseline), most in 1 s: 14 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 0 unreachable, longest interval 1.00014 s.
- switch-a2 · 39 samples, 2 unreachable, longest interval 5.00797 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00041 s.
- switch-b2 · 46 samples, 0 unreachable, longest interval 1.0005 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.857 s; first unreachable sample: switch-a2 at 8.858 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 23.834 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.144 | 3.857 | 63 | 51 |
| switch-a1 | ether2 | -0.144 | 3.857 | 77 | 9 |
| switch-a1 | ether3 | -0.144 | 3.857 | 141 | 72 |
| switch-a1 | ether4 | -0.144 | 3.857 | 73 | 141 |
| switch-a1 | host2 | -0.144 | 3.857 | 73 | 141 |
| switch-a1 | inter-pair | -0.144 | 3.857 | 141 | 72 |
| switch-a1 | mgmt | -0.144 | 3.857 | 63 | 51 |
| switch-a2 | ether1 | -0.143 | 3.857 | 67 | 55 |
| switch-a2 | ether2 | -0.143 | 3.857 | 9 | 77 |
| switch-a2 | ether3 | -0.143 | 3.857 | 37 | 37 |
| switch-a2 | ether4 | -0.143 | 3.857 | 37 | 38 |
| switch-a2 | host2 | -0.143 | 3.857 | 37 | 38 |
| switch-a2 | inter-pair | -0.143 | 3.857 | 37 | 37 |
| switch-a2 | mgmt | -0.143 | 3.857 | 67 | 55 |
| switch-b1 | ether1 | -0.143 | 3.858 | 68 | 53 |
| switch-b1 | ether2 | -0.143 | 3.858 | 77 | 9 |
| switch-b1 | ether3 | -0.143 | 3.858 | 71 | 140 |
| switch-b1 | ether4 | -0.143 | 3.858 | 140 | 72 |
| switch-b1 | host1 | -0.143 | 3.858 | 140 | 72 |
| switch-b1 | inter-pair | -0.143 | 3.858 | 71 | 140 |
| switch-b1 | mgmt | -0.143 | 3.858 | 68 | 53 |
| switch-b2 | ether1 | -0.142 | 3.859 | 71 | 57 |
| switch-b2 | ether2 | -0.142 | 3.859 | 9 | 77 |
| switch-b2 | ether3 | -0.142 | 3.859 | 37 | 37 |
| switch-b2 | ether4 | -0.142 | 3.859 | 37 | 38 |
| switch-b2 | host1 | -0.142 | 3.859 | 37 | 38 |
| switch-b2 | inter-pair | -0.142 | 3.859 | 37 | 37 |
| switch-b2 | mgmt | -0.142 | 3.859 | 71 | 57 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.857 | 7.857 | 31 | 28 |
| switch-a1 | ether2 | 3.857 | 7.857 | 92 | 10 |
| switch-a1 | ether3 | 3.857 | 7.857 | 158 | 86 |
| switch-a1 | ether4 | 3.857 | 7.857 | 84 | 158 |
| switch-a1 | host2 | 3.857 | 7.857 | 84 | 158 |
| switch-a1 | inter-pair | 3.857 | 7.857 | 158 | 86 |
| switch-a1 | mgmt | 3.857 | 7.857 | 31 | 28 |
| switch-a2 | ether1 | 3.857 | 7.858 | 31 | 30 |
| switch-a2 | ether2 | 3.857 | 7.858 | 10 | 90 |
| switch-a2 | ether3 | 3.857 | 7.858 | 43 | 43 |
| switch-a2 | ether4 | 3.857 | 7.858 | 43 | 43 |
| switch-a2 | host2 | 3.857 | 7.858 | 43 | 43 |
| switch-a2 | inter-pair | 3.857 | 7.858 | 43 | 43 |
| switch-a2 | mgmt | 3.857 | 7.858 | 31 | 30 |
| switch-b1 | ether1 | 3.858 | 7.858 | 33 | 32 |
| switch-b1 | ether2 | 3.858 | 7.858 | 92 | 11 |
| switch-b1 | ether3 | 3.858 | 7.858 | 85 | 155 |
| switch-b1 | ether4 | 3.858 | 7.858 | 160 | 80 |
| switch-b1 | host1 | 3.858 | 7.858 | 160 | 80 |
| switch-b1 | inter-pair | 3.858 | 7.858 | 85 | 155 |
| switch-b1 | lo | 3.858 | 7.858 | 1 | 1 |
| switch-b1 | mgmt | 3.858 | 7.858 | 34 | 33 |
| switch-b2 | ether1 | 3.859 | 7.859 | 32 | 29 |
| switch-b2 | ether2 | 3.859 | 7.859 | 11 | 92 |
| switch-b2 | ether3 | 3.859 | 7.859 | 43 | 43 |
| switch-b2 | ether4 | 3.859 | 7.859 | 43 | 43 |
| switch-b2 | host1 | 3.859 | 7.859 | 43 | 43 |
| switch-b2 | inter-pair | 3.859 | 7.859 | 43 | 43 |
| switch-b2 | mgmt | 3.859 | 7.859 | 32 | 29 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.857 | 41.861 | 349 | 290 |
| switch-a1 | ether2 | 7.857 | 41.861 | 717 | 69 |
| switch-a1 | ether3 | 7.857 | 41.861 | 1415 | 761 |
| switch-a1 | ether4 | 7.857 | 41.861 | 766 | 1411 |
| switch-a1 | bridge | 7.857 | 41.861 | 4 | 0 |
| switch-a1 | host2 | 7.857 | 41.861 | 766 | 1411 |
| switch-a1 | inter-pair | 7.857 | 41.861 | 1415 | 761 |
| switch-a1 | lo | 7.857 | 41.861 | 1 | 1 |
| switch-a1 | mgmt | 7.857 | 41.861 | 350 | 289 |
| switch-a2 | ether1 | 7.858 | 41.010 | 341 | 294 |
| switch-a2 | ether2 | 7.858 | 41.010 | 60 | 524 |
| switch-a2 | ether3 | 7.858 | 41.010 | 190 | 243 |
| switch-a2 | ether4 | 7.858 | 41.010 | 223 | 189 |
| switch-a2 | bridge | 7.858 | 41.010 | 10 | 0 |
| switch-a2 | host2 | 7.858 | 41.010 | 223 | 189 |
| switch-a2 | inter-pair | 7.858 | 41.010 | 190 | 243 |
| switch-a2 | lo | 7.858 | 41.010 | 1 | 1 |
| switch-a2 | mgmt | 7.858 | 41.010 | 316 | 271 |
| switch-b1 | ether1 | 7.858 | 41.862 | 344 | 296 |
| switch-b1 | ether2 | 7.858 | 41.862 | 746 | 165 |
| switch-b1 | ether3 | 7.858 | 41.862 | 761 | 1415 |
| switch-b1 | ether4 | 7.858 | 41.862 | 1418 | 686 |
| switch-b1 | host1 | 7.858 | 41.862 | 1418 | 686 |
| switch-b1 | inter-pair | 7.858 | 41.862 | 761 | 1415 |
| switch-b1 | lo | 7.858 | 41.862 | 1 | 1 |
| switch-b1 | mgmt | 7.858 | 41.862 | 346 | 296 |
| switch-b2 | ether1 | 7.859 | 41.863 | 340 | 303 |
| switch-b2 | ether2 | 7.859 | 41.863 | 165 | 746 |
| switch-b2 | ether3 | 7.859 | 41.863 | 292 | 216 |
| switch-b2 | ether4 | 7.859 | 41.863 | 223 | 360 |
| switch-b2 | host1 | 7.859 | 41.863 | 223 | 360 |
| switch-b2 | inter-pair | 7.859 | 41.863 | 292 | 216 |
| switch-b2 | lo | 7.859 | 41.863 | 1 | 1 |
| switch-b2 | mgmt | 7.859 | 41.863 | 342 | 302 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.861 | 44.861 | 23 | 20 |
| switch-a1 | ether2 | 41.861 | 44.861 | 66 | 8 |
| switch-a1 | ether3 | 41.861 | 44.861 | 119 | 61 |
| switch-a1 | ether4 | 41.861 | 44.861 | 61 | 119 |
| switch-a1 | host2 | 41.861 | 44.861 | 61 | 119 |
| switch-a1 | inter-pair | 41.861 | 44.861 | 119 | 61 |
| switch-a1 | mgmt | 41.861 | 44.861 | 23 | 20 |
| switch-a2 | ether1 | 41.010 | 44.010 | 27 | 24 |
| switch-a2 | ether2 | 41.010 | 44.010 | 8 | 66 |
| switch-a2 | ether3 | 41.010 | 44.010 | 32 | 32 |
| switch-a2 | ether4 | 41.010 | 44.010 | 32 | 32 |
| switch-a2 | host2 | 41.010 | 44.010 | 32 | 32 |
| switch-a2 | inter-pair | 41.010 | 44.010 | 32 | 32 |
| switch-a2 | mgmt | 41.010 | 44.010 | 27 | 24 |
| switch-b1 | ether1 | 41.862 | 44.862 | 23 | 20 |
| switch-b1 | ether2 | 41.862 | 44.862 | 64 | 6 |
| switch-b1 | ether3 | 41.862 | 44.862 | 60 | 119 |
| switch-b1 | ether4 | 41.862 | 44.862 | 119 | 61 |
| switch-b1 | host1 | 41.862 | 44.862 | 119 | 61 |
| switch-b1 | inter-pair | 41.862 | 44.862 | 60 | 119 |
| switch-b1 | mgmt | 41.862 | 44.862 | 23 | 20 |
| switch-b2 | ether1 | 41.863 | 44.863 | 24 | 21 |
| switch-b2 | ether2 | 41.863 | 44.863 | 6 | 64 |
| switch-b2 | ether3 | 41.863 | 44.863 | 32 | 31 |
| switch-b2 | ether4 | 41.863 | 44.863 | 32 | 32 |
| switch-b2 | host1 | 41.863 | 44.863 | 32 | 32 |
| switch-b2 | inter-pair | 41.863 | 44.863 | 32 | 31 |
| switch-b2 | mgmt | 41.863 | 44.863 | 24 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.00275 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00147 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.141 | 3.862 | 80 | 156 |
| host1 | eth2 | -0.141 | 3.862 | 42 | 42 |
| host2 | eth1 | -0.140 | 3.862 | 156 | 80 |
| host2 | eth2 | -0.140 | 3.862 | 41 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.862 | 7.863 | 82 | 165 |
| host1 | eth2 | 3.862 | 7.863 | 43 | 43 |
| host2 | eth1 | 3.862 | 7.862 | 160 | 86 |
| host2 | eth2 | 3.862 | 7.862 | 43 | 43 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.863 | 41.868 | 687 | 1418 |
| host1 | eth2 | 7.863 | 41.868 | 359 | 223 |
| host2 | eth1 | 7.862 | 41.866 | 1409 | 766 |
| host2 | eth2 | 7.862 | 41.866 | 216 | 249 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.868 | 44.868 | 60 | 115 |
| host1 | eth2 | 41.868 | 44.868 | 32 | 31 |
| host2 | eth1 | 41.866 | 44.866 | 117 | 59 |
| host2 | eth2 | 41.866 | 44.866 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 440 frames at one every 100 ms, 16 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 441 frames at one every 100 ms, 16 returned to the sender, 44 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.536449 to 46.3911 s, switch-a2 -0.503153 to 46.4267 s, switch-b1 -0.465803 to 46.4591 s, switch-b2 -0.41668 to 46.4877 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.152 | test | reboot-a-secondary started in lab two-pair-strict-min-links-1 |
| -0.559 | state | lab state before the test, try 1: pass |
| -0.536 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.503 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.466 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.417 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.416 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.156 | state | check before the steps: pass |
| -0.156 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.156 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.156 | state | All four switches run with spanning tree off. pass |
| -0.156 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.156 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.156 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.156 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.144 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.144 | state | watching host bonds on host1, host2 |
| -0.144 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.143 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.143 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.142 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.141 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:77:03 |
| -0.141 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:77:03 |
| -0.140 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:25:03 |
| -0.140 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:25:03 |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.114 | capture | started at host1:eth2 |
| -0.114 | capture | started at host1:via-secondaries |
| -0.114 | capture | started at host2:bond0 |
| -0.114 | capture | started at host2:eth1 |
| -0.114 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch-a1:eth1 |
| -0.063 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b1:eth2 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.513 | quiet window | clean |
| 4.513 | step | Baseline |
| 8.513 | step | Reboot switch-a2 |
| 8.615 | reboot | dispatching the reboot to switch-a2 |
| 8.655 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.655 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.657 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.657 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.659 | reboot | switch-a2 command returned: accepted |
| 8.810 | host1-via-secondaries-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 25, host1:eth2 25 of 25, host2:eth1 1 of 25, host2:eth2 0 of 25, switch-b1:eth2 1 of 25, switch-b2:eth2 24 of 25; lost replies seen at host1:eth1 0 of 25, host1:eth2 0 of 25, host2:eth1 0 of 25, host2:eth2 1 of 25, switch-b1:eth2 0 of 25, switch-b2:eth2 0 of 25 |
| 8.857 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.858 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.234 | switch-b2 log | interface,info inter-pair link down |
| 11.862 | host2 eth2 | eligible yes → no; between 10.862 and 11.912 s |
| 14.863 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:70:25:03 → 00:00:00:00:00:00; between 13.862 and 14.919 s |
| 14.866 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.863 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:b7:af:03; between 15.862 and 16.913 s |
| 16.952 | switch-a2 log | interface,info lo link up |
| 16.952 | switch-a2 log | interface,info mgmt link up |
| 16.952 | switch-a2 log | interface,info host2 link up |
| 18.604 | switch-b2 log | interface,info inter-pair link up |
| 18.634 | host1-via-secondaries-to-host2 | 51 pings lost at one ping every 100 ms, traffic stopped for 5.2 to 5.408 s, request absent at destination; lost requests seen at host1:eth1 0 of 51, host1:eth2 51 of 51, host2:eth1 0 of 51, host2:eth2 0 of 51, switch-b1:eth2 0 of 51, switch-b2:eth2 51 of 51 |
| 19.468 | recovery | full lab state after reboot of switch-a2: fail |
| 21.682 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.661 | switch-a2 log | interface,info inter-pair link up |
| 23.667 | switch-a2 log | interface,info host2 link down |
| 23.669 | switch-a2 log | interface,info host2 link up |
| 23.859 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.864 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:b7:af:03 → 52:54:00:70:25:03; between 22.863 and 23.929 s |
| 24.008 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.864 | host2 eth2 | eligible no → yes; between 23.863 and 24.911 s |
| 25.998 | recovery | full lab state after reboot of switch-a2: pass |
| 41.999 | step | Reboot recovery |
| 44.999 | state | MLAG-state sampling stopped |
| 44.999 | state | host-bond sampling stopped |
| 45.000 | steps | last step ended |
| 45.856 | state | check after the steps: pass |
| 45.856 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.856 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.856 | state | All four switches run with spanning tree off. pass |
| 45.856 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.856 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 45.856 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.856 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.856 | streams | measurement ended; captures wait for final replies |
| 46.370 | stopped | captures and streams stopped |
| 46.391 | switch-a1 log | script,info networka reboot-a-secondary end |
| 46.427 | switch-a2 log | script,info networka reboot-a-secondary end |
| 46.459 | switch-b1 log | script,info networka reboot-a-secondary end |
| 46.488 | switch-b2 log | script,info networka reboot-a-secondary end |
| 46.493 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
