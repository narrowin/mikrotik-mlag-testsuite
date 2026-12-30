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
| Reboot switch-a2 | host1:via-secondaries → host2:bond0 | 5 s | 131 at one ping every 100 ms | 8.32101 to 8.52802 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 6 s at +9.37082 s.
- Full lab state was pass at +16.757 s, against a 60 s limit.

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
- switch-a1:eth1 · 182 frames (89 from 52:54:00:97:40:01, 93 from 52:54:00:e7:8a:01), most in 10 s: 67, from 22.9529 s (Reboot switch-a2), most in 1 s: 31 · pass.
- switch-a2:eth1 · 182 frames (89 from 52:54:00:97:40:01, 93 from 52:54:00:e7:8a:01), most in 10 s: 67, from 22.9529 s (Reboot switch-a2), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 216 frames (108 from 52:54:00:2b:19:01, 108 from 52:54:00:60:c3:01), most in 10 s: 52, from 25.4815 s (Reboot switch-a2), most in 1 s: 10 · pass.
- switch-b2:eth1 · 216 frames (108 from 52:54:00:2b:19:01, 108 from 52:54:00:60:c3:01), most in 10 s: 52, from 25.4815 s (Reboot switch-a2), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 45 samples, 0 unreachable, longest interval 1.00058 s.
- switch-a2 · 38 samples, 2 unreachable, longest interval 6.00003 s.
- switch-b1 · 45 samples, 0 unreachable, longest interval 1.00034 s.
- switch-b2 · 45 samples, 0 unreachable, longest interval 1.00028 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.725 s; first unreachable sample: switch-a2 at 8.726 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 16.948 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.275 | 3.725 | 157 | 115 |
| switch-a1 | ether2 | -0.275 | 3.725 | 129 | 36 |
| switch-a1 | ether3 | -0.275 | 3.725 | 165 | 100 |
| switch-a1 | ether4 | -0.275 | 3.725 | 104 | 162 |
| switch-a1 | host2 | -0.275 | 3.725 | 104 | 162 |
| switch-a1 | inter-pair | -0.275 | 3.725 | 165 | 100 |
| switch-a1 | lo | -0.275 | 3.725 | 1 | 1 |
| switch-a1 | mgmt | -0.275 | 3.725 | 159 | 110 |
| switch-a2 | ether1 | -0.275 | 3.726 | 135 | 110 |
| switch-a2 | ether2 | -0.275 | 3.726 | 44 | 138 |
| switch-a2 | ether3 | -0.275 | 3.726 | 52 | 51 |
| switch-a2 | ether4 | -0.275 | 3.726 | 54 | 49 |
| switch-a2 | host2 | -0.275 | 3.726 | 54 | 49 |
| switch-a2 | inter-pair | -0.275 | 3.726 | 52 | 51 |
| switch-a2 | lo | -0.275 | 3.726 | 1 | 1 |
| switch-a2 | mgmt | -0.275 | 3.726 | 137 | 103 |
| switch-b1 | ether1 | -0.274 | 3.726 | 141 | 105 |
| switch-b1 | ether2 | -0.274 | 3.726 | 99 | 23 |
| switch-b1 | ether3 | -0.274 | 3.726 | 85 | 157 |
| switch-b1 | ether4 | -0.274 | 3.726 | 160 | 81 |
| switch-b1 | host1 | -0.274 | 3.726 | 160 | 81 |
| switch-b1 | inter-pair | -0.274 | 3.726 | 85 | 157 |
| switch-b1 | lo | -0.274 | 3.726 | 1 | 1 |
| switch-b1 | mgmt | -0.274 | 3.726 | 143 | 105 |
| switch-b2 | ether1 | -0.274 | 3.726 | 145 | 109 |
| switch-b2 | ether2 | -0.274 | 3.726 | 25 | 104 |
| switch-b2 | ether3 | -0.274 | 3.726 | 47 | 47 |
| switch-b2 | ether4 | -0.274 | 3.726 | 51 | 45 |
| switch-b2 | host1 | -0.274 | 3.726 | 51 | 45 |
| switch-b2 | inter-pair | -0.274 | 3.726 | 47 | 47 |
| switch-b2 | lo | -0.274 | 3.726 | 1 | 1 |
| switch-b2 | mgmt | -0.274 | 3.726 | 147 | 109 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.725 | 7.725 | 30 | 29 |
| switch-a1 | ether2 | 3.725 | 7.725 | 88 | 10 |
| switch-a1 | ether3 | 3.725 | 7.725 | 159 | 82 |
| switch-a1 | ether4 | 3.725 | 7.725 | 82 | 160 |
| switch-a1 | host2 | 3.725 | 7.725 | 82 | 160 |
| switch-a1 | inter-pair | 3.725 | 7.725 | 159 | 82 |
| switch-a1 | mgmt | 3.725 | 7.725 | 30 | 29 |
| switch-a2 | ether1 | 3.726 | 7.726 | 31 | 28 |
| switch-a2 | ether2 | 3.726 | 7.726 | 10 | 88 |
| switch-a2 | ether3 | 3.726 | 7.726 | 42 | 43 |
| switch-a2 | ether4 | 3.726 | 7.726 | 43 | 43 |
| switch-a2 | host2 | 3.726 | 7.726 | 43 | 43 |
| switch-a2 | inter-pair | 3.726 | 7.726 | 42 | 43 |
| switch-a2 | mgmt | 3.726 | 7.726 | 31 | 28 |
| switch-b1 | ether1 | 3.726 | 7.726 | 32 | 29 |
| switch-b1 | ether2 | 3.726 | 7.726 | 88 | 10 |
| switch-b1 | ether3 | 3.726 | 7.726 | 82 | 159 |
| switch-b1 | ether4 | 3.726 | 7.726 | 160 | 82 |
| switch-b1 | host1 | 3.726 | 7.726 | 160 | 82 |
| switch-b1 | inter-pair | 3.726 | 7.726 | 82 | 159 |
| switch-b1 | mgmt | 3.726 | 7.726 | 32 | 28 |
| switch-b2 | ether1 | 3.726 | 7.726 | 29 | 26 |
| switch-b2 | ether2 | 3.726 | 7.726 | 10 | 88 |
| switch-b2 | ether3 | 3.726 | 7.726 | 43 | 42 |
| switch-b2 | ether4 | 3.726 | 7.726 | 43 | 43 |
| switch-b2 | host1 | 3.726 | 7.726 | 43 | 43 |
| switch-b2 | inter-pair | 3.726 | 7.726 | 43 | 42 |
| switch-b2 | mgmt | 3.726 | 7.726 | 29 | 26 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.725 | 40.725 | 303 | 249 |
| switch-a1 | ether2 | 7.725 | 40.725 | 719 | 86 |
| switch-a1 | ether3 | 7.725 | 40.725 | 1306 | 673 |
| switch-a1 | ether4 | 7.725 | 40.725 | 692 | 1315 |
| switch-a1 | bridge | 7.725 | 40.725 | 4 | 0 |
| switch-a1 | host2 | 7.725 | 40.725 | 692 | 1315 |
| switch-a1 | inter-pair | 7.725 | 40.725 | 1306 | 673 |
| switch-a1 | lo | 7.725 | 40.725 | 1 | 1 |
| switch-a1 | mgmt | 7.725 | 40.725 | 305 | 249 |
| switch-a2 | ether1 | 7.726 | 40.726 | 326 | 265 |
| switch-a2 | ether2 | 7.726 | 40.726 | 78 | 523 |
| switch-a2 | ether3 | 7.726 | 40.726 | 234 | 256 |
| switch-a2 | ether4 | 7.726 | 40.726 | 241 | 182 |
| switch-a2 | bridge | 7.726 | 40.726 | 10 | 0 |
| switch-a2 | host2 | 7.726 | 40.726 | 241 | 182 |
| switch-a2 | inter-pair | 7.726 | 40.726 | 234 | 256 |
| switch-a2 | lo | 7.726 | 40.726 | 1 | 1 |
| switch-a2 | mgmt | 7.726 | 40.726 | 300 | 247 |
| switch-b1 | ether1 | 7.726 | 40.726 | 304 | 262 |
| switch-b1 | ether2 | 7.726 | 40.726 | 726 | 121 |
| switch-b1 | ether3 | 7.726 | 40.726 | 673 | 1306 |
| switch-b1 | ether4 | 7.726 | 40.726 | 1309 | 669 |
| switch-b1 | host1 | 7.726 | 40.726 | 1309 | 669 |
| switch-b1 | inter-pair | 7.726 | 40.726 | 673 | 1306 |
| switch-b1 | lo | 7.726 | 40.726 | 1 | 1 |
| switch-b1 | mgmt | 7.726 | 40.726 | 306 | 262 |
| switch-b2 | ether1 | 7.726 | 40.726 | 307 | 270 |
| switch-b2 | ether2 | 7.726 | 40.726 | 121 | 726 |
| switch-b2 | ether3 | 7.726 | 40.726 | 319 | 256 |
| switch-b2 | ether4 | 7.726 | 40.726 | 260 | 348 |
| switch-b2 | host1 | 7.726 | 40.726 | 260 | 348 |
| switch-b2 | inter-pair | 7.726 | 40.726 | 319 | 256 |
| switch-b2 | lo | 7.726 | 40.726 | 1 | 1 |
| switch-b2 | mgmt | 7.726 | 40.726 | 309 | 269 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 40.725 | 43.725 | 26 | 23 |
| switch-a1 | ether2 | 40.725 | 43.725 | 66 | 8 |
| switch-a1 | ether3 | 40.725 | 43.725 | 119 | 60 |
| switch-a1 | ether4 | 40.725 | 43.725 | 60 | 119 |
| switch-a1 | host2 | 40.725 | 43.725 | 60 | 119 |
| switch-a1 | inter-pair | 40.725 | 43.725 | 119 | 60 |
| switch-a1 | mgmt | 40.725 | 43.725 | 26 | 23 |
| switch-a2 | ether1 | 40.726 | 43.726 | 26 | 15 |
| switch-a2 | ether2 | 40.726 | 43.726 | 6 | 64 |
| switch-a2 | ether3 | 40.726 | 43.726 | 32 | 32 |
| switch-a2 | ether4 | 40.726 | 43.726 | 32 | 32 |
| switch-a2 | host2 | 40.726 | 43.726 | 32 | 32 |
| switch-a2 | inter-pair | 40.726 | 43.726 | 32 | 32 |
| switch-a2 | mgmt | 40.726 | 43.726 | 26 | 15 |
| switch-b1 | ether1 | 40.726 | 43.726 | 25 | 23 |
| switch-b1 | ether2 | 40.726 | 43.726 | 64 | 6 |
| switch-b1 | ether3 | 40.726 | 43.726 | 60 | 119 |
| switch-b1 | ether4 | 40.726 | 43.726 | 118 | 61 |
| switch-b1 | host1 | 40.726 | 43.726 | 118 | 61 |
| switch-b1 | inter-pair | 40.726 | 43.726 | 60 | 119 |
| switch-b1 | mgmt | 40.726 | 43.726 | 25 | 23 |
| switch-b2 | ether1 | 40.726 | 43.726 | 22 | 19 |
| switch-b2 | ether2 | 40.726 | 43.726 | 6 | 64 |
| switch-b2 | ether3 | 40.726 | 43.726 | 31 | 31 |
| switch-b2 | ether4 | 40.726 | 43.726 | 31 | 32 |
| switch-b2 | host1 | 40.726 | 43.726 | 31 | 32 |
| switch-b2 | inter-pair | 40.726 | 43.726 | 31 | 31 |
| switch-b2 | mgmt | 40.726 | 43.726 | 22 | 19 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 45 samples, 0 unreachable, longest interval 1.00157 s.
- host2 · 45 samples, 0 unreachable, longest interval 1.00249 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.274 | 3.727 | 80 | 153 |
| host1 | eth2 | -0.274 | 3.727 | 41 | 46 |
| host2 | eth1 | -0.273 | 3.727 | 153 | 80 |
| host2 | eth2 | -0.273 | 3.727 | 41 | 44 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.727 | 7.727 | 80 | 156 |
| host1 | eth2 | 3.727 | 7.727 | 42 | 42 |
| host2 | eth1 | 3.727 | 7.730 | 156 | 80 |
| host2 | eth2 | 3.727 | 7.730 | 42 | 42 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.727 | 40.733 | 671 | 1313 |
| host1 | eth2 | 7.727 | 40.733 | 349 | 261 |
| host2 | eth1 | 7.730 | 40.734 | 1319 | 694 |
| host2 | eth2 | 7.730 | 40.734 | 205 | 264 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 40.733 | 43.733 | 61 | 116 |
| host1 | eth2 | 40.733 | 43.733 | 32 | 31 |
| host2 | eth1 | 40.734 | 43.734 | 119 | 60 |
| host2 | eth2 | 40.734 | 43.734 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 432 frames at one every 100 ms, 16 returned to the sender, 41 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 432 frames at one every 100 ms, 16 returned to the sender, 41 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.649207 to 45.5311 s, switch-a2 -0.618081 to 45.5704 s, switch-b1 -0.577278 to 45.6163 s, switch-b2 -0.538268 to 45.6543 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.253 | test | reboot-a-secondary started in lab two-pair |
| -0.679 | state | lab state before the test, try 1: pass |
| -0.649 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.618 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.577 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.538 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.528 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.286 | state | check before the steps: pass |
| -0.286 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.286 | state | All four switches run with spanning tree off. pass |
| -0.286 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.286 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.286 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.275 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.275 | state | watching host bonds on host1, host2 |
| -0.275 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.275 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.274 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.274 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.274 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:c3:03 |
| -0.274 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:c3:03 |
| -0.273 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:40:03 |
| -0.273 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:40:03 |
| -0.111 | capture | started at host1:bond0 |
| -0.111 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-secondaries |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b1:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.061 | capture | started at switch-b2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.302 | quiet window | clean |
| 4.302 | step | Baseline |
| 8.302 | step | Reboot switch-a2 |
| 8.386 | reboot | dispatching the reboot to switch-a2 |
| 8.426 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.426 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.428 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.428 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.429 | reboot | switch-a2 command returned: accepted |
| 8.627 | host1-via-secondaries-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.321 to 8.528 s, request absent at destination; lost requests seen at host1:eth1 0 of 81, host1:eth2 81 of 81, host2:eth1 0 of 81, host2:eth2 8 of 81, switch-b1:eth2 0 of 81, switch-b2:eth2 49 of 81 |
| 8.725 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.726 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.730 | host2 eth2 | eligible yes → no; between 10.730 and 11.780 s |
| 14.731 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:97:40:03 → 00:00:00:00:00:00; between 13.730 and 14.780 s |
| 15.726 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.731 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:e7:8a:03; between 15.730 and 16.785 s |
| 18.508 | host1-via-secondaries-to-host2 | 50 pings lost at one ping every 100 ms, traffic stopped for 5.095 to 5.303 s, request absent at destination; lost requests seen at host1:eth1 0 of 50, host1:eth2 50 of 50, host2:eth1 0 of 50, host2:eth2 0 of 50, switch-b1:eth2 0 of 50, switch-b2:eth2 50 of 50 |
| 18.947 | recovery | full lab state after reboot of switch-a2: fail |
| 21.950 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.433 | switch-a2 log | interface,info inter-pair link down |
| 23.433 | switch-a2 log | interface,info inter-pair link up |
| 23.437 | switch-a2 log | interface,info host2 link down |
| 23.439 | switch-a2 log | interface,info host2 link up |
| 23.725 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.726 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.732 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:e7:8a:03 → 52:54:00:97:40:03; between 22.731 and 23.786 s |
| 24.732 | host2 eth2 | eligible no → yes; between 23.732 and 24.786 s |
| 25.143 | recovery | full lab state after reboot of switch-a2: pass |
| 41.143 | step | Reboot recovery |
| 44.144 | state | MLAG-state sampling stopped |
| 44.144 | state | host-bond sampling stopped |
| 44.144 | steps | last step ended |
| 44.986 | state | check after the steps: pass |
| 44.986 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 44.986 | state | All four switches run with spanning tree off. pass |
| 44.986 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 44.986 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 44.986 | state | Both cables of every host are eligible in its LACP bond. pass |
| 44.986 | streams | measurement ended; captures wait for final replies |
| 45.500 | stopped | captures and streams stopped |
| 45.531 | switch-a1 log | script,info networka reboot-a-secondary end |
| 45.570 | switch-a2 log | script,info networka reboot-a-secondary end |
| 45.616 | switch-b1 log | script,info networka reboot-a-secondary end |
| 45.654 | switch-b2 log | script,info networka reboot-a-secondary end |
| 45.662 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
