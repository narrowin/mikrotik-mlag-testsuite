# FAIL — reboot-a-secondary-cables-down

Reboot switch-a2 in its checked role as pair A's MLAG secondary. Its data cables go down at the guest reset and come back as RouterOS starts each port. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with each path checked in both directions before the reboot.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a2 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 109 at one ping every 100 ms | 11.0266 to 11.231 s | fail |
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

Reboot switch-a2 with its cables down · pass

- Uptime before dispatch was 56 s. The switch reported 8 s at +11.3596 s.
- QEMU reported the switch's reset at +0.304505 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.388774 s.
- The switch started its port behind switch-a2:eth1 at +6.25445 s, and that cable was up at both ends by +6.29616 s.
- The switch started its port behind switch-a2:eth2 at +6.25606 s, and that cable was up at both ends by +6.30212 s.
- The switch started its port behind switch-a2:eth3 at +6.28143 s, and that cable was up at both ends by +6.31478 s.
- Full lab state was pass at +19.6627 s, against a 60 s limit.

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
- switch-a1:eth1 · 197 frames (96 from 52:54:00:59:9e:01, 101 from 52:54:00:d9:83:01), most in 10 s: 68, from 23.6701 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 197 frames (96 from 52:54:00:59:9e:01, 101 from 52:54:00:d9:83:01), most in 10 s: 68, from 23.6701 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 236 frames (118 from 52:54:00:b1:55:01, 118 from 52:54:00:ba:aa:01), most in 10 s: 56, from 0.922354 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 236 frames (118 from 52:54:00:b1:55:01, 118 from 52:54:00:ba:aa:01), most in 10 s: 56, from 0.922361 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 42 samples, 2 unreachable, longest interval 6.00001 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00053 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.0009 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.813 s; first unreachable sample: switch-a2 at 8.814 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 26.006 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.187 | 3.813 | 173 | 131 |
| switch-a1 | ether2 | -0.187 | 3.813 | 97 | 21 |
| switch-a1 | ether3 | -0.187 | 3.813 | 159 | 86 |
| switch-a1 | ether4 | -0.187 | 3.813 | 89 | 155 |
| switch-a1 | host2 | -0.187 | 3.813 | 89 | 155 |
| switch-a1 | inter-pair | -0.187 | 3.813 | 159 | 86 |
| switch-a1 | lo | -0.187 | 3.813 | 1 | 1 |
| switch-a1 | mgmt | -0.187 | 3.813 | 175 | 131 |
| switch-a2 | ether1 | -0.187 | 3.814 | 177 | 123 |
| switch-a2 | ether2 | -0.187 | 3.814 | 19 | 95 |
| switch-a2 | ether3 | -0.187 | 3.814 | 47 | 48 |
| switch-a2 | ether4 | -0.187 | 3.814 | 51 | 42 |
| switch-a2 | host2 | -0.187 | 3.814 | 51 | 42 |
| switch-a2 | inter-pair | -0.187 | 3.814 | 47 | 48 |
| switch-a2 | lo | -0.187 | 3.814 | 1 | 1 |
| switch-a2 | mgmt | -0.187 | 3.814 | 179 | 123 |
| switch-b1 | ether1 | -0.186 | 3.814 | 191 | 129 |
| switch-b1 | ether2 | -0.186 | 3.814 | 100 | 24 |
| switch-b1 | ether3 | -0.186 | 3.814 | 87 | 160 |
| switch-b1 | ether4 | -0.186 | 3.814 | 163 | 82 |
| switch-b1 | host1 | -0.186 | 3.814 | 163 | 82 |
| switch-b1 | inter-pair | -0.186 | 3.814 | 87 | 160 |
| switch-b1 | lo | -0.186 | 3.814 | 1 | 1 |
| switch-b1 | mgmt | -0.186 | 3.814 | 193 | 129 |
| switch-b2 | ether1 | -0.185 | 3.815 | 181 | 127 |
| switch-b2 | ether2 | -0.185 | 3.815 | 24 | 100 |
| switch-b2 | ether3 | -0.185 | 3.815 | 49 | 49 |
| switch-b2 | ether4 | -0.185 | 3.815 | 54 | 44 |
| switch-b2 | host1 | -0.185 | 3.815 | 54 | 44 |
| switch-b2 | inter-pair | -0.185 | 3.815 | 49 | 49 |
| switch-b2 | lo | -0.185 | 3.815 | 1 | 1 |
| switch-b2 | mgmt | -0.185 | 3.815 | 183 | 127 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.813 | 7.813 | 34 | 28 |
| switch-a1 | ether2 | 3.813 | 7.813 | 90 | 10 |
| switch-a1 | ether3 | 3.813 | 7.813 | 161 | 82 |
| switch-a1 | ether4 | 3.813 | 7.813 | 83 | 161 |
| switch-a1 | host2 | 3.813 | 7.813 | 83 | 161 |
| switch-a1 | inter-pair | 3.813 | 7.813 | 161 | 82 |
| switch-a1 | mgmt | 3.813 | 7.813 | 34 | 28 |
| switch-a2 | ether1 | 3.814 | 7.814 | 34 | 27 |
| switch-a2 | ether2 | 3.814 | 7.814 | 10 | 90 |
| switch-a2 | ether3 | 3.814 | 7.814 | 43 | 42 |
| switch-a2 | ether4 | 3.814 | 7.814 | 43 | 43 |
| switch-a2 | host2 | 3.814 | 7.814 | 43 | 43 |
| switch-a2 | inter-pair | 3.814 | 7.814 | 43 | 42 |
| switch-a2 | mgmt | 3.814 | 7.814 | 34 | 26 |
| switch-b1 | ether1 | 3.814 | 7.814 | 27 | 21 |
| switch-b1 | ether2 | 3.814 | 7.814 | 67 | 8 |
| switch-b1 | ether3 | 3.814 | 7.814 | 61 | 118 |
| switch-b1 | ether4 | 3.814 | 7.814 | 119 | 62 |
| switch-b1 | host1 | 3.814 | 7.814 | 161 | 83 |
| switch-b1 | inter-pair | 3.814 | 7.814 | 82 | 161 |
| switch-b1 | mgmt | 3.814 | 7.814 | 36 | 27 |
| switch-b2 | ether1 | 3.815 | 7.815 | 35 | 29 |
| switch-b2 | ether2 | 3.815 | 7.815 | 10 | 90 |
| switch-b2 | ether3 | 3.815 | 7.815 | 42 | 43 |
| switch-b2 | ether4 | 3.815 | 7.815 | 42 | 43 |
| switch-b2 | host1 | 3.815 | 7.815 | 42 | 43 |
| switch-b2 | inter-pair | 3.815 | 7.815 | 42 | 43 |
| switch-b2 | mgmt | 3.815 | 7.815 | 35 | 28 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.813 | 43.813 | 376 | 318 |
| switch-a1 | ether2 | 7.813 | 43.813 | 643 | 83 |
| switch-a1 | ether3 | 7.813 | 43.813 | 1480 | 790 |
| switch-a1 | ether4 | 7.813 | 43.813 | 795 | 1478 |
| switch-a1 | bridge | 7.813 | 43.813 | 4 | 0 |
| switch-a1 | host2 | 7.813 | 43.813 | 795 | 1478 |
| switch-a1 | inter-pair | 7.813 | 43.813 | 1480 | 790 |
| switch-a1 | lo | 7.813 | 43.813 | 1 | 1 |
| switch-a1 | mgmt | 7.813 | 43.813 | 378 | 317 |
| switch-a2 | ether1 | 7.814 | 43.814 | 370 | 306 |
| switch-a2 | ether2 | 7.814 | 43.814 | 71 | 518 |
| switch-a2 | ether3 | 7.814 | 43.814 | 191 | 306 |
| switch-a2 | ether4 | 7.814 | 43.814 | 213 | 188 |
| switch-a2 | bridge | 7.814 | 43.814 | 8 | 0 |
| switch-a2 | host2 | 7.814 | 43.814 | 213 | 188 |
| switch-a2 | inter-pair | 7.814 | 43.814 | 191 | 306 |
| switch-a2 | lo | 7.814 | 43.814 | 1 | 1 |
| switch-a2 | mgmt | 7.814 | 43.814 | 342 | 284 |
| switch-b1 | ether1 | 7.814 | 43.814 | 364 | 307 |
| switch-b1 | ether2 | 7.814 | 43.814 | 790 | 158 |
| switch-b1 | ether3 | 7.814 | 43.814 | 790 | 1482 |
| switch-b1 | ether4 | 7.814 | 43.814 | 1485 | 730 |
| switch-b1 | host1 | 7.814 | 43.814 | 1443 | 709 |
| switch-b1 | inter-pair | 7.814 | 43.814 | 769 | 1439 |
| switch-b1 | lo | 7.814 | 43.814 | 1 | 1 |
| switch-b1 | mgmt | 7.814 | 43.814 | 357 | 300 |
| switch-b2 | ether1 | 7.815 | 43.815 | 370 | 324 |
| switch-b2 | ether2 | 7.815 | 43.815 | 158 | 789 |
| switch-b2 | ether3 | 7.815 | 43.815 | 327 | 216 |
| switch-b2 | ether4 | 7.815 | 43.815 | 228 | 382 |
| switch-b2 | host1 | 7.815 | 43.815 | 228 | 382 |
| switch-b2 | inter-pair | 7.815 | 43.815 | 327 | 216 |
| switch-b2 | lo | 7.815 | 43.815 | 1 | 1 |
| switch-b2 | mgmt | 7.815 | 43.815 | 371 | 323 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.813 | 46.813 | 25 | 19 |
| switch-a1 | ether2 | 43.813 | 46.813 | 64 | 11 |
| switch-a1 | ether3 | 43.813 | 46.813 | 119 | 61 |
| switch-a1 | ether4 | 43.813 | 46.813 | 61 | 119 |
| switch-a1 | host2 | 43.813 | 46.813 | 61 | 119 |
| switch-a1 | inter-pair | 43.813 | 46.813 | 119 | 61 |
| switch-a1 | mgmt | 43.813 | 46.813 | 26 | 19 |
| switch-a2 | ether1 | 43.814 | 46.814 | 23 | 21 |
| switch-a2 | ether2 | 43.814 | 46.814 | 13 | 64 |
| switch-a2 | ether3 | 43.814 | 46.814 | 36 | 30 |
| switch-a2 | ether4 | 43.814 | 46.814 | 36 | 31 |
| switch-a2 | host2 | 43.814 | 46.814 | 36 | 31 |
| switch-a2 | inter-pair | 43.814 | 46.814 | 36 | 30 |
| switch-a2 | lo | 43.814 | 46.814 | 1 | 1 |
| switch-a2 | mgmt | 43.814 | 46.814 | 25 | 23 |
| switch-b1 | ether1 | 43.814 | 46.814 | 33 | 27 |
| switch-b1 | ether2 | 43.814 | 46.814 | 88 | 14 |
| switch-b1 | ether3 | 43.814 | 46.814 | 82 | 160 |
| switch-b1 | ether4 | 43.814 | 46.814 | 160 | 82 |
| switch-b1 | host1 | 43.814 | 46.814 | 160 | 82 |
| switch-b1 | inter-pair | 43.814 | 46.814 | 82 | 160 |
| switch-b1 | mgmt | 43.814 | 46.814 | 33 | 27 |
| switch-b2 | ether1 | 43.815 | 46.815 | 27 | 22 |
| switch-b2 | ether2 | 43.815 | 46.815 | 12 | 66 |
| switch-b2 | ether3 | 43.815 | 46.815 | 31 | 37 |
| switch-b2 | ether4 | 43.815 | 46.815 | 36 | 32 |
| switch-b2 | host1 | 43.815 | 46.815 | 36 | 32 |
| switch-b2 | inter-pair | 43.815 | 46.815 | 31 | 37 |
| switch-b2 | mgmt | 43.815 | 46.815 | 27 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00197 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.0006 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.185 | 3.817 | 79 | 163 |
| host1 | eth2 | -0.185 | 3.817 | 41 | 51 |
| host2 | eth1 | -0.184 | 3.817 | 155 | 87 |
| host2 | eth2 | -0.184 | 3.817 | 41 | 51 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.817 | 7.819 | 81 | 157 |
| host1 | eth2 | 3.817 | 7.819 | 42 | 41 |
| host2 | eth1 | 3.817 | 7.817 | 157 | 81 |
| host2 | eth2 | 3.817 | 7.817 | 42 | 41 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.819 | 43.826 | 730 | 1484 |
| host1 | eth2 | 7.819 | 43.826 | 382 | 228 |
| host2 | eth1 | 7.817 | 43.822 | 1479 | 796 |
| host2 | eth2 | 7.817 | 43.822 | 207 | 239 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.826 | 46.826 | 61 | 119 |
| host1 | eth2 | 43.826 | 46.826 | 32 | 36 |
| host2 | eth1 | 43.822 | 46.823 | 118 | 60 |
| host2 | eth2 | 43.822 | 46.823 | 32 | 37 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 463 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 463 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.608924 to 48.7458 s, switch-a2 -0.579585 to 48.7742 s, switch-b1 -0.545354 to 48.8177 s, switch-b2 -0.511267 to 48.845 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.408 | test | reboot-a-secondary-cables-down started in lab two-pair |
| -0.639 | state | lab state before the test, try 1: pass |
| -0.609 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.580 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.545 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.511 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.508 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.200 | state | check before the steps: pass |
| -0.200 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.200 | state | All four switches run with spanning tree off. pass |
| -0.200 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.200 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.200 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.200 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.200 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.187 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.187 | state | watching host bonds on host1, host2 |
| -0.187 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.187 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.186 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.185 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:ba:aa:03 |
| -0.185 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:ba:aa:03 |
| -0.185 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.184 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:59:9e:03 |
| -0.184 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:59:9e:03 |
| -0.113 | capture | started at host1:bond0 |
| -0.113 | capture | started at switch-a1:eth1 |
| -0.113 | capture | started at switch-b2:eth2 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host1:via-secondaries |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.507 | quiet window | clean |
| 4.508 | step | Baseline |
| 8.508 | step | Reboot switch-a2 with its cables down |
| 8.623 | reboot | dispatching the reboot to switch-a2 |
| 8.665 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.665 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.666 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.666 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.678 | reboot | switch-a2 command returned: accepted |
| 8.813 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.814 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.822 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 8.928 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.007 | cable | switch-a2:eth3 set down |
| 9.009 | cable | switch-a2:eth2 set down |
| 9.009 | cable | switch-a2:eth2 down at both ends |
| 9.011 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 4 ms |
| 9.012 | cable | switch-a2:eth1 set down |
| 9.012 | cable | switch-a2:eth1 down at both ends |
| 9.019 | switch-b2 log | interface,info inter-pair link down |
| 9.793 | switch-a1 log | interface,info ether2 link down |
| 9.817 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.816 and 9.882 s |
| 9.944 | switch-b2 log | interface,info ether3 link down |
| 14.878 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 14.879 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 14.905 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 14.919 | cable | switch-a2:eth1 set up |
| 14.919 | cable | switch-a2:eth1 up at both ends |
| 14.925 | cable | switch-a2:eth2 set up |
| 14.925 | cable | switch-a2:eth2 up at both ends |
| 14.936 | cable | switch-a2:eth3 set up |
| 14.938 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 2 ms |
| 14.945 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.958 | switch-b2 log | interface,info inter-pair link up |
| 14.979 | host1-via-secondaries-to-host2 | 107 pings lost at one ping every 100 ms, traffic stopped for 11.027 to 11.231 s, request absent at destination; lost requests seen at host1:eth1 0 of 107, host1:eth2 107 of 107, host2:eth1 0 of 107, host2:eth2 22 of 107, switch-b1:eth2 0 of 107, switch-b2:eth2 107 of 107 |
| 15.788 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.814 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.818 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:59:9e:03 → 00:00:00:00:00:00; between 14.817 and 15.883 s |
| 20.880 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.601 | recovery | full lab state after reboot of switch-a2: fail |
| 23.676 | switch-a2 log | interface,info inter-pair link up |
| 23.683 | switch-a2 log | interface,info host2 link up |
| 23.813 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.814 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.819 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:59:9e:03; between 22.818 and 23.885 s |
| 23.874 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.874 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.820 | host2 eth2 | eligible no → yes; between 25.819 and 26.866 s |
| 28.286 | recovery | full lab state after reboot of switch-a2: pass |
| 44.286 | step | Reboot recovery |
| 47.287 | state | MLAG-state sampling stopped |
| 47.288 | state | host-bond sampling stopped |
| 47.288 | steps | last step ended |
| 48.198 | state | check after the steps: pass |
| 48.198 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.198 | state | All four switches run with spanning tree off. pass |
| 48.198 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.198 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 48.198 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 48.198 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.198 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.198 | streams | measurement ended; captures wait for final replies |
| 48.713 | stopped | captures and streams stopped |
| 48.746 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.774 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.818 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.845 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.846 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
