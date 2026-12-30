# FAIL — reboot-a-secondary-cables-down

Reboot switch-a2 in its checked role as pair A's MLAG secondary. Its data cables go down at the guest reset and come back as RouterOS starts each port. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with each path checked in both directions before the reboot.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.31103 to 0.520013 s | pass |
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

- Uptime before dispatch was 59 s. The switch reported 9 s at +11.7098 s.
- QEMU reported the switch's reset at +0.43299 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.534112 s.
- The switch started its port behind switch-a2:eth1 at +6.61806 s, and that cable was up at both ends by +6.66395 s.
- The switch started its port behind switch-a2:eth2 at +6.62027 s, and that cable was up at both ends by +6.66523 s.
- The switch started its port behind switch-a2:eth3 at +6.62152 s, and that cable was up at both ends by +6.65958 s.
- Full lab state was pass at +20.357 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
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
- switch-a1:eth1 · 196 frames (101 from 52:54:00:46:32:01, 95 from 52:54:00:87:d0:01), most in 10 s: 64, from 23.2651 s (Reboot switch-a2 with its cables down), most in 1 s: 26 · pass.
- switch-a2:eth1 · 196 frames (101 from 52:54:00:46:32:01, 95 from 52:54:00:87:d0:01), most in 10 s: 64, from 23.2651 s (Reboot switch-a2 with its cables down), most in 1 s: 26 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 236 frames (118 from 52:54:00:a4:d2:01, 118 from 52:54:00:ea:08:01), most in 10 s: 52, from 8.83577 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 236 frames (118 from 52:54:00:a4:d2:01, 118 from 52:54:00:ea:08:01), most in 10 s: 52, from 8.83577 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.0001 s.
- switch-a2 · 44 samples, 2 unreachable, longest interval 5.99988 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00029 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00038 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.820 s; first unreachable sample: switch-a2 at 8.821 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 9.140 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.180 | 3.820 | 175 | 138 |
| switch-a1 | ether2 | -0.180 | 3.820 | 114 | 38 |
| switch-a1 | ether3 | -0.180 | 3.820 | 167 | 90 |
| switch-a1 | ether4 | -0.180 | 3.820 | 94 | 160 |
| switch-a1 | host2 | -0.180 | 3.820 | 91 | 157 |
| switch-a1 | inter-pair | -0.180 | 3.820 | 165 | 88 |
| switch-a1 | lo | -0.180 | 3.820 | 1 | 1 |
| switch-a1 | mgmt | -0.180 | 3.820 | 177 | 134 |
| switch-a2 | ether1 | -0.179 | 3.821 | 177 | 132 |
| switch-a2 | ether2 | -0.179 | 3.821 | 38 | 114 |
| switch-a2 | ether3 | -0.179 | 3.821 | 50 | 55 |
| switch-a2 | ether4 | -0.179 | 3.821 | 55 | 48 |
| switch-a2 | host2 | -0.179 | 3.821 | 54 | 45 |
| switch-a2 | inter-pair | -0.179 | 3.821 | 48 | 54 |
| switch-a2 | lo | -0.179 | 3.821 | 1 | 1 |
| switch-a2 | mgmt | -0.179 | 3.821 | 179 | 127 |
| switch-b1 | ether1 | -0.179 | 3.822 | 186 | 140 |
| switch-b1 | ether2 | -0.179 | 3.822 | 113 | 35 |
| switch-b1 | ether3 | -0.179 | 3.822 | 89 | 167 |
| switch-b1 | ether4 | -0.179 | 3.822 | 167 | 93 |
| switch-b1 | host1 | -0.179 | 3.822 | 166 | 84 |
| switch-b1 | inter-pair | -0.179 | 3.822 | 88 | 165 |
| switch-b1 | lo | -0.179 | 3.822 | 1 | 1 |
| switch-b1 | mgmt | -0.179 | 3.822 | 188 | 138 |
| switch-b2 | ether1 | -0.179 | 3.821 | 173 | 132 |
| switch-b2 | ether2 | -0.179 | 3.821 | 35 | 113 |
| switch-b2 | ether3 | -0.179 | 3.821 | 55 | 49 |
| switch-b2 | ether4 | -0.179 | 3.821 | 53 | 47 |
| switch-b2 | host1 | -0.179 | 3.821 | 52 | 45 |
| switch-b2 | inter-pair | -0.179 | 3.821 | 54 | 48 |
| switch-b2 | lo | -0.179 | 3.821 | 1 | 1 |
| switch-b2 | mgmt | -0.179 | 3.821 | 175 | 130 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.820 | 7.820 | 38 | 26 |
| switch-a1 | ether2 | 3.820 | 7.820 | 89 | 8 |
| switch-a1 | ether3 | 3.820 | 7.820 | 161 | 83 |
| switch-a1 | ether4 | 3.820 | 7.820 | 83 | 161 |
| switch-a1 | host2 | 3.820 | 7.820 | 83 | 161 |
| switch-a1 | inter-pair | 3.820 | 7.820 | 161 | 83 |
| switch-a1 | mgmt | 3.820 | 7.820 | 38 | 26 |
| switch-a2 | ether1 | 3.821 | 7.821 | 36 | 27 |
| switch-a2 | ether2 | 3.821 | 7.821 | 8 | 89 |
| switch-a2 | ether3 | 3.821 | 7.821 | 43 | 42 |
| switch-a2 | ether4 | 3.821 | 7.821 | 42 | 43 |
| switch-a2 | host2 | 3.821 | 7.821 | 42 | 43 |
| switch-a2 | inter-pair | 3.821 | 7.821 | 43 | 42 |
| switch-a2 | mgmt | 3.821 | 7.821 | 36 | 27 |
| switch-b1 | ether1 | 3.822 | 7.822 | 33 | 25 |
| switch-b1 | ether2 | 3.822 | 7.822 | 89 | 8 |
| switch-b1 | ether3 | 3.822 | 7.822 | 83 | 161 |
| switch-b1 | ether4 | 3.822 | 7.822 | 160 | 84 |
| switch-b1 | host1 | 3.822 | 7.822 | 160 | 84 |
| switch-b1 | inter-pair | 3.822 | 7.822 | 83 | 161 |
| switch-b1 | mgmt | 3.822 | 7.822 | 34 | 25 |
| switch-b2 | ether1 | 3.821 | 7.821 | 40 | 29 |
| switch-b2 | ether2 | 3.821 | 7.821 | 8 | 89 |
| switch-b2 | ether3 | 3.821 | 7.821 | 42 | 43 |
| switch-b2 | ether4 | 3.821 | 7.821 | 42 | 43 |
| switch-b2 | host1 | 3.821 | 7.821 | 42 | 43 |
| switch-b2 | inter-pair | 3.821 | 7.821 | 42 | 43 |
| switch-b2 | mgmt | 3.821 | 7.821 | 39 | 28 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.820 | 44.820 | 379 | 332 |
| switch-a1 | ether2 | 7.820 | 44.820 | 676 | 92 |
| switch-a1 | ether3 | 7.820 | 44.820 | 1626 | 915 |
| switch-a1 | ether4 | 7.820 | 44.820 | 920 | 1622 |
| switch-a1 | bridge | 7.820 | 44.820 | 4 | 0 |
| switch-a1 | host2 | 7.820 | 44.820 | 920 | 1622 |
| switch-a1 | inter-pair | 7.820 | 44.820 | 1626 | 915 |
| switch-a1 | lo | 7.820 | 44.820 | 1 | 1 |
| switch-a1 | mgmt | 7.820 | 44.820 | 381 | 331 |
| switch-a2 | ether1 | 7.821 | 44.821 | 434 | 339 |
| switch-a2 | ether2 | 7.821 | 44.821 | 80 | 519 |
| switch-a2 | ether3 | 7.821 | 44.821 | 202 | 213 |
| switch-a2 | ether4 | 7.821 | 44.821 | 202 | 200 |
| switch-a2 | bridge | 7.821 | 44.821 | 8 | 0 |
| switch-a2 | host2 | 7.821 | 44.821 | 202 | 200 |
| switch-a2 | inter-pair | 7.821 | 44.821 | 202 | 213 |
| switch-a2 | lo | 7.821 | 44.821 | 2 | 2 |
| switch-a2 | mgmt | 7.821 | 44.821 | 408 | 321 |
| switch-b1 | ether1 | 7.822 | 44.822 | 379 | 327 |
| switch-b1 | ether2 | 7.822 | 44.822 | 812 | 266 |
| switch-b1 | ether3 | 7.822 | 44.822 | 915 | 1626 |
| switch-b1 | ether4 | 7.822 | 44.822 | 1630 | 749 |
| switch-b1 | host1 | 7.822 | 44.822 | 1630 | 749 |
| switch-b1 | inter-pair | 7.822 | 44.822 | 915 | 1626 |
| switch-b1 | lo | 7.822 | 44.822 | 1 | 1 |
| switch-b1 | mgmt | 7.822 | 44.822 | 380 | 326 |
| switch-b2 | ether1 | 7.821 | 44.821 | 378 | 322 |
| switch-b2 | ether2 | 7.821 | 44.821 | 266 | 812 |
| switch-b2 | ether3 | 7.821 | 44.821 | 233 | 225 |
| switch-b2 | ether4 | 7.821 | 44.821 | 237 | 391 |
| switch-b2 | host1 | 7.821 | 44.821 | 237 | 391 |
| switch-b2 | inter-pair | 7.821 | 44.821 | 233 | 225 |
| switch-b2 | lo | 7.821 | 44.821 | 1 | 1 |
| switch-b2 | mgmt | 7.821 | 44.821 | 379 | 320 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.820 | 47.820 | 29 | 17 |
| switch-a1 | ether2 | 44.820 | 47.820 | 65 | 6 |
| switch-a1 | ether3 | 44.820 | 47.820 | 117 | 60 |
| switch-a1 | ether4 | 44.820 | 47.820 | 60 | 117 |
| switch-a1 | host2 | 44.820 | 47.820 | 60 | 117 |
| switch-a1 | inter-pair | 44.820 | 47.820 | 117 | 60 |
| switch-a1 | mgmt | 44.820 | 47.820 | 29 | 17 |
| switch-a2 | ether1 | 44.821 | 47.821 | 24 | 21 |
| switch-a2 | ether2 | 44.821 | 47.821 | 6 | 65 |
| switch-a2 | ether3 | 44.821 | 47.821 | 32 | 32 |
| switch-a2 | ether4 | 44.821 | 47.821 | 32 | 32 |
| switch-a2 | host2 | 44.821 | 47.821 | 32 | 32 |
| switch-a2 | inter-pair | 44.821 | 47.821 | 32 | 32 |
| switch-a2 | mgmt | 44.821 | 47.821 | 24 | 21 |
| switch-b1 | ether1 | 44.822 | 47.822 | 29 | 21 |
| switch-b1 | ether2 | 44.822 | 47.822 | 65 | 6 |
| switch-b1 | ether3 | 44.822 | 47.822 | 60 | 117 |
| switch-b1 | ether4 | 44.822 | 47.822 | 117 | 60 |
| switch-b1 | host1 | 44.822 | 47.822 | 117 | 60 |
| switch-b1 | inter-pair | 44.822 | 47.822 | 60 | 117 |
| switch-b1 | mgmt | 44.822 | 47.822 | 29 | 21 |
| switch-b2 | ether1 | 44.821 | 47.821 | 29 | 20 |
| switch-b2 | ether2 | 44.821 | 47.821 | 6 | 65 |
| switch-b2 | ether3 | 44.821 | 47.821 | 31 | 30 |
| switch-b2 | ether4 | 44.821 | 47.821 | 31 | 31 |
| switch-b2 | host1 | 44.821 | 47.821 | 31 | 31 |
| switch-b2 | inter-pair | 44.821 | 47.821 | 31 | 30 |
| switch-b2 | mgmt | 44.821 | 47.821 | 29 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00214 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00311 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.178 | 3.826 | 80 | 156 |
| host1 | eth2 | -0.178 | 3.826 | 42 | 42 |
| host2 | eth1 | -0.178 | 3.823 | 156 | 80 |
| host2 | eth2 | -0.178 | 3.823 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.826 | 7.827 | 82 | 156 |
| host1 | eth2 | 3.826 | 7.827 | 42 | 41 |
| host2 | eth1 | 3.823 | 7.826 | 157 | 81 |
| host2 | eth2 | 3.823 | 7.826 | 42 | 41 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.827 | 44.831 | 749 | 1631 |
| host1 | eth2 | 7.827 | 44.831 | 391 | 237 |
| host2 | eth1 | 7.826 | 44.830 | 1623 | 920 |
| host2 | eth2 | 7.826 | 44.830 | 217 | 226 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.831 | 47.831 | 62 | 120 |
| host1 | eth2 | 44.831 | 47.831 | 32 | 32 |
| host2 | eth1 | 44.830 | 47.830 | 120 | 62 |
| host2 | eth2 | 44.830 | 47.830 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 470 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 470 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.645199 to 49.476 s, switch-a2 -0.607651 to 49.5187 s, switch-b1 -0.578762 to 49.5575 s, switch-b2 -0.550046 to 49.5941 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.417 | test | reboot-a-secondary-cables-down started in lab two-pair-all-strict-min-links-1 |
| -0.681 | state | lab state before the test, try 1: pass |
| -0.645 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.608 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.579 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.550 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.549 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.193 | state | check before the steps: pass |
| -0.193 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.193 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.193 | state | All four switches run with spanning tree off. pass |
| -0.193 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.193 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.193 | state | The MLAG bonds to the hosts run with lacp-strict=yes and min-links=1. pass |
| -0.193 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.193 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.180 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.180 | state | watching host bonds on host1, host2 |
| -0.180 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.179 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.179 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.179 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.178 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ea:08:03 |
| -0.178 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ea:08:03 |
| -0.178 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:87:d0:03 |
| -0.178 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:87:d0:03 |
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
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.062 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.517 | quiet window | clean |
| 4.517 | step | Baseline |
| 8.517 | step | Reboot switch-a2 with its cables down |
| 8.623 | reboot | dispatching the reboot to switch-a2 |
| 8.660 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.660 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.662 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.662 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.666 | reboot | switch-a2 command returned: accepted |
| 8.820 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.821 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.829 | host1-via-secondaries-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, switch-b1:eth2 0 of 4, switch-b2:eth2 4 of 4 |
| 9.056 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.152 | cable | switch-a2:eth3 set down |
| 9.155 | cable | switch-a2:eth1 set down |
| 9.155 | cable | switch-a2:eth1 down at both ends |
| 9.157 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 4 ms |
| 9.158 | cable | switch-a2:eth2 set down |
| 9.158 | cable | switch-a2:eth2 down at both ends |
| 9.240 | switch-b2 log | interface,info inter-pair link down |
| 9.273 | switch-b2 log | interface,info ether3 link down |
| 9.303 | switch-a1 log | interface,info ether2 link down |
| 9.826 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.826 and 9.891 s |
| 15.242 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 15.244 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 15.245 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 15.279 | cable | switch-a2:eth3 set up |
| 15.283 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 4 ms |
| 15.287 | cable | switch-a2:eth1 set up |
| 15.287 | cable | switch-a2:eth1 up at both ends |
| 15.289 | cable | switch-a2:eth2 set up |
| 15.289 | cable | switch-a2:eth2 up at both ends |
| 15.295 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.821 | switch-a2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 15.827 | host2 eth2 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:87:d0:03 → 00:00:00:00:00:00; between 14.827 and 15.893 s |
| 16.197 | switch-a2 log | interface,info lo link up |
| 16.197 | switch-a2 log | interface,info mgmt link up |
| 16.248 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.266 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.821 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 21.260 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.122 | recovery | full lab state after reboot of switch-a2: fail |
| 23.820 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.821 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.828 | host2 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:87:d0:03; between 22.828 and 23.883 s |
| 24.260 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.260 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.076 | switch-a2 log | interface,info inter-pair link up |
| 26.076 | switch-a2 log | interface,info host2 link up |
| 26.180 | switch-b2 log | interface,info inter-pair link up |
| 26.829 | host2 eth2 | eligible no → yes; between 25.828 and 26.893 s |
| 28.980 | recovery | full lab state after reboot of switch-a2: pass |
| 44.981 | step | Reboot recovery |
| 47.982 | state | MLAG-state sampling stopped |
| 47.982 | state | host-bond sampling stopped |
| 47.982 | steps | last step ended |
| 48.925 | state | check after the steps: pass |
| 48.925 | state | All four switches run RouterOS 7.26rc4. pass |
| 48.925 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.925 | state | All four switches run with spanning tree off. pass |
| 48.925 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 48.925 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 48.925 | state | The MLAG bonds to the hosts run with lacp-strict=yes and min-links=1. pass |
| 48.925 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.925 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.925 | streams | measurement ended; captures wait for final replies |
| 49.440 | stopped | captures and streams stopped |
| 49.476 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.519 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.557 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.594 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.601 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
