# FAIL — reboot-a-primary-cables-down

Reboot switch-a1 in its checked role as pair A's MLAG primary. Its data cables go down at the guest reset and come back as RouterOS starts each port. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with each path checked in both directions before the reboot.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 with its cables down | host1:bond0 → host2:bond0 | 5 s | 120 at one ping every 100 ms | 12.0666 to 12.2709 s | fail |
| Reboot switch-a1 with its cables down | host2:bond0 → host1:bond0 | 5 s | 120 at one ping every 100 ms | 12.0657 to 12.2705 s | fail |
| Reboot switch-a1 with its cables down | host1:via-secondaries → host2:bond0 | 0 s | 2 at one ping every 100 ms | 0.104027 to 0.312376 s | fail |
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

## Reboot of switch-a1

Reboot switch-a1 with its cables down · pass

- Uptime before dispatch was 54 s. The switch reported 8 s at +10.2499 s.
- QEMU reported the switch's reset at +0.285041 s, and its cables switch-a1:eth1, switch-a1:eth2, switch-a1:eth3 were down at both ends by +0.379305 s.
- The switch started its port behind switch-a1:eth1 at +5.1775 s, and that cable was up at both ends by +5.22352 s.
- The switch started its port behind switch-a1:eth2 at +5.178 s, and that cable was up at both ends by +5.22171 s.
- The switch started its port behind switch-a1:eth3 at +5.17883 s, and that cable was up at both ends by +5.21736 s.
- Full lab state was pass at +25.3121 s, against a 60 s limit.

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
- switch-a1:eth1 · 220 frames (113 from 52:54:00:80:9e:01, 107 from 52:54:00:9b:4d:01), most in 10 s: 70, from 23.4385 s (Reboot switch-a1 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 220 frames (113 from 52:54:00:80:9e:01, 107 from 52:54:00:9b:4d:01), most in 10 s: 70, from 23.4385 s (Reboot switch-a1 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 258 frames (129 from 52:54:00:30:bc:01, 129 from 52:54:00:6b:38:01), most in 10 s: 56, from 42.7381 s (Reboot switch-a1 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 258 frames (129 from 52:54:00:30:bc:01, 129 from 52:54:00:6b:38:01), most in 10 s: 56, from 42.7381 s (Reboot switch-a1 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 2 unreachable, longest interval 6 s.
- switch-a2 · 53 samples, 0 unreachable, longest interval 1.00018 s.
- switch-b1 · 53 samples, 0 unreachable, longest interval 1.00078 s.
- switch-b2 · 53 samples, 0 unreachable, longest interval 1.00025 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1 with its cables down**: first state other than connected: switch-a2 connecting at 8.823 s; first unreachable sample: switch-a1 at 8.823 s; traffic back: host1-to-host2 at 25.779 s, host2-to-host1 at 25.779 s, host1-via-secondaries-to-host2 at 8.723 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.178 | 3.822 | 163 | 120 |
| switch-a1 | ether2 | -0.178 | 3.822 | 99 | 21 |
| switch-a1 | ether3 | -0.178 | 3.822 | 158 | 86 |
| switch-a1 | ether4 | -0.178 | 3.822 | 90 | 154 |
| switch-a1 | host2 | -0.178 | 3.822 | 90 | 154 |
| switch-a1 | inter-pair | -0.178 | 3.822 | 158 | 86 |
| switch-a1 | lo | -0.178 | 3.822 | 1 | 1 |
| switch-a1 | mgmt | -0.178 | 3.822 | 165 | 120 |
| switch-a2 | ether1 | -0.177 | 3.823 | 178 | 129 |
| switch-a2 | ether2 | -0.177 | 3.823 | 21 | 99 |
| switch-a2 | ether3 | -0.177 | 3.823 | 46 | 46 |
| switch-a2 | ether4 | -0.177 | 3.823 | 50 | 42 |
| switch-a2 | host2 | -0.177 | 3.823 | 50 | 42 |
| switch-a2 | inter-pair | -0.177 | 3.823 | 46 | 46 |
| switch-a2 | lo | -0.177 | 3.823 | 1 | 1 |
| switch-a2 | mgmt | -0.177 | 3.823 | 180 | 129 |
| switch-b1 | ether1 | -0.176 | 3.824 | 148 | 111 |
| switch-b1 | ether2 | -0.176 | 3.824 | 96 | 19 |
| switch-b1 | ether3 | -0.176 | 3.824 | 85 | 157 |
| switch-b1 | ether4 | -0.176 | 3.824 | 161 | 81 |
| switch-b1 | host1 | -0.176 | 3.824 | 161 | 81 |
| switch-b1 | inter-pair | -0.176 | 3.824 | 85 | 157 |
| switch-b1 | lo | -0.176 | 3.824 | 1 | 1 |
| switch-b1 | mgmt | -0.176 | 3.824 | 150 | 113 |
| switch-b2 | ether1 | -0.177 | 3.823 | 163 | 118 |
| switch-b2 | ether2 | -0.177 | 3.823 | 21 | 98 |
| switch-b2 | ether3 | -0.177 | 3.823 | 46 | 45 |
| switch-b2 | ether4 | -0.177 | 3.823 | 50 | 42 |
| switch-b2 | host1 | -0.177 | 3.823 | 50 | 42 |
| switch-b2 | inter-pair | -0.177 | 3.823 | 46 | 45 |
| switch-b2 | lo | -0.177 | 3.823 | 1 | 1 |
| switch-b2 | mgmt | -0.177 | 3.823 | 165 | 118 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.822 | 7.822 | 36 | 26 |
| switch-a1 | ether2 | 3.822 | 7.822 | 89 | 10 |
| switch-a1 | ether3 | 3.822 | 7.822 | 160 | 87 |
| switch-a1 | ether4 | 3.822 | 7.822 | 83 | 160 |
| switch-a1 | host2 | 3.822 | 7.822 | 83 | 160 |
| switch-a1 | inter-pair | 3.822 | 7.822 | 160 | 87 |
| switch-a1 | mgmt | 3.822 | 7.822 | 36 | 25 |
| switch-a2 | ether1 | 3.823 | 7.823 | 36 | 28 |
| switch-a2 | ether2 | 3.823 | 7.823 | 10 | 89 |
| switch-a2 | ether3 | 3.823 | 7.823 | 43 | 43 |
| switch-a2 | ether4 | 3.823 | 7.823 | 43 | 43 |
| switch-a2 | host2 | 3.823 | 7.823 | 43 | 43 |
| switch-a2 | inter-pair | 3.823 | 7.823 | 43 | 43 |
| switch-a2 | mgmt | 3.823 | 7.823 | 36 | 27 |
| switch-b1 | ether1 | 3.824 | 7.824 | 33 | 28 |
| switch-b1 | ether2 | 3.824 | 7.824 | 89 | 10 |
| switch-b1 | ether3 | 3.824 | 7.824 | 87 | 160 |
| switch-b1 | ether4 | 3.824 | 7.824 | 160 | 83 |
| switch-b1 | host1 | 3.824 | 7.824 | 160 | 83 |
| switch-b1 | inter-pair | 3.824 | 7.824 | 87 | 160 |
| switch-b1 | mgmt | 3.824 | 7.824 | 33 | 27 |
| switch-b2 | ether1 | 3.823 | 7.823 | 34 | 27 |
| switch-b2 | ether2 | 3.823 | 7.823 | 10 | 89 |
| switch-b2 | ether3 | 3.823 | 7.823 | 43 | 43 |
| switch-b2 | ether4 | 3.823 | 7.823 | 43 | 43 |
| switch-b2 | host1 | 3.823 | 7.823 | 43 | 43 |
| switch-b2 | inter-pair | 3.823 | 7.823 | 43 | 43 |
| switch-b2 | mgmt | 3.823 | 7.823 | 35 | 27 |

**Reboot switch-a1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.822 | 48.822 | 489 | 387 |
| switch-a1 | ether2 | 7.822 | 48.822 | 530 | 214 |
| switch-a1 | ether3 | 7.822 | 48.822 | 914 | 716 |
| switch-a1 | ether4 | 7.822 | 48.822 | 521 | 909 |
| switch-a1 | bridge | 7.822 | 48.822 | 8 | 0 |
| switch-a1 | host2 | 7.822 | 48.822 | 521 | 909 |
| switch-a1 | inter-pair | 7.822 | 48.822 | 914 | 716 |
| switch-a1 | lo | 7.822 | 48.822 | 2 | 2 |
| switch-a1 | mgmt | 7.822 | 48.822 | 464 | 368 |
| switch-a2 | ether1 | 7.823 | 48.823 | 441 | 372 |
| switch-a2 | ether2 | 7.823 | 48.823 | 318 | 556 |
| switch-a2 | ether3 | 7.823 | 48.823 | 973 | 528 |
| switch-a2 | ether4 | 7.823 | 48.823 | 533 | 968 |
| switch-a2 | bridge | 7.823 | 48.823 | 4 | 0 |
| switch-a2 | host2 | 7.823 | 48.823 | 533 | 968 |
| switch-a2 | inter-pair | 7.823 | 48.823 | 973 | 528 |
| switch-a2 | lo | 7.823 | 48.823 | 1 | 1 |
| switch-a2 | mgmt | 7.823 | 48.823 | 443 | 372 |
| switch-b1 | ether1 | 7.824 | 48.824 | 433 | 380 |
| switch-b1 | ether2 | 7.824 | 48.824 | 664 | 433 |
| switch-b1 | ether3 | 7.824 | 48.824 | 737 | 956 |
| switch-b1 | ether4 | 7.824 | 48.824 | 966 | 828 |
| switch-b1 | host1 | 7.824 | 48.824 | 966 | 828 |
| switch-b1 | inter-pair | 7.824 | 48.824 | 737 | 956 |
| switch-b1 | lo | 7.824 | 48.824 | 1 | 1 |
| switch-b1 | mgmt | 7.824 | 48.824 | 435 | 380 |
| switch-b2 | ether1 | 7.823 | 48.823 | 441 | 383 |
| switch-b2 | ether2 | 7.823 | 48.823 | 433 | 664 |
| switch-b2 | ether3 | 7.823 | 48.823 | 528 | 973 |
| switch-b2 | ether4 | 7.823 | 48.823 | 976 | 433 |
| switch-b2 | host1 | 7.823 | 48.823 | 976 | 433 |
| switch-b2 | inter-pair | 7.823 | 48.823 | 528 | 973 |
| switch-b2 | lo | 7.823 | 48.823 | 1 | 1 |
| switch-b2 | mgmt | 7.823 | 48.823 | 442 | 382 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 48.822 | 51.822 | 26 | 19 |
| switch-a1 | ether2 | 48.822 | 51.822 | 64 | 6 |
| switch-a1 | ether3 | 48.822 | 51.822 | 119 | 61 |
| switch-a1 | ether4 | 48.822 | 51.822 | 61 | 119 |
| switch-a1 | host2 | 48.822 | 51.822 | 61 | 119 |
| switch-a1 | inter-pair | 48.822 | 51.822 | 119 | 61 |
| switch-a1 | mgmt | 48.822 | 51.822 | 26 | 19 |
| switch-a2 | ether1 | 48.823 | 51.823 | 23 | 20 |
| switch-a2 | ether2 | 48.823 | 51.823 | 6 | 64 |
| switch-a2 | ether3 | 48.823 | 51.823 | 32 | 32 |
| switch-a2 | ether4 | 48.823 | 51.823 | 32 | 32 |
| switch-a2 | host2 | 48.823 | 51.823 | 32 | 32 |
| switch-a2 | inter-pair | 48.823 | 51.823 | 32 | 32 |
| switch-a2 | mgmt | 48.823 | 51.823 | 25 | 20 |
| switch-b1 | ether1 | 48.824 | 51.824 | 20 | 20 |
| switch-b1 | ether2 | 48.824 | 51.824 | 64 | 6 |
| switch-b1 | ether3 | 48.824 | 51.824 | 61 | 119 |
| switch-b1 | ether4 | 48.824 | 51.824 | 119 | 61 |
| switch-b1 | host1 | 48.824 | 51.824 | 119 | 61 |
| switch-b1 | inter-pair | 48.824 | 51.824 | 61 | 119 |
| switch-b1 | mgmt | 48.824 | 51.824 | 20 | 20 |
| switch-b2 | ether1 | 48.823 | 51.823 | 24 | 22 |
| switch-b2 | ether2 | 48.823 | 51.823 | 6 | 64 |
| switch-b2 | ether3 | 48.823 | 51.823 | 32 | 32 |
| switch-b2 | ether4 | 48.823 | 51.823 | 32 | 32 |
| switch-b2 | host1 | 48.823 | 51.823 | 32 | 32 |
| switch-b2 | inter-pair | 48.823 | 51.823 | 32 | 32 |
| switch-b2 | mgmt | 48.823 | 51.823 | 24 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 53 samples, 0 unreachable, longest interval 1.00025 s.
- host2 · 53 samples, 0 unreachable, longest interval 1.00168 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.176 | 3.824 | 81 | 164 |
| host1 | eth2 | -0.176 | 3.824 | 42 | 50 |
| host2 | eth1 | -0.176 | 3.824 | 156 | 90 |
| host2 | eth2 | -0.176 | 3.824 | 42 | 50 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.824 | 7.824 | 81 | 156 |
| host1 | eth2 | 3.824 | 7.824 | 42 | 42 |
| host2 | eth1 | 3.824 | 7.825 | 156 | 81 |
| host2 | eth2 | 3.824 | 7.825 | 42 | 42 |

**Reboot switch-a1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.824 | 48.829 | 830 | 969 |
| host1 | eth2 | 7.824 | 48.829 | 434 | 977 |
| host2 | eth1 | 7.825 | 48.831 | 955 | 547 |
| host2 | eth2 | 7.825 | 48.831 | 969 | 534 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 48.829 | 51.829 | 61 | 118 |
| host1 | eth2 | 48.829 | 51.829 | 32 | 32 |
| host2 | eth1 | 48.831 | 51.832 | 119 | 60 |
| host2 | eth2 | 48.831 | 51.832 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 515 frames at one every 100 ms, 1 returned to the sender, 41 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 516 frames at one every 100 ms, 1 returned to the sender, 42 reached the witness host1:bond0 once.

## Timed flood delivery

**Capture completeness · PASS**. Times are seconds from the start of the quiet window.
QEMU port starts report guest receive filter changes. Announcement times are collector receipts. MLAG readings bound when a peer rejoined.

### Reboot switch-a1 with its cables down

- switch-a1 dispatch +8.403 s · cables follow the guest.
- QEMU reset +8.688 s.
- switch-a1:eth1 guest port start +13.581 s, carrier confirmed up +13.627 s.
- switch-a1:eth2 guest port start +13.581 s, carrier confirmed up +13.625 s.
- switch-a1:eth3 guest port start +13.582 s, carrier confirmed up +13.621 s.
- switch-a2 peer reboot announcement received +8.438 s.
- switch-a1 · MLAG rejoined between +22.822 s and +23.828 s.
- switch-a2 · MLAG rejoined between +22.823 s and +23.830 s.
- switch-b1 · The watch did not read a non-connected state during the reboot. First connected reading by +8.831 s.
- switch-b2 · The watch did not read a non-connected state during the reboot. First connected reading by +8.832 s.

| Destination | Sent | Returned frames (copies) | Duplicated frames at receiver (extra copies) | Frames with no delivery observed |
| --- | --- | --- | --- | --- |
| 10.110.0.255 | 399 | 1 (1 copies), +8.532 s to +8.532 s | 1 (1 copies), +8.532 s to +8.532 s | 3 |
| 10.110.0.99 | 399 | 1 (1 copies), +8.533 s to +8.533 s | 1 (1 copies), +8.533 s to +8.533 s | 3 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.612622 to 54.1867 s, switch-a2 -0.587027 to 54.2277 s, switch-b1 -0.542289 to 54.2614 s, switch-b2 -0.506004 to 54.3102 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.336 | test | reboot-a-primary-cables-down started in lab two-pair |
| -0.643 | state | lab state before the test, try 1: pass |
| -0.613 | switch-a1 log | script,info networka reboot-a-primary-cables-down start |
| -0.587 | switch-a2 log | script,info networka reboot-a-primary-cables-down start |
| -0.542 | switch-b1 log | script,info networka reboot-a-primary-cables-down start |
| -0.506 | switch-b2 log | script,info networka reboot-a-primary-cables-down start |
| -0.498 | switch log | marker 'networka reboot-a-primary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.190 | state | check before the steps: pass |
| -0.190 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.190 | state | All four switches run with spanning tree off. pass |
| -0.190 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.190 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.190 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.190 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.190 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.178 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.178 | state | watching host bonds on host1, host2 |
| -0.178 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.177 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.177 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.176 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:30:bc:03 |
| -0.176 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:30:bc:03 |
| -0.176 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:80:9e:03 |
| -0.176 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:80:9e:03 |
| -0.176 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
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
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.303 | quiet window | clean |
| 4.303 | step | Baseline |
| 8.303 | step | Reboot switch-a1 with its cables down |
| 8.403 | reboot | dispatching the reboot to switch-a1 |
| 8.438 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.438 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.440 | reboot | switch-a1 command returned: accepted |
| 8.440 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.440 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.619 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 2 of 3, switch-b2:eth2 0 of 3 |
| 8.619 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 8.620 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 1 of 3, host2:eth1 2 of 3, host2:eth2 1 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 1 of 3; lost replies seen at host1:eth1 1 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 0 of 3 |
| 8.689 | reboot | switch-a1 reset; setting switch-a1:eth1, switch-a1:eth2, switch-a1:eth3 down |
| 8.770 | cable | switch-a1:eth3 set down |
| 8.775 | cable | switch-a1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.782 | cable | switch-a1:eth2 set down |
| 8.782 | cable | switch-a1:eth2 down at both ends |
| 8.783 | cable | switch-a1:eth1 set down |
| 8.783 | cable | switch-a1:eth1 down at both ends |
| 8.823 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.823 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.825 | host2 eth1 | carrier yes → no; between 7.824 and 8.879 s |
| 8.857 | switch-b1 log | interface,info inter-pair link down |
| 8.941 | switch-a2 log | interface,info ether2 link down |
| 9.192 | switch-b1 log | interface,info ether3 link down |
| 9.825 | host2 eth1 | eligible yes → no; between 8.824 and 9.879 s |
| 13.581 | reboot | switch-a1 started its port behind switch-a1:eth1; setting the cable up |
| 13.581 | reboot | switch-a1 started its port behind switch-a1:eth2; setting the cable up |
| 13.582 | reboot | switch-a1 started its port behind switch-a1:eth3; setting the cable up |
| 13.617 | cable | switch-a1:eth3 set up |
| 13.621 | cable | switch-a1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 13.625 | cable | switch-a1:eth2 set up |
| 13.625 | cable | switch-a1:eth2 up at both ends |
| 13.627 | cable | switch-a1:eth1 set up |
| 13.627 | cable | switch-a1:eth1 up at both ends |
| 13.697 | switch-b1 log | interface,info inter-pair link up |
| 13.713 | host1-to-host2 | 117 pings lost at one ping every 100 ms, traffic stopped for 12.067 to 12.271 s, request absent at destination; lost requests seen at host1:eth1 117 of 117, host1:eth2 0 of 117, host2:eth1 22 of 117, host2:eth2 0 of 117, switch-b1:eth2 117 of 117, switch-b2:eth2 0 of 117 |
| 13.714 | host2-to-host1 | 117 pings lost at one ping every 100 ms, traffic stopped for 12.066 to 12.27 s, reply absent at source; lost requests seen at host1:eth1 0 of 117, host1:eth2 117 of 117, host2:eth1 0 of 117, host2:eth2 117 of 117, switch-b1:eth2 0 of 117, switch-b2:eth2 117 of 117; lost replies seen at host1:eth1 117 of 117, host1:eth2 0 of 117, host2:eth1 22 of 117, host2:eth2 0 of 117, switch-b1:eth2 117 of 117, switch-b2:eth2 0 of 117 |
| 13.826 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:80:9e:03 → 00:00:00:00:00:00; between 12.825 and 13.875 s |
| 13.936 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.189 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.822 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.575 | switch-a1 log | bridge,warning "bridge" peer link down |
| 20.349 | recovery | full lab state after reboot of switch-a1: fail |
| 23.443 | switch-a1 log | interface,info inter-pair link up |
| 23.447 | switch-a1 log | interface,info host2 link up |
| 23.585 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.585 | switch-a1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.822 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.823 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.826 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:80:9e:03; between 22.826 and 23.880 s |
| 26.827 | host2 eth1 | eligible no → yes; between 25.826 and 26.896 s |
| 27.079 | recovery | full lab state after reboot of switch-a1: fail |
| 33.716 | recovery | full lab state after reboot of switch-a1: pass |
| 49.716 | step | Reboot recovery |
| 52.717 | state | MLAG-state sampling stopped |
| 52.717 | state | host-bond sampling stopped |
| 52.717 | steps | last step ended |
| 53.616 | state | check after the steps: pass |
| 53.616 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 53.616 | state | All four switches run with spanning tree off. pass |
| 53.616 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 53.616 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 53.616 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 53.616 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 53.616 | state | Both cables of every host are eligible in its LACP bond. pass |
| 53.616 | streams | measurement ended; captures wait for final replies |
| 54.150 | stopped | captures and streams stopped |
| 54.187 | switch-a1 log | script,info networka reboot-a-primary-cables-down end |
| 54.228 | switch-a2 log | script,info networka reboot-a-primary-cables-down end |
| 54.261 | switch-b1 log | script,info networka reboot-a-primary-cables-down end |
| 54.310 | switch-b2 log | script,info networka reboot-a-primary-cables-down end |
| 54.315 | switch log | marker 'networka reboot-a-primary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
