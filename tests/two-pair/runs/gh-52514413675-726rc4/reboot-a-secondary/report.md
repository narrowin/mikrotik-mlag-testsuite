# FAIL — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:via-secondaries → host2:bond0 | 5 s | 130 at one ping every 100 ms | 7.59553 to 7.80002 s | fail |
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

Reboot switch-a2 · pass

- Uptime before dispatch was 60 s. The switch reported 6 s at +9.34243 s.
- Full lab state was pass at +17.6409 s, against a 60 s limit.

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
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 181 frames (88 from 52:54:00:2c:33:01, 93 from 52:54:00:40:0a:01), most in 10 s: 75, from 23.7547 s (Reboot switch-a2), most in 1 s: 33 · pass.
- switch-a2:eth1 · 181 frames (88 from 52:54:00:2c:33:01, 93 from 52:54:00:40:0a:01), most in 10 s: 75, from 23.7547 s (Reboot switch-a2), most in 1 s: 33 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 218 frames (109 from 52:54:00:21:79:01, 109 from 52:54:00:a0:66:01), most in 10 s: 50, from 14.0181 s (Reboot switch-a2), most in 1 s: 12 · pass.
- switch-b2:eth1 · 218 frames (109 from 52:54:00:21:79:01, 109 from 52:54:00:a0:66:01), most in 10 s: 50, from 14.0181 s (Reboot switch-a2), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 0 unreachable, longest interval 1.00009 s.
- switch-a2 · 40 samples, 2 unreachable, longest interval 6 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00082 s.
- switch-b2 · 46 samples, 0 unreachable, longest interval 1.00138 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.758 s; first unreachable sample: switch-a2 at 9.758 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 16.580 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.242 | 3.758 | 162 | 122 |
| switch-a1 | ether2 | -0.242 | 3.758 | 104 | 26 |
| switch-a1 | ether3 | -0.242 | 3.758 | 162 | 88 |
| switch-a1 | ether4 | -0.242 | 3.758 | 92 | 157 |
| switch-a1 | host2 | -0.242 | 3.758 | 92 | 157 |
| switch-a1 | inter-pair | -0.242 | 3.758 | 162 | 88 |
| switch-a1 | lo | -0.242 | 3.758 | 1 | 1 |
| switch-a1 | mgmt | -0.242 | 3.758 | 164 | 122 |
| switch-a2 | ether1 | -0.242 | 3.758 | 172 | 132 |
| switch-a2 | ether2 | -0.242 | 3.758 | 27 | 105 |
| switch-a2 | ether3 | -0.242 | 3.758 | 50 | 48 |
| switch-a2 | ether4 | -0.242 | 3.758 | 53 | 47 |
| switch-a2 | host2 | -0.242 | 3.758 | 53 | 47 |
| switch-a2 | inter-pair | -0.242 | 3.758 | 50 | 48 |
| switch-a2 | lo | -0.242 | 3.758 | 1 | 1 |
| switch-a2 | mgmt | -0.242 | 3.758 | 174 | 132 |
| switch-b1 | ether1 | -0.241 | 3.759 | 175 | 127 |
| switch-b1 | ether2 | -0.241 | 3.759 | 90 | 27 |
| switch-b1 | ether3 | -0.241 | 3.759 | 73 | 124 |
| switch-b1 | ether4 | -0.241 | 3.759 | 128 | 69 |
| switch-b1 | host1 | -0.241 | 3.759 | 128 | 69 |
| switch-b1 | inter-pair | -0.241 | 3.759 | 73 | 124 |
| switch-b1 | lo | -0.241 | 3.759 | 1 | 1 |
| switch-b1 | mgmt | -0.241 | 3.759 | 177 | 125 |
| switch-b2 | ether1 | -0.241 | 3.759 | 157 | 125 |
| switch-b2 | ether2 | -0.241 | 3.759 | 29 | 114 |
| switch-b2 | ether3 | -0.241 | 3.759 | 49 | 51 |
| switch-b2 | ether4 | -0.241 | 3.759 | 55 | 47 |
| switch-b2 | host1 | -0.241 | 3.759 | 55 | 47 |
| switch-b2 | inter-pair | -0.241 | 3.759 | 49 | 51 |
| switch-b2 | lo | -0.241 | 3.759 | 1 | 1 |
| switch-b2 | mgmt | -0.241 | 3.759 | 159 | 122 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.758 | 7.758 | 37 | 26 |
| switch-a1 | ether2 | 3.758 | 7.758 | 89 | 10 |
| switch-a1 | ether3 | 3.758 | 7.758 | 157 | 83 |
| switch-a1 | ether4 | 3.758 | 7.758 | 83 | 158 |
| switch-a1 | host2 | 3.758 | 7.758 | 83 | 158 |
| switch-a1 | inter-pair | 3.758 | 7.758 | 157 | 83 |
| switch-a1 | mgmt | 3.758 | 7.758 | 37 | 25 |
| switch-a2 | ether1 | 3.758 | 7.758 | 31 | 28 |
| switch-a2 | ether2 | 3.758 | 7.758 | 10 | 89 |
| switch-a2 | ether3 | 3.758 | 7.758 | 42 | 43 |
| switch-a2 | ether4 | 3.758 | 7.758 | 43 | 43 |
| switch-a2 | host2 | 3.758 | 7.758 | 43 | 43 |
| switch-a2 | inter-pair | 3.758 | 7.758 | 42 | 43 |
| switch-a2 | mgmt | 3.758 | 7.758 | 31 | 27 |
| switch-b1 | ether1 | 3.759 | 7.759 | 39 | 34 |
| switch-b1 | ether2 | 3.759 | 7.759 | 109 | 10 |
| switch-b1 | ether3 | 3.759 | 7.759 | 103 | 198 |
| switch-b1 | ether4 | 3.759 | 7.759 | 199 | 104 |
| switch-b1 | host1 | 3.759 | 7.759 | 199 | 104 |
| switch-b1 | inter-pair | 3.759 | 7.759 | 103 | 198 |
| switch-b1 | mgmt | 3.759 | 7.759 | 39 | 33 |
| switch-b2 | ether1 | 3.759 | 7.759 | 32 | 30 |
| switch-b2 | ether2 | 3.759 | 7.759 | 8 | 87 |
| switch-b2 | ether3 | 3.759 | 7.759 | 43 | 42 |
| switch-b2 | ether4 | 3.759 | 7.759 | 43 | 43 |
| switch-b2 | host1 | 3.759 | 7.759 | 43 | 43 |
| switch-b2 | inter-pair | 3.759 | 7.759 | 43 | 42 |
| switch-b2 | mgmt | 3.759 | 7.759 | 32 | 30 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.758 | 41.758 | 342 | 289 |
| switch-a1 | ether2 | 7.758 | 41.758 | 743 | 95 |
| switch-a1 | ether3 | 7.758 | 41.758 | 1346 | 692 |
| switch-a1 | ether4 | 7.758 | 41.758 | 714 | 1357 |
| switch-a1 | bridge | 7.758 | 41.758 | 4 | 0 |
| switch-a1 | host2 | 7.758 | 41.758 | 714 | 1357 |
| switch-a1 | inter-pair | 7.758 | 41.758 | 1346 | 692 |
| switch-a1 | lo | 7.758 | 41.758 | 1 | 1 |
| switch-a1 | mgmt | 7.758 | 41.758 | 344 | 289 |
| switch-a2 | ether1 | 7.758 | 41.758 | 397 | 319 |
| switch-a2 | ether2 | 7.758 | 41.758 | 92 | 573 |
| switch-a2 | ether3 | 7.758 | 41.758 | 254 | 279 |
| switch-a2 | ether4 | 7.758 | 41.758 | 263 | 197 |
| switch-a2 | bridge | 7.758 | 41.758 | 10 | 0 |
| switch-a2 | host2 | 7.758 | 41.758 | 263 | 197 |
| switch-a2 | inter-pair | 7.758 | 41.758 | 254 | 279 |
| switch-a2 | lo | 7.758 | 41.758 | 2 | 2 |
| switch-a2 | mgmt | 7.758 | 41.758 | 375 | 300 |
| switch-b1 | ether1 | 7.759 | 41.759 | 338 | 291 |
| switch-b1 | ether2 | 7.759 | 41.759 | 724 | 120 |
| switch-b1 | ether3 | 7.759 | 41.759 | 672 | 1308 |
| switch-b1 | ether4 | 7.759 | 41.759 | 1311 | 669 |
| switch-b1 | host1 | 7.759 | 41.759 | 1311 | 669 |
| switch-b1 | inter-pair | 7.759 | 41.759 | 672 | 1308 |
| switch-b1 | lo | 7.759 | 41.759 | 1 | 1 |
| switch-b1 | mgmt | 7.759 | 41.759 | 340 | 291 |
| switch-b2 | ether1 | 7.759 | 41.760 | 341 | 311 |
| switch-b2 | ether2 | 7.759 | 41.760 | 122 | 744 |
| switch-b2 | ether3 | 7.759 | 41.760 | 332 | 268 |
| switch-b2 | ether4 | 7.759 | 41.760 | 272 | 359 |
| switch-b2 | host1 | 7.759 | 41.760 | 272 | 359 |
| switch-b2 | inter-pair | 7.759 | 41.760 | 332 | 268 |
| switch-b2 | lo | 7.759 | 41.760 | 1 | 1 |
| switch-b2 | mgmt | 7.759 | 41.760 | 343 | 311 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.758 | 44.758 | 22 | 19 |
| switch-a1 | ether2 | 41.758 | 44.758 | 66 | 8 |
| switch-a1 | ether3 | 41.758 | 44.758 | 119 | 61 |
| switch-a1 | ether4 | 41.758 | 44.758 | 60 | 119 |
| switch-a1 | host2 | 41.758 | 44.758 | 60 | 119 |
| switch-a1 | inter-pair | 41.758 | 44.758 | 119 | 61 |
| switch-a1 | mgmt | 41.758 | 44.758 | 22 | 19 |
| switch-a2 | ether1 | 41.758 | 44.758 | 23 | 18 |
| switch-a2 | ether2 | 41.758 | 44.758 | 8 | 66 |
| switch-a2 | ether3 | 41.758 | 44.758 | 32 | 32 |
| switch-a2 | ether4 | 41.758 | 44.758 | 32 | 32 |
| switch-a2 | host2 | 41.758 | 44.758 | 32 | 32 |
| switch-a2 | inter-pair | 41.758 | 44.758 | 32 | 32 |
| switch-a2 | mgmt | 41.758 | 44.758 | 23 | 18 |
| switch-b1 | ether1 | 41.759 | 44.759 | 20 | 16 |
| switch-b1 | ether2 | 41.759 | 44.759 | 62 | 6 |
| switch-b1 | ether3 | 41.759 | 44.759 | 60 | 116 |
| switch-b1 | ether4 | 41.759 | 44.759 | 116 | 59 |
| switch-b1 | host1 | 41.759 | 44.759 | 116 | 59 |
| switch-b1 | inter-pair | 41.759 | 44.759 | 60 | 116 |
| switch-b1 | mgmt | 41.759 | 44.759 | 20 | 16 |
| switch-b2 | ether1 | 41.760 | 44.759 | 26 | 26 |
| switch-b2 | ether2 | 41.760 | 44.759 | 8 | 66 |
| switch-b2 | ether3 | 41.760 | 44.759 | 31 | 32 |
| switch-b2 | ether4 | 41.760 | 44.759 | 31 | 32 |
| switch-b2 | host1 | 41.760 | 44.759 | 31 | 32 |
| switch-b2 | inter-pair | 41.760 | 44.759 | 31 | 32 |
| switch-b2 | mgmt | 41.760 | 44.759 | 26 | 26 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.001 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00136 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.238 | 3.762 | 78 | 152 |
| host1 | eth2 | -0.238 | 3.762 | 41 | 44 |
| host2 | eth1 | -0.237 | 3.763 | 152 | 77 |
| host2 | eth2 | -0.237 | 3.763 | 41 | 46 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.762 | 7.763 | 84 | 161 |
| host1 | eth2 | 3.762 | 7.763 | 43 | 43 |
| host2 | eth1 | 3.763 | 7.764 | 161 | 84 |
| host2 | eth2 | 3.763 | 7.764 | 43 | 43 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.763 | 41.769 | 689 | 1349 |
| host1 | eth2 | 7.763 | 41.769 | 361 | 273 |
| host2 | eth1 | 7.764 | 41.771 | 1358 | 714 |
| host2 | eth2 | 7.764 | 41.771 | 215 | 276 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.769 | 44.769 | 60 | 118 |
| host1 | eth2 | 41.769 | 44.769 | 31 | 31 |
| host2 | eth1 | 41.771 | 44.772 | 118 | 60 |
| host2 | eth2 | 41.771 | 44.772 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 444 frames at one every 100 ms, 16 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 444 frames at one every 100 ms, 16 returned to the sender, 43 reached the witness host1:bond0 once.

