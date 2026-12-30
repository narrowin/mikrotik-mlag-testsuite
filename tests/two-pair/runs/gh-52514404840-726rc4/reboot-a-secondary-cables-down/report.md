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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 115 at one ping every 100 ms | 11.648 to 11.8588 s | fail |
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

- Uptime before dispatch was 61 s. The switch reported 8 s at +10.6829 s.
- QEMU reported the switch's reset at +0.324576 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.397903 s.
- The switch started its port behind switch-a2:eth1 at +5.59508 s, and that cable was up at both ends by +5.64853 s.
- The switch started its port behind switch-a2:eth2 at +5.59555 s, and that cable was up at both ends by +5.64882 s.
- The switch started its port behind switch-a2:eth3 at +5.59687 s, and that cable was up at both ends by +5.64031 s.
- Full lab state was pass at +19.0512 s, against a 60 s limit.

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
- switch-a1:eth1 · 196 frames (101 from 52:54:00:09:a0:01, 95 from 52:54:00:9c:3c:01), most in 10 s: 69, from 23.7403 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 196 frames (101 from 52:54:00:09:a0:01, 95 from 52:54:00:9c:3c:01), most in 10 s: 69, from 23.7403 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 232 frames (116 from 52:54:00:4a:6c:01, 116 from 52:54:00:4e:b8:01), most in 10 s: 52, from 5.14326 s (Baseline), most in 1 s: 11 · pass.
- switch-b2:eth1 · 232 frames (116 from 52:54:00:4a:6c:01, 116 from 52:54:00:4e:b8:01), most in 10 s: 52, from 5.14328 s (Baseline), most in 1 s: 11 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.0001 s.
- switch-a2 · 43 samples, 2 unreachable, longest interval 5.99999 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00046 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00028 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a2 connecting at 8.716 s; first unreachable sample: switch-a2 at 9.716 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 26.103 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.285 | 3.716 | 161 | 127 |
| switch-a1 | ether2 | -0.285 | 3.716 | 109 | 34 |
| switch-a1 | ether3 | -0.285 | 3.716 | 158 | 88 |
| switch-a1 | ether4 | -0.285 | 3.716 | 92 | 155 |
| switch-a1 | host2 | -0.285 | 3.716 | 92 | 155 |
| switch-a1 | inter-pair | -0.285 | 3.716 | 158 | 88 |
| switch-a1 | lo | -0.285 | 3.716 | 1 | 1 |
| switch-a1 | mgmt | -0.285 | 3.716 | 163 | 122 |
| switch-a2 | ether1 | -0.284 | 3.716 | 165 | 130 |
| switch-a2 | ether2 | -0.284 | 3.716 | 34 | 109 |
| switch-a2 | ether3 | -0.284 | 3.716 | 53 | 50 |
| switch-a2 | ether4 | -0.284 | 3.716 | 54 | 46 |
| switch-a2 | host2 | -0.284 | 3.716 | 54 | 46 |
| switch-a2 | inter-pair | -0.284 | 3.716 | 53 | 50 |
| switch-a2 | lo | -0.284 | 3.716 | 1 | 1 |
| switch-a2 | mgmt | -0.284 | 3.716 | 168 | 126 |
| switch-b1 | ether1 | -0.284 | 3.716 | 164 | 126 |
| switch-b1 | ether2 | -0.284 | 3.716 | 103 | 29 |
| switch-b1 | ether3 | -0.284 | 3.716 | 86 | 157 |
| switch-b1 | ether4 | -0.284 | 3.716 | 161 | 83 |
| switch-b1 | host1 | -0.284 | 3.716 | 161 | 83 |
| switch-b1 | inter-pair | -0.284 | 3.716 | 86 | 157 |
| switch-b1 | lo | -0.284 | 3.716 | 1 | 1 |
| switch-b1 | mgmt | -0.284 | 3.716 | 166 | 125 |
| switch-b2 | ether1 | -0.283 | 3.717 | 163 | 129 |
| switch-b2 | ether2 | -0.283 | 3.717 | 29 | 103 |
| switch-b2 | ether3 | -0.283 | 3.717 | 48 | 52 |
| switch-b2 | ether4 | -0.283 | 3.717 | 53 | 46 |
| switch-b2 | host1 | -0.283 | 3.717 | 53 | 46 |
| switch-b2 | inter-pair | -0.283 | 3.717 | 48 | 52 |
| switch-b2 | lo | -0.283 | 3.717 | 1 | 1 |
| switch-b2 | mgmt | -0.283 | 3.717 | 165 | 129 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.716 | 7.716 | 36 | 25 |
| switch-a1 | ether2 | 3.716 | 7.716 | 87 | 8 |
| switch-a1 | ether3 | 3.716 | 7.716 | 160 | 83 |
| switch-a1 | ether4 | 3.716 | 7.716 | 83 | 160 |
| switch-a1 | host2 | 3.716 | 7.716 | 83 | 160 |
| switch-a1 | inter-pair | 3.716 | 7.716 | 160 | 83 |
| switch-a1 | mgmt | 3.716 | 7.716 | 36 | 25 |
| switch-a2 | ether1 | 3.716 | 7.716 | 36 | 29 |
| switch-a2 | ether2 | 3.716 | 7.716 | 8 | 87 |
| switch-a2 | ether3 | 3.716 | 7.716 | 44 | 43 |
| switch-a2 | ether4 | 3.716 | 7.716 | 42 | 43 |
| switch-a2 | host2 | 3.716 | 7.716 | 42 | 43 |
| switch-a2 | inter-pair | 3.716 | 7.716 | 44 | 43 |
| switch-a2 | mgmt | 3.716 | 7.716 | 35 | 28 |
| switch-b1 | ether1 | 3.716 | 7.716 | 32 | 29 |
| switch-b1 | ether2 | 3.716 | 7.716 | 88 | 9 |
| switch-b1 | ether3 | 3.716 | 7.716 | 83 | 160 |
| switch-b1 | ether4 | 3.716 | 7.716 | 160 | 83 |
| switch-b1 | host1 | 3.716 | 7.716 | 160 | 83 |
| switch-b1 | inter-pair | 3.716 | 7.716 | 83 | 160 |
| switch-b1 | mgmt | 3.716 | 7.716 | 32 | 29 |
| switch-b2 | ether1 | 3.717 | 7.717 | 25 | 22 |
| switch-b2 | ether2 | 3.717 | 7.717 | 7 | 65 |
| switch-b2 | ether3 | 3.717 | 7.717 | 32 | 33 |
| switch-b2 | ether4 | 3.717 | 7.717 | 31 | 32 |
| switch-b2 | host1 | 3.717 | 7.717 | 42 | 43 |
| switch-b2 | inter-pair | 3.717 | 7.717 | 43 | 44 |
| switch-b2 | mgmt | 3.717 | 7.717 | 32 | 29 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.716 | 43.716 | 368 | 302 |
| switch-a1 | ether2 | 7.716 | 43.716 | 672 | 82 |
| switch-a1 | ether3 | 7.716 | 43.716 | 1473 | 783 |
| switch-a1 | ether4 | 7.716 | 43.716 | 789 | 1472 |
| switch-a1 | bridge | 7.716 | 43.716 | 4 | 0 |
| switch-a1 | host2 | 7.716 | 43.716 | 789 | 1472 |
| switch-a1 | inter-pair | 7.716 | 43.716 | 1473 | 783 |
| switch-a1 | lo | 7.716 | 43.716 | 1 | 1 |
| switch-a1 | mgmt | 7.716 | 43.716 | 370 | 302 |
| switch-a2 | ether1 | 7.716 | 43.716 | 412 | 328 |
| switch-a2 | ether2 | 7.716 | 43.716 | 81 | 558 |
| switch-a2 | ether3 | 7.716 | 43.716 | 203 | 324 |
| switch-a2 | ether4 | 7.716 | 43.716 | 220 | 200 |
| switch-a2 | bridge | 7.716 | 43.716 | 8 | 0 |
| switch-a2 | host2 | 7.716 | 43.716 | 226 | 201 |
| switch-a2 | inter-pair | 7.716 | 43.716 | 209 | 325 |
| switch-a2 | lo | 7.716 | 43.716 | 1 | 1 |
| switch-a2 | mgmt | 7.716 | 43.716 | 384 | 309 |
| switch-b1 | ether1 | 7.716 | 43.716 | 363 | 308 |
| switch-b1 | ether2 | 7.716 | 43.716 | 789 | 150 |
| switch-b1 | ether3 | 7.716 | 43.716 | 783 | 1473 |
| switch-b1 | ether4 | 7.716 | 43.716 | 1478 | 730 |
| switch-b1 | host1 | 7.716 | 43.716 | 1478 | 730 |
| switch-b1 | inter-pair | 7.716 | 43.716 | 783 | 1473 |
| switch-b1 | lo | 7.716 | 43.716 | 1 | 1 |
| switch-b1 | mgmt | 7.716 | 43.716 | 365 | 308 |
| switch-b2 | ether1 | 7.717 | 43.717 | 358 | 326 |
| switch-b2 | ether2 | 7.717 | 43.717 | 150 | 790 |
| switch-b2 | ether3 | 7.717 | 43.717 | 333 | 217 |
| switch-b2 | ether4 | 7.717 | 43.717 | 228 | 381 |
| switch-b2 | host1 | 7.717 | 43.717 | 217 | 370 |
| switch-b2 | inter-pair | 7.717 | 43.717 | 322 | 206 |
| switch-b2 | lo | 7.717 | 43.717 | 1 | 1 |
| switch-b2 | mgmt | 7.717 | 43.717 | 353 | 318 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.716 | 46.716 | 26 | 21 |
| switch-a1 | ether2 | 43.716 | 46.716 | 66 | 13 |
| switch-a1 | ether3 | 43.716 | 46.716 | 119 | 60 |
| switch-a1 | ether4 | 43.716 | 46.716 | 60 | 119 |
| switch-a1 | host2 | 43.716 | 46.716 | 60 | 119 |
| switch-a1 | inter-pair | 43.716 | 46.716 | 119 | 60 |
| switch-a1 | mgmt | 43.716 | 46.716 | 26 | 21 |
| switch-a2 | ether1 | 43.716 | 46.716 | 24 | 18 |
| switch-a2 | ether2 | 43.716 | 46.716 | 13 | 66 |
| switch-a2 | ether3 | 43.716 | 46.716 | 37 | 32 |
| switch-a2 | ether4 | 43.716 | 46.716 | 37 | 32 |
| switch-a2 | host2 | 43.716 | 46.716 | 37 | 32 |
| switch-a2 | inter-pair | 43.716 | 46.716 | 37 | 32 |
| switch-a2 | lo | 43.716 | 46.716 | 1 | 1 |
| switch-a2 | mgmt | 43.716 | 46.716 | 26 | 20 |
| switch-b1 | ether1 | 43.716 | 46.716 | 26 | 19 |
| switch-b1 | ether2 | 43.716 | 46.716 | 66 | 12 |
| switch-b1 | ether3 | 43.716 | 46.716 | 60 | 119 |
| switch-b1 | ether4 | 43.716 | 46.716 | 119 | 61 |
| switch-b1 | host1 | 43.716 | 46.716 | 119 | 61 |
| switch-b1 | inter-pair | 43.716 | 46.716 | 60 | 119 |
| switch-b1 | mgmt | 43.716 | 46.716 | 26 | 19 |
| switch-b2 | ether1 | 43.717 | 46.717 | 26 | 20 |
| switch-b2 | ether2 | 43.717 | 46.717 | 12 | 66 |
| switch-b2 | ether3 | 43.717 | 46.717 | 31 | 36 |
| switch-b2 | ether4 | 43.717 | 46.717 | 36 | 32 |
| switch-b2 | host1 | 43.717 | 46.717 | 36 | 32 |
| switch-b2 | inter-pair | 43.717 | 46.717 | 31 | 36 |
| switch-b2 | mgmt | 43.717 | 46.717 | 26 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00061 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00128 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.283 | 3.717 | 77 | 157 |
| host1 | eth2 | -0.283 | 3.717 | 40 | 46 |
| host2 | eth1 | -0.283 | 3.718 | 151 | 80 |
| host2 | eth2 | -0.283 | 3.718 | 40 | 44 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.717 | 7.718 | 82 | 156 |
| host1 | eth2 | 3.717 | 7.718 | 42 | 41 |
| host2 | eth1 | 3.718 | 7.718 | 157 | 82 |
| host2 | eth2 | 3.718 | 7.718 | 42 | 41 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.718 | 43.723 | 731 | 1481 |
| host1 | eth2 | 7.718 | 43.723 | 382 | 229 |
| host2 | eth1 | 7.718 | 43.725 | 1471 | 788 |
| host2 | eth2 | 7.718 | 43.725 | 208 | 233 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.723 | 46.723 | 59 | 115 |
| host1 | eth2 | 43.723 | 46.723 | 31 | 35 |
| host2 | eth1 | 43.725 | 46.725 | 119 | 61 |
| host2 | eth2 | 43.725 | 46.725 | 32 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 458 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 459 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.

