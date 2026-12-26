# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 80 at one ping every 100 ms | 5.30686 to 5.511 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 78 at one ping every 100 ms | 5.20002 to 5.40758 s | fail |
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

- Uptime before dispatch was 239 s. The switch reported 5 s at +8.37996 s.
- Full lab state was pass at +22.7423 s, against a 60 s limit.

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
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 248 frames (124 from 52:54:00:70:25:01, 124 from 52:54:00:b7:af:01), most in 10 s: 52, from 0.093525 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 248 frames (124 from 52:54:00:70:25:01, 124 from 52:54:00:b7:af:01), most in 10 s: 52, from 0.093516 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 213 frames (109 from 52:54:00:5b:77:01, 104 from 52:54:00:6b:3b:01), most in 10 s: 77, from 23.1153 s (Reboot switch-b1), most in 1 s: 34 · pass.
- switch-b2:eth1 · 213 frames (109 from 52:54:00:5b:77:01, 104 from 52:54:00:6b:3b:01), most in 10 s: 77, from 23.1153 s (Reboot switch-b1), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.0006 s.
- switch-a2 · 50 samples, 0 unreachable, longest interval 1.00021 s.
- switch-b1 · 45 samples, 2 unreachable, longest interval 5.00751 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00047 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.858 s; first unreachable sample: switch-b1 at 8.859 s; traffic back: host1-to-host2 at 23.089 s, host2-to-host1 at 23.065 s, host1-via-secondaries-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.144 | 3.856 | 144 | 110 |
| switch-a1 | ether2 | -0.144 | 3.856 | 9 | 13 |
| switch-a1 | ether3 | -0.144 | 3.856 | 62 | 62 |
| switch-a1 | ether4 | -0.144 | 3.856 | 62 | 62 |
| switch-a1 | host2 | -0.144 | 3.856 | 62 | 62 |
| switch-a1 | inter-pair | -0.144 | 3.856 | 62 | 62 |
| switch-a1 | mgmt | -0.144 | 3.856 | 144 | 110 |
| switch-a2 | ether1 | -0.144 | 3.856 | 73 | 61 |
| switch-a2 | ether2 | -0.144 | 3.856 | 12 | 9 |
| switch-a2 | ether3 | -0.144 | 3.856 | 37 | 36 |
| switch-a2 | ether4 | -0.144 | 3.856 | 37 | 37 |
| switch-a2 | host2 | -0.144 | 3.856 | 37 | 37 |
| switch-a2 | inter-pair | -0.144 | 3.856 | 37 | 36 |
| switch-a2 | mgmt | -0.144 | 3.856 | 73 | 61 |
| switch-b1 | ether1 | -0.142 | 3.858 | 168 | 116 |
| switch-b1 | ether2 | -0.142 | 3.858 | 14 | 10 |
| switch-b1 | ether3 | -0.142 | 3.858 | 61 | 66 |
| switch-b1 | ether4 | -0.142 | 3.858 | 65 | 61 |
| switch-b1 | host1 | -0.142 | 3.858 | 65 | 61 |
| switch-b1 | inter-pair | -0.142 | 3.858 | 61 | 66 |
| switch-b1 | mgmt | -0.142 | 3.858 | 168 | 116 |
| switch-b2 | ether1 | -0.143 | 3.858 | 151 | 108 |
| switch-b2 | ether2 | -0.143 | 3.858 | 10 | 14 |
| switch-b2 | ether3 | -0.143 | 3.858 | 32 | 32 |
| switch-b2 | ether4 | -0.143 | 3.858 | 32 | 32 |
| switch-b2 | host1 | -0.143 | 3.858 | 32 | 32 |
| switch-b2 | inter-pair | -0.143 | 3.858 | 32 | 32 |
| switch-b2 | mgmt | -0.143 | 3.858 | 151 | 108 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.856 | 7.857 | 32 | 27 |
| switch-a1 | ether2 | 3.856 | 7.857 | 10 | 10 |
| switch-a1 | ether3 | 3.856 | 7.857 | 82 | 81 |
| switch-a1 | ether4 | 3.856 | 7.857 | 82 | 81 |
| switch-a1 | host2 | 3.856 | 7.857 | 82 | 81 |
| switch-a1 | inter-pair | 3.856 | 7.857 | 82 | 81 |
| switch-a1 | mgmt | 3.856 | 7.857 | 32 | 27 |
| switch-a2 | ether1 | 3.856 | 7.856 | 33 | 30 |
| switch-a2 | ether2 | 3.856 | 7.856 | 10 | 10 |
| switch-a2 | ether3 | 3.856 | 7.856 | 41 | 42 |
| switch-a2 | ether4 | 3.856 | 7.856 | 41 | 41 |
| switch-a2 | host2 | 3.856 | 7.856 | 41 | 41 |
| switch-a2 | inter-pair | 3.856 | 7.856 | 41 | 42 |
| switch-a2 | mgmt | 3.856 | 7.856 | 32 | 29 |
| switch-b1 | ether1 | 3.858 | 7.859 | 30 | 31 |
| switch-b1 | ether2 | 3.858 | 7.859 | 8 | 8 |
| switch-b1 | ether3 | 3.858 | 7.859 | 80 | 81 |
| switch-b1 | ether4 | 3.858 | 7.859 | 81 | 81 |
| switch-b1 | host1 | 3.858 | 7.859 | 81 | 81 |
| switch-b1 | inter-pair | 3.858 | 7.859 | 80 | 81 |
| switch-b1 | mgmt | 3.858 | 7.859 | 29 | 30 |
| switch-b2 | ether1 | 3.858 | 7.858 | 31 | 30 |
| switch-b2 | ether2 | 3.858 | 7.858 | 8 | 8 |
| switch-b2 | ether3 | 3.858 | 7.858 | 43 | 43 |
| switch-b2 | ether4 | 3.858 | 7.858 | 42 | 43 |
| switch-b2 | host1 | 3.858 | 7.858 | 42 | 43 |
| switch-b2 | inter-pair | 3.858 | 7.858 | 43 | 43 |
| switch-b2 | mgmt | 3.858 | 7.858 | 31 | 30 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.857 | 45.861 | 403 | 342 |
| switch-a1 | ether2 | 7.857 | 45.861 | 232 | 99 |
| switch-a1 | ether3 | 7.857 | 45.861 | 558 | 483 |
| switch-a1 | ether4 | 7.857 | 45.861 | 487 | 688 |
| switch-a1 | host2 | 7.857 | 45.861 | 487 | 688 |
| switch-a1 | inter-pair | 7.857 | 45.861 | 558 | 483 |
| switch-a1 | lo | 7.857 | 45.861 | 1 | 1 |
| switch-a1 | mgmt | 7.857 | 45.861 | 404 | 341 |
| switch-a2 | ether1 | 7.856 | 45.860 | 401 | 336 |
| switch-a2 | ether2 | 7.856 | 45.860 | 101 | 238 |
| switch-a2 | ether3 | 7.856 | 45.860 | 539 | 535 |
| switch-a2 | ether4 | 7.856 | 45.860 | 539 | 403 |
| switch-a2 | host2 | 7.856 | 45.860 | 539 | 403 |
| switch-a2 | inter-pair | 7.856 | 45.860 | 539 | 535 |
| switch-a2 | lo | 7.856 | 45.860 | 1 | 1 |
| switch-a2 | mgmt | 7.856 | 45.860 | 403 | 336 |
| switch-b1 | ether1 | 7.859 | 45.940 | 445 | 376 |
| switch-b1 | ether2 | 7.859 | 45.940 | 86 | 76 |
| switch-b1 | ether3 | 7.859 | 45.940 | 463 | 508 |
| switch-b1 | ether4 | 7.859 | 45.940 | 467 | 506 |
| switch-b1 | bridge | 7.859 | 45.940 | 10 | 0 |
| switch-b1 | host1 | 7.859 | 45.940 | 467 | 506 |
| switch-b1 | inter-pair | 7.859 | 45.940 | 463 | 508 |
| switch-b1 | lo | 7.859 | 45.940 | 2 | 2 |
| switch-b1 | mgmt | 7.859 | 45.940 | 420 | 356 |
| switch-b2 | ether1 | 7.858 | 45.862 | 410 | 356 |
| switch-b2 | ether2 | 7.858 | 45.862 | 81 | 90 |
| switch-b2 | ether3 | 7.858 | 45.862 | 533 | 537 |
| switch-b2 | ether4 | 7.858 | 45.862 | 543 | 531 |
| switch-b2 | bridge | 7.858 | 45.862 | 4 | 0 |
| switch-b2 | host1 | 7.858 | 45.862 | 543 | 531 |
| switch-b2 | inter-pair | 7.858 | 45.862 | 533 | 537 |
| switch-b2 | lo | 7.858 | 45.862 | 1 | 1 |
| switch-b2 | mgmt | 7.858 | 45.862 | 412 | 356 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.861 | 48.861 | 26 | 23 |
| switch-a1 | ether2 | 45.861 | 48.861 | 12 | 8 |
| switch-a1 | ether3 | 45.861 | 48.861 | 61 | 66 |
| switch-a1 | ether4 | 45.861 | 48.861 | 65 | 61 |
| switch-a1 | host2 | 45.861 | 48.861 | 65 | 61 |
| switch-a1 | inter-pair | 45.861 | 48.861 | 61 | 66 |
| switch-a1 | mgmt | 45.861 | 48.861 | 26 | 23 |
| switch-a2 | ether1 | 45.860 | 48.861 | 28 | 19 |
| switch-a2 | ether2 | 45.860 | 48.861 | 6 | 6 |
| switch-a2 | ether3 | 45.860 | 48.861 | 31 | 31 |
| switch-a2 | ether4 | 45.860 | 48.861 | 31 | 32 |
| switch-a2 | host2 | 45.860 | 48.861 | 31 | 32 |
| switch-a2 | inter-pair | 45.860 | 48.861 | 31 | 31 |
| switch-a2 | mgmt | 45.860 | 48.861 | 28 | 19 |
| switch-b1 | ether1 | 45.940 | 48.940 | 24 | 24 |
| switch-b1 | ether2 | 45.940 | 48.940 | 8 | 8 |
| switch-b1 | ether3 | 45.940 | 48.940 | 60 | 61 |
| switch-b1 | ether4 | 45.940 | 48.940 | 60 | 61 |
| switch-b1 | host1 | 45.940 | 48.940 | 60 | 61 |
| switch-b1 | inter-pair | 45.940 | 48.940 | 60 | 61 |
| switch-b1 | mgmt | 45.940 | 48.940 | 24 | 24 |
| switch-b2 | ether1 | 45.862 | 48.862 | 25 | 20 |
| switch-b2 | ether2 | 45.862 | 48.862 | 6 | 11 |
| switch-b2 | ether3 | 45.862 | 48.862 | 32 | 32 |
| switch-b2 | ether4 | 45.862 | 48.862 | 32 | 31 |
| switch-b2 | host1 | 45.862 | 48.862 | 32 | 31 |
| switch-b2 | inter-pair | 45.862 | 48.862 | 32 | 32 |
| switch-b2 | mgmt | 45.862 | 48.862 | 25 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00243 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00112 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.142 | 3.860 | 80 | 80 |
| host1 | eth2 | -0.142 | 3.860 | 42 | 42 |
| host2 | eth1 | -0.141 | 3.861 | 79 | 80 |
| host2 | eth2 | -0.141 | 3.861 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.860 | 7.863 | 82 | 81 |
| host1 | eth2 | 3.860 | 7.863 | 43 | 42 |
| host2 | eth1 | 3.861 | 7.862 | 82 | 81 |
| host2 | eth2 | 3.861 | 7.862 | 43 | 43 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.863 | 45.869 | 566 | 493 |
| host1 | eth2 | 7.863 | 45.869 | 531 | 543 |
| host2 | eth1 | 7.862 | 45.870 | 688 | 492 |
| host2 | eth2 | 7.862 | 45.870 | 402 | 537 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.869 | 48.870 | 61 | 61 |
| host1 | eth2 | 45.869 | 48.870 | 31 | 31 |
| host2 | eth1 | 45.870 | 48.870 | 61 | 61 |
| host2 | eth2 | 45.870 | 48.870 | 31 | 32 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.535852 to 51.232 s, switch-a2 -0.497302 to 51.2568 s, switch-b1 -0.454943 to 51.2818 s, switch-b2 -0.411743 to 51.3155 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.165 | test | reboot-b-primary started in lab two-pair-strict-min-links-1 |
| -0.568 | state | lab state before the test, try 1: pass |
| -0.536 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.497 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.455 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.412 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.406 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.145 | state | check before the steps: pass |
| -0.145 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.145 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.145 | state | All four switches run with spanning tree off. pass |
| -0.145 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.145 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.145 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.145 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.145 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.145 | state | watching host bonds on host1, host2 |
| -0.144 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.144 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.143 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.142 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.142 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:77:03 |
| -0.142 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5b:77:03 |
| -0.141 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:25:03 |
| -0.141 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:70:25:03 |
| -0.113 | capture | started at host1:bond0 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.113 | capture | started at host1:via-secondaries |
| -0.113 | capture | started at host2:bond0 |
| -0.113 | capture | started at host2:eth1 |
| -0.113 | capture | started at host2:eth2 |
| -0.113 | capture | started at switch-a1:eth1 |
| -0.063 | capture | started at switch-a1:eth2 |
| -0.063 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-a2:eth2 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.992 | quiet window | clean |
| 3.992 | step | Baseline |
| 7.993 | step | Reboot switch-b1 |
| 8.081 | reboot | dispatching the reboot to switch-b1 |
| 8.115 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.115 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.115 | reboot | switch-b1 command returned: accepted |
| 8.116 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.116 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.298 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.807 to 3.016 s, request absent at destination; lost requests seen at host1:eth1 28 of 28, host1:eth2 0 of 28, host2:eth1 0 of 28, host2:eth2 0 of 28, switch-a1:eth2 0 of 28, switch-a2:eth2 0 of 28 |
| 8.309 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.708 to 2.913 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 27, host1:eth2 4 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27, switch-a1:eth2 23 of 27, switch-a2:eth2 4 of 27; lost replies seen at host1:eth1 4 of 27, host1:eth2 0 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27, switch-a1:eth2 0 of 27, switch-a2:eth2 0 of 27 |
| 8.858 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.859 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 10.630 | switch-a1 log | interface,info inter-pair link down |
| 11.864 | host1 eth1 | eligible yes → no; between 10.863 and 11.918 s |
| 14.864 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:5b:77:03 → 00:00:00:00:00:00; between 13.864 and 14.919 s |
| 14.867 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.864 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:5b:77:03; between 14.864 and 15.919 s |
| 16.200 | switch-b1 log | interface,info lo link up |
| 16.200 | switch-b1 log | interface,info mgmt link up |
| 16.200 | switch-b1 log | interface,info host1 link up |
| 17.780 | switch-a1 log | interface,info inter-pair link up |
| 17.782 | host1-to-host2 | 52 pings lost at one ping every 100 ms, traffic stopped for 5.307 to 5.511 s, request absent at destination; lost requests seen at host1:eth1 52 of 52, host1:eth2 0 of 52, host2:eth1 0 of 52, host2:eth2 0 of 52, switch-a1:eth2 0 of 52, switch-a2:eth2 0 of 52 |
| 17.865 | host2-to-host1 | 51 pings lost at one ping every 100 ms, traffic stopped for 5.2 to 5.408 s, request absent at destination; lost requests seen at host1:eth1 0 of 51, host1:eth2 0 of 51, host2:eth1 51 of 51, host2:eth2 0 of 51, switch-a1:eth2 51 of 51, switch-a2:eth2 0 of 51 |
| 17.914 | recovery | full lab state after reboot of switch-b1: fail |
| 20.982 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.122 | switch-b1 log | interface,info inter-pair link up |
| 23.128 | switch-b1 log | interface,info host1 link down |
| 23.130 | switch-b1 log | interface,info host1 link up |
| 23.860 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.866 | host1 eth1 | eligible no → yes; between 22.866 and 23.991 s |
| 23.938 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.411 | recovery | full lab state after reboot of switch-b1: fail |
| 30.823 | recovery | full lab state after reboot of switch-b1: pass |
| 46.823 | step | Reboot recovery |
| 49.824 | state | MLAG-state sampling stopped |
| 49.824 | state | host-bond sampling stopped |
| 49.825 | steps | last step ended |
| 50.683 | state | check after the steps: pass |
| 50.683 | state | All four switches run RouterOS 7.26rc4. pass |
| 50.683 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.683 | state | All four switches run with spanning tree off. pass |
| 50.683 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.683 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 50.683 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.683 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.683 | streams | measurement ended; captures wait for final replies |
| 51.199 | stopped | captures and streams stopped |
| 51.232 | switch-a1 log | script,info networka reboot-b-primary end |
| 51.257 | switch-a2 log | script,info networka reboot-b-primary end |
| 51.282 | switch-b1 log | script,info networka reboot-b-primary end |
| 51.316 | switch-b2 log | script,info networka reboot-b-primary end |
| 51.318 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
