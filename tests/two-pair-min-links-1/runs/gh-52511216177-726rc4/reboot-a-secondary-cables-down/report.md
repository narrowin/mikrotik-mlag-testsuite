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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 117 at one ping every 100 ms | 11.855 to 12.064 s | fail |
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

- Uptime before dispatch was 54 s. The switch reported 8 s at +10.8014 s.
- QEMU reported the switch's reset at +0.309199 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.399487 s.
- The switch started its port behind switch-a2:eth1 at +5.71914 s, and that cable was up at both ends by +5.7715 s.
- The switch started its port behind switch-a2:eth2 at +5.71958 s, and that cable was up at both ends by +5.77232 s.
- The switch started its port behind switch-a2:eth3 at +5.72089 s, and that cable was up at both ends by +5.76198 s.
- Full lab state was pass at +19.5021 s, against a 60 s limit.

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
- switch-a1:eth1 · 196 frames (101 from 52:54:00:4c:83:01, 95 from 52:54:00:d4:4f:01), most in 10 s: 65, from 23.6738 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 196 frames (101 from 52:54:00:4c:83:01, 95 from 52:54:00:d4:4f:01), most in 10 s: 65, from 23.6738 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 236 frames (118 from 52:54:00:3b:14:01, 118 from 52:54:00:6f:53:01), most in 10 s: 56, from 8.1037 s (Baseline), most in 1 s: 12 · pass.
- switch-b2:eth1 · 236 frames (118 from 52:54:00:3b:14:01, 118 from 52:54:00:6f:53:01), most in 10 s: 56, from 8.10369 s (Baseline), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00023 s.
- switch-a2 · 42 samples, 2 unreachable, longest interval 6 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00082 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.00079 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.768 s; first unreachable sample: switch-a2 at 8.768 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 26.292 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-a1 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.232 | 3.768 | 113 | 89 |
| switch-a1 | ether2 | -0.232 | 3.768 | 92 | 16 |
| switch-a1 | ether3 | -0.232 | 3.768 | 158 | 81 |
| switch-a1 | ether4 | -0.232 | 3.768 | 86 | 152 |
| switch-a1 | host2 | -0.232 | 3.768 | 86 | 152 |
| switch-a1 | inter-pair | -0.232 | 3.768 | 158 | 81 |
| switch-a1 | lo | -0.232 | 3.768 | 1 | 1 |
| switch-a1 | mgmt | -0.232 | 3.768 | 115 | 91 |
| switch-a2 | ether1 | -0.232 | 3.768 | 159 | 120 |
| switch-a2 | ether2 | -0.232 | 3.768 | 16 | 92 |
| switch-a2 | ether3 | -0.232 | 3.768 | 46 | 42 |
| switch-a2 | ether4 | -0.232 | 3.768 | 47 | 42 |
| switch-a2 | host2 | -0.232 | 3.768 | 47 | 42 |
| switch-a2 | inter-pair | -0.232 | 3.768 | 46 | 42 |
| switch-a2 | lo | -0.232 | 3.768 | 1 | 1 |
| switch-a2 | mgmt | -0.232 | 3.768 | 161 | 122 |
| switch-b1 | ether1 | -0.231 | 3.769 | 157 | 114 |
| switch-b1 | ether2 | -0.231 | 3.769 | 92 | 15 |
| switch-b1 | ether3 | -0.231 | 3.769 | 81 | 158 |
| switch-b1 | ether4 | -0.231 | 3.769 | 157 | 80 |
| switch-b1 | host1 | -0.231 | 3.769 | 157 | 80 |
| switch-b1 | inter-pair | -0.231 | 3.769 | 81 | 158 |
| switch-b1 | mgmt | -0.231 | 3.769 | 157 | 114 |
| switch-b2 | ether1 | -0.231 | 3.769 | 160 | 116 |
| switch-b2 | ether2 | -0.231 | 3.769 | 15 | 92 |
| switch-b2 | ether3 | -0.231 | 3.769 | 42 | 46 |
| switch-b2 | ether4 | -0.231 | 3.769 | 45 | 41 |
| switch-b2 | host1 | -0.231 | 3.769 | 45 | 41 |
| switch-b2 | inter-pair | -0.231 | 3.769 | 42 | 46 |
| switch-b2 | mgmt | -0.231 | 3.769 | 160 | 116 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.768 | 7.768 | 35 | 26 |
| switch-a1 | ether2 | 3.768 | 7.768 | 91 | 13 |
| switch-a1 | ether3 | 3.768 | 7.768 | 160 | 84 |
| switch-a1 | ether4 | 3.768 | 7.768 | 83 | 157 |
| switch-a1 | host2 | 3.768 | 7.768 | 83 | 157 |
| switch-a1 | inter-pair | 3.768 | 7.768 | 160 | 84 |
| switch-a1 | mgmt | 3.768 | 7.768 | 34 | 25 |
| switch-a2 | ether1 | 3.768 | 7.768 | 37 | 30 |
| switch-a2 | ether2 | 3.768 | 7.768 | 13 | 91 |
| switch-a2 | ether3 | 3.768 | 7.768 | 41 | 45 |
| switch-a2 | ether4 | 3.768 | 7.768 | 44 | 42 |
| switch-a2 | host2 | 3.768 | 7.768 | 44 | 42 |
| switch-a2 | inter-pair | 3.768 | 7.768 | 41 | 45 |
| switch-a2 | mgmt | 3.768 | 7.768 | 36 | 28 |
| switch-b1 | ether1 | 3.769 | 7.769 | 39 | 33 |
| switch-b1 | ether2 | 3.769 | 7.769 | 90 | 12 |
| switch-b1 | ether3 | 3.769 | 7.769 | 84 | 160 |
| switch-b1 | ether4 | 3.769 | 7.769 | 161 | 81 |
| switch-b1 | host1 | 3.769 | 7.769 | 161 | 81 |
| switch-b1 | inter-pair | 3.769 | 7.769 | 84 | 160 |
| switch-b1 | lo | 3.769 | 7.769 | 1 | 1 |
| switch-b1 | mgmt | 3.769 | 7.769 | 41 | 33 |
| switch-b2 | ether1 | 3.769 | 7.769 | 38 | 29 |
| switch-b2 | ether2 | 3.769 | 7.769 | 12 | 90 |
| switch-b2 | ether3 | 3.769 | 7.769 | 45 | 41 |
| switch-b2 | ether4 | 3.769 | 7.769 | 46 | 42 |
| switch-b2 | host1 | 3.769 | 7.769 | 46 | 42 |
| switch-b2 | inter-pair | 3.769 | 7.769 | 45 | 41 |
| switch-b2 | lo | 3.769 | 7.769 | 1 | 1 |
| switch-b2 | mgmt | 3.769 | 7.769 | 39 | 30 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.768 | 43.768 | 372 | 321 |
| switch-a1 | ether2 | 7.768 | 43.768 | 666 | 85 |
| switch-a1 | ether3 | 7.768 | 43.768 | 1476 | 784 |
| switch-a1 | ether4 | 7.768 | 43.768 | 789 | 1472 |
| switch-a1 | bridge | 7.768 | 43.768 | 4 | 0 |
| switch-a1 | host2 | 7.768 | 43.768 | 789 | 1472 |
| switch-a1 | inter-pair | 7.768 | 43.768 | 1476 | 784 |
| switch-a1 | lo | 7.768 | 43.768 | 1 | 1 |
| switch-a1 | mgmt | 7.768 | 43.768 | 374 | 320 |
| switch-a2 | ether1 | 7.768 | 43.768 | 409 | 318 |
| switch-a2 | ether2 | 7.768 | 43.768 | 71 | 529 |
| switch-a2 | ether3 | 7.768 | 43.768 | 191 | 315 |
| switch-a2 | ether4 | 7.768 | 43.768 | 217 | 189 |
| switch-a2 | bridge | 7.768 | 43.768 | 8 | 0 |
| switch-a2 | host2 | 7.768 | 43.768 | 217 | 189 |
| switch-a2 | inter-pair | 7.768 | 43.768 | 191 | 315 |
| switch-a2 | lo | 7.768 | 43.768 | 1 | 1 |
| switch-a2 | mgmt | 7.768 | 43.768 | 381 | 295 |
| switch-b1 | ether1 | 7.769 | 43.769 | 367 | 317 |
| switch-b1 | ether2 | 7.769 | 43.769 | 792 | 153 |
| switch-b1 | ether3 | 7.769 | 43.769 | 784 | 1476 |
| switch-b1 | ether4 | 7.769 | 43.769 | 1479 | 730 |
| switch-b1 | host1 | 7.769 | 43.769 | 1479 | 730 |
| switch-b1 | inter-pair | 7.769 | 43.769 | 784 | 1476 |
| switch-b1 | lo | 7.769 | 43.769 | 1 | 1 |
| switch-b1 | mgmt | 7.769 | 43.769 | 368 | 317 |
| switch-b2 | ether1 | 7.769 | 43.769 | 366 | 321 |
| switch-b2 | ether2 | 7.769 | 43.769 | 153 | 792 |
| switch-b2 | ether3 | 7.769 | 43.769 | 332 | 213 |
| switch-b2 | ether4 | 7.769 | 43.769 | 225 | 382 |
| switch-b2 | host1 | 7.769 | 43.769 | 225 | 382 |
| switch-b2 | inter-pair | 7.769 | 43.769 | 332 | 213 |
| switch-b2 | lo | 7.769 | 43.769 | 1 | 1 |
| switch-b2 | mgmt | 7.769 | 43.769 | 368 | 320 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.768 | 46.768 | 28 | 17 |
| switch-a1 | ether2 | 43.768 | 46.768 | 64 | 11 |
| switch-a1 | ether3 | 43.768 | 46.768 | 119 | 61 |
| switch-a1 | ether4 | 43.768 | 46.768 | 61 | 119 |
| switch-a1 | host2 | 43.768 | 46.768 | 61 | 119 |
| switch-a1 | inter-pair | 43.768 | 46.768 | 119 | 61 |
| switch-a1 | mgmt | 43.768 | 46.768 | 28 | 17 |
| switch-a2 | ether1 | 43.768 | 46.768 | 21 | 20 |
| switch-a2 | ether2 | 43.768 | 46.768 | 13 | 66 |
| switch-a2 | ether3 | 43.768 | 46.768 | 36 | 31 |
| switch-a2 | ether4 | 43.768 | 46.768 | 36 | 31 |
| switch-a2 | host2 | 43.768 | 46.768 | 36 | 31 |
| switch-a2 | inter-pair | 43.768 | 46.768 | 36 | 31 |
| switch-a2 | lo | 43.768 | 46.768 | 1 | 1 |
| switch-a2 | mgmt | 43.768 | 46.768 | 23 | 22 |
| switch-b1 | ether1 | 43.769 | 46.769 | 26 | 20 |
| switch-b1 | ether2 | 43.769 | 46.769 | 64 | 10 |
| switch-b1 | ether3 | 43.769 | 46.769 | 61 | 119 |
| switch-b1 | ether4 | 43.769 | 46.769 | 119 | 61 |
| switch-b1 | host1 | 43.769 | 46.769 | 119 | 61 |
| switch-b1 | inter-pair | 43.769 | 46.769 | 61 | 119 |
| switch-b1 | mgmt | 43.769 | 46.769 | 28 | 20 |
| switch-b2 | ether1 | 43.769 | 46.769 | 26 | 19 |
| switch-b2 | ether2 | 43.769 | 46.769 | 10 | 64 |
| switch-b2 | ether3 | 43.769 | 46.769 | 31 | 35 |
| switch-b2 | ether4 | 43.769 | 46.769 | 35 | 31 |
| switch-b2 | host1 | 43.769 | 46.769 | 35 | 31 |
| switch-b2 | inter-pair | 43.769 | 46.769 | 31 | 35 |
| switch-b2 | mgmt | 43.769 | 46.769 | 26 | 19 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00128 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00052 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.230 | 3.770 | 78 | 156 |
| host1 | eth2 | -0.230 | 3.770 | 40 | 44 |
| host2 | eth1 | -0.230 | 3.771 | 151 | 84 |
| host2 | eth2 | -0.230 | 3.771 | 40 | 46 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.770 | 7.771 | 83 | 165 |
| host1 | eth2 | 3.770 | 7.771 | 43 | 47 |
| host2 | eth1 | 3.771 | 7.771 | 161 | 85 |
| host2 | eth2 | 3.771 | 7.771 | 43 | 45 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.771 | 43.777 | 730 | 1479 |
| host1 | eth2 | 7.771 | 43.777 | 381 | 224 |
| host2 | eth1 | 7.771 | 43.775 | 1472 | 789 |
| host2 | eth2 | 7.771 | 43.775 | 204 | 239 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.777 | 46.778 | 61 | 119 |
| host1 | eth2 | 43.777 | 46.778 | 32 | 36 |
| host2 | eth1 | 43.775 | 46.776 | 119 | 61 |
| host2 | eth2 | 43.775 | 46.776 | 32 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 463 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 463 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.689908 to 48.6201 s, switch-a2 -0.657726 to 48.6441 s, switch-b1 -0.623033 to 48.6704 s, switch-b2 -0.589373 to 48.695 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.483 | test | reboot-a-secondary-cables-down started in lab two-pair-min-links-1 |
| -0.718 | state | lab state before the test, try 1: pass |
| -0.690 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.658 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.623 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.589 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.588 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.246 | state | check before the steps: pass |
| -0.246 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.246 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.246 | state | All four switches run with spanning tree off. pass |
| -0.246 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.246 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.246 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.246 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.246 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.232 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.232 | state | watching host bonds on host1, host2 |
| -0.232 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.232 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.231 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.231 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.230 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:6f:53:03 |
| -0.230 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:6f:53:03 |
| -0.230 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:4f:03 |
| -0.230 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:4f:03 |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host1:via-secondaries |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch-a1:eth1 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.062 | capture | started at switch-b2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.000 | flood check | started from host2:bond0 to 10.110.0.99 |
| 4.523 | quiet window | clean |
| 4.523 | step | Baseline |
| 8.523 | step | Reboot switch-a2 with its cables down |
| 8.641 | reboot | dispatching the reboot to switch-a2 |
| 8.676 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.676 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.677 | reboot | switch-a2 command returned: accepted |
| 8.677 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.677 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.768 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.768 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.837 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 8.950 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.018 | switch-b2 log | interface,info inter-pair link down |
| 9.037 | cable | switch-a2:eth3 set down |
| 9.038 | cable | switch-a2:eth2 set down |
| 9.038 | cable | switch-a2:eth2 down at both ends |
| 9.039 | cable | switch-a2:eth1 set down |
| 9.039 | cable | switch-a2:eth1 down at both ends |
| 9.041 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 4 ms |
| 9.140 | switch-b2 log | interface,info ether3 link down |
| 9.664 | switch-a1 log | interface,info ether2 link down |
| 9.771 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.771 and 9.838 s |
| 14.360 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 14.361 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 14.362 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 14.400 | cable | switch-a2:eth3 set up |
| 14.403 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 3 ms |
| 14.408 | switch-b2 log | interface,info inter-pair link up |
| 14.413 | cable | switch-a2:eth1 set up |
| 14.413 | cable | switch-a2:eth1 up at both ends |
| 14.413 | cable | switch-a2:eth2 set up |
| 14.413 | cable | switch-a2:eth2 up at both ends |
| 14.437 | host1-via-secondaries-to-host2 | 115 pings lost at one ping every 100 ms, traffic stopped for 11.855 to 12.064 s, request absent at destination; lost requests seen at host1:eth1 0 of 115, host1:eth2 115 of 115, host2:eth1 0 of 115, host2:eth2 25 of 115, switch-b1:eth2 0 of 115, switch-b2:eth2 114 of 115 |
| 14.663 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.772 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:d4:4f:03 → 00:00:00:00:00:00; between 13.771 and 14.822 s |
| 15.133 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.768 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 20.358 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.312 | recovery | full lab state after reboot of switch-a2: fail |
| 23.679 | switch-a2 log | interface,info inter-pair link up |
| 23.685 | switch-a2 log | interface,info host2 link up |
| 23.768 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.768 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.359 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.359 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.773 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:d4:4f:03; between 23.772 and 24.820 s |
| 26.773 | host2 eth2 | eligible no → yes; between 25.772 and 26.839 s |
| 28.143 | recovery | full lab state after reboot of switch-a2: pass |
| 44.144 | step | Reboot recovery |
| 47.144 | state | MLAG-state sampling stopped |
| 47.144 | state | host-bond sampling stopped |
| 47.145 | steps | last step ended |
| 48.078 | state | check after the steps: pass |
| 48.078 | state | All four switches run RouterOS 7.26rc4. pass |
| 48.078 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.078 | state | All four switches run with spanning tree off. pass |
| 48.078 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.078 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 48.078 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 48.078 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.078 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.078 | streams | measurement ended; captures wait for final replies |
| 48.589 | stopped | captures and streams stopped |
| 48.620 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.644 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.670 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.695 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.697 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
