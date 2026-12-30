# FAIL — reboot-a-primary-cables-down

Reboot switch-a1 in its checked role as pair A's MLAG primary. Its data cables go down at the guest reset and come back as RouterOS starts each port. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with each path checked in both directions before the reboot.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 with its cables down | host1:bond0 → host2:bond0 | 5 s | 109 at one ping every 100 ms | 10.9209 to 11.128 s | fail |
| Reboot switch-a1 with its cables down | host2:bond0 → host1:bond0 | 5 s | 109 at one ping every 100 ms | 10.92 to 11.128 s | fail |
| Reboot switch-a1 with its cables down | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

Reboot switch-a1 with its cables down · pass

- Uptime before dispatch was 54 s. The switch reported 9 s at +11.401 s.
- QEMU reported the switch's reset at +0.281813 s, and its cables switch-a1:eth1, switch-a1:eth2, switch-a1:eth3 were down at both ends by +0.381894 s.
- The switch started its port behind switch-a1:eth1 at +6.32994 s, and that cable was up at both ends by +6.36143 s.
- The switch started its port behind switch-a1:eth2 at +6.33238 s, and that cable was up at both ends by +6.36684 s.
- The switch started its port behind switch-a1:eth3 at +6.33358 s, and that cable was up at both ends by +6.36333 s.
- Full lab state was pass at +18.8445 s, against a 60 s limit.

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
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 191 frames (98 from 52:54:00:c3:35:01, 93 from 52:54:00:e2:9c:01), most in 10 s: 63, from 22.8004 s (Reboot switch-a1 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 191 frames (98 from 52:54:00:c3:35:01, 93 from 52:54:00:e2:9c:01), most in 10 s: 63, from 22.8005 s (Reboot switch-a1 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 230 frames (115 from 52:54:00:a2:1c:01, 115 from 52:54:00:da:c9:01), most in 10 s: 56, from 2.43155 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 230 frames (115 from 52:54:00:a2:1c:01, 115 from 52:54:00:da:c9:01), most in 10 s: 56, from 2.43155 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 42 samples, 2 unreachable, longest interval 6 s.
- switch-a2 · 47 samples, 0 unreachable, longest interval 1.00159 s.
- switch-b1 · 47 samples, 0 unreachable, longest interval 1.00068 s.
- switch-b2 · 47 samples, 0 unreachable, longest interval 1.00121 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1 with its cables down**: first state other than connected: switch-a2 connecting at 8.825 s; first unreachable sample: switch-a1 at 8.826 s; traffic back: host1-to-host2 at 25.888 s, host2-to-host1 at 25.879 s, host1-via-secondaries-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-b1 connected, switch-a1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.175 | 3.825 | 128 | 97 |
| switch-a1 | ether2 | -0.175 | 3.825 | 99 | 21 |
| switch-a1 | ether3 | -0.175 | 3.825 | 158 | 87 |
| switch-a1 | ether4 | -0.175 | 3.825 | 90 | 154 |
| switch-a1 | host2 | -0.175 | 3.825 | 90 | 154 |
| switch-a1 | inter-pair | -0.175 | 3.825 | 158 | 87 |
| switch-a1 | lo | -0.175 | 3.825 | 1 | 1 |
| switch-a1 | mgmt | -0.175 | 3.825 | 130 | 97 |
| switch-a2 | ether1 | -0.175 | 3.825 | 131 | 95 |
| switch-a2 | ether2 | -0.175 | 3.825 | 19 | 96 |
| switch-a2 | ether3 | -0.175 | 3.825 | 47 | 45 |
| switch-a2 | ether4 | -0.175 | 3.825 | 49 | 42 |
| switch-a2 | host2 | -0.175 | 3.825 | 49 | 42 |
| switch-a2 | inter-pair | -0.175 | 3.825 | 47 | 45 |
| switch-a2 | lo | -0.175 | 3.825 | 1 | 1 |
| switch-a2 | mgmt | -0.175 | 3.825 | 133 | 97 |
| switch-b1 | ether1 | -0.175 | 3.826 | 128 | 96 |
| switch-b1 | ether2 | -0.175 | 3.826 | 75 | 12 |
| switch-b1 | ether3 | -0.175 | 3.826 | 67 | 117 |
| switch-b1 | ether4 | -0.175 | 3.826 | 122 | 63 |
| switch-b1 | host1 | -0.175 | 3.826 | 122 | 63 |
| switch-b1 | inter-pair | -0.175 | 3.826 | 67 | 117 |
| switch-b1 | lo | -0.175 | 3.826 | 1 | 1 |
| switch-b1 | mgmt | -0.175 | 3.826 | 130 | 96 |
| switch-b2 | ether1 | -0.174 | 3.826 | 143 | 113 |
| switch-b2 | ether2 | -0.174 | 3.826 | 22 | 98 |
| switch-b2 | ether3 | -0.174 | 3.826 | 46 | 48 |
| switch-b2 | ether4 | -0.174 | 3.826 | 51 | 42 |
| switch-b2 | host1 | -0.174 | 3.826 | 51 | 42 |
| switch-b2 | inter-pair | -0.174 | 3.826 | 46 | 48 |
| switch-b2 | lo | -0.174 | 3.826 | 1 | 1 |
| switch-b2 | mgmt | -0.174 | 3.826 | 145 | 113 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.825 | 7.825 | 28 | 26 |
| switch-a1 | ether2 | 3.825 | 7.825 | 90 | 10 |
| switch-a1 | ether3 | 3.825 | 7.825 | 160 | 87 |
| switch-a1 | ether4 | 3.825 | 7.825 | 84 | 160 |
| switch-a1 | host2 | 3.825 | 7.825 | 84 | 160 |
| switch-a1 | inter-pair | 3.825 | 7.825 | 160 | 87 |
| switch-a1 | mgmt | 3.825 | 7.825 | 28 | 26 |
| switch-a2 | ether1 | 3.825 | 7.825 | 31 | 28 |
| switch-a2 | ether2 | 3.825 | 7.825 | 10 | 90 |
| switch-a2 | ether3 | 3.825 | 7.825 | 46 | 43 |
| switch-a2 | ether4 | 3.825 | 7.825 | 43 | 43 |
| switch-a2 | host2 | 3.825 | 7.825 | 43 | 43 |
| switch-a2 | inter-pair | 3.825 | 7.825 | 46 | 43 |
| switch-a2 | mgmt | 3.825 | 7.825 | 31 | 28 |
| switch-b1 | ether1 | 3.826 | 7.825 | 30 | 29 |
| switch-b1 | ether2 | 3.826 | 7.825 | 88 | 16 |
| switch-b1 | ether3 | 3.826 | 7.825 | 85 | 160 |
| switch-b1 | ether4 | 3.826 | 7.825 | 159 | 81 |
| switch-b1 | host1 | 3.826 | 7.825 | 159 | 81 |
| switch-b1 | inter-pair | 3.826 | 7.825 | 85 | 160 |
| switch-b1 | mgmt | 3.826 | 7.825 | 30 | 29 |
| switch-b2 | ether1 | 3.826 | 7.826 | 31 | 28 |
| switch-b2 | ether2 | 3.826 | 7.826 | 10 | 90 |
| switch-b2 | ether3 | 3.826 | 7.826 | 43 | 46 |
| switch-b2 | ether4 | 3.826 | 7.826 | 43 | 43 |
| switch-b2 | host1 | 3.826 | 7.826 | 43 | 43 |
| switch-b2 | inter-pair | 3.826 | 7.826 | 43 | 46 |
| switch-b2 | mgmt | 3.826 | 7.826 | 31 | 28 |

**Reboot switch-a1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.825 | 42.825 | 373 | 288 |
| switch-a1 | ether2 | 7.825 | 42.825 | 394 | 191 |
| switch-a1 | ether3 | 7.825 | 42.825 | 675 | 575 |
| switch-a1 | ether4 | 7.825 | 42.825 | 395 | 673 |
| switch-a1 | bridge | 7.825 | 42.825 | 8 | 0 |
| switch-a1 | host2 | 7.825 | 42.825 | 395 | 673 |
| switch-a1 | inter-pair | 7.825 | 42.825 | 675 | 575 |
| switch-a1 | lo | 7.825 | 42.825 | 1 | 1 |
| switch-a1 | mgmt | 7.825 | 42.825 | 345 | 266 |
| switch-a2 | ether1 | 7.825 | 42.825 | 333 | 290 |
| switch-a2 | ether2 | 7.825 | 42.825 | 279 | 417 |
| switch-a2 | ether3 | 7.825 | 42.825 | 930 | 488 |
| switch-a2 | ether4 | 7.825 | 42.825 | 494 | 923 |
| switch-a2 | bridge | 7.825 | 42.825 | 4 | 0 |
| switch-a2 | host2 | 7.825 | 42.825 | 494 | 923 |
| switch-a2 | inter-pair | 7.825 | 42.825 | 930 | 488 |
| switch-a2 | lo | 7.825 | 42.825 | 1 | 1 |
| switch-a2 | mgmt | 7.825 | 42.825 | 334 | 288 |
| switch-b1 | ether1 | 7.825 | 42.826 | 337 | 286 |
| switch-b1 | ether2 | 7.825 | 42.826 | 554 | 424 |
| switch-b1 | ether3 | 7.825 | 42.826 | 595 | 713 |
| switch-b1 | ether4 | 7.825 | 42.826 | 725 | 708 |
| switch-b1 | host1 | 7.825 | 42.826 | 725 | 708 |
| switch-b1 | inter-pair | 7.825 | 42.826 | 595 | 713 |
| switch-b1 | lo | 7.825 | 42.826 | 1 | 1 |
| switch-b1 | mgmt | 7.825 | 42.826 | 339 | 285 |
| switch-b2 | ether1 | 7.826 | 42.826 | 330 | 281 |
| switch-b2 | ether2 | 7.826 | 42.826 | 424 | 551 |
| switch-b2 | ether3 | 7.826 | 42.826 | 488 | 930 |
| switch-b2 | ether4 | 7.826 | 42.826 | 933 | 369 |
| switch-b2 | host1 | 7.826 | 42.826 | 933 | 369 |
| switch-b2 | inter-pair | 7.826 | 42.826 | 488 | 930 |
| switch-b2 | lo | 7.826 | 42.826 | 1 | 1 |
| switch-b2 | mgmt | 7.826 | 42.826 | 332 | 280 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 42.825 | 45.825 | 25 | 23 |
| switch-a1 | ether2 | 42.825 | 45.825 | 71 | 8 |
| switch-a1 | ether3 | 42.825 | 45.825 | 124 | 60 |
| switch-a1 | ether4 | 42.825 | 45.825 | 66 | 119 |
| switch-a1 | host2 | 42.825 | 45.825 | 66 | 119 |
| switch-a1 | inter-pair | 42.825 | 45.825 | 124 | 60 |
| switch-a1 | lo | 42.825 | 45.825 | 1 | 1 |
| switch-a1 | mgmt | 42.825 | 45.825 | 27 | 25 |
| switch-a2 | ether1 | 42.825 | 45.825 | 24 | 22 |
| switch-a2 | ether2 | 42.825 | 45.825 | 8 | 71 |
| switch-a2 | ether3 | 42.825 | 45.825 | 32 | 31 |
| switch-a2 | ether4 | 42.825 | 45.825 | 31 | 32 |
| switch-a2 | host2 | 42.825 | 45.825 | 31 | 32 |
| switch-a2 | inter-pair | 42.825 | 45.825 | 32 | 31 |
| switch-a2 | mgmt | 42.825 | 45.825 | 24 | 22 |
| switch-b1 | ether1 | 42.826 | 45.825 | 24 | 23 |
| switch-b1 | ether2 | 42.826 | 45.825 | 70 | 8 |
| switch-b1 | ether3 | 42.826 | 45.825 | 61 | 124 |
| switch-b1 | ether4 | 42.826 | 45.825 | 122 | 61 |
| switch-b1 | host1 | 42.826 | 45.825 | 122 | 61 |
| switch-b1 | inter-pair | 42.826 | 45.825 | 61 | 124 |
| switch-b1 | mgmt | 42.826 | 45.825 | 24 | 23 |
| switch-b2 | ether1 | 42.826 | 45.826 | 23 | 19 |
| switch-b2 | ether2 | 42.826 | 45.826 | 6 | 68 |
| switch-b2 | ether3 | 42.826 | 45.826 | 31 | 32 |
| switch-b2 | ether4 | 42.826 | 45.826 | 31 | 32 |
| switch-b2 | host1 | 42.826 | 45.826 | 31 | 32 |
| switch-b2 | inter-pair | 42.826 | 45.826 | 31 | 32 |
| switch-b2 | mgmt | 42.826 | 45.826 | 23 | 19 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00128 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00097 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.174 | 3.827 | 80 | 165 |
| host1 | eth2 | -0.174 | 3.827 | 42 | 50 |
| host2 | eth1 | -0.172 | 3.830 | 157 | 88 |
| host2 | eth2 | -0.172 | 3.830 | 42 | 49 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.827 | 7.828 | 82 | 156 |
| host1 | eth2 | 3.827 | 7.828 | 42 | 42 |
| host2 | eth1 | 3.830 | 7.831 | 156 | 82 |
| host2 | eth2 | 3.830 | 7.831 | 42 | 42 |

**Reboot switch-a1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.828 | 42.833 | 707 | 725 |
| host1 | eth2 | 7.828 | 42.833 | 370 | 934 |
| host2 | eth1 | 7.831 | 42.835 | 713 | 417 |
| host2 | eth2 | 7.831 | 42.835 | 924 | 495 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 42.833 | 45.833 | 61 | 122 |
| host1 | eth2 | 42.833 | 45.833 | 32 | 31 |
| host2 | eth1 | 42.835 | 45.835 | 119 | 66 |
| host2 | eth2 | 42.835 | 45.835 | 32 | 31 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 453 frames at one every 100 ms, 1 returned to the sender, 41 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 454 frames at one every 100 ms, 1 returned to the sender, 42 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.525535 to 47.6931 s, switch-a2 -0.493575 to 47.7152 s, switch-b1 -0.457129 to 47.7387 s, switch-b2 -0.43026 to 47.7741 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.114 | test | reboot-a-primary-cables-down started in lab two-pair |
| -0.563 | state | lab state before the test, try 1: pass |
| -0.526 | switch-a1 log | script,info networka reboot-a-primary-cables-down start |
| -0.494 | switch-a2 log | script,info networka reboot-a-primary-cables-down start |
| -0.457 | switch-b1 log | script,info networka reboot-a-primary-cables-down start |
| -0.430 | switch-b2 log | script,info networka reboot-a-primary-cables-down start |
| -0.428 | switch log | marker 'networka reboot-a-primary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.187 | state | check before the steps: pass |
| -0.187 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.187 | state | All four switches run with spanning tree off. pass |
| -0.187 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.187 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.187 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.175 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.175 | state | watching host bonds on host1, host2 |
| -0.175 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.175 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.175 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.174 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.174 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a2:1c:03 |
| -0.174 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a2:1c:03 |
| -0.172 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:c3:35:03 |
| -0.172 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:c3:35:03 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host1:via-secondaries |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b1:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.061 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.345 | quiet window | clean |
| 4.345 | step | Baseline |
| 8.345 | step | Reboot switch-a1 with its cables down |
| 8.452 | reboot | dispatching the reboot to switch-a1 |
| 8.483 | reboot | switch-a1 command returned: accepted |
| 8.486 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.487 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.488 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.488 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.631 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 1 of 3, host2:eth1 2 of 3, host2:eth2 1 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 1 of 3; lost replies seen at host1:eth1 1 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 0 of 3 |
| 8.631 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 2 of 3, switch-b2:eth2 0 of 3 |
| 8.734 | reboot | switch-a1 reset; setting switch-a1:eth1, switch-a1:eth2, switch-a1:eth3 down |
| 8.816 | cable | switch-a1:eth3 set down |
| 8.819 | cable | switch-a1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.824 | cable | switch-a1:eth1 set down |
| 8.824 | cable | switch-a1:eth1 down at both ends |
| 8.825 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.826 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.832 | host2 eth1 | carrier yes → no; between 7.831 and 8.897 s |
| 8.834 | cable | switch-a1:eth2 set down |
| 8.834 | cable | switch-a1:eth2 down at both ends |
| 8.876 | switch-b1 log | interface,info inter-pair link down |
| 9.307 | switch-a2 log | interface,info ether2 link down |
| 9.583 | switch-b1 log | interface,info ether3 link down |
| 9.832 | host2 eth1 | eligible yes → no; between 8.831 and 9.887 s |
| 14.782 | reboot | switch-a1 started its port behind switch-a1:eth1; setting the cable up |
| 14.784 | reboot | switch-a1 started its port behind switch-a1:eth2; setting the cable up |
| 14.786 | reboot | switch-a1 started its port behind switch-a1:eth3; setting the cable up |
| 14.813 | cable | switch-a1:eth3 set up |
| 14.813 | cable | switch-a1:eth1 set up |
| 14.813 | cable | switch-a1:eth1 up at both ends |
| 14.815 | cable | switch-a1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 14.819 | cable | switch-a1:eth2 set up |
| 14.819 | cable | switch-a1:eth2 up at both ends |
| 14.833 | host2 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:c3:35:03 → 00:00:00:00:00:00; between 13.832 and 14.897 s |
| 14.926 | switch-b1 log | interface,info inter-pair link up |
| 14.959 | host2-to-host1 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.92 to 11.128 s, reply absent at source; lost requests seen at host1:eth1 0 of 106, host1:eth2 106 of 106, host2:eth1 0 of 106, host2:eth2 106 of 106, switch-b1:eth2 0 of 106, switch-b2:eth2 106 of 106; lost replies seen at host1:eth1 106 of 106, host1:eth2 0 of 106, host2:eth1 22 of 106, host2:eth2 0 of 106, switch-b1:eth2 106 of 106, switch-b2:eth2 0 of 106 |
| 14.967 | host1-to-host2 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.921 to 11.128 s, request absent at destination; lost requests seen at host1:eth1 106 of 106, host1:eth2 0 of 106, host2:eth1 22 of 106, host2:eth2 0 of 106, switch-b1:eth2 106 of 106, switch-b2:eth2 0 of 106 |
| 15.319 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.589 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.785 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.825 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.786 | switch-a1 log | bridge,warning "bridge" peer link down |
| 21.082 | recovery | full lab state after reboot of switch-a1: fail |
| 23.495 | switch-a1 log | interface,info inter-pair link up |
| 23.499 | switch-a1 log | interface,info host2 link up |
| 23.790 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.790 | switch-a1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.825 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.825 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.833 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:c3:35:03; between 22.833 and 23.888 s |
| 26.834 | host2 eth1 | eligible no → yes; between 25.833 and 26.898 s |
| 27.296 | recovery | full lab state after reboot of switch-a1: pass |
| 43.297 | step | Reboot recovery |
| 46.297 | state | MLAG-state sampling stopped |
| 46.298 | state | host-bond sampling stopped |
| 46.298 | steps | last step ended |
| 47.153 | state | check after the steps: pass |
| 47.153 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 47.153 | state | All four switches run with spanning tree off. pass |
| 47.153 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 47.153 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 47.153 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.154 | streams | measurement ended; captures wait for final replies |
| 47.671 | stopped | captures and streams stopped |
| 47.693 | switch-a1 log | script,info networka reboot-a-primary-cables-down end |
| 47.715 | switch-a2 log | script,info networka reboot-a-primary-cables-down end |
| 47.739 | switch-b1 log | script,info networka reboot-a-primary-cables-down end |
| 47.774 | switch-b2 log | script,info networka reboot-a-primary-cables-down end |
| 47.775 | switch log | marker 'networka reboot-a-primary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
