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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.313028 to 0.520037 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 8 s at +11.2721 s.
- QEMU reported the switch's reset at +0.30437 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.417537 s.
- The switch started its port behind switch-a2:eth1 at +6.18393 s, and that cable was up at both ends by +6.23186 s.
- The switch started its port behind switch-a2:eth2 at +6.18465 s, and that cable was up at both ends by +6.23685 s.
- The switch started its port behind switch-a2:eth3 at +6.18993 s, and that cable was up at both ends by +6.23762 s.
- Full lab state was pass at +19.8648 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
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
- switch-a1:eth1 · 202 frames (104 from 52:54:00:b8:86:01, 98 from 52:54:00:e0:c9:01), most in 10 s: 69, from 23.685 s (Reboot switch-a2 with its cables down), most in 1 s: 28 · pass.
- switch-a2:eth1 · 202 frames (104 from 52:54:00:b8:86:01, 98 from 52:54:00:e0:c9:01), most in 10 s: 69, from 23.685 s (Reboot switch-a2 with its cables down), most in 1 s: 28 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 238 frames (119 from 52:54:00:97:1c:01, 119 from 52:54:00:b7:fa:01), most in 10 s: 56, from 21.1637 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 238 frames (119 from 52:54:00:97:1c:01, 119 from 52:54:00:b7:fa:01), most in 10 s: 56, from 21.1637 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00023 s.
- switch-a2 · 43 samples, 2 unreachable, longest interval 6.00001 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00039 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00022 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 9.617 s; first unreachable sample: switch-a2 at 9.616 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 9.124 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.384 | 3.616 | 183 | 137 |
| switch-a1 | ether2 | -0.384 | 3.616 | 97 | 23 |
| switch-a1 | ether3 | -0.384 | 3.616 | 151 | 85 |
| switch-a1 | ether4 | -0.384 | 3.616 | 87 | 147 |
| switch-a1 | host2 | -0.384 | 3.616 | 87 | 147 |
| switch-a1 | inter-pair | -0.384 | 3.616 | 151 | 85 |
| switch-a1 | lo | -0.384 | 3.616 | 1 | 1 |
| switch-a1 | mgmt | -0.384 | 3.616 | 186 | 137 |
| switch-a2 | ether1 | -0.384 | 3.616 | 188 | 133 |
| switch-a2 | ether2 | -0.384 | 3.616 | 21 | 95 |
| switch-a2 | ether3 | -0.384 | 3.616 | 48 | 45 |
| switch-a2 | ether4 | -0.384 | 3.616 | 49 | 42 |
| switch-a2 | host2 | -0.384 | 3.616 | 49 | 42 |
| switch-a2 | inter-pair | -0.384 | 3.616 | 48 | 45 |
| switch-a2 | lo | -0.384 | 3.616 | 1 | 1 |
| switch-a2 | mgmt | -0.384 | 3.616 | 190 | 132 |
| switch-b1 | ether1 | -0.384 | 3.617 | 199 | 140 |
| switch-b1 | ether2 | -0.384 | 3.617 | 96 | 24 |
| switch-b1 | ether3 | -0.384 | 3.617 | 84 | 150 |
| switch-b1 | ether4 | -0.384 | 3.617 | 154 | 78 |
| switch-b1 | host1 | -0.384 | 3.617 | 154 | 78 |
| switch-b1 | inter-pair | -0.384 | 3.617 | 84 | 150 |
| switch-b1 | lo | -0.384 | 3.617 | 1 | 1 |
| switch-b1 | mgmt | -0.384 | 3.617 | 203 | 140 |
| switch-b2 | ether1 | -0.382 | 3.618 | 196 | 139 |
| switch-b2 | ether2 | -0.382 | 3.618 | 26 | 98 |
| switch-b2 | ether3 | -0.382 | 3.618 | 46 | 49 |
| switch-b2 | ether4 | -0.382 | 3.618 | 51 | 42 |
| switch-b2 | host1 | -0.382 | 3.618 | 51 | 42 |
| switch-b2 | inter-pair | -0.382 | 3.618 | 46 | 49 |
| switch-b2 | lo | -0.382 | 3.618 | 1 | 1 |
| switch-b2 | mgmt | -0.382 | 3.618 | 198 | 139 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.616 | 7.616 | 37 | 28 |
| switch-a1 | ether2 | 3.616 | 7.616 | 88 | 10 |
| switch-a1 | ether3 | 3.616 | 7.616 | 160 | 84 |
| switch-a1 | ether4 | 3.616 | 7.616 | 82 | 160 |
| switch-a1 | host2 | 3.616 | 7.616 | 82 | 160 |
| switch-a1 | inter-pair | 3.616 | 7.616 | 160 | 84 |
| switch-a1 | mgmt | 3.616 | 7.616 | 35 | 27 |
| switch-a2 | ether1 | 3.616 | 7.616 | 37 | 28 |
| switch-a2 | ether2 | 3.616 | 7.616 | 10 | 88 |
| switch-a2 | ether3 | 3.616 | 7.616 | 44 | 42 |
| switch-a2 | ether4 | 3.616 | 7.616 | 42 | 42 |
| switch-a2 | host2 | 3.616 | 7.616 | 42 | 42 |
| switch-a2 | inter-pair | 3.616 | 7.616 | 44 | 42 |
| switch-a2 | mgmt | 3.616 | 7.616 | 36 | 27 |
| switch-b1 | ether1 | 3.617 | 7.617 | 37 | 28 |
| switch-b1 | ether2 | 3.617 | 7.617 | 86 | 8 |
| switch-b1 | ether3 | 3.617 | 7.617 | 84 | 160 |
| switch-b1 | ether4 | 3.617 | 7.617 | 160 | 82 |
| switch-b1 | host1 | 3.617 | 7.617 | 160 | 82 |
| switch-b1 | inter-pair | 3.617 | 7.617 | 84 | 160 |
| switch-b1 | mgmt | 3.617 | 7.617 | 36 | 26 |
| switch-b2 | ether1 | 3.618 | 7.618 | 33 | 26 |
| switch-b2 | ether2 | 3.618 | 7.618 | 8 | 86 |
| switch-b2 | ether3 | 3.618 | 7.618 | 42 | 44 |
| switch-b2 | ether4 | 3.618 | 7.618 | 42 | 42 |
| switch-b2 | host1 | 3.618 | 7.618 | 42 | 42 |
| switch-b2 | inter-pair | 3.618 | 7.618 | 42 | 44 |
| switch-b2 | mgmt | 3.618 | 7.618 | 32 | 25 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.616 | 43.616 | 371 | 334 |
| switch-a1 | ether2 | 7.616 | 43.616 | 644 | 80 |
| switch-a1 | ether3 | 7.616 | 43.616 | 1586 | 897 |
| switch-a1 | ether4 | 7.616 | 43.616 | 902 | 1584 |
| switch-a1 | bridge | 7.616 | 43.616 | 4 | 0 |
| switch-a1 | host2 | 7.616 | 43.616 | 902 | 1584 |
| switch-a1 | inter-pair | 7.616 | 43.616 | 1586 | 897 |
| switch-a1 | lo | 7.616 | 43.616 | 1 | 1 |
| switch-a1 | mgmt | 7.616 | 43.616 | 373 | 333 |
| switch-a2 | ether1 | 7.616 | 43.616 | 417 | 332 |
| switch-a2 | ether2 | 7.616 | 43.616 | 74 | 540 |
| switch-a2 | ether3 | 7.616 | 43.616 | 196 | 209 |
| switch-a2 | ether4 | 7.616 | 43.616 | 201 | 198 |
| switch-a2 | bridge | 7.616 | 43.616 | 8 | 0 |
| switch-a2 | host2 | 7.616 | 43.616 | 201 | 198 |
| switch-a2 | inter-pair | 7.616 | 43.616 | 196 | 209 |
| switch-a2 | lo | 7.616 | 43.616 | 1 | 1 |
| switch-a2 | mgmt | 7.616 | 43.616 | 390 | 311 |
| switch-b1 | ether1 | 7.617 | 43.617 | 377 | 323 |
| switch-b1 | ether2 | 7.617 | 43.617 | 792 | 260 |
| switch-b1 | ether3 | 7.617 | 43.617 | 897 | 1586 |
| switch-b1 | ether4 | 7.617 | 43.617 | 1590 | 731 |
| switch-b1 | host1 | 7.617 | 43.617 | 1590 | 731 |
| switch-b1 | inter-pair | 7.617 | 43.617 | 897 | 1586 |
| switch-b1 | lo | 7.617 | 43.617 | 1 | 1 |
| switch-b1 | mgmt | 7.617 | 43.617 | 377 | 323 |
| switch-b2 | ether1 | 7.618 | 43.618 | 371 | 339 |
| switch-b2 | ether2 | 7.618 | 43.618 | 260 | 792 |
| switch-b2 | ether3 | 7.618 | 43.618 | 220 | 212 |
| switch-b2 | ether4 | 7.618 | 43.618 | 224 | 382 |
| switch-b2 | host1 | 7.618 | 43.618 | 224 | 382 |
| switch-b2 | inter-pair | 7.618 | 43.618 | 220 | 212 |
| switch-b2 | lo | 7.618 | 43.618 | 1 | 1 |
| switch-b2 | mgmt | 7.618 | 43.618 | 373 | 338 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.616 | 46.616 | 27 | 20 |
| switch-a1 | ether2 | 43.616 | 46.616 | 66 | 13 |
| switch-a1 | ether3 | 43.616 | 46.616 | 118 | 60 |
| switch-a1 | ether4 | 43.616 | 46.616 | 61 | 119 |
| switch-a1 | host2 | 43.616 | 46.616 | 61 | 119 |
| switch-a1 | inter-pair | 43.616 | 46.616 | 118 | 60 |
| switch-a1 | mgmt | 43.616 | 46.616 | 27 | 20 |
| switch-a2 | ether1 | 43.616 | 46.616 | 22 | 18 |
| switch-a2 | ether2 | 43.616 | 46.616 | 13 | 66 |
| switch-a2 | ether3 | 43.616 | 46.616 | 37 | 31 |
| switch-a2 | ether4 | 43.616 | 46.616 | 37 | 32 |
| switch-a2 | host2 | 43.616 | 46.616 | 37 | 32 |
| switch-a2 | inter-pair | 43.616 | 46.616 | 37 | 31 |
| switch-a2 | lo | 43.616 | 46.616 | 1 | 1 |
| switch-a2 | mgmt | 43.616 | 46.616 | 24 | 20 |
| switch-b1 | ether1 | 43.617 | 46.617 | 26 | 17 |
| switch-b1 | ether2 | 43.617 | 46.617 | 66 | 12 |
| switch-b1 | ether3 | 43.617 | 46.617 | 60 | 118 |
| switch-b1 | ether4 | 43.617 | 46.617 | 118 | 61 |
| switch-b1 | host1 | 43.617 | 46.617 | 118 | 61 |
| switch-b1 | inter-pair | 43.617 | 46.617 | 60 | 118 |
| switch-b1 | mgmt | 43.617 | 46.617 | 26 | 17 |
| switch-b2 | ether1 | 43.618 | 46.618 | 24 | 17 |
| switch-b2 | ether2 | 43.618 | 46.618 | 12 | 66 |
| switch-b2 | ether3 | 43.618 | 46.618 | 32 | 36 |
| switch-b2 | ether4 | 43.618 | 46.618 | 35 | 32 |
| switch-b2 | host1 | 43.618 | 46.618 | 35 | 32 |
| switch-b2 | inter-pair | 43.618 | 46.618 | 32 | 36 |
| switch-b2 | mgmt | 43.618 | 46.618 | 24 | 17 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00172 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00324 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.382 | 3.619 | 77 | 155 |
| host1 | eth2 | -0.382 | 3.619 | 40 | 48 |
| host2 | eth1 | -0.382 | 3.624 | 148 | 85 |
| host2 | eth2 | -0.382 | 3.624 | 40 | 47 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.619 | 7.620 | 80 | 156 |
| host1 | eth2 | 3.619 | 7.620 | 42 | 42 |
| host2 | eth1 | 3.624 | 7.625 | 156 | 80 |
| host2 | eth2 | 3.624 | 7.625 | 43 | 43 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.620 | 43.627 | 733 | 1592 |
| host1 | eth2 | 7.620 | 43.627 | 382 | 224 |
| host2 | eth1 | 7.625 | 43.629 | 1586 | 904 |
| host2 | eth2 | 7.625 | 43.629 | 206 | 216 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.627 | 46.627 | 60 | 117 |
| host1 | eth2 | 43.627 | 46.627 | 32 | 35 |
| host2 | eth1 | 43.629 | 46.629 | 119 | 61 |
| host2 | eth2 | 43.629 | 46.629 | 32 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 465 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 465 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.873039 to 48.9972 s, switch-a2 -0.826762 to 49.0356 s, switch-b1 -0.792579 to 49.0734 s, switch-b2 -0.7521 to 49.1053 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.701 | test | reboot-a-secondary-cables-down started in lab two-pair-strict-min-links-1 |
| -0.906 | state | lab state before the test, try 1: pass |
| -0.873 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.827 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.793 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.752 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.745 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.397 | state | check before the steps: pass |
| -0.397 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.397 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.397 | state | All four switches run with spanning tree off. pass |
| -0.397 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.397 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.397 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.397 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.397 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.385 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.385 | state | watching host bonds on host1, host2 |
| -0.384 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.384 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.384 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.382 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.382 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e0:c9:03 |
| -0.382 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e0:c9:03 |
| -0.382 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:b7:fa:03 |
| -0.382 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:b7:fa:03 |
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
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.512 | quiet window | clean |
| 4.512 | step | Baseline |
| 8.512 | step | Reboot switch-a2 with its cables down |
| 8.632 | reboot | dispatching the reboot to switch-a2 |
| 8.676 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.676 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.680 | reboot | switch-a2 command returned: accepted |
| 8.680 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.680 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.811 | host1-via-secondaries-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, switch-b1:eth2 0 of 4, switch-b2:eth2 3 of 4 |
| 8.936 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.029 | cable | switch-a2:eth3 set down |
| 9.033 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 3 ms |
| 9.048 | cable | switch-a2:eth2 set down |
| 9.048 | cable | switch-a2:eth2 down at both ends |
| 9.049 | cable | switch-a2:eth1 set down |
| 9.049 | cable | switch-a2:eth1 down at both ends |
| 9.136 | switch-b2 log | interface,info ether3 link down |
| 9.152 | switch-b2 log | interface,info inter-pair link down |
| 9.616 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 9.617 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.625 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.625 and 9.690 s |
| 9.634 | switch-a1 log | interface,info ether2 link down |
| 14.816 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 14.816 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 14.822 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 14.863 | cable | switch-a2:eth1 set up |
| 14.863 | cable | switch-a2:eth1 up at both ends |
| 14.864 | cable | switch-a2:eth3 set up |
| 14.868 | cable | switch-a2:eth2 set up |
| 14.868 | cable | switch-a2:eth2 up at both ends |
| 14.869 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 5 ms |
| 15.143 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.626 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:e0:c9:03 → 00:00:00:00:00:00; between 14.626 and 15.673 s |
| 15.632 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.616 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 20.821 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.761 | recovery | full lab state after reboot of switch-a2: fail |
| 23.697 | switch-a2 log | interface,info host2 link up |
| 23.818 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.818 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.616 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.616 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.628 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:e0:c9:03; between 23.627 and 24.693 s |
| 26.091 | switch-b2 log | interface,info inter-pair link up |
| 26.102 | switch-a2 log | interface,info inter-pair link up |
| 26.628 | host2 eth2 | eligible no → yes; between 25.627 and 26.682 s |
| 28.496 | recovery | full lab state after reboot of switch-a2: pass |
| 44.497 | step | Reboot recovery |
| 47.498 | state | MLAG-state sampling stopped |
| 47.498 | state | host-bond sampling stopped |
| 47.498 | steps | last step ended |
| 48.448 | state | check after the steps: pass |
| 48.448 | state | All four switches run RouterOS 7.26rc4. pass |
| 48.448 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.448 | state | All four switches run with spanning tree off. pass |
| 48.448 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 48.448 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 48.448 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 48.448 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.448 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.448 | streams | measurement ended; captures wait for final replies |
| 48.962 | stopped | captures and streams stopped |
| 48.997 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.036 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.073 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.105 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.108 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
