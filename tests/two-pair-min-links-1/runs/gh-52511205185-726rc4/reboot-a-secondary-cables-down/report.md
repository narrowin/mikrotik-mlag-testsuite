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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 96 at one ping every 100 ms | 9.67202 to 9.88 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 9 s at +12.8215 s.
- QEMU reported the switch's reset at +0.29092 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.365148 s.
- The switch started its port behind switch-a2:eth1 at +7.74949 s, and that cable was up at both ends by +7.7851 s.
- The switch started its port behind switch-a2:eth2 at +7.75049 s, and that cable was up at both ends by +7.78716 s.
- The switch started its port behind switch-a2:eth3 at +7.75901 s, and that cable was up at both ends by +7.78102 s.
- Full lab state was pass at +21.3857 s, against a 60 s limit.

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
- switch-a1:eth1 · 194 frames (99 from 52:54:00:28:54:01, 95 from 52:54:00:f6:d7:01), most in 10 s: 64, from 23.4486 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 194 frames (99 from 52:54:00:28:54:01, 95 from 52:54:00:f6:d7:01), most in 10 s: 64, from 23.4486 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 234 frames (117 from 52:54:00:50:4d:01, 117 from 52:54:00:ab:df:01), most in 10 s: 56, from 5.97814 s (Baseline), most in 1 s: 12 · pass.
- switch-b2:eth1 · 234 frames (117 from 52:54:00:50:4d:01, 117 from 52:54:00:ab:df:01), most in 10 s: 56, from 5.97813 s (Baseline), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00025 s.
- switch-a2 · 42 samples, 2 unreachable, longest interval 5.99998 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00025 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.00045 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.773 s; first unreachable sample: switch-a2 at 8.772 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 25.993 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.228 | 3.773 | 176 | 143 |
| switch-a1 | ether2 | -0.228 | 3.773 | 117 | 32 |
| switch-a1 | ether3 | -0.228 | 3.773 | 165 | 100 |
| switch-a1 | ether4 | -0.228 | 3.773 | 103 | 160 |
| switch-a1 | host2 | -0.228 | 3.773 | 103 | 160 |
| switch-a1 | inter-pair | -0.228 | 3.773 | 165 | 100 |
| switch-a1 | lo | -0.228 | 3.773 | 1 | 1 |
| switch-a1 | mgmt | -0.228 | 3.773 | 178 | 139 |
| switch-a2 | ether1 | -0.228 | 3.772 | 172 | 137 |
| switch-a2 | ether2 | -0.228 | 3.772 | 42 | 112 |
| switch-a2 | ether3 | -0.228 | 3.772 | 41 | 45 |
| switch-a2 | ether4 | -0.228 | 3.772 | 45 | 38 |
| switch-a2 | host2 | -0.228 | 3.772 | 45 | 38 |
| switch-a2 | inter-pair | -0.228 | 3.772 | 41 | 45 |
| switch-a2 | lo | -0.228 | 3.772 | 1 | 1 |
| switch-a2 | mgmt | -0.228 | 3.772 | 174 | 131 |
| switch-b1 | ether1 | -0.227 | 3.773 | 170 | 137 |
| switch-b1 | ether2 | -0.227 | 3.773 | 102 | 24 |
| switch-b1 | ether3 | -0.227 | 3.773 | 87 | 162 |
| switch-b1 | ether4 | -0.227 | 3.773 | 164 | 83 |
| switch-b1 | host1 | -0.227 | 3.773 | 164 | 83 |
| switch-b1 | inter-pair | -0.227 | 3.773 | 87 | 162 |
| switch-b1 | lo | -0.227 | 3.773 | 1 | 1 |
| switch-b1 | mgmt | -0.227 | 3.773 | 172 | 137 |
| switch-b2 | ether1 | -0.227 | 3.774 | 197 | 143 |
| switch-b2 | ether2 | -0.227 | 3.774 | 24 | 102 |
| switch-b2 | ether3 | -0.227 | 3.774 | 52 | 48 |
| switch-b2 | ether4 | -0.227 | 3.774 | 51 | 44 |
| switch-b2 | host1 | -0.227 | 3.774 | 51 | 44 |
| switch-b2 | inter-pair | -0.227 | 3.774 | 52 | 48 |
| switch-b2 | lo | -0.227 | 3.774 | 1 | 1 |
| switch-b2 | mgmt | -0.227 | 3.774 | 199 | 143 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.773 | 7.772 | 33 | 23 |
| switch-a1 | ether2 | 3.773 | 7.772 | 87 | 10 |
| switch-a1 | ether3 | 3.773 | 7.772 | 158 | 80 |
| switch-a1 | ether4 | 3.773 | 7.772 | 81 | 156 |
| switch-a1 | host2 | 3.773 | 7.772 | 81 | 156 |
| switch-a1 | inter-pair | 3.773 | 7.772 | 158 | 80 |
| switch-a1 | mgmt | 3.773 | 7.772 | 33 | 22 |
| switch-a2 | ether1 | 3.772 | 7.772 | 36 | 30 |
| switch-a2 | ether2 | 3.772 | 7.772 | 8 | 87 |
| switch-a2 | ether3 | 3.772 | 7.772 | 42 | 42 |
| switch-a2 | ether4 | 3.772 | 7.772 | 43 | 43 |
| switch-a2 | host2 | 3.772 | 7.772 | 43 | 43 |
| switch-a2 | inter-pair | 3.772 | 7.772 | 42 | 42 |
| switch-a2 | mgmt | 3.772 | 7.772 | 36 | 29 |
| switch-b1 | ether1 | 3.773 | 7.773 | 35 | 29 |
| switch-b1 | ether2 | 3.773 | 7.773 | 87 | 10 |
| switch-b1 | ether3 | 3.773 | 7.773 | 80 | 158 |
| switch-b1 | ether4 | 3.773 | 7.773 | 156 | 81 |
| switch-b1 | host1 | 3.773 | 7.773 | 156 | 81 |
| switch-b1 | inter-pair | 3.773 | 7.773 | 80 | 158 |
| switch-b1 | mgmt | 3.773 | 7.773 | 35 | 29 |
| switch-b2 | ether1 | 3.774 | 7.773 | 28 | 19 |
| switch-b2 | ether2 | 3.774 | 7.773 | 8 | 67 |
| switch-b2 | ether3 | 3.774 | 7.773 | 31 | 31 |
| switch-b2 | ether4 | 3.774 | 7.773 | 32 | 32 |
| switch-b2 | host1 | 3.774 | 7.773 | 42 | 42 |
| switch-b2 | inter-pair | 3.774 | 7.773 | 41 | 41 |
| switch-b2 | mgmt | 3.774 | 7.773 | 39 | 26 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.772 | 45.773 | 394 | 333 |
| switch-a1 | ether2 | 7.772 | 45.773 | 671 | 83 |
| switch-a1 | ether3 | 7.772 | 45.773 | 1579 | 846 |
| switch-a1 | ether4 | 7.772 | 45.773 | 851 | 1575 |
| switch-a1 | bridge | 7.772 | 45.773 | 4 | 0 |
| switch-a1 | host2 | 7.772 | 45.773 | 851 | 1575 |
| switch-a1 | inter-pair | 7.772 | 45.773 | 1579 | 846 |
| switch-a1 | lo | 7.772 | 45.773 | 1 | 1 |
| switch-a1 | mgmt | 7.772 | 45.773 | 395 | 332 |
| switch-a2 | ether1 | 7.772 | 45.772 | 404 | 322 |
| switch-a2 | ether2 | 7.772 | 45.772 | 75 | 555 |
| switch-a2 | ether3 | 7.772 | 45.772 | 213 | 313 |
| switch-a2 | ether4 | 7.772 | 45.772 | 238 | 211 |
| switch-a2 | bridge | 7.772 | 45.772 | 8 | 0 |
| switch-a2 | host2 | 7.772 | 45.772 | 238 | 211 |
| switch-a2 | inter-pair | 7.772 | 45.772 | 213 | 313 |
| switch-a2 | lo | 7.772 | 45.772 | 1 | 1 |
| switch-a2 | mgmt | 7.772 | 45.772 | 376 | 300 |
| switch-b1 | ether1 | 7.773 | 45.773 | 381 | 332 |
| switch-b1 | ether2 | 7.773 | 45.773 | 832 | 172 |
| switch-b1 | ether3 | 7.773 | 45.773 | 846 | 1579 |
| switch-b1 | ether4 | 7.773 | 45.773 | 1581 | 772 |
| switch-b1 | host1 | 7.773 | 45.773 | 1581 | 772 |
| switch-b1 | inter-pair | 7.773 | 45.773 | 846 | 1579 |
| switch-b1 | lo | 7.773 | 45.773 | 1 | 1 |
| switch-b1 | mgmt | 7.773 | 45.773 | 383 | 331 |
| switch-b2 | ether1 | 7.773 | 45.773 | 385 | 336 |
| switch-b2 | ether2 | 7.773 | 45.773 | 172 | 830 |
| switch-b2 | ether3 | 7.773 | 45.773 | 329 | 234 |
| switch-b2 | ether4 | 7.773 | 45.773 | 246 | 402 |
| switch-b2 | host1 | 7.773 | 45.773 | 236 | 392 |
| switch-b2 | inter-pair | 7.773 | 45.773 | 319 | 224 |
| switch-b2 | lo | 7.773 | 45.773 | 1 | 1 |
| switch-b2 | mgmt | 7.773 | 45.773 | 376 | 328 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.773 | 48.772 | 23 | 17 |
| switch-a1 | ether2 | 45.773 | 48.772 | 63 | 12 |
| switch-a1 | ether3 | 45.773 | 48.772 | 116 | 60 |
| switch-a1 | ether4 | 45.773 | 48.772 | 60 | 117 |
| switch-a1 | host2 | 45.773 | 48.772 | 60 | 117 |
| switch-a1 | inter-pair | 45.773 | 48.772 | 116 | 60 |
| switch-a1 | mgmt | 45.773 | 48.772 | 23 | 17 |
| switch-a2 | ether1 | 45.772 | 48.772 | 22 | 21 |
| switch-a2 | ether2 | 45.772 | 48.772 | 11 | 62 |
| switch-a2 | ether3 | 45.772 | 48.772 | 37 | 32 |
| switch-a2 | ether4 | 45.772 | 48.772 | 37 | 32 |
| switch-a2 | host2 | 45.772 | 48.772 | 37 | 32 |
| switch-a2 | inter-pair | 45.772 | 48.772 | 37 | 32 |
| switch-a2 | lo | 45.772 | 48.772 | 1 | 1 |
| switch-a2 | mgmt | 45.772 | 48.772 | 24 | 23 |
| switch-b1 | ether1 | 45.773 | 48.773 | 25 | 20 |
| switch-b1 | ether2 | 45.773 | 48.773 | 64 | 12 |
| switch-b1 | ether3 | 45.773 | 48.773 | 60 | 116 |
| switch-b1 | ether4 | 45.773 | 48.773 | 117 | 61 |
| switch-b1 | host1 | 45.773 | 48.773 | 117 | 61 |
| switch-b1 | inter-pair | 45.773 | 48.773 | 60 | 116 |
| switch-b1 | mgmt | 45.773 | 48.773 | 25 | 20 |
| switch-b2 | ether1 | 45.773 | 48.773 | 28 | 20 |
| switch-b2 | ether2 | 45.773 | 48.773 | 12 | 66 |
| switch-b2 | ether3 | 45.773 | 48.773 | 32 | 37 |
| switch-b2 | ether4 | 45.773 | 48.773 | 35 | 32 |
| switch-b2 | host1 | 45.773 | 48.773 | 35 | 32 |
| switch-b2 | inter-pair | 45.773 | 48.773 | 32 | 37 |
| switch-b2 | mgmt | 45.773 | 48.773 | 28 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00088 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00119 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.226 | 3.775 | 79 | 156 |
| host1 | eth2 | -0.226 | 3.775 | 41 | 40 |
| host2 | eth1 | -0.225 | 3.776 | 152 | 81 |
| host2 | eth2 | -0.225 | 3.776 | 41 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.775 | 7.775 | 83 | 160 |
| host1 | eth2 | 3.775 | 7.775 | 43 | 43 |
| host2 | eth1 | 3.776 | 7.776 | 160 | 83 |
| host2 | eth2 | 3.776 | 7.776 | 43 | 42 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.775 | 45.782 | 770 | 1578 |
| host1 | eth2 | 7.775 | 45.782 | 402 | 246 |
| host2 | eth1 | 7.776 | 45.782 | 1571 | 849 |
| host2 | eth2 | 7.776 | 45.782 | 226 | 260 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.782 | 48.782 | 61 | 118 |
| host1 | eth2 | 45.782 | 48.782 | 32 | 35 |
| host2 | eth1 | 45.782 | 48.782 | 119 | 60 |
| host2 | eth2 | 45.782 | 48.782 | 32 | 37 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 478 frames at one every 100 ms, 1 returned to the sender, 41 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 478 frames at one every 100 ms, 1 returned to the sender, 41 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.69261 to 50.3446 s, switch-a2 -0.663866 to 50.3871 s, switch-b1 -0.629748 to 50.412 s, switch-b2 -0.58662 to 50.4513 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.478 | test | reboot-a-secondary-cables-down started in lab two-pair-min-links-1 |
| -0.731 | state | lab state before the test, try 1: pass |
| -0.693 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.664 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.630 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.587 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.584 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.241 | state | check before the steps: pass |
| -0.241 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.241 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.241 | state | All four switches run with spanning tree off. pass |
| -0.241 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.241 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.241 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.241 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.241 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.228 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.228 | state | watching host bonds on host1, host2 |
| -0.228 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.228 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.227 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.227 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.226 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:4d:03 |
| -0.226 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:50:4d:03 |
| -0.225 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f6:d7:03 |
| -0.225 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:f6:d7:03 |
| -0.112 | capture | started at host1:eth2 |
| -0.112 | capture | started at host1:via-secondaries |
| -0.112 | capture | started at host2:eth2 |
| -0.112 | capture | started at switch-a1:eth1 |
| -0.112 | capture | started at switch-a2:eth1 |
| -0.112 | capture | started at switch-b1:eth1 |
| -0.112 | capture | started at switch-b1:eth2 |
| -0.112 | capture | started at switch-b2:eth2 |
| -0.062 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.319 | quiet window | clean |
| 4.319 | step | Baseline |
| 8.320 | step | Reboot switch-a2 with its cables down |
| 8.405 | reboot | dispatching the reboot to switch-a2 |
| 8.447 | reboot | switch-a2 command returned: accepted |
| 8.448 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.448 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.449 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.449 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.625 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 8.696 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 8.753 | switch-b2 log | interface,info inter-pair link down |
| 8.768 | cable | switch-a2:eth3 set down |
| 8.769 | cable | switch-a2:eth1 set down |
| 8.769 | cable | switch-a2:eth1 down at both ends |
| 8.769 | cable | switch-a2:eth2 set down |
| 8.769 | cable | switch-a2:eth2 down at both ends |
| 8.770 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 2 ms |
| 8.772 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.773 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.776 | host2 eth2 | carrier yes → no; between 7.776 and 8.831 s |
| 9.199 | switch-b2 log | interface,info ether3 link down |
| 9.288 | switch-a1 log | interface,info ether2 link down |
| 9.777 | host2 eth2 | eligible yes → no; between 8.776 and 9.841 s |
| 15.772 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.155 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 16.156 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 16.164 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 16.183 | cable | switch-a2:eth3 set up |
| 16.186 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 3 ms |
| 16.190 | cable | switch-a2:eth1 set up |
| 16.190 | cable | switch-a2:eth1 up at both ends |
| 16.192 | cable | switch-a2:eth2 set up |
| 16.192 | cable | switch-a2:eth2 up at both ends |
| 16.202 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.234 | switch-b2 log | interface,info inter-pair link up |
| 16.280 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.321 | host1-via-secondaries-to-host2 | 94 pings lost at one ping every 100 ms, traffic stopped for 9.672 to 9.88 s, request absent at destination; lost requests seen at host1:eth1 0 of 94, host1:eth2 94 of 94, host2:eth1 0 of 94, host2:eth2 24 of 94, switch-b1:eth2 0 of 94, switch-b2:eth2 93 of 94 |
| 16.778 | host2 eth2 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:f6:d7:03 → 00:00:00:00:00:00; between 15.777 and 16.832 s |
| 22.149 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.033 | recovery | full lab state after reboot of switch-a2: fail |
| 23.454 | switch-a2 log | interface,info inter-pair link up |
| 23.460 | switch-a2 log | interface,info host2 link up |
| 23.772 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.772 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.779 | host2 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:f6:d7:03; between 22.778 and 23.844 s |
| 24.150 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.150 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.779 | host2 eth2 | eligible no → yes; between 25.779 and 26.834 s |
| 29.791 | recovery | full lab state after reboot of switch-a2: pass |
| 45.791 | step | Reboot recovery |
| 48.792 | state | MLAG-state sampling stopped |
| 48.846 | state | host-bond sampling stopped |
| 48.847 | steps | last step ended |
| 49.791 | state | check after the steps: pass |
| 49.791 | state | All four switches run RouterOS 7.26rc4. pass |
| 49.791 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.791 | state | All four switches run with spanning tree off. pass |
| 49.791 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 49.791 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 49.791 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 49.791 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.791 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.792 | streams | measurement ended; captures wait for final replies |
| 50.311 | stopped | captures and streams stopped |
| 50.345 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 50.387 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 50.412 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 50.451 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 50.453 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
