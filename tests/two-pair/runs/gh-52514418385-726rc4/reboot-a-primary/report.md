# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.
- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 121 at one ping every 100 ms | 7.696 to 7.90399 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 121 at one ping every 100 ms | 7.69982 to 7.90402 s | fail |
| Reboot switch-a1 | host1:via-secondaries → host2:bond0 | 0 s | 19 at one ping every 100 ms | 1.87199 to 2.08 s | fail |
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

Reboot switch-a1 · pass

- Uptime before dispatch was 56 s. The switch reported 6 s at +9.43205 s.
- Full lab state was pass at +17.7208 s, against a 60 s limit.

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
- switch-a1:eth1 · 183 frames (89 from 52:54:00:6a:71:01, 94 from 52:54:00:be:06:01), most in 10 s: 70, from 23.7453 s (Reboot switch-a1), most in 1 s: 31 · pass.
- switch-a2:eth1 · 183 frames (89 from 52:54:00:6a:71:01, 94 from 52:54:00:be:06:01), most in 10 s: 70, from 23.7452 s (Reboot switch-a1), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 222 frames (111 from 52:54:00:79:b2:01, 111 from 52:54:00:cf:62:01), most in 10 s: 52, from 6.7254 s (Baseline), most in 1 s: 10 · pass.
- switch-b2:eth1 · 222 frames (111 from 52:54:00:79:b2:01, 111 from 52:54:00:cf:62:01), most in 10 s: 52, from 6.72539 s (Baseline), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 39 samples, 2 unreachable, longest interval 6 s.
- switch-a2 · 46 samples, 0 unreachable, longest interval 1.00018 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00008 s.
- switch-b2 · 46 samples, 0 unreachable, longest interval 1.00036 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.809 s; first unreachable sample: switch-a1 at 8.808 s; traffic back: host1-to-host2 at 16.632 s, host2-to-host1 at 16.639 s, host1-via-secondaries-to-host2 at 10.799 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.192 | 3.808 | 179 | 133 |
| switch-a1 | ether2 | -0.192 | 3.808 | 74 | 13 |
| switch-a1 | ether3 | -0.192 | 3.808 | 120 | 66 |
| switch-a1 | ether4 | -0.192 | 3.808 | 70 | 116 |
| switch-a1 | host2 | -0.192 | 3.808 | 89 | 153 |
| switch-a1 | inter-pair | -0.192 | 3.808 | 157 | 85 |
| switch-a1 | lo | -0.192 | 3.808 | 1 | 1 |
| switch-a1 | mgmt | -0.192 | 3.808 | 187 | 139 |
| switch-a2 | ether1 | -0.191 | 3.809 | 162 | 124 |
| switch-a2 | ether2 | -0.191 | 3.809 | 21 | 97 |
| switch-a2 | ether3 | -0.191 | 3.809 | 46 | 48 |
| switch-a2 | ether4 | -0.191 | 3.809 | 51 | 43 |
| switch-a2 | host2 | -0.191 | 3.809 | 51 | 43 |
| switch-a2 | inter-pair | -0.191 | 3.809 | 46 | 48 |
| switch-a2 | lo | -0.191 | 3.809 | 1 | 1 |
| switch-a2 | mgmt | -0.191 | 3.809 | 164 | 124 |
| switch-b1 | ether1 | -0.191 | 3.809 | 163 | 122 |
| switch-b1 | ether2 | -0.191 | 3.809 | 81 | 18 |
| switch-b1 | ether3 | -0.191 | 3.809 | 67 | 123 |
| switch-b1 | ether4 | -0.191 | 3.809 | 127 | 63 |
| switch-b1 | host1 | -0.191 | 3.809 | 127 | 63 |
| switch-b1 | inter-pair | -0.191 | 3.809 | 67 | 123 |
| switch-b1 | lo | -0.191 | 3.809 | 1 | 1 |
| switch-b1 | mgmt | -0.191 | 3.809 | 165 | 122 |
| switch-b2 | ether1 | -0.190 | 3.811 | 173 | 125 |
| switch-b2 | ether2 | -0.190 | 3.811 | 23 | 101 |
| switch-b2 | ether3 | -0.190 | 3.811 | 49 | 46 |
| switch-b2 | ether4 | -0.190 | 3.811 | 51 | 43 |
| switch-b2 | host1 | -0.190 | 3.811 | 51 | 43 |
| switch-b2 | inter-pair | -0.190 | 3.811 | 49 | 46 |
| switch-b2 | lo | -0.190 | 3.811 | 1 | 1 |
| switch-b2 | mgmt | -0.190 | 3.811 | 175 | 124 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.808 | 7.808 | 35 | 29 |
| switch-a1 | ether2 | 3.808 | 7.808 | 84 | 12 |
| switch-a1 | ether3 | 3.808 | 7.808 | 156 | 80 |
| switch-a1 | ether4 | 3.808 | 7.808 | 80 | 156 |
| switch-a1 | host2 | 3.808 | 7.808 | 61 | 119 |
| switch-a1 | inter-pair | 3.808 | 7.808 | 119 | 61 |
| switch-a1 | mgmt | 3.808 | 7.808 | 29 | 22 |
| switch-a2 | ether1 | 3.809 | 7.809 | 35 | 27 |
| switch-a2 | ether2 | 3.809 | 7.809 | 8 | 89 |
| switch-a2 | ether3 | 3.809 | 7.809 | 43 | 45 |
| switch-a2 | ether4 | 3.809 | 7.809 | 43 | 43 |
| switch-a2 | host2 | 3.809 | 7.809 | 43 | 43 |
| switch-a2 | inter-pair | 3.809 | 7.809 | 43 | 45 |
| switch-a2 | mgmt | 3.809 | 7.809 | 35 | 26 |
| switch-b1 | ether1 | 3.809 | 7.809 | 31 | 25 |
| switch-b1 | ether2 | 3.809 | 7.809 | 85 | 12 |
| switch-b1 | ether3 | 3.809 | 7.809 | 80 | 156 |
| switch-b1 | ether4 | 3.809 | 7.809 | 156 | 80 |
| switch-b1 | host1 | 3.809 | 7.809 | 198 | 103 |
| switch-b1 | inter-pair | 3.809 | 7.809 | 103 | 198 |
| switch-b1 | mgmt | 3.809 | 7.809 | 41 | 32 |
| switch-b2 | ether1 | 3.811 | 7.810 | 31 | 26 |
| switch-b2 | ether2 | 3.811 | 7.810 | 9 | 90 |
| switch-b2 | ether3 | 3.811 | 7.810 | 45 | 43 |
| switch-b2 | ether4 | 3.811 | 7.810 | 42 | 43 |
| switch-b2 | host1 | 3.811 | 7.810 | 42 | 43 |
| switch-b2 | inter-pair | 3.811 | 7.810 | 45 | 43 |
| switch-b2 | mgmt | 3.811 | 7.810 | 31 | 26 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.808 | 41.809 | 344 | 283 |
| switch-a1 | ether2 | 7.808 | 41.809 | 458 | 158 |
| switch-a1 | ether3 | 7.808 | 41.809 | 810 | 465 |
| switch-a1 | ether4 | 7.808 | 41.809 | 466 | 843 |
| switch-a1 | bridge | 7.808 | 41.809 | 8 | 0 |
| switch-a1 | host2 | 7.808 | 41.809 | 466 | 843 |
| switch-a1 | inter-pair | 7.808 | 41.809 | 810 | 465 |
| switch-a1 | lo | 7.808 | 41.809 | 1 | 1 |
| switch-a1 | mgmt | 7.808 | 41.809 | 318 | 261 |
| switch-a2 | ether1 | 7.809 | 41.809 | 352 | 307 |
| switch-a2 | ether2 | 7.809 | 41.809 | 298 | 492 |
| switch-a2 | ether3 | 7.809 | 41.809 | 566 | 363 |
| switch-a2 | ether4 | 7.809 | 41.809 | 394 | 608 |
| switch-a2 | bridge | 7.809 | 41.809 | 4 | 0 |
| switch-a2 | host2 | 7.809 | 41.809 | 394 | 608 |
| switch-a2 | inter-pair | 7.809 | 41.809 | 566 | 363 |
| switch-a2 | lo | 7.809 | 41.809 | 1 | 1 |
| switch-a2 | mgmt | 7.809 | 41.809 | 354 | 307 |
| switch-b1 | ether1 | 7.809 | 41.809 | 347 | 309 |
| switch-b1 | ether2 | 7.809 | 41.809 | 509 | 252 |
| switch-b1 | ether3 | 7.809 | 41.809 | 566 | 865 |
| switch-b1 | ether4 | 7.809 | 41.809 | 870 | 626 |
| switch-b1 | host1 | 7.809 | 41.809 | 868 | 624 |
| switch-b1 | inter-pair | 7.809 | 41.809 | 564 | 864 |
| switch-b1 | lo | 7.809 | 41.809 | 1 | 1 |
| switch-b1 | mgmt | 7.809 | 41.809 | 346 | 308 |
| switch-b2 | ether1 | 7.810 | 41.810 | 344 | 316 |
| switch-b2 | ether2 | 7.810 | 41.810 | 253 | 507 |
| switch-b2 | ether3 | 7.810 | 41.810 | 363 | 566 |
| switch-b2 | ether4 | 7.810 | 41.810 | 570 | 359 |
| switch-b2 | host1 | 7.810 | 41.810 | 570 | 359 |
| switch-b2 | inter-pair | 7.810 | 41.810 | 363 | 566 |
| switch-b2 | lo | 7.810 | 41.810 | 1 | 1 |
| switch-b2 | mgmt | 7.810 | 41.810 | 346 | 315 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.809 | 44.809 | 23 | 22 |
| switch-a1 | ether2 | 41.809 | 44.809 | 66 | 8 |
| switch-a1 | ether3 | 41.809 | 44.809 | 119 | 61 |
| switch-a1 | ether4 | 41.809 | 44.809 | 61 | 119 |
| switch-a1 | host2 | 41.809 | 44.809 | 61 | 119 |
| switch-a1 | inter-pair | 41.809 | 44.809 | 119 | 61 |
| switch-a1 | mgmt | 41.809 | 44.809 | 23 | 22 |
| switch-a2 | ether1 | 41.809 | 44.809 | 23 | 22 |
| switch-a2 | ether2 | 41.809 | 44.809 | 8 | 64 |
| switch-a2 | ether3 | 41.809 | 44.809 | 32 | 32 |
| switch-a2 | ether4 | 41.809 | 44.809 | 32 | 32 |
| switch-a2 | host2 | 41.809 | 44.809 | 32 | 32 |
| switch-a2 | inter-pair | 41.809 | 44.809 | 32 | 32 |
| switch-a2 | mgmt | 41.809 | 44.809 | 23 | 22 |
| switch-b1 | ether1 | 41.809 | 44.809 | 25 | 24 |
| switch-b1 | ether2 | 41.809 | 44.809 | 65 | 7 |
| switch-b1 | ether3 | 41.809 | 44.809 | 61 | 119 |
| switch-b1 | ether4 | 41.809 | 44.809 | 118 | 61 |
| switch-b1 | host1 | 41.809 | 44.809 | 78 | 40 |
| switch-b1 | inter-pair | 41.809 | 44.809 | 40 | 78 |
| switch-b1 | mgmt | 41.809 | 44.809 | 18 | 17 |
| switch-b2 | ether1 | 41.810 | 44.810 | 24 | 24 |
| switch-b2 | ether2 | 41.810 | 44.810 | 6 | 62 |
| switch-b2 | ether3 | 41.810 | 44.810 | 32 | 32 |
| switch-b2 | ether4 | 41.810 | 44.810 | 32 | 32 |
| switch-b2 | host1 | 41.810 | 44.810 | 32 | 32 |
| switch-b2 | inter-pair | 41.810 | 44.810 | 32 | 32 |
| switch-b2 | mgmt | 41.810 | 44.810 | 24 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.00199 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00129 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.190 | 3.810 | 80 | 165 |
| host1 | eth2 | -0.190 | 3.810 | 42 | 50 |
| host2 | eth1 | -0.189 | 3.812 | 156 | 88 |
| host2 | eth2 | -0.189 | 3.812 | 42 | 51 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.810 | 7.811 | 82 | 157 |
| host1 | eth2 | 3.810 | 7.811 | 42 | 42 |
| host2 | eth1 | 3.812 | 7.812 | 157 | 82 |
| host2 | eth2 | 3.812 | 7.812 | 42 | 42 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.811 | 41.820 | 624 | 868 |
| host1 | eth2 | 7.811 | 41.820 | 359 | 570 |
| host2 | eth1 | 7.812 | 41.819 | 951 | 495 |
| host2 | eth2 | 7.812 | 41.819 | 608 | 394 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.820 | 44.821 | 61 | 119 |
| host1 | eth2 | 41.820 | 44.821 | 32 | 31 |
| host2 | eth1 | 41.819 | 44.819 | 119 | 61 |
| host2 | eth2 | 41.819 | 44.819 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 446 frames at one every 100 ms, 23 returned to the sender, 44 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 446 frames at one every 100 ms, 23 returned to the sender, 44 reached the witness host1:bond0 once.

