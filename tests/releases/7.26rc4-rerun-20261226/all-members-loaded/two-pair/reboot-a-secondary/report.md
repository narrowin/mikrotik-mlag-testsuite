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
| Reboot switch-a2 | host1:via-secondaries → host2:bond0 | 5 s | 139 at one ping every 100 ms | 13.833 to 14.039 s | fail |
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

- Uptime before dispatch was 231 s. The switch reported 4 s at +7.28709 s.
- Full lab state was pass at +20.8689 s, against a 60 s limit.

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
- switch-a1:eth1 · 204 frames (99 from 52:54:00:5e:2c:01, 105 from 52:54:00:d0:78:01), most in 10 s: 67, from 22.6845 s (Reboot switch-a2), most in 1 s: 31 · pass.
- switch-a2:eth1 · 204 frames (99 from 52:54:00:5e:2c:01, 105 from 52:54:00:d0:78:01), most in 10 s: 67, from 22.6845 s (Reboot switch-a2), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 236 frames (118 from 52:54:00:07:75:01, 118 from 52:54:00:38:e3:01), most in 10 s: 54, from 8.46994 s (Reboot switch-a2), most in 1 s: 11 · pass.
- switch-b2:eth1 · 236 frames (118 from 52:54:00:07:75:01, 118 from 52:54:00:38:e3:01), most in 10 s: 54, from 8.46994 s (Reboot switch-a2), most in 1 s: 11 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.0002 s.
- switch-a2 · 45 samples, 2 unreachable, longest interval 5.00874 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.0004 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00064 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.861 s; first unreachable sample: switch-a2 at 8.862 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 22.561 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.139 | 3.861 | 31 | 28 |
| switch-a1 | ether2 | -0.139 | 3.861 | 84 | 14 |
| switch-a1 | ether3 | -0.139 | 3.861 | 151 | 78 |
| switch-a1 | ether4 | -0.139 | 3.861 | 77 | 152 |
| switch-a1 | host2 | -0.139 | 3.861 | 77 | 152 |
| switch-a1 | inter-pair | -0.139 | 3.861 | 151 | 78 |
| switch-a1 | mgmt | -0.139 | 3.861 | 31 | 28 |
| switch-a2 | ether1 | -0.139 | 3.861 | 130 | 97 |
| switch-a2 | ether2 | -0.139 | 3.861 | 14 | 66 |
| switch-a2 | ether3 | -0.139 | 3.861 | 31 | 37 |
| switch-a2 | ether4 | -0.139 | 3.861 | 36 | 32 |
| switch-a2 | host2 | -0.139 | 3.861 | 36 | 32 |
| switch-a2 | inter-pair | -0.139 | 3.861 | 31 | 37 |
| switch-a2 | mgmt | -0.139 | 3.861 | 130 | 97 |
| switch-b1 | ether1 | -0.139 | 3.861 | 32 | 29 |
| switch-b1 | ether2 | -0.139 | 3.861 | 86 | 15 |
| switch-b1 | ether3 | -0.139 | 3.861 | 80 | 155 |
| switch-b1 | ether4 | -0.139 | 3.861 | 156 | 80 |
| switch-b1 | host1 | -0.139 | 3.861 | 156 | 80 |
| switch-b1 | inter-pair | -0.139 | 3.861 | 80 | 155 |
| switch-b1 | mgmt | -0.139 | 3.861 | 32 | 29 |
| switch-b2 | ether1 | -0.139 | 3.862 | 53 | 45 |
| switch-b2 | ether2 | -0.139 | 3.862 | 13 | 76 |
| switch-b2 | ether3 | -0.139 | 3.862 | 43 | 38 |
| switch-b2 | ether4 | -0.139 | 3.862 | 43 | 38 |
| switch-b2 | host1 | -0.139 | 3.862 | 43 | 38 |
| switch-b2 | inter-pair | -0.139 | 3.862 | 43 | 38 |
| switch-b2 | lo | -0.139 | 3.862 | 1 | 1 |
| switch-b2 | mgmt | -0.139 | 3.862 | 55 | 47 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.861 | 7.861 | 30 | 26 |
| switch-a1 | ether2 | 3.861 | 7.861 | 84 | 8 |
| switch-a1 | ether3 | 3.861 | 7.861 | 156 | 79 |
| switch-a1 | ether4 | 3.861 | 7.861 | 80 | 156 |
| switch-a1 | host2 | 3.861 | 7.861 | 80 | 156 |
| switch-a1 | inter-pair | 3.861 | 7.861 | 156 | 79 |
| switch-a1 | mgmt | 3.861 | 7.861 | 30 | 26 |
| switch-a2 | ether1 | 3.861 | 7.862 | 27 | 26 |
| switch-a2 | ether2 | 3.861 | 7.862 | 8 | 86 |
| switch-a2 | ether3 | 3.861 | 7.862 | 43 | 42 |
| switch-a2 | ether4 | 3.861 | 7.862 | 43 | 43 |
| switch-a2 | host2 | 3.861 | 7.862 | 43 | 43 |
| switch-a2 | inter-pair | 3.861 | 7.862 | 43 | 42 |
| switch-a2 | mgmt | 3.861 | 7.862 | 27 | 26 |
| switch-b1 | ether1 | 3.861 | 7.862 | 29 | 28 |
| switch-b1 | ether2 | 3.861 | 7.862 | 84 | 8 |
| switch-b1 | ether3 | 3.861 | 7.862 | 79 | 156 |
| switch-b1 | ether4 | 3.861 | 7.862 | 155 | 80 |
| switch-b1 | host1 | 3.861 | 7.862 | 155 | 80 |
| switch-b1 | inter-pair | 3.861 | 7.862 | 79 | 156 |
| switch-b1 | mgmt | 3.861 | 7.862 | 29 | 28 |
| switch-b2 | ether1 | 3.862 | 7.862 | 30 | 29 |
| switch-b2 | ether2 | 3.862 | 7.862 | 10 | 86 |
| switch-b2 | ether3 | 3.862 | 7.862 | 42 | 41 |
| switch-b2 | ether4 | 3.862 | 7.862 | 42 | 42 |
| switch-b2 | host1 | 3.862 | 7.862 | 42 | 42 |
| switch-b2 | inter-pair | 3.862 | 7.862 | 42 | 41 |
| switch-b2 | mgmt | 3.862 | 7.862 | 30 | 29 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.861 | 44.865 | 374 | 298 |
| switch-a1 | ether2 | 7.861 | 44.865 | 794 | 98 |
| switch-a1 | ether3 | 7.861 | 44.865 | 1464 | 751 |
| switch-a1 | ether4 | 7.861 | 44.865 | 765 | 1469 |
| switch-a1 | bridge | 7.861 | 44.865 | 4 | 0 |
| switch-a1 | host2 | 7.861 | 44.865 | 765 | 1469 |
| switch-a1 | inter-pair | 7.861 | 44.865 | 1464 | 751 |
| switch-a1 | lo | 7.861 | 44.865 | 1 | 1 |
| switch-a1 | mgmt | 7.861 | 44.865 | 375 | 297 |
| switch-a2 | ether1 | 7.862 | 44.937 | 419 | 342 |
| switch-a2 | ether2 | 7.862 | 44.937 | 89 | 657 |
| switch-a2 | ether3 | 7.862 | 44.937 | 301 | 308 |
| switch-a2 | ether4 | 7.862 | 44.937 | 274 | 232 |
| switch-a2 | bridge | 7.862 | 44.937 | 10 | 0 |
| switch-a2 | host2 | 7.862 | 44.937 | 274 | 232 |
| switch-a2 | inter-pair | 7.862 | 44.937 | 301 | 308 |
| switch-a2 | lo | 7.862 | 44.937 | 2 | 2 |
| switch-a2 | mgmt | 7.862 | 44.937 | 395 | 326 |
| switch-b1 | ether1 | 7.862 | 44.866 | 377 | 321 |
| switch-b1 | ether2 | 7.862 | 44.866 | 809 | 121 |
| switch-b1 | ether3 | 7.862 | 44.866 | 751 | 1464 |
| switch-b1 | ether4 | 7.862 | 44.866 | 1467 | 747 |
| switch-b1 | host1 | 7.862 | 44.866 | 1467 | 747 |
| switch-b1 | inter-pair | 7.862 | 44.866 | 751 | 1464 |
| switch-b1 | lo | 7.862 | 44.866 | 1 | 1 |
| switch-b1 | mgmt | 7.862 | 44.866 | 379 | 321 |
| switch-b2 | ether1 | 7.862 | 44.867 | 369 | 321 |
| switch-b2 | ether2 | 7.862 | 44.867 | 121 | 809 |
| switch-b2 | ether3 | 7.862 | 44.867 | 352 | 317 |
| switch-b2 | ether4 | 7.862 | 44.867 | 284 | 391 |
| switch-b2 | host1 | 7.862 | 44.867 | 284 | 391 |
| switch-b2 | inter-pair | 7.862 | 44.867 | 352 | 317 |
| switch-b2 | lo | 7.862 | 44.867 | 1 | 1 |
| switch-b2 | mgmt | 7.862 | 44.867 | 371 | 321 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.865 | 47.865 | 24 | 18 |
| switch-a1 | ether2 | 44.865 | 47.865 | 69 | 6 |
| switch-a1 | ether3 | 44.865 | 47.865 | 123 | 61 |
| switch-a1 | ether4 | 44.865 | 47.865 | 65 | 119 |
| switch-a1 | host2 | 44.865 | 47.865 | 65 | 119 |
| switch-a1 | inter-pair | 44.865 | 47.865 | 123 | 61 |
| switch-a1 | lo | 44.865 | 47.865 | 1 | 1 |
| switch-a1 | mgmt | 44.865 | 47.865 | 26 | 20 |
| switch-a2 | ether1 | 44.937 | 47.937 | 24 | 24 |
| switch-a2 | ether2 | 44.937 | 47.937 | 6 | 69 |
| switch-a2 | ether3 | 44.937 | 47.937 | 31 | 32 |
| switch-a2 | ether4 | 44.937 | 47.937 | 31 | 31 |
| switch-a2 | host2 | 44.937 | 47.937 | 31 | 31 |
| switch-a2 | inter-pair | 44.937 | 47.937 | 31 | 32 |
| switch-a2 | mgmt | 44.937 | 47.937 | 24 | 24 |
| switch-b1 | ether1 | 44.866 | 47.866 | 25 | 17 |
| switch-b1 | ether2 | 44.866 | 47.866 | 68 | 6 |
| switch-b1 | ether3 | 44.866 | 47.866 | 61 | 123 |
| switch-b1 | ether4 | 44.866 | 47.866 | 123 | 61 |
| switch-b1 | host1 | 44.866 | 47.866 | 123 | 61 |
| switch-b1 | inter-pair | 44.866 | 47.866 | 61 | 123 |
| switch-b1 | mgmt | 44.866 | 47.866 | 25 | 17 |
| switch-b2 | ether1 | 44.867 | 47.867 | 24 | 21 |
| switch-b2 | ether2 | 44.867 | 47.867 | 6 | 64 |
| switch-b2 | ether3 | 44.867 | 47.867 | 31 | 32 |
| switch-b2 | ether4 | 44.867 | 47.867 | 31 | 32 |
| switch-b2 | host1 | 44.867 | 47.867 | 31 | 32 |
| switch-b2 | inter-pair | 44.867 | 47.867 | 31 | 32 |
| switch-b2 | mgmt | 44.867 | 47.867 | 24 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00036 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.0062 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.138 | 3.863 | 80 | 156 |
| host1 | eth2 | -0.138 | 3.863 | 42 | 47 |
| host2 | eth1 | -0.137 | 3.863 | 156 | 79 |
| host2 | eth2 | -0.137 | 3.863 | 42 | 46 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.863 | 7.863 | 82 | 160 |
| host1 | eth2 | 3.863 | 7.863 | 43 | 42 |
| host2 | eth1 | 3.863 | 7.863 | 160 | 82 |
| host2 | eth2 | 3.863 | 7.863 | 43 | 42 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.863 | 44.866 | 747 | 1464 |
| host1 | eth2 | 7.863 | 44.866 | 392 | 284 |
| host2 | eth1 | 7.863 | 44.876 | 1467 | 765 |
| host2 | eth2 | 7.863 | 44.876 | 247 | 290 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.866 | 47.867 | 59 | 121 |
| host1 | eth2 | 44.866 | 47.867 | 31 | 31 |
| host2 | eth1 | 44.876 | 47.876 | 117 | 63 |
| host2 | eth2 | 44.876 | 47.876 | 31 | 30 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 473 frames at one every 100 ms, 16 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 474 frames at one every 100 ms, 16 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.504936 to 49.8022 s, switch-a2 -0.483015 to 49.8328 s, switch-b1 -0.454465 to 49.8669 s, switch-b2 -0.410661 to 49.9112 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.086 | test | reboot-a-secondary started in lab two-pair |
| -0.528 | state | lab state before the test, try 1: pass |
| -0.505 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.483 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.454 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.411 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.406 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.153 | state | check before the steps: pass |
| -0.153 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.153 | state | All four switches run with spanning tree off. pass |
| -0.153 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.153 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.153 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.140 | state | watching host bonds on host1, host2 |
| -0.139 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.139 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.138 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:75:03 |
| -0.138 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:07:75:03 |
| -0.137 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:2c:03 |
| -0.137 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5e:2c:03 |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.114 | capture | started at host1:eth2 |
| -0.113 | capture | started at host1:via-secondaries |
| -0.113 | capture | started at host2:bond0 |
| -0.113 | capture | started at host2:eth1 |
| -0.113 | capture | started at host2:eth2 |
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
| 4.466 | quiet window | clean |
| 4.466 | step | Baseline |
| 8.466 | step | Reboot switch-a2 |
| 8.539 | reboot | dispatching the reboot to switch-a2 |
| 8.576 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.576 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.577 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.577 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.583 | reboot | switch-a2 command returned: accepted |
| 8.729 | host1-via-secondaries-to-host2 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.833 to 14.039 s, request absent at destination; lost requests seen at host1:eth1 0 of 134, host1:eth2 134 of 134, host2:eth1 0 of 134, host2:eth2 0 of 134, switch-b1:eth2 0 of 134, switch-b2:eth2 87 of 134 |
| 8.861 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.862 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.866 | host2 eth2 | eligible yes → no; between 10.866 and 11.931 s |
| 14.867 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:5e:2c:03 → 52:54:00:d0:78:03; between 13.867 and 14.919 s |
| 14.871 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.932 | switch-a2 log | interface,info lo link up |
| 14.932 | switch-a2 log | interface,info mgmt link up |
| 14.932 | switch-a2 log | interface,info inter-pair link up |
| 14.932 | switch-a2 log | interface,info host2 link up |
| 17.048 | recovery | full lab state after reboot of switch-a2: fail |
| 19.679 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.226 | recovery | full lab state after reboot of switch-a2: fail |
| 23.582 | switch-a2 log | interface,info inter-pair link down |
| 23.582 | switch-a2 log | interface,info inter-pair link up |
| 23.586 | switch-a2 log | interface,info host2 link down |
| 23.588 | switch-a2 log | interface,info host2 link up |
| 23.593 | host1-via-secondaries-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.415 to 0.624 s, request absent at destination; lost requests seen at host1:eth1 0 of 5, host1:eth2 5 of 5, host2:eth1 0 of 5, host2:eth2 0 of 5, switch-b1:eth2 0 of 5, switch-b2:eth2 5 of 5 |
| 23.863 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.868 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:d0:78:03 → 52:54:00:5e:2c:03; between 22.868 and 23.933 s |
| 23.935 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.868 | host2 eth2 | eligible no → yes; between 23.868 and 24.923 s |
| 29.408 | recovery | full lab state after reboot of switch-a2: pass |
| 45.409 | step | Reboot recovery |
| 48.409 | state | MLAG-state sampling stopped |
| 48.409 | state | host-bond sampling stopped |
| 48.410 | steps | last step ended |
| 49.257 | state | check after the steps: pass |
| 49.257 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.257 | state | All four switches run with spanning tree off. pass |
| 49.257 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.257 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.257 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.257 | streams | measurement ended; captures wait for final replies |
| 49.772 | stopped | captures and streams stopped |
| 49.802 | switch-a1 log | script,info networka reboot-a-secondary end |
| 49.833 | switch-a2 log | script,info networka reboot-a-secondary end |
| 49.867 | switch-b1 log | script,info networka reboot-a-secondary end |
| 49.911 | switch-b2 log | script,info networka reboot-a-secondary end |
| 49.914 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
