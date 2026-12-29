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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208003 to 0.417029 s | pass |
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

- Uptime before dispatch was 62 s. The switch reported 9 s at +12.2506 s.
- QEMU reported the switch's reset at +0.299867 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.393141 s.
- The switch started its port behind switch-a2:eth1 at +7.13701 s, and that cable was up at both ends by +7.19902 s.
- The switch started its port behind switch-a2:eth2 at +7.1377 s, and that cable was up at both ends by +7.20571 s.
- The switch started its port behind switch-a2:eth3 at +7.14539 s, and that cable was up at both ends by +7.20121 s.
- Full lab state was pass at +20.935 s, against a 60 s limit.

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
- switch-a1:eth1 · 204 frames (104 from 52:54:00:35:e0:01, 100 from 52:54:00:94:da:01), most in 10 s: 66, from 22.9468 s (Reboot switch-a2 with its cables down), most in 1 s: 28 · pass.
- switch-a2:eth1 · 204 frames (104 from 52:54:00:35:e0:01, 100 from 52:54:00:94:da:01), most in 10 s: 66, from 22.9468 s (Reboot switch-a2 with its cables down), most in 1 s: 28 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 240 frames (120 from 52:54:00:5c:0d:01, 120 from 52:54:00:c0:dc:01), most in 10 s: 56, from 19.2948 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 240 frames (120 from 52:54:00:5c:0d:01, 120 from 52:54:00:c0:dc:01), most in 10 s: 56, from 19.2948 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.00031 s.
- switch-a2 · 43 samples, 2 unreachable, longest interval 5.99996 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00092 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00019 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 9.758 s; first unreachable sample: switch-a2 at 9.758 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 9.215 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.242 | 3.758 | 169 | 132 |
| switch-a1 | ether2 | -0.242 | 3.758 | 143 | 48 |
| switch-a1 | ether3 | -0.242 | 3.758 | 172 | 104 |
| switch-a1 | ether4 | -0.242 | 3.758 | 107 | 169 |
| switch-a1 | host2 | -0.242 | 3.758 | 107 | 169 |
| switch-a1 | inter-pair | -0.242 | 3.758 | 172 | 104 |
| switch-a1 | lo | -0.242 | 3.758 | 1 | 1 |
| switch-a1 | mgmt | -0.242 | 3.758 | 171 | 126 |
| switch-a2 | ether1 | -0.242 | 3.759 | 191 | 145 |
| switch-a2 | ether2 | -0.242 | 3.759 | 48 | 143 |
| switch-a2 | ether3 | -0.242 | 3.759 | 58 | 56 |
| switch-a2 | ether4 | -0.242 | 3.759 | 57 | 50 |
| switch-a2 | host2 | -0.242 | 3.759 | 57 | 50 |
| switch-a2 | inter-pair | -0.242 | 3.759 | 58 | 56 |
| switch-a2 | lo | -0.242 | 3.759 | 1 | 1 |
| switch-a2 | mgmt | -0.242 | 3.759 | 193 | 138 |
| switch-b1 | ether1 | -0.241 | 3.759 | 190 | 141 |
| switch-b1 | ether2 | -0.241 | 3.759 | 108 | 28 |
| switch-b1 | ether3 | -0.241 | 3.759 | 89 | 165 |
| switch-b1 | ether4 | -0.241 | 3.759 | 168 | 87 |
| switch-b1 | host1 | -0.241 | 3.759 | 168 | 87 |
| switch-b1 | inter-pair | -0.241 | 3.759 | 89 | 165 |
| switch-b1 | lo | -0.241 | 3.759 | 1 | 1 |
| switch-b1 | mgmt | -0.241 | 3.759 | 192 | 139 |
| switch-b2 | ether1 | -0.241 | 3.759 | 171 | 135 |
| switch-b2 | ether2 | -0.241 | 3.759 | 26 | 102 |
| switch-b2 | ether3 | -0.241 | 3.759 | 52 | 54 |
| switch-b2 | ether4 | -0.241 | 3.759 | 53 | 45 |
| switch-b2 | host1 | -0.241 | 3.759 | 53 | 45 |
| switch-b2 | inter-pair | -0.241 | 3.759 | 52 | 54 |
| switch-b2 | lo | -0.241 | 3.759 | 1 | 1 |
| switch-b2 | mgmt | -0.241 | 3.759 | 174 | 134 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.758 | 7.758 | 37 | 28 |
| switch-a1 | ether2 | 3.758 | 7.758 | 89 | 10 |
| switch-a1 | ether3 | 3.758 | 7.758 | 157 | 83 |
| switch-a1 | ether4 | 3.758 | 7.758 | 83 | 158 |
| switch-a1 | host2 | 3.758 | 7.758 | 83 | 158 |
| switch-a1 | inter-pair | 3.758 | 7.758 | 157 | 83 |
| switch-a1 | mgmt | 3.758 | 7.758 | 37 | 28 |
| switch-a2 | ether1 | 3.759 | 7.758 | 33 | 24 |
| switch-a2 | ether2 | 3.759 | 7.758 | 10 | 89 |
| switch-a2 | ether3 | 3.759 | 7.758 | 41 | 42 |
| switch-a2 | ether4 | 3.759 | 7.758 | 42 | 42 |
| switch-a2 | host2 | 3.759 | 7.758 | 42 | 42 |
| switch-a2 | inter-pair | 3.759 | 7.758 | 41 | 42 |
| switch-a2 | mgmt | 3.759 | 7.758 | 33 | 24 |
| switch-b1 | ether1 | 3.759 | 7.759 | 36 | 21 |
| switch-b1 | ether2 | 3.759 | 7.759 | 89 | 10 |
| switch-b1 | ether3 | 3.759 | 7.759 | 83 | 157 |
| switch-b1 | ether4 | 3.759 | 7.759 | 158 | 83 |
| switch-b1 | host1 | 3.759 | 7.759 | 158 | 83 |
| switch-b1 | inter-pair | 3.759 | 7.759 | 83 | 157 |
| switch-b1 | mgmt | 3.759 | 7.759 | 36 | 21 |
| switch-b2 | ether1 | 3.759 | 7.759 | 41 | 32 |
| switch-b2 | ether2 | 3.759 | 7.759 | 10 | 89 |
| switch-b2 | ether3 | 3.759 | 7.759 | 43 | 42 |
| switch-b2 | ether4 | 3.759 | 7.759 | 43 | 43 |
| switch-b2 | host1 | 3.759 | 7.759 | 43 | 43 |
| switch-b2 | inter-pair | 3.759 | 7.759 | 43 | 42 |
| switch-b2 | mgmt | 3.759 | 7.759 | 40 | 32 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.758 | 44.758 | 385 | 329 |
| switch-a1 | ether2 | 7.758 | 44.758 | 651 | 83 |
| switch-a1 | ether3 | 7.758 | 44.758 | 1626 | 913 |
| switch-a1 | ether4 | 7.758 | 44.758 | 918 | 1623 |
| switch-a1 | bridge | 7.758 | 44.758 | 4 | 0 |
| switch-a1 | host2 | 7.758 | 44.758 | 918 | 1623 |
| switch-a1 | inter-pair | 7.758 | 44.758 | 1626 | 913 |
| switch-a1 | lo | 7.758 | 44.758 | 1 | 1 |
| switch-a1 | mgmt | 7.758 | 44.758 | 387 | 328 |
| switch-a2 | ether1 | 7.758 | 44.758 | 413 | 334 |
| switch-a2 | ether2 | 7.758 | 44.758 | 77 | 553 |
| switch-a2 | ether3 | 7.758 | 44.758 | 205 | 219 |
| switch-a2 | ether4 | 7.758 | 44.758 | 210 | 207 |
| switch-a2 | bridge | 7.758 | 44.758 | 8 | 0 |
| switch-a2 | host2 | 7.758 | 44.758 | 210 | 207 |
| switch-a2 | inter-pair | 7.758 | 44.758 | 205 | 219 |
| switch-a2 | lo | 7.758 | 44.758 | 1 | 1 |
| switch-a2 | mgmt | 7.758 | 44.758 | 384 | 313 |
| switch-b1 | ether1 | 7.759 | 44.759 | 377 | 328 |
| switch-b1 | ether2 | 7.759 | 44.759 | 812 | 263 |
| switch-b1 | ether3 | 7.759 | 44.759 | 913 | 1626 |
| switch-b1 | ether4 | 7.759 | 44.759 | 1628 | 749 |
| switch-b1 | host1 | 7.759 | 44.759 | 1628 | 749 |
| switch-b1 | inter-pair | 7.759 | 44.759 | 913 | 1626 |
| switch-b1 | lo | 7.759 | 44.759 | 1 | 1 |
| switch-b1 | mgmt | 7.759 | 44.759 | 379 | 327 |
| switch-b2 | ether1 | 7.759 | 44.759 | 374 | 336 |
| switch-b2 | ether2 | 7.759 | 44.759 | 263 | 812 |
| switch-b2 | ether3 | 7.759 | 44.759 | 229 | 221 |
| switch-b2 | ether4 | 7.759 | 44.759 | 233 | 391 |
| switch-b2 | host1 | 7.759 | 44.759 | 233 | 391 |
| switch-b2 | inter-pair | 7.759 | 44.759 | 229 | 221 |
| switch-b2 | lo | 7.759 | 44.759 | 1 | 1 |
| switch-b2 | mgmt | 7.759 | 44.759 | 375 | 335 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.758 | 47.758 | 29 | 21 |
| switch-a1 | ether2 | 44.758 | 47.758 | 64 | 11 |
| switch-a1 | ether3 | 44.758 | 47.758 | 119 | 61 |
| switch-a1 | ether4 | 44.758 | 47.758 | 61 | 118 |
| switch-a1 | host2 | 44.758 | 47.758 | 61 | 118 |
| switch-a1 | inter-pair | 44.758 | 47.758 | 119 | 61 |
| switch-a1 | mgmt | 44.758 | 47.758 | 29 | 21 |
| switch-a2 | ether1 | 44.758 | 47.758 | 24 | 21 |
| switch-a2 | ether2 | 44.758 | 47.758 | 11 | 64 |
| switch-a2 | ether3 | 44.758 | 47.758 | 37 | 32 |
| switch-a2 | ether4 | 44.758 | 47.758 | 37 | 32 |
| switch-a2 | host2 | 44.758 | 47.758 | 37 | 32 |
| switch-a2 | inter-pair | 44.758 | 47.758 | 37 | 32 |
| switch-a2 | lo | 44.758 | 47.758 | 1 | 1 |
| switch-a2 | mgmt | 44.758 | 47.758 | 26 | 23 |
| switch-b1 | ether1 | 44.759 | 47.759 | 22 | 22 |
| switch-b1 | ether2 | 44.759 | 47.759 | 64 | 10 |
| switch-b1 | ether3 | 44.759 | 47.759 | 61 | 119 |
| switch-b1 | ether4 | 44.759 | 47.759 | 119 | 60 |
| switch-b1 | host1 | 44.759 | 47.759 | 119 | 60 |
| switch-b1 | inter-pair | 44.759 | 47.759 | 61 | 119 |
| switch-b1 | mgmt | 44.759 | 47.759 | 22 | 22 |
| switch-b2 | ether1 | 44.759 | 47.759 | 27 | 18 |
| switch-b2 | ether2 | 44.759 | 47.759 | 10 | 64 |
| switch-b2 | ether3 | 44.759 | 47.759 | 32 | 37 |
| switch-b2 | ether4 | 44.759 | 47.759 | 35 | 31 |
| switch-b2 | host1 | 44.759 | 47.759 | 35 | 31 |
| switch-b2 | inter-pair | 44.759 | 47.759 | 32 | 37 |
| switch-b2 | mgmt | 44.759 | 47.759 | 27 | 18 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.0013 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00151 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.240 | 3.761 | 78 | 156 |
| host1 | eth2 | -0.240 | 3.761 | 41 | 40 |
| host2 | eth1 | -0.240 | 3.762 | 152 | 80 |
| host2 | eth2 | -0.240 | 3.762 | 41 | 40 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.761 | 7.762 | 84 | 161 |
| host1 | eth2 | 3.761 | 7.762 | 43 | 43 |
| host2 | eth1 | 3.762 | 7.763 | 161 | 84 |
| host2 | eth2 | 3.762 | 7.763 | 43 | 43 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.762 | 44.769 | 750 | 1628 |
| host1 | eth2 | 7.762 | 44.769 | 392 | 234 |
| host2 | eth1 | 7.763 | 44.770 | 1622 | 919 |
| host2 | eth2 | 7.763 | 44.770 | 217 | 226 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.769 | 47.770 | 60 | 118 |
| host1 | eth2 | 44.769 | 47.770 | 31 | 35 |
| host2 | eth1 | 44.770 | 47.770 | 118 | 61 |
| host2 | eth2 | 44.770 | 47.770 | 31 | 37 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 478 frames at one every 100 ms, 1 returned to the sender, 45 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 478 frames at one every 100 ms, 1 returned to the sender, 45 reached the witness host1:bond0 once.