## Timed flood delivery

**Capture completeness · PASS**. Times are seconds from the start of the quiet window.
QEMU port starts report guest receive filter changes. Announcement times are collector receipts. MLAG readings bound when a peer rejoined.

### Reboot switch-a2

- switch-a2 dispatch +8.677 s · carrier kept up.
- QEMU reset +9.027 s.
- switch-a2:eth1 guest port start +15.837 s.
- switch-a2:eth2 guest port start +15.838 s.
- switch-a2:eth3 guest port start +15.851 s.
- switch-a1 peer reboot announcement received +8.756 s.
- switch-a1 · MLAG rejoined between +22.758 s and +23.770 s.
- switch-a2 · MLAG rejoined between +22.758 s and +23.790 s.
- switch-b1 · The watch did not read a non-connected state during the reboot. First connected reading by +8.771 s.
- switch-b2 · The watch did not read a non-connected state during the reboot. First connected reading by +8.771 s.

| Destination | Sent | Returned frames (copies) | Duplicated frames at receiver (extra copies) | Frames with no delivery observed |
| --- | --- | --- | --- | --- |
| 10.110.0.255 | 324 | 16 (16 copies), +8.837 s to +18.197 s | 16 (16 copies), +8.837 s to +18.197 s | 0 |
| 10.110.0.99 | 324 | 16 (16 copies), +8.837 s to +18.197 s | 16 (16 copies), +8.837 s to +18.197 s | 0 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.689375 to 46.7863 s, switch-a2 -0.655518 to 46.8142 s, switch-b1 -0.624309 to 46.8465 s, switch-b2 -0.584906 to 46.8753 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.496 | test | reboot-a-secondary started in lab two-pair |
| -0.722 | state | lab state before the test, try 1: pass |
| -0.689 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.656 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.624 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.585 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.580 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.258 | state | check before the steps: pass |
| -0.258 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.258 | state | All four switches run with spanning tree off. pass |
| -0.258 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.258 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.258 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.258 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.258 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.242 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.242 | state | watching host bonds on host1, host2 |
| -0.242 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.242 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.241 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.241 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.238 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:21:79:03 |
| -0.238 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:21:79:03 |
| -0.237 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:33:03 |
| -0.237 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:33:03 |
| -0.067 | capture | started at host1:bond0 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:eth2 |
| -0.067 | capture | started at host1:via-secondaries |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch-a1:eth1 |
| -0.066 | capture | started at switch-a2:eth1 |
| -0.066 | capture | started at switch-b1:eth1 |
| -0.066 | capture | started at switch-b1:eth2 |
| -0.066 | capture | started at switch-b2:eth1 |
| -0.066 | capture | started at switch-b2:eth2 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.567 | quiet window | clean |
| 4.567 | step | Baseline |
| 8.568 | step | Reboot switch-a2 |
| 8.677 | reboot | dispatching the reboot to switch-a2 |
| 8.756 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.756 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.758 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.758 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.758 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.758 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.760 | reboot | switch-a2 command returned: accepted |
| 8.985 | host1-via-secondaries-to-host2 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.596 to 7.8 s, request absent at destination; lost requests seen at host1:eth1 0 of 74, host1:eth2 74 of 74, host2:eth1 0 of 74, host2:eth2 7 of 74, switch-b1:eth2 0 of 74, switch-b2:eth2 42 of 74 |
| 9.758 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 11.765 | host2 eth2 | eligible yes → no; between 10.764 and 11.820 s |
| 14.765 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:2c:33:03 → 00:00:00:00:00:00; between 13.764 and 14.831 s |
| 16.758 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.765 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:40:0a:03; between 15.765 and 16.830 s |
| 16.950 | switch-a2 log | interface,info lo link up |
| 16.950 | switch-a2 log | interface,info mgmt link up |
| 16.950 | switch-a2 log | interface,info inter-pair link up |
| 16.950 | switch-a2 log | interface,info host2 link up |
| 18.315 | host1-via-secondaries-to-host2 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.722 to 5.926 s, request absent at destination; lost requests seen at host1:eth1 0 of 56, host1:eth2 56 of 56, host2:eth1 0 of 56, host2:eth2 0 of 56, switch-b1:eth2 0 of 56, switch-b2:eth2 56 of 56 |
| 19.653 | recovery | full lab state after reboot of switch-a2: fail |
| 21.644 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.758 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.758 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.766 | switch-a2 log | interface,info inter-pair link down |
| 23.768 | switch-a2 log | interface,info inter-pair link up |
| 23.773 | switch-a2 log | interface,info host2 link down |
| 23.778 | switch-a2 log | interface,info host2 link up |
| 24.769 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:40:0a:03 → 52:54:00:2c:33:03; between 23.769 and 24.834 s |
| 26.317 | recovery | full lab state after reboot of switch-a2: pass |
| 42.318 | step | Reboot recovery |
| 45.319 | state | MLAG-state sampling stopped |
| 45.319 | state | host-bond sampling stopped |
| 45.319 | steps | last step ended |
| 46.238 | state | check after the steps: pass |
| 46.238 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.238 | state | All four switches run with spanning tree off. pass |
| 46.238 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 46.238 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 46.238 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 46.238 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.238 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.238 | streams | measurement ended; captures wait for final replies |
| 46.762 | stopped | captures and streams stopped |
| 46.786 | switch-a1 log | script,info networka reboot-a-secondary end |
| 46.814 | switch-a2 log | script,info networka reboot-a-secondary end |
| 46.847 | switch-b1 log | script,info networka reboot-a-secondary end |
| 46.875 | switch-b2 log | script,info networka reboot-a-secondary end |
| 46.876 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
