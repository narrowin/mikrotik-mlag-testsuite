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
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 128 at one ping every 100 ms | 8.42402 to 8.632 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 129 at one ping every 100 ms | 8.528 to 8.73502 s | fail |
| Reboot switch-a1 | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 274 s. The switch reported 6 s at +9.35156 s.
- Full lab state was pass at +17.3741 s, against a 60 s limit.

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
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 184 frames (94 from 52:54:00:8c:54:01, 90 from 52:54:00:c5:10:01), most in 10 s: 74, from 23.5221 s (Reboot switch-a1), most in 1 s: 31 · pass.
- switch-a2:eth1 · 184 frames (94 from 52:54:00:8c:54:01, 90 from 52:54:00:c5:10:01), most in 10 s: 74, from 23.5221 s (Reboot switch-a1), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 220 frames (110 from 52:54:00:b7:47:01, 110 from 52:54:00:f9:ee:01), most in 10 s: 56, from 6.69148 s (Baseline), most in 1 s: 12 · pass.
- switch-b2:eth1 · 220 frames (110 from 52:54:00:b7:47:01, 110 from 52:54:00:f9:ee:01), most in 10 s: 56, from 6.69148 s (Baseline), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 39 samples, 2 unreachable, longest interval 5.00794 s.
- switch-a2 · 45 samples, 0 unreachable, longest interval 1.00026 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00116 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.0012 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.866 s; first unreachable sample: switch-a1 at 8.867 s; traffic back: host1-to-host2 at 17.153 s, host2-to-host1 at 17.161 s, host1-via-secondaries-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.134 | 3.866 | 155 | 111 |
| switch-a1 | ether2 | -0.134 | 3.866 | 96 | 16 |
| switch-a1 | ether3 | -0.134 | 3.866 | 159 | 88 |
| switch-a1 | ether4 | -0.134 | 3.866 | 87 | 159 |
| switch-a1 | host2 | -0.134 | 3.866 | 87 | 159 |
| switch-a1 | inter-pair | -0.134 | 3.866 | 159 | 88 |
| switch-a1 | mgmt | -0.134 | 3.866 | 154 | 110 |
| switch-a2 | ether1 | -0.135 | 3.866 | 109 | 85 |
| switch-a2 | ether2 | -0.135 | 3.866 | 9 | 89 |
| switch-a2 | ether3 | -0.135 | 3.866 | 42 | 42 |
| switch-a2 | ether4 | -0.135 | 3.866 | 42 | 43 |
| switch-a2 | host2 | -0.135 | 3.866 | 42 | 43 |
| switch-a2 | inter-pair | -0.135 | 3.866 | 42 | 42 |
| switch-a2 | mgmt | -0.135 | 3.866 | 109 | 85 |
| switch-b1 | ether1 | -0.134 | 3.866 | 150 | 110 |
| switch-b1 | ether2 | -0.134 | 3.866 | 96 | 16 |
| switch-b1 | ether3 | -0.134 | 3.866 | 87 | 158 |
| switch-b1 | ether4 | -0.134 | 3.866 | 163 | 82 |
| switch-b1 | host1 | -0.134 | 3.866 | 163 | 82 |
| switch-b1 | inter-pair | -0.134 | 3.866 | 87 | 158 |
| switch-b1 | lo | -0.134 | 3.866 | 1 | 1 |
| switch-b1 | mgmt | -0.134 | 3.866 | 151 | 111 |
| switch-b2 | ether1 | -0.134 | 3.867 | 180 | 132 |
| switch-b2 | ether2 | -0.134 | 3.867 | 16 | 97 |
| switch-b2 | ether3 | -0.134 | 3.867 | 44 | 44 |
| switch-b2 | ether4 | -0.134 | 3.867 | 44 | 44 |
| switch-b2 | host1 | -0.134 | 3.867 | 44 | 44 |
| switch-b2 | inter-pair | -0.134 | 3.867 | 44 | 44 |
| switch-b2 | mgmt | -0.134 | 3.867 | 179 | 131 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.866 | 7.867 | 29 | 28 |
| switch-a1 | ether2 | 3.866 | 7.867 | 86 | 10 |
| switch-a1 | ether3 | 3.866 | 7.867 | 155 | 79 |
| switch-a1 | ether4 | 3.866 | 7.867 | 79 | 156 |
| switch-a1 | host2 | 3.866 | 7.867 | 79 | 156 |
| switch-a1 | inter-pair | 3.866 | 7.867 | 155 | 79 |
| switch-a1 | mgmt | 3.866 | 7.867 | 29 | 28 |
| switch-a2 | ether1 | 3.866 | 7.866 | 32 | 27 |
| switch-a2 | ether2 | 3.866 | 7.866 | 10 | 86 |
| switch-a2 | ether3 | 3.866 | 7.866 | 42 | 42 |
| switch-a2 | ether4 | 3.866 | 7.866 | 41 | 42 |
| switch-a2 | host2 | 3.866 | 7.866 | 41 | 42 |
| switch-a2 | inter-pair | 3.866 | 7.866 | 42 | 42 |
| switch-a2 | mgmt | 3.866 | 7.866 | 32 | 27 |
| switch-b1 | ether1 | 3.866 | 7.867 | 34 | 27 |
| switch-b1 | ether2 | 3.866 | 7.867 | 86 | 10 |
| switch-b1 | ether3 | 3.866 | 7.867 | 79 | 155 |
| switch-b1 | ether4 | 3.866 | 7.867 | 155 | 80 |
| switch-b1 | host1 | 3.866 | 7.867 | 155 | 80 |
| switch-b1 | inter-pair | 3.866 | 7.867 | 79 | 155 |
| switch-b1 | mgmt | 3.866 | 7.867 | 34 | 27 |
| switch-b2 | ether1 | 3.867 | 7.867 | 31 | 26 |
| switch-b2 | ether2 | 3.867 | 7.867 | 10 | 86 |
| switch-b2 | ether3 | 3.867 | 7.867 | 41 | 42 |
| switch-b2 | ether4 | 3.867 | 7.867 | 41 | 42 |
| switch-b2 | host1 | 3.867 | 7.867 | 41 | 42 |
| switch-b2 | inter-pair | 3.867 | 7.867 | 41 | 42 |
| switch-b2 | mgmt | 3.867 | 7.867 | 31 | 26 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.867 | 40.959 | 360 | 297 |
| switch-a1 | ether2 | 7.867 | 40.959 | 414 | 118 |
| switch-a1 | ether3 | 7.867 | 40.959 | 740 | 442 |
| switch-a1 | ether4 | 7.867 | 40.959 | 430 | 804 |
| switch-a1 | bridge | 7.867 | 40.959 | 10 | 0 |
| switch-a1 | host2 | 7.867 | 40.959 | 430 | 804 |
| switch-a1 | inter-pair | 7.867 | 40.959 | 740 | 442 |
| switch-a1 | lo | 7.867 | 40.959 | 1 | 1 |
| switch-a1 | mgmt | 7.867 | 40.959 | 334 | 278 |
| switch-a2 | ether1 | 7.866 | 40.870 | 324 | 283 |
| switch-a2 | ether2 | 7.866 | 40.870 | 248 | 453 |
| switch-a2 | ether3 | 7.866 | 40.870 | 566 | 353 |
| switch-a2 | ether4 | 7.866 | 40.870 | 389 | 592 |
| switch-a2 | bridge | 7.866 | 40.870 | 4 | 0 |
| switch-a2 | host2 | 7.866 | 40.870 | 389 | 592 |
| switch-a2 | inter-pair | 7.866 | 40.870 | 566 | 353 |
| switch-a2 | lo | 7.866 | 40.870 | 1 | 1 |
| switch-a2 | mgmt | 7.866 | 40.870 | 326 | 283 |
| switch-b1 | ether1 | 7.867 | 40.871 | 338 | 301 |
| switch-b1 | ether2 | 7.867 | 40.871 | 471 | 241 |
| switch-b1 | ether3 | 7.867 | 40.871 | 538 | 798 |
| switch-b1 | ether4 | 7.867 | 40.871 | 801 | 596 |
| switch-b1 | host1 | 7.867 | 40.871 | 801 | 596 |
| switch-b1 | inter-pair | 7.867 | 40.871 | 538 | 798 |
| switch-b1 | lo | 7.867 | 40.871 | 1 | 1 |
| switch-b1 | mgmt | 7.867 | 40.871 | 340 | 300 |
| switch-b2 | ether1 | 7.867 | 40.872 | 336 | 301 |
| switch-b2 | ether2 | 7.867 | 40.872 | 241 | 471 |
| switch-b2 | ether3 | 7.867 | 40.872 | 353 | 566 |
| switch-b2 | ether4 | 7.867 | 40.872 | 570 | 350 |
| switch-b2 | host1 | 7.867 | 40.872 | 570 | 350 |
| switch-b2 | inter-pair | 7.867 | 40.872 | 353 | 566 |
| switch-b2 | lo | 7.867 | 40.872 | 1 | 1 |
| switch-b2 | mgmt | 7.867 | 40.872 | 338 | 300 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.959 | 43.959 | 26 | 23 |
| switch-a1 | ether2 | 40.959 | 43.959 | 64 | 6 |
| switch-a1 | ether3 | 40.959 | 43.959 | 119 | 61 |
| switch-a1 | ether4 | 40.959 | 43.959 | 61 | 119 |
| switch-a1 | host2 | 40.959 | 43.959 | 61 | 119 |
| switch-a1 | inter-pair | 40.959 | 43.959 | 119 | 61 |
| switch-a1 | mgmt | 40.959 | 43.959 | 26 | 23 |
| switch-a2 | ether1 | 40.870 | 43.870 | 24 | 23 |
| switch-a2 | ether2 | 40.870 | 43.870 | 8 | 66 |
| switch-a2 | ether3 | 40.870 | 43.870 | 31 | 31 |
| switch-a2 | ether4 | 40.870 | 43.870 | 31 | 31 |
| switch-a2 | host2 | 40.870 | 43.870 | 31 | 31 |
| switch-a2 | inter-pair | 40.870 | 43.870 | 31 | 31 |
| switch-a2 | mgmt | 40.870 | 43.870 | 24 | 23 |
| switch-b1 | ether1 | 40.871 | 43.871 | 24 | 22 |
| switch-b1 | ether2 | 40.871 | 43.871 | 66 | 8 |
| switch-b1 | ether3 | 40.871 | 43.871 | 60 | 117 |
| switch-b1 | ether4 | 40.871 | 43.871 | 118 | 60 |
| switch-b1 | host1 | 40.871 | 43.871 | 118 | 60 |
| switch-b1 | inter-pair | 40.871 | 43.871 | 60 | 117 |
| switch-b1 | mgmt | 40.871 | 43.871 | 24 | 22 |
| switch-b2 | ether1 | 40.872 | 43.873 | 22 | 22 |
| switch-b2 | ether2 | 40.872 | 43.873 | 8 | 66 |
| switch-b2 | ether3 | 40.872 | 43.873 | 31 | 31 |
| switch-b2 | ether4 | 40.872 | 43.873 | 31 | 31 |
| switch-b2 | host1 | 40.872 | 43.873 | 31 | 31 |
| switch-b2 | inter-pair | 40.872 | 43.873 | 31 | 31 |
| switch-b2 | mgmt | 40.872 | 43.873 | 22 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00054 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.0015 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.133 | 3.868 | 80 | 161 |
| host1 | eth2 | -0.133 | 3.868 | 42 | 42 |
| host2 | eth1 | -0.132 | 3.869 | 155 | 84 |
| host2 | eth2 | -0.132 | 3.869 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.868 | 7.868 | 82 | 159 |
| host1 | eth2 | 3.868 | 7.868 | 43 | 42 |
| host2 | eth1 | 3.869 | 7.870 | 160 | 81 |
| host2 | eth2 | 3.869 | 7.870 | 43 | 42 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.868 | 40.872 | 595 | 800 |
| host1 | eth2 | 7.868 | 40.872 | 349 | 569 |
| host2 | eth1 | 7.870 | 40.876 | 929 | 466 |
| host2 | eth2 | 7.870 | 40.876 | 591 | 388 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.872 | 43.872 | 61 | 119 |
| host1 | eth2 | 40.872 | 43.872 | 32 | 32 |
| host2 | eth1 | 40.876 | 43.876 | 119 | 60 |
| host2 | eth2 | 40.876 | 43.876 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 439 frames at one every 100 ms, 16 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 440 frames at one every 100 ms, 16 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.512049 to 46.2617 s, switch-a2 -0.479273 to 46.3027 s, switch-b1 -0.447157 to 46.3288 s, switch-b2 -0.409726 to 46.3606 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.084 | test | reboot-a-primary started in lab two-pair-strict |
| -0.542 | state | lab state before the test, try 1: pass |
| -0.512 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.479 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.447 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.410 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.401 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.145 | state | check before the steps: pass |
| -0.145 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.145 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.145 | state | All four switches run with spanning tree off. pass |
| -0.145 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.145 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.145 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.145 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.135 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.135 | state | watching host bonds on host1, host2 |
| -0.135 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.134 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.134 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.134 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:47:03 |
| -0.133 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:47:03 |
| -0.132 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8c:54:03 |
| -0.132 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:8c:54:03 |
| -0.111 | capture | started at host1:bond0 |
| -0.111 | capture | started at host1:eth1 |
| -0.111 | capture | started at host1:eth2 |
| -0.111 | capture | started at host1:via-secondaries |
| -0.111 | capture | started at host2:bond0 |
| -0.111 | capture | started at host2:eth1 |
| -0.111 | capture | started at switch-a1:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at switch-a2:eth1 |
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
| 4.389 | quiet window | clean |
| 4.389 | step | Baseline |
| 8.390 | step | Reboot switch-a1 |
| 8.477 | reboot | dispatching the reboot to switch-a1 |
| 8.515 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.515 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.516 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.516 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.520 | reboot | switch-a1 command returned: accepted |
| 8.633 | host2-to-host1 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.528 to 8.735 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 83, host1:eth2 59 of 83, host2:eth1 24 of 83, host2:eth2 59 of 83, switch-b1:eth2 0 of 83, switch-b2:eth2 59 of 83; lost replies seen at host1:eth1 59 of 83, host1:eth2 0 of 83, host2:eth1 7 of 83, host2:eth2 0 of 83, switch-b1:eth2 27 of 83, switch-b2:eth2 0 of 83 |
| 8.729 | host1-to-host2 | 82 pings lost at one ping every 100 ms, traffic stopped for 8.424 to 8.632 s, request absent at destination; lost requests seen at host1:eth1 82 of 82, host1:eth2 0 of 82, host2:eth1 7 of 82, host2:eth2 0 of 82, switch-b1:eth2 51 of 82, switch-b2:eth2 0 of 82 |
| 8.866 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.867 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 11.872 | host2 eth1 | eligible yes → no; between 10.872 and 11.927 s |
| 14.873 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:8c:54:03 → 00:00:00:00:00:00; between 13.873 and 14.939 s |
| 14.875 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.873 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:8c:54:03; between 15.873 and 16.928 s |
| 17.459 | switch-a1 log | interface,info lo link up |
| 17.459 | switch-a1 log | interface,info mgmt link up |
| 17.459 | switch-a1 log | interface,info inter-pair link up |
| 17.459 | switch-a1 log | interface,info host2 link up |
| 18.817 | host1-to-host2 | 46 pings lost at one ping every 100 ms, traffic stopped for 4.68 to 4.888 s, request absent at destination; lost requests seen at host1:eth1 46 of 46, host1:eth2 0 of 46, host2:eth1 0 of 46, host2:eth2 0 of 46, switch-b1:eth2 46 of 46, switch-b2:eth2 0 of 46 |
| 18.825 | host2-to-host1 | 46 pings lost at one ping every 100 ms, traffic stopped for 4.68 to 4.887 s, request absent at destination; lost requests seen at host1:eth1 0 of 46, host1:eth2 0 of 46, host2:eth1 44 of 46, host2:eth2 2 of 46, switch-b1:eth2 0 of 46, switch-b2:eth2 0 of 46 |
| 19.369 | recovery | full lab state after reboot of switch-a1: fail |
| 22.221 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.528 | switch-a1 log | interface,info inter-pair link down |
| 23.528 | switch-a1 log | interface,info inter-pair link up |
| 23.533 | switch-a1 log | interface,info host2 link down |
| 23.534 | switch-a1 log | interface,info host2 link up |
| 23.868 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.874 | host2 eth1 | eligible no → yes; between 22.873 and 23.928 s |
| 23.957 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.851 | recovery | full lab state after reboot of switch-a1: pass |
| 41.851 | step | Reboot recovery |
| 44.852 | state | MLAG-state sampling stopped |
| 44.852 | state | host-bond sampling stopped |
| 44.853 | steps | last step ended |
| 45.718 | state | check after the steps: pass |
| 45.718 | state | All four switches run RouterOS 7.26rc4. pass |
| 45.718 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 45.718 | state | All four switches run with spanning tree off. pass |
| 45.718 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 45.718 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 45.718 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 45.718 | state | Both cables of every host are eligible in its LACP bond. pass |
| 45.718 | streams | measurement ended; captures wait for final replies |
| 46.236 | stopped | captures and streams stopped |
| 46.262 | switch-a1 log | script,info networka reboot-a-primary end |
| 46.303 | switch-a2 log | script,info networka reboot-a-primary end |
| 46.329 | switch-b1 log | script,info networka reboot-a-primary end |
| 46.361 | switch-b2 log | script,info networka reboot-a-primary end |
| 46.363 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
