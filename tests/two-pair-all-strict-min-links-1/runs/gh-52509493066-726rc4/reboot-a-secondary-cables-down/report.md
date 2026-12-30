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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208003 to 0.415986 s | pass |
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

- Uptime before dispatch was 55 s. The switch reported 8 s at +10.6463 s.
- QEMU reported the switch's reset at +0.290253 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.3963 s.
- The switch started its port behind switch-a2:eth1 at +5.55702 s, and that cable was up at both ends by +5.60207 s.
- The switch started its port behind switch-a2:eth2 at +5.55745 s, and that cable was up at both ends by +5.59912 s.
- The switch started its port behind switch-a2:eth3 at +5.55931 s, and that cable was up at both ends by +5.59967 s.
- Full lab state was pass at +19.0968 s, against a 60 s limit.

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
- switch-a1:eth1 · 193 frames (93 from 52:54:00:9d:c6:01, 100 from 52:54:00:bd:df:01), most in 10 s: 66, from 23.0655 s (Reboot switch-a2 with its cables down), most in 1 s: 26 · pass.
- switch-a2:eth1 · 193 frames (93 from 52:54:00:9d:c6:01, 100 from 52:54:00:bd:df:01), most in 10 s: 66, from 23.0655 s (Reboot switch-a2 with its cables down), most in 1 s: 26 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 236 frames (118 from 52:54:00:25:c2:01, 118 from 52:54:00:44:53:01), most in 10 s: 56, from 0.401766 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 236 frames (118 from 52:54:00:25:c2:01, 118 from 52:54:00:44:53:01), most in 10 s: 56, from 0.401774 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 47 samples, 0 unreachable, longest interval 1.0001 s.
- switch-a2 · 42 samples, 2 unreachable, longest interval 6.00001 s.
- switch-b1 · 47 samples, 0 unreachable, longest interval 1.0007 s.
- switch-b2 · 47 samples, 0 unreachable, longest interval 1.00026 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.821 s; first unreachable sample: switch-a2 at 8.821 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 8.942 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.179 | 3.821 | 162 | 120 |
| switch-a1 | ether2 | -0.179 | 3.821 | 100 | 23 |
| switch-a1 | ether3 | -0.179 | 3.821 | 158 | 85 |
| switch-a1 | ether4 | -0.179 | 3.821 | 88 | 153 |
| switch-a1 | host2 | -0.179 | 3.821 | 88 | 153 |
| switch-a1 | inter-pair | -0.179 | 3.821 | 158 | 85 |
| switch-a1 | lo | -0.179 | 3.821 | 1 | 1 |
| switch-a1 | mgmt | -0.179 | 3.821 | 164 | 122 |
| switch-a2 | ether1 | -0.179 | 3.821 | 177 | 131 |
| switch-a2 | ether2 | -0.179 | 3.821 | 25 | 103 |
| switch-a2 | ether3 | -0.179 | 3.821 | 47 | 46 |
| switch-a2 | ether4 | -0.179 | 3.821 | 49 | 42 |
| switch-a2 | host2 | -0.179 | 3.821 | 49 | 42 |
| switch-a2 | inter-pair | -0.179 | 3.821 | 47 | 46 |
| switch-a2 | lo | -0.179 | 3.821 | 1 | 1 |
| switch-a2 | mgmt | -0.179 | 3.821 | 179 | 131 |
| switch-b1 | ether1 | -0.178 | 3.822 | 184 | 134 |
| switch-b1 | ether2 | -0.178 | 3.822 | 77 | 18 |
| switch-b1 | ether3 | -0.178 | 3.822 | 67 | 117 |
| switch-b1 | ether4 | -0.178 | 3.822 | 122 | 62 |
| switch-b1 | host1 | -0.178 | 3.822 | 122 | 62 |
| switch-b1 | inter-pair | -0.178 | 3.822 | 67 | 117 |
| switch-b1 | lo | -0.178 | 3.822 | 1 | 1 |
| switch-b1 | mgmt | -0.178 | 3.822 | 186 | 134 |
| switch-b2 | ether1 | -0.179 | 3.822 | 171 | 133 |
| switch-b2 | ether2 | -0.179 | 3.822 | 24 | 99 |
| switch-b2 | ether3 | -0.179 | 3.822 | 46 | 47 |
| switch-b2 | ether4 | -0.179 | 3.822 | 51 | 42 |
| switch-b2 | host1 | -0.179 | 3.822 | 51 | 42 |
| switch-b2 | inter-pair | -0.179 | 3.822 | 46 | 47 |
| switch-b2 | lo | -0.179 | 3.822 | 1 | 1 |
| switch-b2 | mgmt | -0.179 | 3.822 | 173 | 133 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.821 | 7.821 | 33 | 25 |
| switch-a1 | ether2 | 3.821 | 7.821 | 88 | 8 |
| switch-a1 | ether3 | 3.821 | 7.821 | 160 | 88 |
| switch-a1 | ether4 | 3.821 | 7.821 | 84 | 160 |
| switch-a1 | host2 | 3.821 | 7.821 | 84 | 160 |
| switch-a1 | inter-pair | 3.821 | 7.821 | 160 | 88 |
| switch-a1 | mgmt | 3.821 | 7.821 | 33 | 25 |
| switch-a2 | ether1 | 3.821 | 7.821 | 35 | 24 |
| switch-a2 | ether2 | 3.821 | 7.821 | 8 | 88 |
| switch-a2 | ether3 | 3.821 | 7.821 | 47 | 43 |
| switch-a2 | ether4 | 3.821 | 7.821 | 43 | 43 |
| switch-a2 | host2 | 3.821 | 7.821 | 43 | 43 |
| switch-a2 | inter-pair | 3.821 | 7.821 | 47 | 43 |
| switch-a2 | mgmt | 3.821 | 7.821 | 35 | 23 |
| switch-b1 | ether1 | 3.822 | 7.822 | 37 | 27 |
| switch-b1 | ether2 | 3.822 | 7.822 | 90 | 14 |
| switch-b1 | ether3 | 3.822 | 7.822 | 84 | 160 |
| switch-b1 | ether4 | 3.822 | 7.822 | 158 | 81 |
| switch-b1 | host1 | 3.822 | 7.822 | 158 | 81 |
| switch-b1 | inter-pair | 3.822 | 7.822 | 84 | 160 |
| switch-b1 | mgmt | 3.822 | 7.822 | 37 | 27 |
| switch-b2 | ether1 | 3.822 | 7.822 | 33 | 25 |
| switch-b2 | ether2 | 3.822 | 7.822 | 8 | 88 |
| switch-b2 | ether3 | 3.822 | 7.822 | 43 | 47 |
| switch-b2 | ether4 | 3.822 | 7.822 | 42 | 43 |
| switch-b2 | host1 | 3.822 | 7.822 | 42 | 43 |
| switch-b2 | inter-pair | 3.822 | 7.822 | 43 | 47 |
| switch-b2 | mgmt | 3.822 | 7.822 | 33 | 25 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.821 | 42.821 | 371 | 310 |
| switch-a1 | ether2 | 7.821 | 42.821 | 646 | 81 |
| switch-a1 | ether3 | 7.821 | 42.821 | 1544 | 873 |
| switch-a1 | ether4 | 7.821 | 42.821 | 879 | 1542 |
| switch-a1 | bridge | 7.821 | 42.821 | 4 | 0 |
| switch-a1 | host2 | 7.821 | 42.821 | 879 | 1542 |
| switch-a1 | inter-pair | 7.821 | 42.821 | 1544 | 873 |
| switch-a1 | lo | 7.821 | 42.821 | 1 | 1 |
| switch-a1 | mgmt | 7.821 | 42.821 | 372 | 308 |
| switch-a2 | ether1 | 7.821 | 42.821 | 411 | 322 |
| switch-a2 | ether2 | 7.821 | 42.821 | 70 | 487 |
| switch-a2 | ether3 | 7.821 | 42.821 | 178 | 191 |
| switch-a2 | ether4 | 7.821 | 42.821 | 178 | 181 |
| switch-a2 | bridge | 7.821 | 42.821 | 8 | 0 |
| switch-a2 | host2 | 7.821 | 42.821 | 178 | 181 |
| switch-a2 | inter-pair | 7.821 | 42.821 | 178 | 191 |
| switch-a2 | lo | 7.821 | 42.821 | 1 | 1 |
| switch-a2 | mgmt | 7.821 | 42.821 | 383 | 301 |
| switch-b1 | ether1 | 7.822 | 42.822 | 360 | 319 |
| switch-b1 | ether2 | 7.822 | 42.822 | 768 | 256 |
| switch-b1 | ether3 | 7.822 | 42.822 | 878 | 1549 |
| switch-b1 | ether4 | 7.822 | 42.822 | 1552 | 711 |
| switch-b1 | host1 | 7.822 | 42.822 | 1552 | 711 |
| switch-b1 | inter-pair | 7.822 | 42.822 | 878 | 1549 |
| switch-b1 | lo | 7.822 | 42.822 | 1 | 1 |
| switch-b1 | mgmt | 7.822 | 42.822 | 362 | 318 |
| switch-b2 | ether1 | 7.822 | 42.822 | 350 | 303 |
| switch-b2 | ether2 | 7.822 | 42.822 | 254 | 745 |
| switch-b2 | ether3 | 7.822 | 42.822 | 199 | 191 |
| switch-b2 | ether4 | 7.822 | 42.822 | 204 | 360 |
| switch-b2 | host1 | 7.822 | 42.822 | 214 | 370 |
| switch-b2 | inter-pair | 7.822 | 42.822 | 209 | 201 |
| switch-b2 | lo | 7.822 | 42.822 | 1 | 1 |
| switch-b2 | mgmt | 7.822 | 42.822 | 362 | 310 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 42.821 | 45.821 | 26 | 21 |
| switch-a1 | ether2 | 42.821 | 45.821 | 66 | 13 |
| switch-a1 | ether3 | 42.821 | 45.821 | 119 | 61 |
| switch-a1 | ether4 | 42.821 | 45.821 | 61 | 119 |
| switch-a1 | host2 | 42.821 | 45.821 | 61 | 119 |
| switch-a1 | inter-pair | 42.821 | 45.821 | 119 | 61 |
| switch-a1 | mgmt | 42.821 | 45.821 | 26 | 21 |
| switch-a2 | ether1 | 42.821 | 45.821 | 23 | 21 |
| switch-a2 | ether2 | 42.821 | 45.821 | 13 | 64 |
| switch-a2 | ether3 | 42.821 | 45.821 | 36 | 31 |
| switch-a2 | ether4 | 42.821 | 45.821 | 36 | 31 |
| switch-a2 | host2 | 42.821 | 45.821 | 36 | 31 |
| switch-a2 | inter-pair | 42.821 | 45.821 | 36 | 31 |
| switch-a2 | lo | 42.821 | 45.821 | 1 | 1 |
| switch-a2 | mgmt | 42.821 | 45.821 | 25 | 23 |
| switch-b1 | ether1 | 42.822 | 45.822 | 24 | 22 |
| switch-b1 | ether2 | 42.822 | 45.822 | 66 | 12 |
| switch-b1 | ether3 | 42.822 | 45.822 | 60 | 118 |
| switch-b1 | ether4 | 42.822 | 45.822 | 119 | 61 |
| switch-b1 | host1 | 42.822 | 45.822 | 119 | 61 |
| switch-b1 | inter-pair | 42.822 | 45.822 | 60 | 118 |
| switch-b1 | mgmt | 42.822 | 45.822 | 24 | 22 |
| switch-b2 | ether1 | 42.822 | 45.822 | 35 | 28 |
| switch-b2 | ether2 | 42.822 | 45.822 | 14 | 86 |
| switch-b2 | ether3 | 42.822 | 45.822 | 42 | 47 |
| switch-b2 | ether4 | 42.822 | 45.822 | 46 | 42 |
| switch-b2 | host1 | 42.822 | 45.822 | 36 | 32 |
| switch-b2 | inter-pair | 42.822 | 45.822 | 32 | 37 |
| switch-b2 | mgmt | 42.822 | 45.822 | 25 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00137 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00138 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.178 | 3.823 | 79 | 164 |
| host1 | eth2 | -0.178 | 3.823 | 41 | 51 |
| host2 | eth1 | -0.178 | 3.823 | 155 | 88 |
| host2 | eth2 | -0.178 | 3.823 | 41 | 49 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.823 | 7.824 | 82 | 155 |
| host1 | eth2 | 3.823 | 7.824 | 42 | 41 |
| host2 | eth1 | 3.823 | 7.823 | 156 | 82 |
| host2 | eth2 | 3.823 | 7.823 | 42 | 42 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.824 | 42.830 | 710 | 1552 |
| host1 | eth2 | 7.824 | 42.830 | 371 | 215 |
| host2 | eth1 | 7.823 | 42.830 | 1546 | 881 |
| host2 | eth2 | 7.823 | 42.830 | 198 | 202 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 42.830 | 45.830 | 61 | 119 |
| host1 | eth2 | 42.830 | 45.830 | 32 | 36 |
| host2 | eth1 | 42.830 | 45.830 | 119 | 61 |
| host2 | eth2 | 42.830 | 45.830 | 32 | 37 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 457 frames at one every 100 ms, 1 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 458 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.637417 to 48.0813 s, switch-a2 -0.602572 to 48.1125 s, switch-b1 -0.570133 to 48.1435 s, switch-b2 -0.536415 to 48.1801 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.428 | test | reboot-a-secondary-cables-down started in lab two-pair-all-strict-min-links-1 |
| -0.665 | state | lab state before the test, try 1: pass |
| -0.637 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.603 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.570 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.536 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.535 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.192 | state | check before the steps: pass |
| -0.192 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.192 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.192 | state | All four switches run with spanning tree off. pass |
| -0.192 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.192 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.192 | state | The MLAG bonds to the hosts run with lacp-strict=yes and min-links=1. pass |
| -0.192 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.192 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.179 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.179 | state | watching host bonds on host1, host2 |
| -0.179 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.179 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.179 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.178 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:25:c2:03 |
| -0.178 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:25:c2:03 |
| -0.178 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.178 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9d:c6:03 |
| -0.178 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9d:c6:03 |
| -0.113 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:via-secondaries |
| -0.112 | capture | started at host2:eth1 |
| -0.112 | capture | started at host2:eth2 |
| -0.112 | capture | started at switch-a1:eth1 |
| -0.112 | capture | started at switch-b1:eth1 |
| -0.112 | capture | started at switch-b1:eth2 |
| -0.112 | capture | started at switch-b2:eth1 |
| -0.112 | capture | started at switch-b2:eth2 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.387 | quiet window | clean |
| 4.388 | step | Baseline |
| 8.388 | step | Reboot switch-a2 with its cables down |
| 8.508 | reboot | dispatching the reboot to switch-a2 |
| 8.545 | reboot | switch-a2 command returned: accepted |
| 8.545 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.545 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.546 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.546 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.734 | host1-via-secondaries-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 2 of 3 |
| 8.798 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 8.821 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.821 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.889 | cable | switch-a2:eth3 set down |
| 8.898 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 9 ms |
| 8.901 | cable | switch-a2:eth2 set down |
| 8.901 | cable | switch-a2:eth2 down at both ends |
| 8.904 | cable | switch-a2:eth1 set down |
| 8.904 | cable | switch-a2:eth1 down at both ends |
| 8.975 | switch-b2 log | interface,info inter-pair link down |
| 9.076 | switch-b2 log | interface,info ether3 link down |
| 9.246 | switch-a1 log | interface,info ether2 link down |
| 9.826 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.824 and 9.877 s |
| 14.065 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 14.065 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 14.067 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 14.102 | cable | switch-a2:eth3 set up |
| 14.107 | cable | switch-a2:eth2 set up |
| 14.107 | cable | switch-a2:eth2 up at both ends |
| 14.107 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 6 ms |
| 14.110 | cable | switch-a2:eth1 set up |
| 14.110 | cable | switch-a2:eth1 up at both ends |
| 14.248 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.826 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:9d:c6:03 → 00:00:00:00:00:00; between 13.826 and 14.891 s |
| 15.076 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.821 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 20.066 | switch-a2 log | bridge,warning "bridge" peer link down |
| 20.878 | recovery | full lab state after reboot of switch-a2: fail |
| 23.821 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.821 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.829 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:9d:c6:03; between 22.828 and 23.878 s |
| 24.066 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.066 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.893 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 0 of 1 |
| 25.916 | switch-b2 log | interface,info inter-pair link up |
| 25.965 | switch-a2 log | interface,info inter-pair link up |
| 25.973 | switch-a2 log | interface,info host2 link up |
| 26.829 | host2 eth2 | eligible no → yes; between 25.828 and 26.893 s |
| 27.605 | recovery | full lab state after reboot of switch-a2: pass |
| 43.605 | step | Reboot recovery |
| 46.606 | state | MLAG-state sampling stopped |
| 46.606 | state | host-bond sampling stopped |
| 46.606 | steps | last step ended |
| 47.529 | state | check after the steps: pass |
| 47.529 | state | All four switches run RouterOS 7.26rc4. pass |
| 47.529 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 47.529 | state | All four switches run with spanning tree off. pass |
| 47.529 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 47.529 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 47.529 | state | The MLAG bonds to the hosts run with lacp-strict=yes and min-links=1. pass |
| 47.529 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 47.529 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.530 | streams | measurement ended; captures wait for final replies |
| 48.044 | stopped | captures and streams stopped |
| 48.081 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.112 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.144 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.180 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.189 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