## Timed flood delivery

**Capture completeness · PASS**. Times are seconds from the start of the quiet window.
QEMU port starts report guest receive filter changes. Announcement times are collector receipts. MLAG readings bound when a peer rejoined.

### Reboot switch-a2 with its cables down

- switch-a2 dispatch +8.806 s · cables follow the guest.
- QEMU reset +9.106 s.
- switch-a2:eth1 guest port start +15.943 s, carrier confirmed up +16.005 s.
- switch-a2:eth2 guest port start +15.943 s, carrier confirmed up +16.012 s.
- switch-a2:eth3 guest port start +15.950 s, carrier confirmed up +16.007 s.
- switch-a1 peer reboot announcement received +8.845 s.
- switch-a1 · MLAG rejoined between +23.758 s and +24.767 s.
- switch-a2 · MLAG rejoined between +23.758 s and +24.767 s.
- switch-b1 · The watch did not read a non-connected state during the reboot. First connected reading by +9.768 s.
- switch-b2 · The watch did not read a non-connected state during the reboot. First connected reading by +9.768 s.

| Destination | Sent | Returned frames (copies) | Duplicated frames at receiver (extra copies) | Frames with no delivery observed |
| --- | --- | --- | --- | --- |
| 10.110.0.255 | 356 | 1 (1 copies), +8.944 s to +8.944 s | 1 (1 copies), +8.944 s to +8.944 s | 0 |
| 10.110.0.99 | 356 | 1 (1 copies), +8.944 s to +8.944 s | 1 (1 copies), +8.944 s to +8.944 s | 0 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.707137 to 50.2457 s, switch-a2 -0.674624 to 50.2846 s, switch-b1 -0.647171 to 50.3216 s, switch-b2 -0.603647 to 50.3577 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.547 | test | reboot-a-secondary-cables-down started in lab two-pair-strict-min-links-1 |
| -0.732 | state | lab state before the test, try 1: pass |
| -0.707 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.675 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.647 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.604 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.601 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.258 | state | check before the steps: pass |
| -0.258 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.258 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.258 | state | All four switches run with spanning tree off. pass |
| -0.258 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.258 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.258 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.258 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.258 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.243 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.243 | state | watching host bonds on host1, host2 |
| -0.242 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.242 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.241 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.241 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.240 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:dc:03 |
| -0.240 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c0:dc:03 |
| -0.240 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:94:da:03 |
| -0.240 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:94:da:03 |
| -0.066 | capture | started at host1:bond0 |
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
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.000 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.667 | quiet window | clean |
| 4.667 | step | Baseline |
| 8.667 | step | Reboot switch-a2 with its cables down |
| 8.806 | reboot | dispatching the reboot to switch-a2 |
| 8.845 | reboot | switch-a2 command returned: accepted |
| 8.845 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.845 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.846 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.846 | switch-a2 log | bridge,warning "bridge" peer link down |
| 9.007 | host1-via-secondaries-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 2 of 3 |
| 9.106 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.179 | cable | switch-a2:eth3 set down |
| 9.189 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 9 ms |
| 9.194 | switch-b2 log | interface,info ether3 link down |
| 9.197 | cable | switch-a2:eth2 set down |
| 9.197 | cable | switch-a2:eth2 down at both ends |
| 9.199 | cable | switch-a2:eth1 set down |
| 9.199 | cable | switch-a2:eth1 down at both ends |
| 9.261 | switch-b2 log | interface,info inter-pair link down |
| 9.619 | switch-a1 log | interface,info ether2 link down |
| 9.758 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.758 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 9.764 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.763 and 9.815 s |
| 15.943 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 15.944 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 15.951 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 15.998 | cable | switch-a2:eth3 set up |
| 16.005 | cable | switch-a2:eth1 set up |
| 16.005 | cable | switch-a2:eth1 up at both ends |
| 16.007 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 8 ms |
| 16.012 | cable | switch-a2:eth2 set up |
| 16.012 | cable | switch-a2:eth2 up at both ends |
| 16.201 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.626 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.758 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.766 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:94:da:03 → 00:00:00:00:00:00; between 15.765 and 16.820 s |
| 21.945 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.932 | recovery | full lab state after reboot of switch-a2: fail |
| 23.857 | switch-a2 log | interface,info host2 link up |
| 23.956 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.956 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.758 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.758 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.767 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:94:da:03; between 23.766 and 24.822 s |
| 26.201 | switch-b2 log | interface,info inter-pair link up |
| 26.263 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 1 of 1 |
| 26.270 | switch-a2 log | interface,info inter-pair link up |
| 26.767 | host2 eth2 | eligible no → yes; between 25.767 and 26.822 s |
| 29.741 | recovery | full lab state after reboot of switch-a2: pass |
| 45.741 | step | Reboot recovery |
| 48.742 | state | MLAG-state sampling stopped |
| 48.742 | state | host-bond sampling stopped |
| 48.743 | steps | last step ended |
| 49.694 | state | check after the steps: pass |
| 49.694 | state | All four switches run RouterOS 7.26rc4. pass |
| 49.694 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.694 | state | All four switches run with spanning tree off. pass |
| 49.694 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 49.694 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 49.694 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 49.694 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.694 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.695 | streams | measurement ended; captures wait for final replies |
| 50.215 | stopped | captures and streams stopped |
| 50.246 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 50.285 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 50.322 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 50.358 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 50.366 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
