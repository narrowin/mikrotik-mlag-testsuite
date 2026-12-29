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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208015 to 0.415988 s | pass |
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

- Uptime before dispatch was 62 s. The switch reported 9 s at +12.1283 s.
- QEMU reported the switch's reset at +0.303163 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.426147 s.
- The switch started its port behind switch-a2:eth1 at +7.02217 s, and that cable was up at both ends by +7.06848 s.
- The switch started its port behind switch-a2:eth2 at +7.02804 s, and that cable was up at both ends by +7.07641 s.
- The switch started its port behind switch-a2:eth3 at +7.0389 s, and that cable was up at both ends by +7.08336 s.
- Full lab state was pass at +20.6813 s, against a 60 s limit.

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
- switch-a1:eth1 · 204 frames (105 from 52:54:00:13:13:01, 99 from 52:54:00:64:d7:01), most in 10 s: 73, from 23.6989 s (Reboot switch-a2 with its cables down), most in 1 s: 28 · pass.
- switch-a2:eth1 · 204 frames (105 from 52:54:00:13:13:01, 99 from 52:54:00:64:d7:01), most in 10 s: 73, from 23.6989 s (Reboot switch-a2 with its cables down), most in 1 s: 28 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 236 frames (118 from 52:54:00:00:1d:01, 118 from 52:54:00:1a:a6:01), most in 10 s: 54, from 19.2481 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 236 frames (118 from 52:54:00:00:1d:01, 118 from 52:54:00:1a:a6:01), most in 10 s: 54, from 19.2481 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.00018 s.
- switch-a2 · 43 samples, 2 unreachable, longest interval 5.99999 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00071 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00106 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.811 s; first unreachable sample: switch-a2 at 8.811 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 9.039 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.189 | 3.811 | 179 | 131 |
| switch-a1 | ether2 | -0.189 | 3.811 | 112 | 34 |
| switch-a1 | ether3 | -0.189 | 3.811 | 167 | 94 |
| switch-a1 | ether4 | -0.189 | 3.811 | 95 | 160 |
| switch-a1 | host2 | -0.189 | 3.811 | 95 | 160 |
| switch-a1 | inter-pair | -0.189 | 3.811 | 167 | 94 |
| switch-a1 | lo | -0.189 | 3.811 | 1 | 1 |
| switch-a1 | mgmt | -0.189 | 3.811 | 181 | 131 |
| switch-a2 | ether1 | -0.189 | 3.811 | 171 | 131 |
| switch-a2 | ether2 | -0.189 | 3.811 | 34 | 96 |
| switch-a2 | ether3 | -0.189 | 3.811 | 42 | 40 |
| switch-a2 | ether4 | -0.189 | 3.811 | 45 | 39 |
| switch-a2 | host2 | -0.189 | 3.811 | 55 | 49 |
| switch-a2 | inter-pair | -0.189 | 3.811 | 52 | 50 |
| switch-a2 | lo | -0.189 | 3.811 | 1 | 1 |
| switch-a2 | mgmt | -0.189 | 3.811 | 179 | 135 |
| switch-b1 | ether1 | -0.189 | 3.812 | 175 | 133 |
| switch-b1 | ether2 | -0.189 | 3.812 | 107 | 29 |
| switch-b1 | ether3 | -0.189 | 3.812 | 92 | 167 |
| switch-b1 | ether4 | -0.189 | 3.812 | 167 | 85 |
| switch-b1 | host1 | -0.189 | 3.812 | 167 | 85 |
| switch-b1 | inter-pair | -0.189 | 3.812 | 92 | 167 |
| switch-b1 | lo | -0.189 | 3.812 | 1 | 1 |
| switch-b1 | mgmt | -0.189 | 3.812 | 177 | 132 |
| switch-b2 | ether1 | -0.188 | 3.812 | 177 | 135 |
| switch-b2 | ether2 | -0.188 | 3.812 | 29 | 107 |
| switch-b2 | ether3 | -0.188 | 3.812 | 49 | 50 |
| switch-b2 | ether4 | -0.188 | 3.812 | 54 | 47 |
| switch-b2 | host1 | -0.188 | 3.812 | 54 | 47 |
| switch-b2 | inter-pair | -0.188 | 3.812 | 49 | 50 |
| switch-b2 | lo | -0.188 | 3.812 | 1 | 1 |
| switch-b2 | mgmt | -0.188 | 3.812 | 179 | 134 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.811 | 7.811 | 34 | 26 |
| switch-a1 | ether2 | 3.811 | 7.811 | 90 | 9 |
| switch-a1 | ether3 | 3.811 | 7.811 | 160 | 84 |
| switch-a1 | ether4 | 3.811 | 7.811 | 83 | 160 |
| switch-a1 | host2 | 3.811 | 7.811 | 83 | 160 |
| switch-a1 | inter-pair | 3.811 | 7.811 | 160 | 84 |
| switch-a1 | mgmt | 3.811 | 7.811 | 33 | 25 |
| switch-a2 | ether1 | 3.811 | 7.811 | 31 | 24 |
| switch-a2 | ether2 | 3.811 | 7.811 | 8 | 87 |
| switch-a2 | ether3 | 3.811 | 7.811 | 41 | 42 |
| switch-a2 | ether4 | 3.811 | 7.811 | 41 | 41 |
| switch-a2 | host2 | 3.811 | 7.811 | 42 | 42 |
| switch-a2 | inter-pair | 3.811 | 7.811 | 42 | 43 |
| switch-a2 | mgmt | 3.811 | 7.811 | 34 | 26 |
| switch-b1 | ether1 | 3.812 | 7.812 | 36 | 28 |
| switch-b1 | ether2 | 3.812 | 7.812 | 91 | 10 |
| switch-b1 | ether3 | 3.812 | 7.812 | 84 | 160 |
| switch-b1 | ether4 | 3.812 | 7.812 | 160 | 83 |
| switch-b1 | host1 | 3.812 | 7.812 | 160 | 83 |
| switch-b1 | inter-pair | 3.812 | 7.812 | 84 | 160 |
| switch-b1 | mgmt | 3.812 | 7.812 | 36 | 28 |
| switch-b2 | ether1 | 3.812 | 7.813 | 35 | 27 |
| switch-b2 | ether2 | 3.812 | 7.813 | 10 | 91 |
| switch-b2 | ether3 | 3.812 | 7.813 | 43 | 42 |
| switch-b2 | ether4 | 3.812 | 7.813 | 42 | 42 |
| switch-b2 | host1 | 3.812 | 7.813 | 42 | 42 |
| switch-b2 | inter-pair | 3.812 | 7.813 | 43 | 42 |
| switch-b2 | mgmt | 3.812 | 7.813 | 35 | 27 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.811 | 44.811 | 386 | 330 |
| switch-a1 | ether2 | 7.811 | 44.811 | 664 | 85 |
| switch-a1 | ether3 | 7.811 | 44.811 | 1628 | 918 |
| switch-a1 | ether4 | 7.811 | 44.811 | 924 | 1624 |
| switch-a1 | bridge | 7.811 | 44.811 | 4 | 0 |
| switch-a1 | host2 | 7.811 | 44.811 | 924 | 1624 |
| switch-a1 | inter-pair | 7.811 | 44.811 | 1628 | 918 |
| switch-a1 | lo | 7.811 | 44.811 | 1 | 1 |
| switch-a1 | mgmt | 7.811 | 44.811 | 388 | 329 |
| switch-a2 | ether1 | 7.811 | 44.811 | 424 | 331 |
| switch-a2 | ether2 | 7.811 | 44.811 | 79 | 551 |
| switch-a2 | ether3 | 7.811 | 44.811 | 205 | 214 |
| switch-a2 | ether4 | 7.811 | 44.811 | 207 | 206 |
| switch-a2 | bridge | 7.811 | 44.811 | 9 | 0 |
| switch-a2 | host2 | 7.811 | 44.811 | 207 | 206 |
| switch-a2 | inter-pair | 7.811 | 44.811 | 205 | 214 |
| switch-a2 | lo | 7.811 | 44.811 | 1 | 1 |
| switch-a2 | mgmt | 7.811 | 44.811 | 395 | 309 |
| switch-b1 | ether1 | 7.812 | 44.812 | 380 | 331 |
| switch-b1 | ether2 | 7.812 | 44.812 | 810 | 264 |
| switch-b1 | ether3 | 7.812 | 44.812 | 918 | 1628 |
| switch-b1 | ether4 | 7.812 | 44.812 | 1631 | 750 |
| switch-b1 | host1 | 7.812 | 44.812 | 1631 | 750 |
| switch-b1 | inter-pair | 7.812 | 44.812 | 918 | 1628 |
| switch-b1 | lo | 7.812 | 44.812 | 1 | 1 |
| switch-b1 | mgmt | 7.812 | 44.812 | 382 | 331 |
| switch-b2 | ether1 | 7.813 | 44.812 | 384 | 331 |
| switch-b2 | ether2 | 7.813 | 44.812 | 264 | 810 |
| switch-b2 | ether3 | 7.813 | 44.812 | 227 | 221 |
| switch-b2 | ether4 | 7.813 | 44.812 | 231 | 392 |
| switch-b2 | host1 | 7.813 | 44.812 | 231 | 392 |
| switch-b2 | inter-pair | 7.813 | 44.812 | 227 | 221 |
| switch-b2 | lo | 7.813 | 44.812 | 1 | 1 |
| switch-b2 | mgmt | 7.813 | 44.812 | 385 | 330 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.811 | 47.811 | 29 | 21 |
| switch-a1 | ether2 | 44.811 | 47.811 | 65 | 11 |
| switch-a1 | ether3 | 44.811 | 47.811 | 118 | 61 |
| switch-a1 | ether4 | 44.811 | 47.811 | 61 | 118 |
| switch-a1 | host2 | 44.811 | 47.811 | 61 | 118 |
| switch-a1 | inter-pair | 44.811 | 47.811 | 118 | 61 |
| switch-a1 | mgmt | 44.811 | 47.811 | 29 | 21 |
| switch-a2 | ether1 | 44.811 | 47.811 | 23 | 21 |
| switch-a2 | ether2 | 44.811 | 47.811 | 11 | 65 |
| switch-a2 | ether3 | 44.811 | 47.811 | 36 | 32 |
| switch-a2 | ether4 | 44.811 | 47.811 | 36 | 31 |
| switch-a2 | host2 | 44.811 | 47.811 | 36 | 31 |
| switch-a2 | inter-pair | 44.811 | 47.811 | 36 | 32 |
| switch-a2 | lo | 44.811 | 47.811 | 1 | 1 |
| switch-a2 | mgmt | 44.811 | 47.811 | 25 | 23 |
| switch-b1 | ether1 | 44.812 | 47.812 | 26 | 19 |
| switch-b1 | ether2 | 44.812 | 47.812 | 65 | 10 |
| switch-b1 | ether3 | 44.812 | 47.812 | 61 | 118 |
| switch-b1 | ether4 | 44.812 | 47.812 | 118 | 61 |
| switch-b1 | host1 | 44.812 | 47.812 | 118 | 61 |
| switch-b1 | inter-pair | 44.812 | 47.812 | 61 | 118 |
| switch-b1 | mgmt | 44.812 | 47.812 | 26 | 19 |
| switch-b2 | ether1 | 44.812 | 47.812 | 28 | 23 |
| switch-b2 | ether2 | 44.812 | 47.812 | 10 | 65 |
| switch-b2 | ether3 | 44.812 | 47.812 | 32 | 36 |
| switch-b2 | ether4 | 44.812 | 47.812 | 36 | 32 |
| switch-b2 | host1 | 44.812 | 47.812 | 36 | 32 |
| switch-b2 | inter-pair | 44.812 | 47.812 | 32 | 36 |
| switch-b2 | mgmt | 44.812 | 47.812 | 28 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00118 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00213 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.187 | 3.814 | 80 | 156 |
| host1 | eth2 | -0.187 | 3.814 | 42 | 47 |
| host2 | eth1 | -0.183 | 3.818 | 156 | 80 |
| host2 | eth2 | -0.183 | 3.818 | 42 | 45 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.814 | 7.814 | 81 | 156 |
| host1 | eth2 | 3.814 | 7.814 | 41 | 41 |
| host2 | eth1 | 3.818 | 7.819 | 156 | 81 |
| host2 | eth2 | 3.818 | 7.819 | 41 | 41 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.814 | 44.821 | 750 | 1633 |
| host1 | eth2 | 7.814 | 44.821 | 393 | 232 |
| host2 | eth1 | 7.819 | 44.826 | 1626 | 924 |
| host2 | eth2 | 7.819 | 44.826 | 218 | 225 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.821 | 47.822 | 62 | 119 |
| host1 | eth2 | 44.821 | 47.822 | 32 | 36 |
| host2 | eth1 | 44.826 | 47.826 | 119 | 62 |
| host2 | eth2 | 44.826 | 47.826 | 32 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 473 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 474 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.673288 to 49.8376 s, switch-a2 -0.640239 to 49.8668 s, switch-b1 -0.604318 to 49.8926 s, switch-b2 -0.554445 to 49.9248 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.510 | test | reboot-a-secondary-cables-down started in lab two-pair-strict-min-links-1 |
| -0.703 | state | lab state before the test, try 1: pass |
| -0.673 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.640 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.604 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.554 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.552 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.205 | state | check before the steps: pass |
| -0.205 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.205 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.205 | state | All four switches run with spanning tree off. pass |
| -0.205 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.205 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.205 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.205 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.205 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.190 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.190 | state | watching host bonds on host1, host2 |
| -0.189 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.189 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.189 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.188 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.187 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1a:a6:03 |
| -0.187 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1a:a6:03 |
| -0.183 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:64:d7:03 |
| -0.183 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:64:d7:03 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:eth2 |
| -0.066 | capture | started at host1:via-secondaries |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch-a1:eth1 |
| -0.066 | capture | started at switch-a2:eth1 |
| -0.066 | capture | started at switch-b1:eth1 |
| -0.066 | capture | started at switch-b1:eth2 |
| -0.066 | capture | started at switch-b2:eth1 |
| -0.065 | capture | started at switch-b2:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.549 | quiet window | clean |
| 4.549 | step | Baseline |
| 8.549 | step | Reboot switch-a2 with its cables down |
| 8.661 | reboot | dispatching the reboot to switch-a2 |
| 8.700 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.700 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.700 | reboot | switch-a2 command returned: accepted |
| 8.702 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.702 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.811 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.811 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.831 | host1-via-secondaries-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 3 of 3 |
| 8.964 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.070 | cable | switch-a2:eth3 set down |
| 9.080 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 10 ms |
| 9.085 | cable | switch-a2:eth1 set down |
| 9.086 | cable | switch-a2:eth1 down at both ends |
| 9.087 | cable | switch-a2:eth2 set down |
| 9.087 | cable | switch-a2:eth2 down at both ends |
| 9.103 | switch-b2 log | interface,info inter-pair link down |
| 9.723 | switch-a1 log | interface,info ether2 link down |
| 9.820 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.819 and 9.869 s |
| 9.977 | switch-b2 log | interface,info ether3 link down |
| 15.683 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 15.689 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 15.700 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 15.723 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.729 | cable | switch-a2:eth1 set up |
| 15.730 | cable | switch-a2:eth1 up at both ends |
| 15.737 | cable | switch-a2:eth2 set up |
| 15.737 | cable | switch-a2:eth2 up at both ends |
| 15.742 | cable | switch-a2:eth3 set up |
| 15.744 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 3 ms |
| 15.811 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.823 | host2 eth2 | carrier no → yes; between 14.822 and 15.878 s |
| 15.983 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.823 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:64:d7:03 → 00:00:00:00:00:00; between 15.822 and 16.875 s |
| 21.674 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.567 | recovery | full lab state after reboot of switch-a2: fail |
| 23.715 | switch-a2 log | interface,info host2 link up |
| 23.811 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.811 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.824 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:64:d7:03; between 22.823 and 23.888 s |
| 24.682 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.682 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.824 | host2 eth2 | aggregator 2 → 1; between 23.823 and 24.874 s |
| 26.119 | switch-a2 log | interface,info inter-pair link up |
| 26.231 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 1 of 1 |
| 26.263 | switch-b2 log | interface,info inter-pair link up |
| 26.824 | host2 eth2 | eligible no → yes; between 25.823 and 26.873 s |
| 29.342 | recovery | full lab state after reboot of switch-a2: pass |
| 45.343 | step | Reboot recovery |
| 48.344 | state | MLAG-state sampling stopped |
| 48.344 | state | host-bond sampling stopped |
| 48.344 | steps | last step ended |
| 49.294 | state | check after the steps: pass |
| 49.294 | state | All four switches run RouterOS 7.26rc4. pass |
| 49.294 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.294 | state | All four switches run with spanning tree off. pass |
| 49.294 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 49.294 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 49.294 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 49.294 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.294 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.294 | streams | measurement ended; captures wait for final replies |
| 49.807 | stopped | captures and streams stopped |
| 49.838 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.867 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.893 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.925 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.928 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
