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
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 79 at one ping every 100 ms | 4.992 to 5.19999 s | error |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 80 at one ping every 100 ms | 5.09701 to 5.30405 s | fail |
| Reboot switch-a1 | host1:via-secondaries → host2:bond0 | 0 s | 27 at one ping every 100 ms | 2.70403 to 2.91205 s | fail |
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

- Uptime before dispatch was 280 s. The switch reported 6 s at +9.20062 s.
- Full lab state was pass at +17.2143 s, against a 60 s limit.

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
- switch-a1:eth1 · 186 frames (96 from 52:54:00:70:25:01, 90 from 52:54:00:b7:af:01), most in 10 s: 66, from 23.5814 s (Reboot switch-a1), most in 1 s: 30 · pass.
- switch-a2:eth1 · 186 frames (96 from 52:54:00:70:25:01, 90 from 52:54:00:b7:af:01), most in 10 s: 66, from 23.5814 s (Reboot switch-a1), most in 1 s: 30 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 224 frames (112 from 52:54:00:5b:77:01, 112 from 52:54:00:6b:3b:01), most in 10 s: 56, from 4.52772 s (Baseline), most in 1 s: 14 · pass.
- switch-b2:eth1 · 224 frames (112 from 52:54:00:5b:77:01, 112 from 52:54:00:6b:3b:01), most in 10 s: 56, from 4.52771 s (Baseline), most in 1 s: 14 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 40 samples, 2 unreachable, longest interval 5.00871 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.0004 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00086 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00152 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.859 s; first unreachable sample: switch-a1 at 8.858 s; traffic back: host1-to-host2 at 23.629 s, host2-to-host1 at 23.662 s, host1-via-secondaries-to-host2 at 11.517 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.142 | 3.858 | 132 | 98 |
| switch-a1 | ether2 | -0.142 | 3.858 | 108 | 24 |
| switch-a1 | ether3 | -0.142 | 3.858 | 166 | 89 |
| switch-a1 | ether4 | -0.142 | 3.858 | 93 | 161 |
| switch-a1 | host2 | -0.142 | 3.858 | 93 | 161 |
| switch-a1 | inter-pair | -0.142 | 3.858 | 166 | 89 |
| switch-a1 | lo | -0.142 | 3.858 | 1 | 1 |
| switch-a1 | mgmt | -0.142 | 3.858 | 133 | 99 |
| switch-a2 | ether1 | -0.142 | 3.858 | 172 | 122 |
| switch-a2 | ether2 | -0.142 | 3.858 | 14 | 98 |
| switch-a2 | ether3 | -0.142 | 3.858 | 43 | 43 |
| switch-a2 | ether4 | -0.142 | 3.858 | 43 | 43 |
| switch-a2 | host2 | -0.142 | 3.858 | 43 | 43 |
| switch-a2 | inter-pair | -0.142 | 3.858 | 43 | 43 |
| switch-a2 | mgmt | -0.142 | 3.858 | 172 | 122 |
| switch-b1 | ether1 | -0.141 | 3.860 | 150 | 116 |
| switch-b1 | ether2 | -0.141 | 3.860 | 103 | 18 |
| switch-b1 | ether3 | -0.141 | 3.860 | 88 | 164 |
| switch-b1 | ether4 | -0.141 | 3.860 | 169 | 84 |
| switch-b1 | host1 | -0.141 | 3.860 | 169 | 84 |
| switch-b1 | inter-pair | -0.141 | 3.860 | 88 | 164 |
| switch-b1 | lo | -0.141 | 3.860 | 1 | 1 |
| switch-b1 | mgmt | -0.141 | 3.860 | 152 | 117 |
| switch-b2 | ether1 | -0.142 | 3.859 | 145 | 115 |
| switch-b2 | ether2 | -0.142 | 3.859 | 20 | 105 |
| switch-b2 | ether3 | -0.142 | 3.859 | 45 | 46 |
| switch-b2 | ether4 | -0.142 | 3.859 | 45 | 46 |
| switch-b2 | host1 | -0.142 | 3.859 | 45 | 46 |
| switch-b2 | inter-pair | -0.142 | 3.859 | 45 | 46 |
| switch-b2 | mgmt | -0.142 | 3.859 | 145 | 115 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.858 | 7.858 | 35 | 30 |
| switch-a1 | ether2 | 3.858 | 7.858 | 86 | 10 |
| switch-a1 | ether3 | 3.858 | 7.858 | 156 | 79 |
| switch-a1 | ether4 | 3.858 | 7.858 | 80 | 156 |
| switch-a1 | host2 | 3.858 | 7.858 | 80 | 156 |
| switch-a1 | inter-pair | 3.858 | 7.858 | 156 | 79 |
| switch-a1 | mgmt | 3.858 | 7.858 | 36 | 30 |
| switch-a2 | ether1 | 3.858 | 7.859 | 33 | 26 |
| switch-a2 | ether2 | 3.858 | 7.859 | 10 | 86 |
| switch-a2 | ether3 | 3.858 | 7.859 | 42 | 42 |
| switch-a2 | ether4 | 3.858 | 7.859 | 41 | 42 |
| switch-a2 | host2 | 3.858 | 7.859 | 41 | 42 |
| switch-a2 | inter-pair | 3.858 | 7.859 | 42 | 42 |
| switch-a2 | mgmt | 3.858 | 7.859 | 33 | 26 |
| switch-b1 | ether1 | 3.860 | 7.860 | 31 | 24 |
| switch-b1 | ether2 | 3.860 | 7.860 | 86 | 10 |
| switch-b1 | ether3 | 3.860 | 7.860 | 79 | 156 |
| switch-b1 | ether4 | 3.860 | 7.860 | 155 | 80 |
| switch-b1 | host1 | 3.860 | 7.860 | 155 | 80 |
| switch-b1 | inter-pair | 3.860 | 7.860 | 79 | 156 |
| switch-b1 | mgmt | 3.860 | 7.860 | 32 | 23 |
| switch-b2 | ether1 | 3.859 | 7.860 | 30 | 26 |
| switch-b2 | ether2 | 3.859 | 7.860 | 10 | 86 |
| switch-b2 | ether3 | 3.859 | 7.860 | 42 | 42 |
| switch-b2 | ether4 | 3.859 | 7.860 | 42 | 42 |
| switch-b2 | host1 | 3.859 | 7.860 | 42 | 42 |
| switch-b2 | inter-pair | 3.859 | 7.860 | 42 | 42 |
| switch-b2 | mgmt | 3.859 | 7.860 | 29 | 25 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.858 | 41.159 | 367 | 308 |
| switch-a1 | ether2 | 7.858 | 41.159 | 396 | 91 |
| switch-a1 | ether3 | 7.858 | 41.159 | 692 | 409 |
| switch-a1 | ether4 | 7.858 | 41.159 | 396 | 837 |
| switch-a1 | bridge | 7.858 | 41.159 | 10 | 0 |
| switch-a1 | host2 | 7.858 | 41.159 | 396 | 837 |
| switch-a1 | inter-pair | 7.858 | 41.159 | 692 | 409 |
| switch-a1 | lo | 7.858 | 41.159 | 1 | 1 |
| switch-a1 | mgmt | 7.858 | 41.159 | 342 | 288 |
| switch-a2 | ether1 | 7.859 | 40.862 | 341 | 288 |
| switch-a2 | ether2 | 7.859 | 40.862 | 225 | 421 |
| switch-a2 | ether3 | 7.859 | 40.862 | 598 | 482 |
| switch-a2 | ether4 | 7.859 | 40.862 | 462 | 592 |
| switch-a2 | bridge | 7.859 | 40.862 | 4 | 0 |
| switch-a2 | host2 | 7.859 | 40.862 | 462 | 592 |
| switch-a2 | inter-pair | 7.859 | 40.862 | 598 | 482 |
| switch-a2 | lo | 7.859 | 40.862 | 1 | 1 |
| switch-a2 | mgmt | 7.859 | 40.862 | 343 | 288 |
| switch-b1 | ether1 | 7.860 | 40.864 | 340 | 295 |
| switch-b1 | ether2 | 7.860 | 40.864 | 567 | 228 |
| switch-b1 | ether3 | 7.860 | 40.864 | 465 | 730 |
| switch-b1 | ether4 | 7.860 | 40.864 | 735 | 591 |
| switch-b1 | host1 | 7.860 | 40.864 | 735 | 591 |
| switch-b1 | inter-pair | 7.860 | 40.864 | 465 | 730 |
| switch-b1 | lo | 7.860 | 40.864 | 1 | 1 |
| switch-b1 | mgmt | 7.860 | 40.864 | 340 | 295 |
| switch-b2 | ether1 | 7.860 | 40.866 | 342 | 296 |
| switch-b2 | ether2 | 7.860 | 40.866 | 228 | 567 |
| switch-b2 | ether3 | 7.860 | 40.866 | 482 | 598 |
| switch-b2 | ether4 | 7.860 | 40.866 | 601 | 350 |
| switch-b2 | host1 | 7.860 | 40.866 | 601 | 350 |
| switch-b2 | inter-pair | 7.860 | 40.866 | 482 | 598 |
| switch-b2 | lo | 7.860 | 40.866 | 1 | 1 |
| switch-b2 | mgmt | 7.860 | 40.866 | 344 | 295 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.159 | 44.159 | 24 | 23 |
| switch-a1 | ether2 | 41.159 | 44.159 | 66 | 8 |
| switch-a1 | ether3 | 41.159 | 44.159 | 118 | 60 |
| switch-a1 | ether4 | 41.159 | 44.159 | 60 | 118 |
| switch-a1 | host2 | 41.159 | 44.159 | 60 | 118 |
| switch-a1 | inter-pair | 41.159 | 44.159 | 118 | 60 |
| switch-a1 | mgmt | 41.159 | 44.159 | 24 | 23 |
| switch-a2 | ether1 | 40.862 | 43.863 | 20 | 18 |
| switch-a2 | ether2 | 40.862 | 43.863 | 8 | 66 |
| switch-a2 | ether3 | 40.862 | 43.863 | 30 | 31 |
| switch-a2 | ether4 | 40.862 | 43.863 | 31 | 31 |
| switch-a2 | host2 | 40.862 | 43.863 | 31 | 31 |
| switch-a2 | inter-pair | 40.862 | 43.863 | 30 | 31 |
| switch-a2 | mgmt | 40.862 | 43.863 | 20 | 18 |
| switch-b1 | ether1 | 40.864 | 43.864 | 24 | 21 |
| switch-b1 | ether2 | 40.864 | 43.864 | 64 | 6 |
| switch-b1 | ether3 | 40.864 | 43.864 | 61 | 119 |
| switch-b1 | ether4 | 40.864 | 43.864 | 119 | 61 |
| switch-b1 | host1 | 40.864 | 43.864 | 119 | 61 |
| switch-b1 | inter-pair | 40.864 | 43.864 | 61 | 119 |
| switch-b1 | mgmt | 40.864 | 43.864 | 24 | 21 |
| switch-b2 | ether1 | 40.866 | 43.867 | 23 | 23 |
| switch-b2 | ether2 | 40.866 | 43.867 | 6 | 64 |
| switch-b2 | ether3 | 40.866 | 43.867 | 32 | 31 |
| switch-b2 | ether4 | 40.866 | 43.867 | 32 | 32 |
| switch-b2 | host1 | 40.866 | 43.867 | 32 | 32 |
| switch-b2 | inter-pair | 40.866 | 43.867 | 32 | 31 |
| switch-b2 | mgmt | 40.866 | 43.867 | 23 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00191 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00337 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.139 | 3.861 | 80 | 165 |
| host1 | eth2 | -0.139 | 3.861 | 42 | 41 |
| host2 | eth1 | -0.139 | 3.869 | 156 | 87 |
| host2 | eth2 | -0.139 | 3.869 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.861 | 7.862 | 82 | 159 |
| host1 | eth2 | 3.861 | 7.862 | 43 | 43 |
| host2 | eth1 | 3.869 | 7.869 | 160 | 82 |
| host2 | eth2 | 3.869 | 7.869 | 43 | 43 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.862 | 40.868 | 590 | 734 |
| host1 | eth2 | 7.862 | 40.868 | 349 | 600 |
| host2 | eth1 | 7.869 | 40.873 | 954 | 417 |
| host2 | eth2 | 7.869 | 40.873 | 591 | 461 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.868 | 43.869 | 61 | 119 |
| host1 | eth2 | 40.868 | 43.869 | 32 | 32 |
| host2 | eth1 | 40.873 | 43.874 | 119 | 61 |
| host2 | eth2 | 40.873 | 43.874 | 32 | 31 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 439 frames at one every 100 ms, 17 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 440 frames at one every 100 ms, 17 returned to the sender, 44 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.533566 to 46.2274 s, switch-a2 -0.492297 to 46.2661 s, switch-b1 -0.460873 to 46.3058 s, switch-b2 -0.429279 to 46.3444 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.155 | test | reboot-a-primary started in lab two-pair-strict-min-links-1 |
| -0.565 | state | lab state before the test, try 1: pass |
| -0.534 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.492 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.461 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.429 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.424 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.155 | state | check before the steps: pass |
| -0.155 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.155 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.155 | state | All four switches run with spanning tree off. pass |
| -0.155 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.155 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.155 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.155 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.143 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.143 | state | watching host bonds on host1, host2 |
| -0.142 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.142 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.142 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.141 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:77:03 |
| -0.139 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:77:03 |
| -0.139 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:25:03 |
| -0.139 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:25:03 |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.113 | capture | started at host1:via-secondaries |
| -0.113 | capture | started at host2:bond0 |
| -0.113 | capture | started at host2:eth1 |
| -0.113 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch-a1:eth1 |
| -0.063 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-b1:eth2 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.516 | quiet window | clean |
| 4.516 | step | Baseline |
| 8.516 | step | Reboot switch-a1 |
| 8.615 | reboot | dispatching the reboot to switch-a1 |
| 8.656 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.656 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.658 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.658 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.658 | reboot | switch-a1 command returned: accepted |
| 8.813 | host1-via-secondaries-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at host1:eth1 0 of 27, host1:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27, switch-b1:eth2 0 of 27, switch-b2:eth2 27 of 27 |
| 8.833 | host1-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.021 to 3.225 s, request absent at destination; lost requests seen at host1:eth1 30 of 30, host1:eth2 0 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30, switch-b1:eth2 29 of 30, switch-b2:eth2 0 of 30 |
| 8.833 | host2-to-host1 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.021 to 3.225 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 30, host1:eth2 4 of 30, host2:eth1 26 of 30, host2:eth2 4 of 30, switch-b1:eth2 0 of 30, switch-b2:eth2 4 of 30; lost replies seen at host1:eth1 4 of 30, host1:eth2 0 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30, switch-b1:eth2 3 of 30, switch-b2:eth2 0 of 30 |
| 8.858 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.859 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 11.856 | switch-b1 log | interface,info inter-pair link down |
| 11.870 | host2 eth1 | eligible yes → no; between 10.869 and 11.935 s |
| 14.867 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.870 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:70:25:03 → 00:00:00:00:00:00; between 13.870 and 14.917 s |
| 16.870 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:70:25:03; between 15.870 and 16.935 s |
| 16.960 | switch-a1 log | interface,info lo link up |
| 16.960 | switch-a1 log | interface,info mgmt link up |
| 16.960 | switch-a1 log | interface,info host2 link up |
| 18.564 | switch-b1 log | interface,info inter-pair link up |
| 18.565 | host2-to-host1 | 50 pings lost at one ping every 100 ms, traffic stopped for 5.097 to 5.304 s, request absent at destination; lost requests seen at host1:eth1 0 of 50, host1:eth2 0 of 50, host2:eth1 50 of 50, host2:eth2 0 of 50, switch-b1:eth2 0 of 50, switch-b2:eth2 0 of 50 |
| 18.637 | host1-to-host2 | 49 pings lost at one ping every 100 ms, traffic stopped for 4.992 to 5.2 s, request absent at destination; lost requests seen at host1:eth1 49 of 49, host1:eth2 0 of 49, host2:eth1 0 of 49, host2:eth2 0 of 49, switch-b1:eth2 49 of 49, switch-b2:eth2 0 of 49 |
| 19.368 | recovery | full lab state after reboot of switch-a1: fail |
| 21.581 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.663 | switch-a1 log | interface,info inter-pair link up |
| 23.667 | switch-a1 log | interface,info host2 link down |
| 23.667 | switch-a1 log | interface,info host2 link up |
| 23.861 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.871 | host2 eth1 | eligible no → yes; between 22.871 and 23.936 s |
| 24.157 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.829 | recovery | full lab state after reboot of switch-a1: pass |
| 41.829 | step | Reboot recovery |
| 44.830 | state | MLAG-state sampling stopped |
| 44.830 | state | host-bond sampling stopped |
| 44.831 | steps | last step ended |
| 45.686 | state | check after the steps: pass |
| 45.686 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.686 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.686 | state | All four switches run with spanning tree off. pass |
| 45.686 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.686 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 45.686 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.686 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.686 | streams | measurement ended; captures wait for final replies |
| 46.200 | stopped | captures and streams stopped |
| 46.227 | switch-a1 log | script,info networka reboot-a-primary end |
| 46.266 | switch-a2 log | script,info networka reboot-a-primary end |
| 46.306 | switch-b1 log | script,info networka reboot-a-primary end |
| 46.344 | switch-b2 log | script,info networka reboot-a-primary end |
| 46.352 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