## Timed flood delivery

**Capture completeness · PASS**. Times are seconds from the start of the quiet window.
QEMU port starts report guest receive filter changes. Announcement times are collector receipts. MLAG readings bound when a peer rejoined.

### Reboot switch-a2 with its cables down

- switch-a2 dispatch +8.687 s · cables follow the guest.
- QEMU reset +9.011 s.
- switch-a2:eth1 guest port start +14.282 s, carrier confirmed up +14.336 s.
- switch-a2:eth2 guest port start +14.283 s, carrier confirmed up +14.336 s.
- switch-a2:eth3 guest port start +14.284 s, carrier confirmed up +14.328 s.
- switch-a1 peer reboot announcement received +8.741 s.
- switch-a1 · MLAG rejoined between +23.715 s and +24.723 s.
- switch-a2 · MLAG rejoined between +23.716 s and +24.723 s.
- switch-b1 · The watch did not read a non-connected state during the reboot. First connected reading by +8.722 s.
- switch-b2 · The watch did not read a non-connected state during the reboot. First connected reading by +8.724 s.

| Destination | Sent | Returned frames (copies) | Duplicated frames at receiver (extra copies) | Frames with no delivery observed |
| --- | --- | --- | --- | --- |
| 10.110.0.255 | 338 | 1 (1 copies), +8.840 s to +8.840 s | 1 (1 copies), +8.840 s to +8.840 s | 0 |
| 10.110.0.99 | 338 | 1 (1 copies), +8.839 s to +8.839 s | 1 (1 copies), +8.839 s to +8.839 s | 0 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.716883 to 48.2551 s, switch-a2 -0.682822 to 48.2951 s, switch-b1 -0.648647 to 48.338 s, switch-b2 -0.624326 to 48.3917 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.464 | test | reboot-a-secondary-cables-down started in lab two-pair |
| -0.746 | state | lab state before the test, try 1: pass |
| -0.717 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.683 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.649 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.624 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.620 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.317 | state | check before the steps: pass |
| -0.317 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.317 | state | All four switches run with spanning tree off. pass |
| -0.317 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.317 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.317 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.317 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.317 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.285 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.285 | state | watching host bonds on host1, host2 |
| -0.285 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.284 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.284 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.283 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:b8:03 |
| -0.283 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:b8:03 |
| -0.283 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.283 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:9c:3c:03 |
| -0.283 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:9c:3c:03 |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:eth2 |
| -0.064 | capture | started at host1:via-secondaries |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch-a1:eth1 |
| -0.064 | capture | started at switch-a2:eth1 |
| -0.064 | capture | started at switch-b1:eth1 |
| -0.064 | capture | started at switch-b1:eth2 |
| -0.064 | capture | started at switch-b2:eth1 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.566 | quiet window | clean |
| 4.566 | step | Baseline |
| 8.566 | step | Reboot switch-a2 with its cables down |
| 8.687 | reboot | dispatching the reboot to switch-a2 |
| 8.716 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.741 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.741 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.742 | reboot | switch-a2 command returned: accepted |
| 8.743 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.743 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.944 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 9.012 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.065 | cable | switch-a2:eth3 set down |
| 9.069 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 4 ms |
| 9.083 | cable | switch-a2:eth1 set down |
| 9.083 | cable | switch-a2:eth1 down at both ends |
| 9.085 | cable | switch-a2:eth2 set down |
| 9.085 | cable | switch-a2:eth2 down at both ends |
| 9.118 | switch-b2 log | interface,info inter-pair link down |
| 9.342 | switch-a1 log | interface,info ether2 link down |
| 9.584 | switch-b2 log | interface,info ether3 link down |
| 9.716 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.716 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 9.718 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.718 and 9.783 s |
| 14.282 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 14.283 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 14.284 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 14.324 | cable | switch-a2:eth3 set up |
| 14.328 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 3 ms |
| 14.336 | cable | switch-a2:eth1 set up |
| 14.336 | cable | switch-a2:eth1 up at both ends |
| 14.336 | cable | switch-a2:eth2 set up |
| 14.336 | cable | switch-a2:eth2 up at both ends |
| 14.345 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.398 | switch-b2 log | interface,info inter-pair link up |
| 14.455 | host1-via-secondaries-to-host2 | 113 pings lost at one ping every 100 ms, traffic stopped for 11.648 to 11.859 s, request absent at destination; lost requests seen at host1:eth1 0 of 113, host1:eth2 113 of 113, host2:eth1 0 of 113, host2:eth2 22 of 113, switch-b1:eth2 0 of 113, switch-b2:eth2 113 of 113 |
| 14.589 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 14.719 | host2 eth2 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:9c:3c:03 → 00:00:00:00:00:00; between 13.718 and 14.773 s |
| 16.716 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 20.280 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.078 | recovery | full lab state after reboot of switch-a2: fail |
| 23.745 | switch-a2 log | interface,info inter-pair link up |
| 23.750 | switch-a2 log | interface,info host2 link up |
| 24.283 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.283 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.715 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.716 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.723 | host2 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:9c:3c:03; between 23.722 and 24.777 s |
| 26.723 | host2 eth2 | eligible no → yes; between 25.722 and 26.787 s |
| 27.738 | recovery | full lab state after reboot of switch-a2: pass |
| 43.739 | step | Reboot recovery |
| 46.739 | state | MLAG-state sampling stopped |
| 46.789 | state | host-bond sampling stopped |
| 46.790 | steps | last step ended |
| 47.694 | state | check after the steps: pass |
| 47.694 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 47.694 | state | All four switches run with spanning tree off. pass |
| 47.694 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 47.694 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 47.694 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 47.694 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 47.694 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.694 | streams | measurement ended; captures wait for final replies |
| 48.219 | stopped | captures and streams stopped |
| 48.255 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.295 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.338 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.392 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.399 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
