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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 117 at one ping every 100 ms | 11.753 to 11.96 s | fail |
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

- Uptime before dispatch was 55 s. The switch reported 8 s at +10.5771 s.
- QEMU reported the switch's reset at +0.2948 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.392795 s.
- The switch started its port behind switch-a2:eth1 at +5.49366 s, and that cable was up at both ends by +5.54293 s.
- The switch started its port behind switch-a2:eth2 at +5.49403 s, and that cable was up at both ends by +5.54307 s.
- The switch started its port behind switch-a2:eth3 at +5.49514 s, and that cable was up at both ends by +5.53593 s.
- Full lab state was pass at +18.8704 s, against a 60 s limit.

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
- switch-a1:eth1 · 192 frames (99 from 52:54:00:48:88:01, 93 from 52:54:00:e3:a9:01), most in 10 s: 64, from 23.546 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 192 frames (99 from 52:54:00:48:88:01, 93 from 52:54:00:e3:a9:01), most in 10 s: 64, from 23.546 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 228 frames (114 from 52:54:00:38:8e:01, 114 from 52:54:00:8d:90:01), most in 10 s: 56, from 32.9347 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 228 frames (114 from 52:54:00:38:8e:01, 114 from 52:54:00:8d:90:01), most in 10 s: 56, from 32.9347 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 47 samples, 0 unreachable, longest interval 1.00009 s.
- switch-a2 · 42 samples, 2 unreachable, longest interval 5.9999 s.
- switch-b1 · 47 samples, 0 unreachable, longest interval 1.00057 s.
- switch-b2 · 47 samples, 0 unreachable, longest interval 1.00031 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.769 s; first unreachable sample: switch-a2 at 8.770 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 25.883 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.231 | 3.769 | 194 | 127 |
| switch-a1 | ether2 | -0.231 | 3.769 | 101 | 20 |
| switch-a1 | ether3 | -0.231 | 3.769 | 160 | 87 |
| switch-a1 | ether4 | -0.231 | 3.769 | 91 | 155 |
| switch-a1 | host2 | -0.231 | 3.769 | 91 | 155 |
| switch-a1 | inter-pair | -0.231 | 3.769 | 160 | 87 |
| switch-a1 | lo | -0.231 | 3.769 | 1 | 1 |
| switch-a1 | mgmt | -0.231 | 3.769 | 196 | 127 |
| switch-a2 | ether1 | -0.230 | 3.770 | 157 | 116 |
| switch-a2 | ether2 | -0.230 | 3.770 | 18 | 75 |
| switch-a2 | ether3 | -0.230 | 3.770 | 36 | 32 |
| switch-a2 | ether4 | -0.230 | 3.770 | 37 | 32 |
| switch-a2 | host2 | -0.230 | 3.770 | 48 | 43 |
| switch-a2 | inter-pair | -0.230 | 3.770 | 47 | 43 |
| switch-a2 | lo | -0.230 | 3.770 | 1 | 1 |
| switch-a2 | mgmt | -0.230 | 3.770 | 167 | 122 |
| switch-b1 | ether1 | -0.230 | 3.771 | 71 | 58 |
| switch-b1 | ether2 | -0.230 | 3.771 | 93 | 13 |
| switch-b1 | ether3 | -0.230 | 3.771 | 84 | 157 |
| switch-b1 | ether4 | -0.230 | 3.771 | 161 | 79 |
| switch-b1 | host1 | -0.230 | 3.771 | 161 | 79 |
| switch-b1 | inter-pair | -0.230 | 3.771 | 84 | 157 |
| switch-b1 | lo | -0.230 | 3.771 | 1 | 1 |
| switch-b1 | mgmt | -0.230 | 3.771 | 73 | 60 |
| switch-b2 | ether1 | -0.230 | 3.770 | 165 | 117 |
| switch-b2 | ether2 | -0.230 | 3.770 | 15 | 96 |
| switch-b2 | ether3 | -0.230 | 3.770 | 42 | 45 |
| switch-b2 | ether4 | -0.230 | 3.770 | 44 | 41 |
| switch-b2 | host1 | -0.230 | 3.770 | 44 | 41 |
| switch-b2 | inter-pair | -0.230 | 3.770 | 42 | 45 |
| switch-b2 | mgmt | -0.230 | 3.770 | 165 | 117 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.769 | 7.769 | 33 | 28 |
| switch-a1 | ether2 | 3.769 | 7.769 | 89 | 13 |
| switch-a1 | ether3 | 3.769 | 7.769 | 157 | 82 |
| switch-a1 | ether4 | 3.769 | 7.769 | 82 | 157 |
| switch-a1 | host2 | 3.769 | 7.769 | 82 | 157 |
| switch-a1 | inter-pair | 3.769 | 7.769 | 157 | 82 |
| switch-a1 | mgmt | 3.769 | 7.769 | 35 | 27 |
| switch-a2 | ether1 | 3.770 | 7.770 | 31 | 26 |
| switch-a2 | ether2 | 3.770 | 7.770 | 13 | 94 |
| switch-a2 | ether3 | 3.770 | 7.770 | 43 | 46 |
| switch-a2 | ether4 | 3.770 | 7.770 | 46 | 43 |
| switch-a2 | host2 | 3.770 | 7.770 | 45 | 42 |
| switch-a2 | inter-pair | 3.770 | 7.770 | 42 | 45 |
| switch-a2 | mgmt | 3.770 | 7.770 | 34 | 26 |
| switch-b1 | ether1 | 3.771 | 7.771 | 36 | 29 |
| switch-b1 | ether2 | 3.771 | 7.771 | 87 | 12 |
| switch-b1 | ether3 | 3.771 | 7.771 | 82 | 157 |
| switch-b1 | ether4 | 3.771 | 7.771 | 157 | 82 |
| switch-b1 | host1 | 3.771 | 7.771 | 157 | 82 |
| switch-b1 | inter-pair | 3.771 | 7.771 | 82 | 157 |
| switch-b1 | mgmt | 3.771 | 7.771 | 38 | 29 |
| switch-b2 | ether1 | 3.770 | 7.770 | 39 | 33 |
| switch-b2 | ether2 | 3.770 | 7.770 | 12 | 87 |
| switch-b2 | ether3 | 3.770 | 7.770 | 45 | 42 |
| switch-b2 | ether4 | 3.770 | 7.770 | 47 | 42 |
| switch-b2 | host1 | 3.770 | 7.770 | 47 | 42 |
| switch-b2 | inter-pair | 3.770 | 7.770 | 45 | 42 |
| switch-b2 | lo | 3.770 | 7.770 | 1 | 1 |
| switch-b2 | mgmt | 3.770 | 7.770 | 41 | 35 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.769 | 42.769 | 356 | 304 |
| switch-a1 | ether2 | 7.769 | 42.769 | 639 | 80 |
| switch-a1 | ether3 | 7.769 | 42.769 | 1435 | 761 |
| switch-a1 | ether4 | 7.769 | 42.769 | 766 | 1432 |
| switch-a1 | bridge | 7.769 | 42.769 | 4 | 0 |
| switch-a1 | host2 | 7.769 | 42.769 | 766 | 1432 |
| switch-a1 | inter-pair | 7.769 | 42.769 | 1435 | 761 |
| switch-a1 | lo | 7.769 | 42.769 | 1 | 1 |
| switch-a1 | mgmt | 7.769 | 42.769 | 358 | 304 |
| switch-a2 | ether1 | 7.770 | 42.770 | 401 | 314 |
| switch-a2 | ether2 | 7.770 | 42.770 | 70 | 508 |
| switch-a2 | ether3 | 7.770 | 42.770 | 182 | 304 |
| switch-a2 | ether4 | 7.770 | 42.770 | 204 | 179 |
| switch-a2 | bridge | 7.770 | 42.770 | 9 | 0 |
| switch-a2 | host2 | 7.770 | 42.770 | 204 | 179 |
| switch-a2 | inter-pair | 7.770 | 42.770 | 182 | 304 |
| switch-a2 | lo | 7.770 | 42.770 | 1 | 1 |
| switch-a2 | mgmt | 7.770 | 42.770 | 374 | 294 |
| switch-b1 | ether1 | 7.771 | 42.771 | 348 | 309 |
| switch-b1 | ether2 | 7.771 | 42.771 | 769 | 146 |
| switch-b1 | ether3 | 7.771 | 42.771 | 761 | 1435 |
| switch-b1 | ether4 | 7.771 | 42.771 | 1439 | 710 |
| switch-b1 | host1 | 7.771 | 42.771 | 1439 | 710 |
| switch-b1 | inter-pair | 7.771 | 42.771 | 761 | 1435 |
| switch-b1 | lo | 7.771 | 42.771 | 1 | 1 |
| switch-b1 | mgmt | 7.771 | 42.771 | 348 | 308 |
| switch-b2 | ether1 | 7.770 | 42.770 | 342 | 306 |
| switch-b2 | ether2 | 7.770 | 42.770 | 146 | 769 |
| switch-b2 | ether3 | 7.770 | 42.770 | 325 | 206 |
| switch-b2 | ether4 | 7.770 | 42.770 | 217 | 371 |
| switch-b2 | host1 | 7.770 | 42.770 | 217 | 371 |
| switch-b2 | inter-pair | 7.770 | 42.770 | 325 | 206 |
| switch-b2 | lo | 7.770 | 42.770 | 1 | 1 |
| switch-b2 | mgmt | 7.770 | 42.770 | 343 | 304 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 42.769 | 45.769 | 22 | 20 |
| switch-a1 | ether2 | 42.769 | 45.769 | 66 | 13 |
| switch-a1 | ether3 | 42.769 | 45.769 | 118 | 61 |
| switch-a1 | ether4 | 42.769 | 45.769 | 60 | 119 |
| switch-a1 | host2 | 42.769 | 45.769 | 60 | 119 |
| switch-a1 | inter-pair | 42.769 | 45.769 | 118 | 61 |
| switch-a1 | mgmt | 42.769 | 45.769 | 22 | 20 |
| switch-a2 | ether1 | 42.770 | 45.770 | 23 | 21 |
| switch-a2 | ether2 | 42.770 | 45.770 | 13 | 66 |
| switch-a2 | ether3 | 42.770 | 45.770 | 37 | 32 |
| switch-a2 | ether4 | 42.770 | 45.770 | 37 | 32 |
| switch-a2 | host2 | 42.770 | 45.770 | 37 | 32 |
| switch-a2 | inter-pair | 42.770 | 45.770 | 37 | 32 |
| switch-a2 | lo | 42.770 | 45.770 | 1 | 1 |
| switch-a2 | mgmt | 42.770 | 45.770 | 25 | 23 |
| switch-b1 | ether1 | 42.771 | 45.770 | 23 | 20 |
| switch-b1 | ether2 | 42.771 | 45.770 | 66 | 12 |
| switch-b1 | ether3 | 42.771 | 45.770 | 61 | 118 |
| switch-b1 | ether4 | 42.771 | 45.770 | 119 | 61 |
| switch-b1 | host1 | 42.771 | 45.770 | 119 | 61 |
| switch-b1 | inter-pair | 42.771 | 45.770 | 61 | 118 |
| switch-b1 | mgmt | 42.771 | 45.770 | 23 | 20 |
| switch-b2 | ether1 | 42.770 | 45.770 | 24 | 20 |
| switch-b2 | ether2 | 42.770 | 45.770 | 12 | 66 |
| switch-b2 | ether3 | 42.770 | 45.770 | 31 | 37 |
| switch-b2 | ether4 | 42.770 | 45.770 | 35 | 32 |
| switch-b2 | host1 | 42.770 | 45.770 | 35 | 32 |
| switch-b2 | inter-pair | 42.770 | 45.770 | 31 | 37 |
| switch-b2 | mgmt | 42.770 | 45.770 | 24 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00062 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00159 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.229 | 3.772 | 78 | 161 |
| host1 | eth2 | -0.229 | 3.772 | 41 | 43 |
| host2 | eth1 | -0.229 | 3.773 | 152 | 86 |
| host2 | eth2 | -0.229 | 3.773 | 41 | 45 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.772 | 7.772 | 84 | 160 |
| host1 | eth2 | 3.772 | 7.772 | 43 | 48 |
| host2 | eth1 | 3.773 | 7.774 | 161 | 84 |
| host2 | eth2 | 3.773 | 7.774 | 43 | 46 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.772 | 42.777 | 708 | 1435 |
| host1 | eth2 | 7.772 | 42.777 | 370 | 216 |
| host2 | eth1 | 7.774 | 42.778 | 1428 | 764 |
| host2 | eth2 | 7.774 | 42.778 | 197 | 229 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 42.777 | 45.777 | 61 | 119 |
| host1 | eth2 | 42.777 | 45.777 | 32 | 36 |
| host2 | eth1 | 42.778 | 45.778 | 119 | 61 |
| host2 | eth2 | 42.778 | 45.778 | 31 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 454 frames at one every 100 ms, 1 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 454 frames at one every 100 ms, 1 returned to the sender, 42 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.643948 to 47.8154 s, switch-a2 -0.611228 to 47.8473 s, switch-b1 -0.584245 to 47.8905 s, switch-b2 -0.555304 to 47.9163 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.410 | test | reboot-a-secondary-cables-down started in lab two-pair |
| -0.684 | state | lab state before the test, try 1: pass |
| -0.644 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.611 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.584 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.555 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.554 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.244 | state | check before the steps: pass |
| -0.244 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.244 | state | All four switches run with spanning tree off. pass |
| -0.244 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.244 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.244 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.244 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.244 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.231 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.231 | state | watching host bonds on host1, host2 |
| -0.231 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.230 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.230 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.230 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.229 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:8e:03 |
| -0.229 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:38:8e:03 |
| -0.229 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e3:a9:03 |
| -0.229 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e3:a9:03 |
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
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.414 | quiet window | clean |
| 4.415 | step | Baseline |
| 8.415 | step | Reboot switch-a2 with its cables down |
| 8.510 | reboot | dispatching the reboot to switch-a2 |
| 8.551 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.551 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.552 | reboot | switch-a2 command returned: accepted |
| 8.553 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.553 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.731 | host1-via-secondaries-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.415 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 2 of 3 |
| 8.769 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.770 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.805 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 8.891 | cable | switch-a2:eth3 set down |
| 8.898 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 6 ms |
| 8.901 | cable | switch-a2:eth1 set down |
| 8.901 | cable | switch-a2:eth1 down at both ends |
| 8.902 | cable | switch-a2:eth2 set down |
| 8.903 | cable | switch-a2:eth2 down at both ends |
| 8.940 | switch-b2 log | interface,info inter-pair link down |
| 9.235 | switch-b2 log | interface,info ether3 link down |
| 9.701 | switch-a1 log | interface,info ether2 link down |
| 9.774 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.773 and 9.824 s |
| 14.003 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 14.004 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 14.005 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 14.041 | cable | switch-a2:eth3 set up |
| 14.046 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 4 ms |
| 14.053 | cable | switch-a2:eth1 set up |
| 14.053 | cable | switch-a2:eth1 up at both ends |
| 14.053 | cable | switch-a2:eth2 set up |
| 14.053 | cable | switch-a2:eth2 up at both ends |
| 14.110 | switch-b2 log | interface,info inter-pair link up |
| 14.130 | host1-via-secondaries-to-host2 | 114 pings lost at one ping every 100 ms, traffic stopped for 11.753 to 11.96 s, request absent at destination; lost requests seen at host1:eth1 0 of 114, host1:eth2 114 of 114, host2:eth1 0 of 114, host2:eth2 22 of 114, switch-b1:eth2 0 of 114, switch-b2:eth2 114 of 114 |
| 14.231 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.699 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.775 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:e3:a9:03 → 00:00:00:00:00:00; between 13.774 and 14.839 s |
| 15.770 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 20.004 | switch-a2 log | bridge,warning "bridge" peer link down |
| 20.745 | recovery | full lab state after reboot of switch-a2: fail |
| 23.550 | switch-a2 log | interface,info inter-pair link up |
| 23.555 | switch-a2 log | interface,info host2 link up |
| 23.769 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.770 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.775 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:e3:a9:03; between 22.775 and 23.830 s |
| 24.005 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.005 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.776 | host2 eth2 | eligible no → yes; between 25.775 and 26.831 s |
| 27.380 | recovery | full lab state after reboot of switch-a2: pass |
| 43.380 | step | Reboot recovery |
| 46.381 | state | MLAG-state sampling stopped |
| 46.381 | state | host-bond sampling stopped |
| 46.382 | steps | last step ended |
| 47.274 | state | check after the steps: pass |
| 47.274 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 47.274 | state | All four switches run with spanning tree off. pass |
| 47.274 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 47.274 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 47.274 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 47.274 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 47.274 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.274 | streams | measurement ended; captures wait for final replies |
| 47.786 | stopped | captures and streams stopped |
| 47.815 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 47.847 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 47.891 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 47.916 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 47.919 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
