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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 97 at one ping every 100 ms | 9.67402 to 9.87896 s | fail |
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

- Uptime before dispatch was 59 s. The switch reported 9 s at +12.636 s.
- QEMU reported the switch's reset at +0.323744 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.439841 s.
- The switch started its port behind switch-a2:eth1 at +7.54008 s, and that cable was up at both ends by +7.6006 s.
- The switch started its port behind switch-a2:eth2 at +7.54068 s, and that cable was up at both ends by +7.59154 s.
- The switch started its port behind switch-a2:eth3 at +7.54409 s, and that cable was up at both ends by +7.59608 s.
- Full lab state was pass at +21.2858 s, against a 60 s limit.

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
- switch-a1:eth1 · 191 frames (94 from 52:54:00:0c:62:01, 97 from 52:54:00:c6:86:01), most in 10 s: 68, from 23.6242 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 191 frames (94 from 52:54:00:0c:62:01, 97 from 52:54:00:c6:86:01), most in 10 s: 68, from 23.6242 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 234 frames (117 from 52:54:00:7a:94:01, 117 from 52:54:00:f5:c1:01), most in 10 s: 52, from 0.459518 s (quiet window), most in 1 s: 10 · pass.
- switch-b2:eth1 · 234 frames (117 from 52:54:00:7a:94:01, 117 from 52:54:00:f5:c1:01), most in 10 s: 52, from 0.459509 s (quiet window), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.0002 s.
- switch-a2 · 42 samples, 2 unreachable, longest interval 5.99998 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00029 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00159 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.817 s; first unreachable sample: switch-a2 at 8.818 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 25.958 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.183 | 3.818 | 172 | 133 |
| switch-a1 | ether2 | -0.183 | 3.818 | 101 | 25 |
| switch-a1 | ether3 | -0.183 | 3.818 | 160 | 87 |
| switch-a1 | ether4 | -0.183 | 3.818 | 91 | 157 |
| switch-a1 | host2 | -0.183 | 3.818 | 91 | 157 |
| switch-a1 | inter-pair | -0.183 | 3.818 | 160 | 87 |
| switch-a1 | lo | -0.183 | 3.818 | 1 | 1 |
| switch-a1 | mgmt | -0.183 | 3.818 | 174 | 132 |
| switch-a2 | ether1 | -0.182 | 3.818 | 166 | 132 |
| switch-a2 | ether2 | -0.182 | 3.818 | 23 | 81 |
| switch-a2 | ether3 | -0.182 | 3.818 | 39 | 39 |
| switch-a2 | ether4 | -0.182 | 3.818 | 43 | 35 |
| switch-a2 | host2 | -0.182 | 3.818 | 53 | 45 |
| switch-a2 | inter-pair | -0.182 | 3.818 | 49 | 49 |
| switch-a2 | lo | -0.182 | 3.818 | 1 | 1 |
| switch-a2 | mgmt | -0.182 | 3.818 | 176 | 138 |
| switch-b1 | ether1 | -0.181 | 3.819 | 180 | 136 |
| switch-b1 | ether2 | -0.181 | 3.819 | 103 | 27 |
| switch-b1 | ether3 | -0.181 | 3.819 | 87 | 161 |
| switch-b1 | ether4 | -0.181 | 3.819 | 165 | 84 |
| switch-b1 | host1 | -0.181 | 3.819 | 165 | 84 |
| switch-b1 | inter-pair | -0.181 | 3.819 | 87 | 161 |
| switch-b1 | lo | -0.181 | 3.819 | 1 | 1 |
| switch-b1 | mgmt | -0.181 | 3.819 | 183 | 135 |
| switch-b2 | ether1 | -0.180 | 3.821 | 191 | 147 |
| switch-b2 | ether2 | -0.180 | 3.821 | 25 | 101 |
| switch-b2 | ether3 | -0.180 | 3.821 | 49 | 49 |
| switch-b2 | ether4 | -0.180 | 3.821 | 53 | 44 |
| switch-b2 | host1 | -0.180 | 3.821 | 53 | 44 |
| switch-b2 | inter-pair | -0.180 | 3.821 | 49 | 49 |
| switch-b2 | lo | -0.180 | 3.821 | 1 | 1 |
| switch-b2 | mgmt | -0.180 | 3.821 | 193 | 146 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.818 | 7.817 | 37 | 26 |
| switch-a1 | ether2 | 3.818 | 7.817 | 88 | 10 |
| switch-a1 | ether3 | 3.818 | 7.817 | 159 | 82 |
| switch-a1 | ether4 | 3.818 | 7.817 | 81 | 160 |
| switch-a1 | host2 | 3.818 | 7.817 | 81 | 160 |
| switch-a1 | inter-pair | 3.818 | 7.817 | 159 | 82 |
| switch-a1 | mgmt | 3.818 | 7.817 | 37 | 26 |
| switch-a2 | ether1 | 3.818 | 7.818 | 39 | 29 |
| switch-a2 | ether2 | 3.818 | 7.818 | 10 | 86 |
| switch-a2 | ether3 | 3.818 | 7.818 | 42 | 42 |
| switch-a2 | ether4 | 3.818 | 7.818 | 41 | 42 |
| switch-a2 | host2 | 3.818 | 7.818 | 31 | 32 |
| switch-a2 | inter-pair | 3.818 | 7.818 | 32 | 32 |
| switch-a2 | mgmt | 3.818 | 7.818 | 31 | 23 |
| switch-b1 | ether1 | 3.819 | 7.819 | 38 | 32 |
| switch-b1 | ether2 | 3.819 | 7.819 | 86 | 8 |
| switch-b1 | ether3 | 3.819 | 7.819 | 82 | 159 |
| switch-b1 | ether4 | 3.819 | 7.819 | 159 | 82 |
| switch-b1 | host1 | 3.819 | 7.819 | 159 | 82 |
| switch-b1 | inter-pair | 3.819 | 7.819 | 82 | 159 |
| switch-b1 | mgmt | 3.819 | 7.819 | 38 | 32 |
| switch-b2 | ether1 | 3.821 | 7.820 | 36 | 26 |
| switch-b2 | ether2 | 3.821 | 7.820 | 8 | 86 |
| switch-b2 | ether3 | 3.821 | 7.820 | 43 | 42 |
| switch-b2 | ether4 | 3.821 | 7.820 | 42 | 43 |
| switch-b2 | host1 | 3.821 | 7.820 | 42 | 43 |
| switch-b2 | inter-pair | 3.821 | 7.820 | 43 | 42 |
| switch-b2 | mgmt | 3.821 | 7.820 | 36 | 26 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.817 | 45.817 | 394 | 334 |
| switch-a1 | ether2 | 7.817 | 45.817 | 670 | 83 |
| switch-a1 | ether3 | 7.817 | 45.817 | 1571 | 841 |
| switch-a1 | ether4 | 7.817 | 45.817 | 848 | 1567 |
| switch-a1 | bridge | 7.817 | 45.817 | 4 | 0 |
| switch-a1 | host2 | 7.817 | 45.817 | 848 | 1567 |
| switch-a1 | inter-pair | 7.817 | 45.817 | 1571 | 841 |
| switch-a1 | lo | 7.817 | 45.817 | 1 | 1 |
| switch-a1 | mgmt | 7.817 | 45.817 | 395 | 332 |
| switch-a2 | ether1 | 7.818 | 45.818 | 407 | 318 |
| switch-a2 | ether2 | 7.818 | 45.818 | 74 | 551 |
| switch-a2 | ether3 | 7.818 | 45.818 | 214 | 316 |
| switch-a2 | ether4 | 7.818 | 45.818 | 236 | 211 |
| switch-a2 | bridge | 7.818 | 45.818 | 8 | 0 |
| switch-a2 | host2 | 7.818 | 45.818 | 236 | 211 |
| switch-a2 | inter-pair | 7.818 | 45.818 | 214 | 316 |
| switch-a2 | lo | 7.818 | 45.818 | 1 | 1 |
| switch-a2 | mgmt | 7.818 | 45.818 | 379 | 296 |
| switch-b1 | ether1 | 7.819 | 45.819 | 386 | 340 |
| switch-b1 | ether2 | 7.819 | 45.819 | 833 | 175 |
| switch-b1 | ether3 | 7.819 | 45.819 | 841 | 1571 |
| switch-b1 | ether4 | 7.819 | 45.819 | 1574 | 770 |
| switch-b1 | host1 | 7.819 | 45.819 | 1574 | 770 |
| switch-b1 | inter-pair | 7.819 | 45.819 | 841 | 1571 |
| switch-b1 | lo | 7.819 | 45.819 | 1 | 1 |
| switch-b1 | mgmt | 7.819 | 45.819 | 387 | 340 |
| switch-b2 | ether1 | 7.820 | 45.820 | 395 | 351 |
| switch-b2 | ether2 | 7.820 | 45.820 | 175 | 833 |
| switch-b2 | ether3 | 7.820 | 45.820 | 335 | 240 |
| switch-b2 | ether4 | 7.820 | 45.820 | 251 | 402 |
| switch-b2 | host1 | 7.820 | 45.820 | 251 | 402 |
| switch-b2 | inter-pair | 7.820 | 45.820 | 335 | 240 |
| switch-b2 | lo | 7.820 | 45.820 | 1 | 1 |
| switch-b2 | mgmt | 7.820 | 45.820 | 396 | 350 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.817 | 48.817 | 31 | 21 |
| switch-a1 | ether2 | 45.817 | 48.817 | 65 | 12 |
| switch-a1 | ether3 | 45.817 | 48.817 | 119 | 61 |
| switch-a1 | ether4 | 45.817 | 48.817 | 61 | 119 |
| switch-a1 | host2 | 45.817 | 48.817 | 61 | 119 |
| switch-a1 | inter-pair | 45.817 | 48.817 | 119 | 61 |
| switch-a1 | mgmt | 45.817 | 48.817 | 31 | 21 |
| switch-a2 | ether1 | 45.818 | 48.818 | 24 | 20 |
| switch-a2 | ether2 | 45.818 | 48.818 | 11 | 64 |
| switch-a2 | ether3 | 45.818 | 48.818 | 37 | 31 |
| switch-a2 | ether4 | 45.818 | 48.818 | 37 | 32 |
| switch-a2 | host2 | 45.818 | 48.818 | 37 | 32 |
| switch-a2 | inter-pair | 45.818 | 48.818 | 37 | 31 |
| switch-a2 | lo | 45.818 | 48.818 | 1 | 1 |
| switch-a2 | mgmt | 45.818 | 48.818 | 26 | 22 |
| switch-b1 | ether1 | 45.819 | 48.819 | 23 | 20 |
| switch-b1 | ether2 | 45.819 | 48.819 | 64 | 10 |
| switch-b1 | ether3 | 45.819 | 48.819 | 61 | 119 |
| switch-b1 | ether4 | 45.819 | 48.819 | 119 | 61 |
| switch-b1 | host1 | 45.819 | 48.819 | 119 | 61 |
| switch-b1 | inter-pair | 45.819 | 48.819 | 61 | 119 |
| switch-b1 | mgmt | 45.819 | 48.819 | 23 | 20 |
| switch-b2 | ether1 | 45.820 | 48.820 | 26 | 23 |
| switch-b2 | ether2 | 45.820 | 48.820 | 10 | 64 |
| switch-b2 | ether3 | 45.820 | 48.820 | 31 | 36 |
| switch-b2 | ether4 | 45.820 | 48.820 | 36 | 31 |
| switch-b2 | host1 | 45.820 | 48.820 | 36 | 31 |
| switch-b2 | inter-pair | 45.820 | 48.820 | 31 | 36 |
| switch-b2 | mgmt | 45.820 | 48.820 | 26 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00304 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.0018 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.181 | 3.820 | 80 | 164 |
| host1 | eth2 | -0.181 | 3.820 | 42 | 42 |
| host2 | eth1 | -0.180 | 3.821 | 156 | 88 |
| host2 | eth2 | -0.180 | 3.821 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.820 | 7.823 | 82 | 155 |
| host1 | eth2 | 3.820 | 7.823 | 42 | 41 |
| host2 | eth1 | 3.821 | 7.823 | 156 | 81 |
| host2 | eth2 | 3.821 | 7.823 | 42 | 41 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.823 | 45.830 | 770 | 1578 |
| host1 | eth2 | 7.823 | 45.830 | 402 | 252 |
| host2 | eth1 | 7.823 | 45.830 | 1571 | 848 |
| host2 | eth2 | 7.823 | 45.830 | 229 | 262 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.830 | 48.831 | 61 | 119 |
| host1 | eth2 | 45.830 | 48.831 | 32 | 36 |
| host2 | eth1 | 45.830 | 48.831 | 116 | 60 |
| host2 | eth2 | 45.830 | 48.831 | 32 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 479 frames at one every 100 ms, 2 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 480 frames at one every 100 ms, 2 returned to the sender, 44 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.634324 to 50.3898 s, switch-a2 -0.592621 to 50.4208 s, switch-b1 -0.56303 to 50.4583 s, switch-b2 -0.537223 to 50.4935 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.460 | test | reboot-a-secondary-cables-down started in lab two-pair-strict |
| -0.663 | state | lab state before the test, try 1: pass |
| -0.634 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.593 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.563 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.537 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.532 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.196 | state | check before the steps: pass |
| -0.196 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.196 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.196 | state | All four switches run with spanning tree off. pass |
| -0.196 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.196 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.196 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.196 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.196 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.183 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.183 | state | watching host bonds on host1, host2 |
| -0.183 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.182 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.181 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.181 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f5:c1:03 |
| -0.181 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f5:c1:03 |
| -0.180 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.180 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0c:62:03 |
| -0.180 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0c:62:03 |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host1:via-secondaries |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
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
| 4.475 | quiet window | clean |
| 4.475 | step | Baseline |
| 8.475 | step | Reboot switch-a2 with its cables down |
| 8.585 | reboot | dispatching the reboot to switch-a2 |
| 8.624 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.624 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.626 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.626 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.629 | reboot | switch-a2 command returned: accepted |
| 8.817 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.818 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.819 | host1-via-secondaries-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.212 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 2 of 3 |
| 8.909 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.017 | cable | switch-a2:eth2 set down |
| 9.017 | cable | switch-a2:eth2 down at both ends |
| 9.019 | cable | switch-a2:eth3 set down |
| 9.024 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 5 ms |
| 9.025 | cable | switch-a2:eth1 set down |
| 9.025 | cable | switch-a2:eth1 down at both ends |
| 9.027 | switch-b2 log | interface,info ether3 link down |
| 9.105 | switch-b2 log | interface,info inter-pair link down |
| 9.431 | switch-a1 log | interface,info ether2 link down |
| 9.824 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.823 and 9.874 s |
| 15.818 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.125 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 16.125 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 16.129 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 16.176 | cable | switch-a2:eth2 set up |
| 16.176 | cable | switch-a2:eth2 up at both ends |
| 16.178 | cable | switch-a2:eth3 set up |
| 16.181 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 3 ms |
| 16.185 | cable | switch-a2:eth1 set up |
| 16.185 | cable | switch-a2:eth1 up at both ends |
| 16.255 | switch-b2 log | interface,info inter-pair link up |
| 16.284 | host1-via-secondaries-to-host2 | 94 pings lost at one ping every 100 ms, traffic stopped for 9.674 to 9.879 s, request absent at destination; lost requests seen at host1:eth1 0 of 94, host1:eth2 94 of 94, host2:eth1 0 of 94, host2:eth2 22 of 94, switch-b1:eth2 0 of 94, switch-b2:eth2 94 of 94 |
| 16.436 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.827 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:0c:62:03 → 00:00:00:00:00:00; between 15.827 and 16.892 s |
| 17.026 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 19.051 | switch-a2 log | system,error,critical login failure for user admin from 172.30.112.1 via ssh |
| 22.134 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.068 | recovery | full lab state after reboot of switch-a2: fail |
| 23.631 | switch-a2 log | interface,info inter-pair link up |
| 23.640 | switch-a2 log | interface,info host2 link up |
| 23.817 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.818 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.828 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:0c:62:03; between 22.828 and 23.893 s |
| 24.137 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.137 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.829 | host2 eth2 | eligible no → yes; between 25.828 and 26.873 s |
| 29.871 | recovery | full lab state after reboot of switch-a2: pass |
| 45.871 | step | Reboot recovery |
| 48.872 | state | MLAG-state sampling stopped |
| 48.895 | state | host-bond sampling stopped |
| 48.895 | steps | last step ended |
| 49.841 | state | check after the steps: pass |
| 49.841 | state | All four switches run RouterOS 7.26rc4. pass |
| 49.841 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.841 | state | All four switches run with spanning tree off. pass |
| 49.841 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 49.841 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 49.841 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 49.841 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.841 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.842 | streams | measurement ended; captures wait for final replies |
| 50.360 | stopped | captures and streams stopped |
| 50.390 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 50.421 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 50.458 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 50.494 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 50.496 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
