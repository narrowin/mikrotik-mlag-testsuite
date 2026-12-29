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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 113 at one ping every 100 ms | 11.0279 to 11.232 s | fail |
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

- Uptime before dispatch was 59 s. The switch reported 8 s at +11.3464 s.
- QEMU reported the switch's reset at +0.678882 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.789237 s.
- The switch started its port behind switch-a2:eth1 at +6.24977 s, and that cable was up at both ends by +6.28646 s.
- The switch started its port behind switch-a2:eth2 at +6.25516 s, and that cable was up at both ends by +6.29566 s.
- The switch started its port behind switch-a2:eth3 at +6.26625 s, and that cable was up at both ends by +6.3018 s.
- Full lab state was pass at +20.0065 s, against a 60 s limit.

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
- switch-a1:eth1 · 203 frames (99 from 52:54:00:00:07:01, 104 from 52:54:00:00:2a:01), most in 10 s: 69, from 22.9722 s (Reboot switch-a2 with its cables down), most in 1 s: 33 · pass.
- switch-a2:eth1 · 203 frames (99 from 52:54:00:00:07:01, 104 from 52:54:00:00:2a:01), most in 10 s: 69, from 22.9721 s (Reboot switch-a2 with its cables down), most in 1 s: 33 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 232 frames (116 from 52:54:00:4a:86:01, 116 from 52:54:00:d0:6b:01), most in 10 s: 56, from 24.2245 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 232 frames (116 from 52:54:00:4a:86:01, 116 from 52:54:00:d0:6b:01), most in 10 s: 56, from 24.2245 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.0001 s.
- switch-a2 · 42 samples, 2 unreachable, longest interval 5.99996 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00009 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00105 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.814 s; first unreachable sample: switch-a2 at 8.815 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 26.097 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.186 | 3.814 | 176 | 133 |
| switch-a1 | ether2 | -0.186 | 3.814 | 108 | 26 |
| switch-a1 | ether3 | -0.186 | 3.814 | 162 | 93 |
| switch-a1 | ether4 | -0.186 | 3.814 | 97 | 159 |
| switch-a1 | host2 | -0.186 | 3.814 | 97 | 159 |
| switch-a1 | inter-pair | -0.186 | 3.814 | 162 | 93 |
| switch-a1 | lo | -0.186 | 3.814 | 1 | 1 |
| switch-a1 | mgmt | -0.186 | 3.814 | 178 | 130 |
| switch-a2 | ether1 | -0.185 | 3.815 | 173 | 131 |
| switch-a2 | ether2 | -0.185 | 3.815 | 26 | 108 |
| switch-a2 | ether3 | -0.185 | 3.815 | 48 | 52 |
| switch-a2 | ether4 | -0.185 | 3.815 | 54 | 46 |
| switch-a2 | host2 | -0.185 | 3.815 | 54 | 46 |
| switch-a2 | inter-pair | -0.185 | 3.815 | 48 | 52 |
| switch-a2 | lo | -0.185 | 3.815 | 1 | 1 |
| switch-a2 | mgmt | -0.185 | 3.815 | 175 | 129 |
| switch-b1 | ether1 | -0.184 | 3.816 | 191 | 148 |
| switch-b1 | ether2 | -0.184 | 3.816 | 115 | 27 |
| switch-b1 | ether3 | -0.184 | 3.816 | 97 | 165 |
| switch-b1 | ether4 | -0.184 | 3.816 | 169 | 94 |
| switch-b1 | host1 | -0.184 | 3.816 | 169 | 94 |
| switch-b1 | inter-pair | -0.184 | 3.816 | 97 | 165 |
| switch-b1 | lo | -0.184 | 3.816 | 1 | 1 |
| switch-b1 | mgmt | -0.184 | 3.816 | 193 | 144 |
| switch-b2 | ether1 | -0.184 | 3.816 | 182 | 136 |
| switch-b2 | ether2 | -0.184 | 3.816 | 25 | 108 |
| switch-b2 | ether3 | -0.184 | 3.816 | 52 | 48 |
| switch-b2 | ether4 | -0.184 | 3.816 | 52 | 47 |
| switch-b2 | host1 | -0.184 | 3.816 | 52 | 47 |
| switch-b2 | inter-pair | -0.184 | 3.816 | 52 | 48 |
| switch-b2 | lo | -0.184 | 3.816 | 1 | 1 |
| switch-b2 | mgmt | -0.184 | 3.816 | 184 | 134 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.814 | 7.814 | 37 | 26 |
| switch-a1 | ether2 | 3.814 | 7.814 | 89 | 10 |
| switch-a1 | ether3 | 3.814 | 7.814 | 160 | 83 |
| switch-a1 | ether4 | 3.814 | 7.814 | 83 | 160 |
| switch-a1 | host2 | 3.814 | 7.814 | 83 | 160 |
| switch-a1 | inter-pair | 3.814 | 7.814 | 160 | 83 |
| switch-a1 | mgmt | 3.814 | 7.814 | 37 | 26 |
| switch-a2 | ether1 | 3.815 | 7.815 | 36 | 26 |
| switch-a2 | ether2 | 3.815 | 7.815 | 10 | 89 |
| switch-a2 | ether3 | 3.815 | 7.815 | 43 | 45 |
| switch-a2 | ether4 | 3.815 | 7.815 | 43 | 43 |
| switch-a2 | host2 | 3.815 | 7.815 | 43 | 43 |
| switch-a2 | inter-pair | 3.815 | 7.815 | 43 | 45 |
| switch-a2 | mgmt | 3.815 | 7.815 | 36 | 26 |
| switch-b1 | ether1 | 3.816 | 7.816 | 36 | 27 |
| switch-b1 | ether2 | 3.816 | 7.816 | 89 | 10 |
| switch-b1 | ether3 | 3.816 | 7.816 | 83 | 160 |
| switch-b1 | ether4 | 3.816 | 7.816 | 160 | 83 |
| switch-b1 | host1 | 3.816 | 7.816 | 160 | 83 |
| switch-b1 | inter-pair | 3.816 | 7.816 | 83 | 160 |
| switch-b1 | mgmt | 3.816 | 7.816 | 36 | 27 |
| switch-b2 | ether1 | 3.816 | 7.816 | 34 | 27 |
| switch-b2 | ether2 | 3.816 | 7.816 | 10 | 89 |
| switch-b2 | ether3 | 3.816 | 7.816 | 45 | 43 |
| switch-b2 | ether4 | 3.816 | 7.816 | 43 | 43 |
| switch-b2 | host1 | 3.816 | 7.816 | 43 | 43 |
| switch-b2 | inter-pair | 3.816 | 7.816 | 45 | 43 |
| switch-b2 | mgmt | 3.816 | 7.816 | 34 | 27 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.814 | 43.814 | 375 | 315 |
| switch-a1 | ether2 | 7.814 | 43.814 | 668 | 87 |
| switch-a1 | ether3 | 7.814 | 43.814 | 1472 | 784 |
| switch-a1 | ether4 | 7.814 | 43.814 | 789 | 1467 |
| switch-a1 | bridge | 7.814 | 43.814 | 4 | 0 |
| switch-a1 | host2 | 7.814 | 43.814 | 789 | 1467 |
| switch-a1 | inter-pair | 7.814 | 43.814 | 1472 | 784 |
| switch-a1 | lo | 7.814 | 43.814 | 1 | 1 |
| switch-a1 | mgmt | 7.814 | 43.814 | 377 | 315 |
| switch-a2 | ether1 | 7.815 | 43.815 | 415 | 319 |
| switch-a2 | ether2 | 7.815 | 43.815 | 74 | 522 |
| switch-a2 | ether3 | 7.815 | 43.815 | 191 | 305 |
| switch-a2 | ether4 | 7.815 | 43.815 | 211 | 188 |
| switch-a2 | bridge | 7.815 | 43.815 | 8 | 0 |
| switch-a2 | host2 | 7.815 | 43.815 | 211 | 188 |
| switch-a2 | inter-pair | 7.815 | 43.815 | 191 | 305 |
| switch-a2 | lo | 7.815 | 43.815 | 1 | 1 |
| switch-a2 | mgmt | 7.815 | 43.815 | 385 | 297 |
| switch-b1 | ether1 | 7.816 | 43.816 | 368 | 321 |
| switch-b1 | ether2 | 7.816 | 43.816 | 787 | 153 |
| switch-b1 | ether3 | 7.816 | 43.816 | 784 | 1472 |
| switch-b1 | ether4 | 7.816 | 43.816 | 1475 | 727 |
| switch-b1 | host1 | 7.816 | 43.816 | 1475 | 727 |
| switch-b1 | inter-pair | 7.816 | 43.816 | 784 | 1472 |
| switch-b1 | lo | 7.816 | 43.816 | 1 | 1 |
| switch-b1 | mgmt | 7.816 | 43.816 | 370 | 320 |
| switch-b2 | ether1 | 7.816 | 43.816 | 380 | 334 |
| switch-b2 | ether2 | 7.816 | 43.816 | 153 | 787 |
| switch-b2 | ether3 | 7.816 | 43.816 | 330 | 217 |
| switch-b2 | ether4 | 7.816 | 43.816 | 228 | 380 |
| switch-b2 | host1 | 7.816 | 43.816 | 228 | 380 |
| switch-b2 | inter-pair | 7.816 | 43.816 | 330 | 217 |
| switch-b2 | lo | 7.816 | 43.816 | 1 | 1 |
| switch-b2 | mgmt | 7.816 | 43.816 | 382 | 333 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.814 | 46.814 | 27 | 17 |
| switch-a1 | ether2 | 43.814 | 46.814 | 64 | 11 |
| switch-a1 | ether3 | 43.814 | 46.814 | 119 | 60 |
| switch-a1 | ether4 | 43.814 | 46.814 | 60 | 119 |
| switch-a1 | host2 | 43.814 | 46.814 | 60 | 119 |
| switch-a1 | inter-pair | 43.814 | 46.814 | 119 | 60 |
| switch-a1 | mgmt | 43.814 | 46.814 | 27 | 17 |
| switch-a2 | ether1 | 43.815 | 46.815 | 22 | 20 |
| switch-a2 | ether2 | 43.815 | 46.815 | 13 | 64 |
| switch-a2 | ether3 | 43.815 | 46.815 | 37 | 32 |
| switch-a2 | ether4 | 43.815 | 46.815 | 37 | 32 |
| switch-a2 | host2 | 43.815 | 46.815 | 37 | 32 |
| switch-a2 | inter-pair | 43.815 | 46.815 | 37 | 32 |
| switch-a2 | lo | 43.815 | 46.815 | 1 | 1 |
| switch-a2 | mgmt | 43.815 | 46.815 | 24 | 22 |
| switch-b1 | ether1 | 43.816 | 46.816 | 28 | 20 |
| switch-b1 | ether2 | 43.816 | 46.816 | 66 | 12 |
| switch-b1 | ether3 | 43.816 | 46.816 | 60 | 119 |
| switch-b1 | ether4 | 43.816 | 46.816 | 118 | 61 |
| switch-b1 | host1 | 43.816 | 46.816 | 118 | 61 |
| switch-b1 | inter-pair | 43.816 | 46.816 | 60 | 119 |
| switch-b1 | mgmt | 43.816 | 46.816 | 28 | 20 |
| switch-b2 | ether1 | 43.816 | 46.816 | 25 | 20 |
| switch-b2 | ether2 | 43.816 | 46.816 | 12 | 66 |
| switch-b2 | ether3 | 43.816 | 46.816 | 31 | 36 |
| switch-b2 | ether4 | 43.816 | 46.816 | 35 | 32 |
| switch-b2 | host1 | 43.816 | 46.816 | 35 | 32 |
| switch-b2 | inter-pair | 43.816 | 46.816 | 31 | 36 |
| switch-b2 | mgmt | 43.816 | 46.816 | 25 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00256 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00102 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.183 | 3.817 | 81 | 156 |
| host1 | eth2 | -0.183 | 3.817 | 42 | 44 |
| host2 | eth1 | -0.182 | 3.819 | 157 | 81 |
| host2 | eth2 | -0.182 | 3.819 | 42 | 46 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.817 | 7.818 | 81 | 156 |
| host1 | eth2 | 3.817 | 7.818 | 42 | 42 |
| host2 | eth1 | 3.819 | 7.819 | 156 | 81 |
| host2 | eth2 | 3.819 | 7.819 | 42 | 42 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.818 | 43.825 | 729 | 1477 |
| host1 | eth2 | 7.818 | 43.825 | 380 | 228 |
| host2 | eth1 | 7.819 | 43.825 | 1469 | 791 |
| host2 | eth2 | 7.819 | 43.825 | 207 | 237 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.825 | 46.825 | 59 | 116 |
| host1 | eth2 | 43.825 | 46.825 | 32 | 35 |
| host2 | eth1 | 43.825 | 46.825 | 117 | 58 |
| host2 | eth2 | 43.825 | 46.825 | 32 | 37 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 466 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 467 frames at one every 100 ms, 1 returned to the sender, 45 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.665726 to 49.2288 s, switch-a2 -0.61478 to 49.2653 s, switch-b1 -0.578102 to 49.2989 s, switch-b2 -0.548651 to 49.3347 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.477 | test | reboot-a-secondary-cables-down started in lab two-pair-strict |
| -0.699 | state | lab state before the test, try 1: pass |
| -0.666 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.615 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.578 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.549 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.547 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.202 | state | check before the steps: pass |
| -0.202 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.202 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.202 | state | All four switches run with spanning tree off. pass |
| -0.202 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.202 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.202 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.202 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.202 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.186 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.186 | state | watching host bonds on host1, host2 |
| -0.186 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.185 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.184 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.184 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.183 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:86:03 |
| -0.183 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:86:03 |
| -0.182 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:07:03 |
| -0.182 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:00:07:03 |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host1:via-secondaries |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch-a1:eth1 |
| -0.065 | capture | started at switch-a2:eth1 |
| -0.065 | capture | started at switch-b1:eth1 |
| -0.065 | capture | started at switch-b1:eth2 |
| -0.065 | capture | started at switch-b2:eth1 |
| -0.065 | capture | started at switch-b2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.605 | quiet window | clean |
| 4.605 | step | Baseline |
| 8.606 | step | Reboot switch-a2 with its cables down |
| 8.725 | reboot | dispatching the reboot to switch-a2 |
| 8.760 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.760 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.761 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.761 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.761 | reboot | switch-a2 command returned: accepted |
| 8.814 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.815 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.926 | host1-via-secondaries-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.523 to 0.728 s, request absent at destination; lost requests seen at host1:eth1 0 of 6, host1:eth2 6 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch-b1:eth2 0 of 6, switch-b2:eth2 6 of 6 |
| 9.404 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.503 | cable | switch-a2:eth3 set down |
| 9.510 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 7 ms |
| 9.511 | cable | switch-a2:eth2 set down |
| 9.512 | cable | switch-a2:eth2 down at both ends |
| 9.514 | cable | switch-a2:eth1 set down |
| 9.514 | cable | switch-a2:eth1 down at both ends |
| 9.530 | switch-b2 log | interface,info inter-pair link down |
| 9.820 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.819 and 9.885 s |
| 10.203 | switch-b2 log | interface,info ether3 link down |
| 10.210 | switch-a1 log | interface,info ether2 link down |
| 14.975 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 14.980 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 14.991 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 15.011 | cable | switch-a2:eth1 set up |
| 15.012 | cable | switch-a2:eth1 up at both ends |
| 15.021 | cable | switch-a2:eth2 set up |
| 15.021 | cable | switch-a2:eth2 up at both ends |
| 15.024 | cable | switch-a2:eth3 set up |
| 15.027 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 3 ms |
| 15.030 | switch-b2 log | interface,info inter-pair link up |
| 15.069 | host1-via-secondaries-to-host2 | 107 pings lost at one ping every 100 ms, traffic stopped for 11.028 to 11.232 s, request absent at destination; lost requests seen at host1:eth1 0 of 107, host1:eth2 107 of 107, host2:eth1 0 of 107, host2:eth2 21 of 107, switch-b1:eth2 0 of 107, switch-b2:eth2 107 of 107 |
| 15.210 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.213 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.815 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.821 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:00:07:03 → 00:00:00:00:00:00; between 14.820 and 15.870 s |
| 20.971 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.955 | recovery | full lab state after reboot of switch-a2: fail |
| 23.765 | switch-a2 log | interface,info inter-pair link up |
| 23.772 | switch-a2 log | interface,info host2 link up |
| 23.774 | switch-a2 log | interface,info host2 link down |
| 23.775 | switch-a2 log | interface,info host2 link up |
| 23.814 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.815 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.822 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:00:07:03; between 22.822 and 23.877 s |
| 23.976 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.976 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.823 | host2 eth2 | eligible no → yes; between 25.822 and 26.888 s |
| 28.732 | recovery | full lab state after reboot of switch-a2: pass |
| 44.732 | step | Reboot recovery |
| 47.733 | state | MLAG-state sampling stopped |
| 47.733 | state | host-bond sampling stopped |
| 47.733 | steps | last step ended |
| 48.681 | state | check after the steps: pass |
| 48.681 | state | All four switches run RouterOS 7.26rc4. pass |
| 48.681 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.681 | state | All four switches run with spanning tree off. pass |
| 48.681 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 48.681 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 48.681 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 48.681 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.681 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.681 | streams | measurement ended; captures wait for final replies |
| 49.198 | stopped | captures and streams stopped |
| 49.229 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.265 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.299 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.335 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.344 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