## Timed flood delivery

**Capture completeness · PASS**. Times are seconds from the start of the quiet window.
QEMU port starts report guest receive filter changes. Announcement times are collector receipts. MLAG readings bound when a peer rejoined.

### Reboot switch-a1

- switch-a1 dispatch +8.657 s · carrier kept up.
- QEMU reset +8.995 s.
- switch-a1:eth1 guest port start +16.629 s.
- switch-a1:eth2 guest port start +16.633 s.
- switch-a1:eth3 guest port start +16.635 s.
- switch-a2 peer reboot announcement received +8.739 s.
- switch-a1 · MLAG rejoined between +22.809 s and +23.820 s.
- switch-a2 · MLAG rejoined between +22.809 s and +23.819 s.
- switch-b1 · The watch did not read a non-connected state during the reboot. First connected reading by +8.816 s.
- switch-b2 · The watch did not read a non-connected state during the reboot. First connected reading by +8.819 s.

| Destination | Sent | Returned frames (copies) | Duplicated frames at receiver (extra copies) | Frames with no delivery observed |
| --- | --- | --- | --- | --- |
| 10.110.0.255 | 325 | 23 (23 copies), +8.840 s to +18.927 s | 23 (23 copies), +8.840 s to +18.928 s | 61 |
| 10.110.0.99 | 325 | 23 (23 copies), +8.840 s to +18.927 s | 23 (23 copies), +8.840 s to +18.928 s | 61 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.629132 to 46.8363 s, switch-a2 -0.597165 to 46.8679 s, switch-b1 -0.554407 to 46.9101 s, switch-b2 -0.524686 to 46.9478 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.427 | test | reboot-a-primary started in lab two-pair |
| -0.658 | state | lab state before the test, try 1: pass |
| -0.629 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.597 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.554 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.525 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.523 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.208 | state | check before the steps: pass |
| -0.208 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.208 | state | All four switches run with spanning tree off. pass |
| -0.208 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.208 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.208 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.208 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.208 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.192 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.192 | state | watching host bonds on host1, host2 |
| -0.192 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.191 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.191 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.190 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:79:b2:03 |
| -0.190 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:79:b2:03 |
| -0.190 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.189 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:be:06:03 |
| -0.189 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:be:06:03 |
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
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.572 | quiet window | clean |
| 4.572 | step | Baseline |
| 8.572 | step | Reboot switch-a1 |
| 8.657 | reboot | dispatching the reboot to switch-a1 |
| 8.739 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.739 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.740 | reboot | switch-a1 command returned: accepted |
| 8.741 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.741 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.808 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.809 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.927 | host1-via-secondaries-to-host2 | 19 pings lost at one ping every 100 ms, traffic stopped for 1.872 to 2.08 s, request absent at destination; lost requests seen at host1:eth1 0 of 19, host1:eth2 19 of 19, host2:eth1 0 of 19, host2:eth2 0 of 19, switch-b1:eth2 0 of 19, switch-b2:eth2 19 of 19 |
| 8.936 | host1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination; lost requests seen at host1:eth1 75 of 75, host1:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75, switch-b1:eth2 43 of 75, switch-b2:eth2 0 of 75 |
| 8.939 | host2-to-host1 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.7 to 7.904 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 75, host1:eth2 57 of 75, host2:eth1 18 of 75, host2:eth2 57 of 75, switch-b1:eth2 0 of 75, switch-b2:eth2 57 of 75; lost replies seen at host1:eth1 57 of 75, host1:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75, switch-b1:eth2 26 of 75, switch-b2:eth2 0 of 75 |
| 10.813 | host2 eth1 | eligible yes → no; between 9.812 and 10.870 s |
| 13.813 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:be:06:03 → 00:00:00:00:00:00; between 12.812 and 13.869 s |
| 15.809 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 17.814 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:be:06:03; between 16.813 and 17.869 s |
| 19.007 | host1-to-host2 | 46 pings lost at one ping every 100 ms, traffic stopped for 4.681 to 4.888 s, request absent at destination; lost requests seen at host1:eth1 46 of 46, host1:eth2 0 of 46, host2:eth1 0 of 46, host2:eth2 0 of 46, switch-b1:eth2 46 of 46, switch-b2:eth2 0 of 46 |
| 19.023 | host2-to-host1 | 46 pings lost at one ping every 100 ms, traffic stopped for 4.68 to 4.892 s, request absent at destination; lost requests seen at host1:eth1 0 of 46, host1:eth2 0 of 46, host2:eth1 43 of 46, host2:eth2 3 of 46, switch-b1:eth2 0 of 46, switch-b2:eth2 0 of 46 |
| 19.741 | recovery | full lab state after reboot of switch-a1: fail |
| 21.645 | switch-a1 log | bridge,warning "bridge" peer link down |
| 23.752 | switch-a1 log | interface,info inter-pair link down |
| 23.752 | switch-a1 log | interface,info inter-pair link up |
| 23.758 | switch-a1 log | interface,info host2 link down |
| 23.761 | switch-a1 log | interface,info host2 link up |
| 23.808 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.809 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.815 | host2 eth1 | eligible no → yes; between 22.814 and 23.880 s |
| 26.378 | recovery | full lab state after reboot of switch-a1: pass |
| 42.378 | step | Reboot recovery |
| 45.379 | state | MLAG-state sampling stopped |
| 45.379 | state | host-bond sampling stopped |
| 45.379 | steps | last step ended |
| 46.287 | state | check after the steps: pass |
| 46.287 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.287 | state | All four switches run with spanning tree off. pass |
| 46.287 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 46.287 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 46.287 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 46.287 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.287 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.287 | streams | measurement ended; captures wait for final replies |
| 46.814 | stopped | captures and streams stopped |
| 46.836 | switch-a1 log | script,info networka reboot-a-primary end |
| 46.868 | switch-a2 log | script,info networka reboot-a-primary end |
| 46.910 | switch-b1 log | script,info networka reboot-a-primary end |
| 46.948 | switch-b2 log | script,info networka reboot-a-primary end |
| 46.957 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
