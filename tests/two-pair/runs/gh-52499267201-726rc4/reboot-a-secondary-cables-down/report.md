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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 94 at one ping every 100 ms | 9.46407 to 9.67575 s | fail |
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

- Uptime before dispatch was 54 s. The switch reported 9 s at +12.9808 s.
- QEMU reported the switch's reset at +0.284763 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.365744 s.
- The switch started its port behind switch-a2:eth1 at +7.89371 s, and that cable was up at both ends by +7.93622 s.
- The switch started its port behind switch-a2:eth2 at +7.89422 s, and that cable was up at both ends by +7.93049 s.
- The switch started its port behind switch-a2:eth3 at +7.89531 s, and that cable was up at both ends by +7.93589 s.
- Full lab state was pass at +20.2997 s, against a 60 s limit.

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
- switch-a1:eth1 · 202 frames (103 from 52:54:00:82:fb:01, 99 from 52:54:00:b4:2a:01), most in 10 s: 63, from 23.3818 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 202 frames (103 from 52:54:00:82:fb:01, 99 from 52:54:00:b4:2a:01), most in 10 s: 63, from 23.3818 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 234 frames (117 from 52:54:00:30:fd:01, 117 from 52:54:00:32:80:01), most in 10 s: 52, from 0.234819 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 234 frames (117 from 52:54:00:30:fd:01, 117 from 52:54:00:32:80:01), most in 10 s: 52, from 0.234823 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00008 s.
- switch-a2 · 40 samples, 2 unreachable, longest interval 5.99991 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00037 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.0005 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.826 s; first unreachable sample: switch-a2 at 8.826 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 25.997 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.174 | 3.826 | 47 | 42 |
| switch-a1 | ether2 | -0.174 | 3.826 | 88 | 11 |
| switch-a1 | ether3 | -0.174 | 3.826 | 152 | 80 |
| switch-a1 | ether4 | -0.174 | 3.826 | 80 | 153 |
| switch-a1 | host2 | -0.174 | 3.826 | 80 | 153 |
| switch-a1 | inter-pair | -0.174 | 3.826 | 152 | 80 |
| switch-a1 | mgmt | -0.174 | 3.826 | 47 | 42 |
| switch-a2 | ether1 | -0.174 | 3.826 | 144 | 96 |
| switch-a2 | ether2 | -0.174 | 3.826 | 13 | 90 |
| switch-a2 | ether3 | -0.174 | 3.826 | 41 | 41 |
| switch-a2 | ether4 | -0.174 | 3.826 | 41 | 42 |
| switch-a2 | host2 | -0.174 | 3.826 | 41 | 42 |
| switch-a2 | inter-pair | -0.174 | 3.826 | 41 | 41 |
| switch-a2 | mgmt | -0.174 | 3.826 | 145 | 96 |
| switch-b1 | ether1 | -0.174 | 3.826 | 58 | 50 |
| switch-b1 | ether2 | -0.174 | 3.826 | 87 | 10 |
| switch-b1 | ether3 | -0.174 | 3.826 | 80 | 152 |
| switch-b1 | ether4 | -0.174 | 3.826 | 153 | 80 |
| switch-b1 | host1 | -0.174 | 3.826 | 153 | 80 |
| switch-b1 | inter-pair | -0.174 | 3.826 | 80 | 152 |
| switch-b1 | mgmt | -0.174 | 3.826 | 58 | 50 |
| switch-b2 | ether1 | -0.174 | 3.827 | 152 | 113 |
| switch-b2 | ether2 | -0.174 | 3.827 | 12 | 89 |
| switch-b2 | ether3 | -0.174 | 3.827 | 41 | 41 |
| switch-b2 | ether4 | -0.174 | 3.827 | 41 | 42 |
| switch-b2 | host1 | -0.174 | 3.827 | 41 | 42 |
| switch-b2 | inter-pair | -0.174 | 3.827 | 41 | 41 |
| switch-b2 | mgmt | -0.174 | 3.827 | 152 | 111 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.826 | 7.826 | 26 | 25 |
| switch-a1 | ether2 | 3.826 | 7.826 | 94 | 15 |
| switch-a1 | ether3 | 3.826 | 7.826 | 165 | 86 |
| switch-a1 | ether4 | 3.826 | 7.826 | 91 | 160 |
| switch-a1 | host2 | 3.826 | 7.826 | 91 | 160 |
| switch-a1 | inter-pair | 3.826 | 7.826 | 165 | 86 |
| switch-a1 | lo | 3.826 | 7.826 | 1 | 1 |
| switch-a1 | mgmt | 3.826 | 7.826 | 29 | 26 |
| switch-a2 | ether1 | 3.826 | 7.826 | 29 | 28 |
| switch-a2 | ether2 | 3.826 | 7.826 | 15 | 94 |
| switch-a2 | ether3 | 3.826 | 7.826 | 47 | 47 |
| switch-a2 | ether4 | 3.826 | 7.826 | 51 | 43 |
| switch-a2 | host2 | 3.826 | 7.826 | 51 | 43 |
| switch-a2 | inter-pair | 3.826 | 7.826 | 47 | 47 |
| switch-a2 | lo | 3.826 | 7.826 | 1 | 1 |
| switch-a2 | mgmt | 3.826 | 7.826 | 30 | 30 |
| switch-b1 | ether1 | 3.826 | 7.826 | 30 | 28 |
| switch-b1 | ether2 | 3.826 | 7.826 | 94 | 15 |
| switch-b1 | ether3 | 3.826 | 7.826 | 86 | 165 |
| switch-b1 | ether4 | 3.826 | 7.826 | 169 | 82 |
| switch-b1 | host1 | 3.826 | 7.826 | 169 | 82 |
| switch-b1 | inter-pair | 3.826 | 7.826 | 86 | 165 |
| switch-b1 | lo | 3.826 | 7.826 | 1 | 1 |
| switch-b1 | mgmt | 3.826 | 7.826 | 32 | 29 |
| switch-b2 | ether1 | 3.827 | 7.827 | 27 | 26 |
| switch-b2 | ether2 | 3.827 | 7.827 | 15 | 94 |
| switch-b2 | ether3 | 3.827 | 7.827 | 47 | 47 |
| switch-b2 | ether4 | 3.827 | 7.827 | 51 | 43 |
| switch-b2 | host1 | 3.827 | 7.827 | 51 | 43 |
| switch-b2 | inter-pair | 3.827 | 7.827 | 47 | 47 |
| switch-b2 | lo | 3.827 | 7.827 | 1 | 1 |
| switch-b2 | mgmt | 3.827 | 7.827 | 30 | 27 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.826 | 43.826 | 336 | 286 |
| switch-a1 | ether2 | 7.826 | 43.826 | 616 | 85 |
| switch-a1 | ether3 | 7.826 | 43.826 | 1498 | 807 |
| switch-a1 | ether4 | 7.826 | 43.826 | 813 | 1493 |
| switch-a1 | bridge | 7.826 | 43.826 | 4 | 0 |
| switch-a1 | host2 | 7.826 | 43.826 | 813 | 1493 |
| switch-a1 | inter-pair | 7.826 | 43.826 | 1498 | 807 |
| switch-a1 | lo | 7.826 | 43.826 | 1 | 1 |
| switch-a1 | mgmt | 7.826 | 43.826 | 336 | 285 |
| switch-a2 | ether1 | 7.826 | 43.826 | 339 | 273 |
| switch-a2 | ether2 | 7.826 | 43.826 | 69 | 513 |
| switch-a2 | ether3 | 7.826 | 43.826 | 196 | 294 |
| switch-a2 | ether4 | 7.826 | 43.826 | 217 | 192 |
| switch-a2 | bridge | 7.826 | 43.826 | 8 | 0 |
| switch-a2 | host2 | 7.826 | 43.826 | 217 | 192 |
| switch-a2 | inter-pair | 7.826 | 43.826 | 196 | 294 |
| switch-a2 | lo | 7.826 | 43.826 | 1 | 1 |
| switch-a2 | mgmt | 7.826 | 43.826 | 310 | 251 |
| switch-b1 | ether1 | 7.826 | 43.826 | 331 | 284 |
| switch-b1 | ether2 | 7.826 | 43.826 | 769 | 171 |
| switch-b1 | ether3 | 7.826 | 43.826 | 786 | 1457 |
| switch-b1 | ether4 | 7.826 | 43.826 | 1459 | 709 |
| switch-b1 | host1 | 7.826 | 43.826 | 1500 | 730 |
| switch-b1 | inter-pair | 7.826 | 43.826 | 807 | 1498 |
| switch-b1 | lo | 7.826 | 43.826 | 1 | 1 |
| switch-b1 | mgmt | 7.826 | 43.826 | 343 | 289 |
| switch-b2 | ether1 | 7.827 | 43.827 | 339 | 300 |
| switch-b2 | ether2 | 7.827 | 43.827 | 175 | 793 |
| switch-b2 | ether3 | 7.827 | 43.827 | 309 | 217 |
| switch-b2 | ether4 | 7.827 | 43.827 | 228 | 380 |
| switch-b2 | host1 | 7.827 | 43.827 | 228 | 380 |
| switch-b2 | inter-pair | 7.827 | 43.827 | 309 | 217 |
| switch-b2 | lo | 7.827 | 43.827 | 1 | 1 |
| switch-b2 | mgmt | 7.827 | 43.827 | 339 | 299 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.826 | 46.826 | 20 | 15 |
| switch-a1 | ether2 | 43.826 | 46.826 | 64 | 11 |
| switch-a1 | ether3 | 43.826 | 46.826 | 118 | 61 |
| switch-a1 | ether4 | 43.826 | 46.826 | 60 | 119 |
| switch-a1 | host2 | 43.826 | 46.826 | 60 | 119 |
| switch-a1 | inter-pair | 43.826 | 46.826 | 118 | 61 |
| switch-a1 | mgmt | 43.826 | 46.826 | 20 | 15 |
| switch-a2 | ether1 | 43.826 | 46.826 | 25 | 22 |
| switch-a2 | ether2 | 43.826 | 46.826 | 8 | 66 |
| switch-a2 | ether3 | 43.826 | 46.826 | 31 | 32 |
| switch-a2 | ether4 | 43.826 | 46.826 | 32 | 32 |
| switch-a2 | host2 | 43.826 | 46.826 | 32 | 32 |
| switch-a2 | inter-pair | 43.826 | 46.826 | 31 | 32 |
| switch-a2 | mgmt | 43.826 | 46.826 | 25 | 22 |
| switch-b1 | ether1 | 43.826 | 46.826 | 20 | 15 |
| switch-b1 | ether2 | 43.826 | 46.826 | 66 | 8 |
| switch-b1 | ether3 | 43.826 | 46.826 | 61 | 119 |
| switch-b1 | ether4 | 43.826 | 46.826 | 119 | 61 |
| switch-b1 | host1 | 43.826 | 46.826 | 119 | 61 |
| switch-b1 | inter-pair | 43.826 | 46.826 | 61 | 118 |
| switch-b1 | mgmt | 43.826 | 46.826 | 20 | 17 |
| switch-b2 | ether1 | 43.827 | 46.827 | 22 | 18 |
| switch-b2 | ether2 | 43.827 | 46.827 | 10 | 64 |
| switch-b2 | ether3 | 43.827 | 46.827 | 32 | 37 |
| switch-b2 | ether4 | 43.827 | 46.827 | 35 | 32 |
| switch-b2 | host1 | 43.827 | 46.827 | 35 | 32 |
| switch-b2 | inter-pair | 43.827 | 46.827 | 32 | 37 |
| switch-b2 | mgmt | 43.827 | 46.827 | 22 | 18 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00089 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00093 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.173 | 3.827 | 81 | 156 |
| host1 | eth2 | -0.173 | 3.827 | 42 | 42 |
| host2 | eth1 | -0.171 | 3.830 | 156 | 80 |
| host2 | eth2 | -0.171 | 3.830 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.827 | 7.828 | 80 | 165 |
| host1 | eth2 | 3.827 | 7.828 | 42 | 50 |
| host2 | eth1 | 3.830 | 7.831 | 156 | 89 |
| host2 | eth2 | 3.830 | 7.831 | 42 | 50 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.828 | 43.834 | 732 | 1504 |
| host1 | eth2 | 7.828 | 43.834 | 381 | 229 |
| host2 | eth1 | 7.831 | 43.835 | 1493 | 813 |
| host2 | eth2 | 7.831 | 43.835 | 206 | 238 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.834 | 46.834 | 59 | 115 |
| host1 | eth2 | 43.834 | 46.834 | 31 | 34 |
| host2 | eth1 | 43.835 | 46.836 | 119 | 60 |
| host2 | eth2 | 43.835 | 46.836 | 32 | 37 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 467 frames at one every 100 ms, 2 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 468 frames at one every 100 ms, 2 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.526144 to 49.1938 s, switch-a2 -0.493938 to 49.2425 s, switch-b1 -0.46779 to 49.2839 s, switch-b2 -0.433085 to 49.3202 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.128 | test | reboot-a-secondary-cables-down started in lab two-pair |
| -0.554 | state | lab state before the test, try 1: pass |
| -0.526 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.494 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.468 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.433 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.433 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.186 | state | check before the steps: pass |
| -0.186 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.186 | state | All four switches run with spanning tree off. pass |
| -0.186 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.186 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.186 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.175 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.175 | state | watching host bonds on host1, host2 |
| -0.174 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.174 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.174 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.174 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.173 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:30:fd:03 |
| -0.173 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:30:fd:03 |
| -0.171 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:2a:03 |
| -0.171 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b4:2a:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:eth1 |
| -0.060 | capture | started at host1:eth2 |
| -0.060 | capture | started at host1:via-secondaries |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at switch-a1:eth1 |
| -0.060 | capture | started at switch-a2:eth1 |
| -0.060 | capture | started at switch-b1:eth1 |
| -0.060 | capture | started at switch-b1:eth2 |
| -0.060 | capture | started at switch-b2:eth1 |
| -0.060 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.385 | quiet window | clean |
| 4.385 | step | Baseline |
| 8.385 | step | Reboot switch-a2 with its cables down |
| 8.487 | reboot | dispatching the reboot to switch-a2 |
| 8.523 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.523 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.524 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.524 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.524 | reboot | switch-a2 command returned: accepted |
| 8.729 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.109 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 1 of 2 |
| 8.772 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 8.826 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.826 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.831 | host2 eth2 | carrier yes → no, eligible yes → no; between 7.830 and 8.886 s |
| 8.850 | cable | switch-a2:eth3 set down |
| 8.851 | cable | switch-a2:eth1 set down |
| 8.851 | cable | switch-a2:eth1 down at both ends |
| 8.852 | cable | switch-a2:eth2 set down |
| 8.852 | cable | switch-a2:eth2 down at both ends |
| 8.853 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 3 ms |
| 8.914 | switch-b2 log | interface,info inter-pair link down |
| 9.232 | switch-a1 log | interface,info ether2 link down |
| 9.411 | switch-b2 log | interface,info ether3 link down |
| 15.826 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.381 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 16.381 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 16.383 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 16.414 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.418 | cable | switch-a2:eth2 set up |
| 16.418 | cable | switch-a2:eth2 up at both ends |
| 16.420 | cable | switch-a2:eth3 set up |
| 16.423 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 3 ms |
| 16.423 | cable | switch-a2:eth1 set up |
| 16.423 | cable | switch-a2:eth1 up at both ends |
| 16.504 | switch-b2 log | interface,info inter-pair link up |
| 16.533 | host1-via-secondaries-to-host2 | 92 pings lost at one ping every 100 ms, traffic stopped for 9.464 to 9.676 s, request absent at destination; lost requests seen at host1:eth1 0 of 92, host1:eth2 92 of 92, host2:eth1 0 of 92, host2:eth2 23 of 92, switch-b1:eth2 0 of 92, switch-b2:eth2 91 of 92 |
| 16.832 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:b4:2a:03 → 00:00:00:00:00:00; between 15.831 and 16.886 s |
| 17.241 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 22.381 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.626 | recovery | full lab state after reboot of switch-a2: fail |
| 23.536 | switch-a2 log | interface,info inter-pair link up |
| 23.543 | switch-a2 log | interface,info host2 link up |
| 23.826 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.826 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.833 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:b4:2a:03; between 22.833 and 23.888 s |
| 24.385 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.385 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.834 | host2 eth2 | eligible no → yes; between 25.833 and 26.878 s |
| 28.787 | recovery | full lab state after reboot of switch-a2: pass |
| 44.787 | step | Reboot recovery |
| 47.788 | state | MLAG-state sampling stopped |
| 47.788 | state | host-bond sampling stopped |
| 47.789 | steps | last step ended |
| 48.642 | state | check after the steps: pass |
| 48.642 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.642 | state | All four switches run with spanning tree off. pass |
| 48.642 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.642 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.642 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.642 | streams | measurement ended; captures wait for final replies |
| 49.160 | stopped | captures and streams stopped |
| 49.194 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.242 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.284 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.320 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.323 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
