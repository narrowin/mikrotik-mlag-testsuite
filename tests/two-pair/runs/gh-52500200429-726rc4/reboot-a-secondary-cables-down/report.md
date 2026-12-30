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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 99 at one ping every 100 ms | 9.984 to 10.1914 s | fail |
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

- Uptime before dispatch was 61 s. The switch reported 9 s at +12.3077 s.
- QEMU reported the switch's reset at +0.314692 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.396636 s.
- The switch started its port behind switch-a2:eth1 at +7.19393 s, and that cable was up at both ends by +7.26022 s.
- The switch started its port behind switch-a2:eth2 at +7.19449 s, and that cable was up at both ends by +7.26243 s.
- The switch started its port behind switch-a2:eth3 at +7.20249 s, and that cable was up at both ends by +7.25507 s.
- Full lab state was pass at +19.6988 s, against a 60 s limit.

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
- switch-a1:eth1 · 194 frames (99 from 52:54:00:5e:4f:01, 95 from 52:54:00:b9:5c:01), most in 10 s: 68, from 23.7686 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 194 frames (99 from 52:54:00:5e:4f:01, 95 from 52:54:00:b9:5c:01), most in 10 s: 68, from 23.7686 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 228 frames (114 from 52:54:00:2d:df:01, 114 from 52:54:00:84:bc:01), most in 10 s: 53, from 6.14789 s (Baseline), most in 1 s: 12 · pass.
- switch-b2:eth1 · 228 frames (114 from 52:54:00:2d:df:01, 114 from 52:54:00:84:bc:01), most in 10 s: 53, from 6.1479 s (Baseline), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 48 samples, 0 unreachable, longest interval 1.00093 s.
- switch-a2 · 41 samples, 2 unreachable, longest interval 5.99991 s.
- switch-b1 · 48 samples, 0 unreachable, longest interval 1.00018 s.
- switch-b2 · 48 samples, 0 unreachable, longest interval 1.0012 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.761 s; first unreachable sample: switch-a2 at 9.762 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 26.110 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-b1 connected, switch-a2 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.239 | 3.761 | 141 | 102 |
| switch-a1 | ether2 | -0.239 | 3.761 | 86 | 25 |
| switch-a1 | ether3 | -0.239 | 3.761 | 123 | 72 |
| switch-a1 | ether4 | -0.239 | 3.761 | 73 | 121 |
| switch-a1 | host2 | -0.239 | 3.761 | 93 | 162 |
| switch-a1 | inter-pair | -0.239 | 3.761 | 164 | 94 |
| switch-a1 | lo | -0.239 | 3.761 | 1 | 1 |
| switch-a1 | mgmt | -0.239 | 3.761 | 149 | 106 |
| switch-a2 | ether1 | -0.238 | 3.762 | 132 | 101 |
| switch-a2 | ether2 | -0.238 | 3.762 | 25 | 103 |
| switch-a2 | ether3 | -0.238 | 3.762 | 53 | 48 |
| switch-a2 | ether4 | -0.238 | 3.762 | 52 | 45 |
| switch-a2 | host2 | -0.238 | 3.762 | 52 | 45 |
| switch-a2 | inter-pair | -0.238 | 3.762 | 53 | 48 |
| switch-a2 | lo | -0.238 | 3.762 | 1 | 1 |
| switch-a2 | mgmt | -0.238 | 3.762 | 135 | 101 |
| switch-b1 | ether1 | -0.238 | 3.762 | 131 | 102 |
| switch-b1 | ether2 | -0.238 | 3.762 | 81 | 25 |
| switch-b1 | ether3 | -0.238 | 3.762 | 71 | 120 |
| switch-b1 | ether4 | -0.238 | 3.762 | 124 | 63 |
| switch-b1 | host1 | -0.238 | 3.762 | 165 | 84 |
| switch-b1 | inter-pair | -0.238 | 3.762 | 93 | 161 |
| switch-b1 | lo | -0.238 | 3.762 | 1 | 1 |
| switch-b1 | mgmt | -0.238 | 3.762 | 141 | 109 |
| switch-b2 | ether1 | -0.237 | 3.763 | 154 | 116 |
| switch-b2 | ether2 | -0.237 | 3.763 | 27 | 104 |
| switch-b2 | ether3 | -0.237 | 3.763 | 49 | 54 |
| switch-b2 | ether4 | -0.237 | 3.763 | 54 | 47 |
| switch-b2 | host1 | -0.237 | 3.763 | 54 | 47 |
| switch-b2 | inter-pair | -0.237 | 3.763 | 49 | 54 |
| switch-b2 | lo | -0.237 | 3.763 | 1 | 1 |
| switch-b2 | mgmt | -0.237 | 3.763 | 156 | 116 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.761 | 7.761 | 30 | 28 |
| switch-a1 | ether2 | 3.761 | 7.761 | 91 | 10 |
| switch-a1 | ether3 | 3.761 | 7.761 | 161 | 85 |
| switch-a1 | ether4 | 3.761 | 7.761 | 83 | 161 |
| switch-a1 | host2 | 3.761 | 7.761 | 63 | 120 |
| switch-a1 | inter-pair | 3.761 | 7.761 | 120 | 63 |
| switch-a1 | mgmt | 3.761 | 7.761 | 24 | 21 |
| switch-a2 | ether1 | 3.762 | 7.762 | 33 | 30 |
| switch-a2 | ether2 | 3.762 | 7.762 | 10 | 89 |
| switch-a2 | ether3 | 3.762 | 7.762 | 42 | 42 |
| switch-a2 | ether4 | 3.762 | 7.762 | 42 | 42 |
| switch-a2 | host2 | 3.762 | 7.762 | 42 | 42 |
| switch-a2 | inter-pair | 3.762 | 7.762 | 42 | 42 |
| switch-a2 | mgmt | 3.762 | 7.762 | 32 | 30 |
| switch-b1 | ether1 | 3.762 | 7.762 | 34 | 34 |
| switch-b1 | ether2 | 3.762 | 7.762 | 111 | 12 |
| switch-b1 | ether3 | 3.762 | 7.762 | 104 | 198 |
| switch-b1 | ether4 | 3.762 | 7.762 | 198 | 103 |
| switch-b1 | host1 | 3.762 | 7.762 | 157 | 82 |
| switch-b1 | inter-pair | 3.762 | 7.762 | 82 | 157 |
| switch-b1 | mgmt | 3.762 | 7.762 | 26 | 26 |
| switch-b2 | ether1 | 3.763 | 7.763 | 25 | 23 |
| switch-b2 | ether2 | 3.763 | 7.763 | 8 | 69 |
| switch-b2 | ether3 | 3.763 | 7.763 | 32 | 32 |
| switch-b2 | ether4 | 3.763 | 7.763 | 32 | 32 |
| switch-b2 | host1 | 3.763 | 7.763 | 32 | 32 |
| switch-b2 | inter-pair | 3.763 | 7.763 | 32 | 32 |
| switch-b2 | mgmt | 3.763 | 7.763 | 25 | 23 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.761 | 43.761 | 343 | 287 |
| switch-a1 | ether2 | 7.761 | 43.761 | 627 | 79 |
| switch-a1 | ether3 | 7.761 | 43.761 | 1490 | 800 |
| switch-a1 | ether4 | 7.761 | 43.761 | 804 | 1488 |
| switch-a1 | bridge | 7.761 | 43.761 | 4 | 0 |
| switch-a1 | host2 | 7.761 | 43.761 | 804 | 1488 |
| switch-a1 | inter-pair | 7.761 | 43.761 | 1490 | 800 |
| switch-a1 | lo | 7.761 | 43.761 | 1 | 1 |
| switch-a1 | mgmt | 7.761 | 43.761 | 344 | 286 |
| switch-a2 | ether1 | 7.762 | 43.762 | 362 | 304 |
| switch-a2 | ether2 | 7.762 | 43.762 | 77 | 531 |
| switch-a2 | ether3 | 7.762 | 43.762 | 205 | 306 |
| switch-a2 | ether4 | 7.762 | 43.762 | 227 | 197 |
| switch-a2 | bridge | 7.762 | 43.762 | 9 | 0 |
| switch-a2 | host2 | 7.762 | 43.762 | 227 | 197 |
| switch-a2 | inter-pair | 7.762 | 43.762 | 205 | 306 |
| switch-a2 | lo | 7.762 | 43.762 | 2 | 2 |
| switch-a2 | mgmt | 7.762 | 43.762 | 337 | 282 |
| switch-b1 | ether1 | 7.762 | 43.762 | 339 | 302 |
| switch-b1 | ether2 | 7.762 | 43.762 | 788 | 168 |
| switch-b1 | ether3 | 7.762 | 43.762 | 800 | 1491 |
| switch-b1 | ether4 | 7.762 | 43.762 | 1495 | 730 |
| switch-b1 | host1 | 7.762 | 43.762 | 1495 | 730 |
| switch-b1 | inter-pair | 7.762 | 43.762 | 800 | 1491 |
| switch-b1 | lo | 7.762 | 43.762 | 1 | 1 |
| switch-b1 | mgmt | 7.762 | 43.762 | 341 | 302 |
| switch-b2 | ether1 | 7.763 | 43.763 | 345 | 303 |
| switch-b2 | ether2 | 7.763 | 43.763 | 170 | 808 |
| switch-b2 | ether3 | 7.763 | 43.763 | 328 | 227 |
| switch-b2 | ether4 | 7.763 | 43.763 | 238 | 392 |
| switch-b2 | host1 | 7.763 | 43.763 | 238 | 392 |
| switch-b2 | inter-pair | 7.763 | 43.763 | 328 | 227 |
| switch-b2 | lo | 7.763 | 43.763 | 1 | 1 |
| switch-b2 | mgmt | 7.763 | 43.763 | 347 | 302 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 43.761 | 46.761 | 23 | 21 |
| switch-a1 | ether2 | 43.761 | 46.761 | 66 | 8 |
| switch-a1 | ether3 | 43.761 | 46.761 | 118 | 61 |
| switch-a1 | ether4 | 43.761 | 46.761 | 61 | 119 |
| switch-a1 | host2 | 43.761 | 46.761 | 61 | 119 |
| switch-a1 | inter-pair | 43.761 | 46.761 | 118 | 61 |
| switch-a1 | mgmt | 43.761 | 46.761 | 23 | 21 |
| switch-a2 | ether1 | 43.762 | 46.762 | 25 | 18 |
| switch-a2 | ether2 | 43.762 | 46.762 | 8 | 66 |
| switch-a2 | ether3 | 43.762 | 46.762 | 32 | 31 |
| switch-a2 | ether4 | 43.762 | 46.762 | 32 | 32 |
| switch-a2 | host2 | 43.762 | 46.762 | 32 | 32 |
| switch-a2 | inter-pair | 43.762 | 46.762 | 32 | 31 |
| switch-a2 | mgmt | 43.762 | 46.762 | 25 | 18 |
| switch-b1 | ether1 | 43.762 | 46.762 | 21 | 19 |
| switch-b1 | ether2 | 43.762 | 46.762 | 66 | 12 |
| switch-b1 | ether3 | 43.762 | 46.762 | 61 | 117 |
| switch-b1 | ether4 | 43.762 | 46.762 | 118 | 61 |
| switch-b1 | host1 | 43.762 | 46.762 | 118 | 61 |
| switch-b1 | inter-pair | 43.762 | 46.762 | 61 | 117 |
| switch-b1 | mgmt | 43.762 | 46.762 | 21 | 19 |
| switch-b2 | ether1 | 43.763 | 46.763 | 19 | 16 |
| switch-b2 | ether2 | 43.763 | 46.763 | 6 | 46 |
| switch-b2 | ether3 | 43.763 | 46.763 | 21 | 21 |
| switch-b2 | ether4 | 43.763 | 46.763 | 22 | 22 |
| switch-b2 | host1 | 43.763 | 46.763 | 35 | 32 |
| switch-b2 | inter-pair | 43.763 | 46.763 | 31 | 36 |
| switch-b2 | mgmt | 43.763 | 46.763 | 27 | 24 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00097 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.0013 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.236 | 3.764 | 78 | 154 |
| host1 | eth2 | -0.236 | 3.764 | 41 | 45 |
| host2 | eth1 | -0.237 | 3.765 | 152 | 82 |
| host2 | eth2 | -0.237 | 3.765 | 41 | 43 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.764 | 7.765 | 84 | 161 |
| host1 | eth2 | 3.764 | 7.765 | 43 | 43 |
| host2 | eth1 | 3.765 | 7.766 | 161 | 84 |
| host2 | eth2 | 3.765 | 7.766 | 43 | 43 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.765 | 43.771 | 729 | 1494 |
| host1 | eth2 | 7.765 | 43.771 | 382 | 228 |
| host2 | eth1 | 7.766 | 43.773 | 1488 | 804 |
| host2 | eth2 | 7.766 | 43.773 | 207 | 239 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 43.771 | 46.772 | 61 | 119 |
| host1 | eth2 | 43.771 | 46.772 | 32 | 35 |
| host2 | eth1 | 43.773 | 46.774 | 119 | 60 |
| host2 | eth2 | 43.773 | 46.774 | 32 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 465 frames at one every 100 ms, 1 returned to the sender, 45 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 465 frames at one every 100 ms, 1 returned to the sender, 45 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.618723 to 48.8298 s, switch-a2 -0.572403 to 48.8655 s, switch-b1 -0.544904 to 48.9089 s, switch-b2 -0.510149 to 48.9404 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.306 | test | reboot-a-secondary-cables-down started in lab two-pair |
| -0.654 | state | lab state before the test, try 1: pass |
| -0.619 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.572 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.545 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.510 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.500 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.255 | state | check before the steps: pass |
| -0.255 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.255 | state | All four switches run with spanning tree off. pass |
| -0.255 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.255 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.255 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.239 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.239 | state | watching host bonds on host1, host2 |
| -0.239 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.238 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.238 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.237 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.237 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b9:5c:03 |
| -0.237 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b9:5c:03 |
| -0.236 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:2d:df:03 |
| -0.236 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:2d:df:03 |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host1:via-secondaries |
| -0.065 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch-a1:eth1 |
| -0.064 | capture | started at switch-a2:eth1 |
| -0.064 | capture | started at switch-b1:eth1 |
| -0.064 | capture | started at switch-b1:eth2 |
| -0.064 | capture | started at switch-b2:eth1 |
| -0.064 | capture | started at switch-b2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.593 | quiet window | clean |
| 4.593 | step | Baseline |
| 8.593 | step | Reboot switch-a2 with its cables down |
| 8.726 | reboot | dispatching the reboot to switch-a2 |
| 8.761 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.762 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.763 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.763 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.765 | reboot | switch-a2 command returned: accepted |
| 8.767 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.767 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.938 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 9.041 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.114 | cable | switch-a2:eth2 set down |
| 9.114 | cable | switch-a2:eth2 down at both ends |
| 9.119 | cable | switch-a2:eth3 set down |
| 9.123 | cable | switch-a2:eth1 set down |
| 9.123 | cable | switch-a2:eth1 down at both ends |
| 9.123 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 4 ms |
| 9.144 | switch-b2 log | interface,info inter-pair link down |
| 9.600 | switch-a1 log | interface,info ether2 link down |
| 9.651 | switch-b2 log | interface,info ether3 link down |
| 9.762 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 9.766 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.765 and 9.816 s |
| 15.920 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 15.921 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 15.929 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 15.976 | cable | switch-a2:eth3 set up |
| 15.981 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 5 ms |
| 15.987 | cable | switch-a2:eth1 set up |
| 15.987 | cable | switch-a2:eth1 up at both ends |
| 15.989 | cable | switch-a2:eth2 set up |
| 15.989 | cable | switch-a2:eth2 up at both ends |
| 16.074 | switch-b2 log | interface,info inter-pair link up |
| 16.126 | host1-via-secondaries-to-host2 | 97 pings lost at one ping every 100 ms, traffic stopped for 9.984 to 10.191 s, request absent at destination; lost requests seen at host1:eth1 0 of 97, host1:eth2 97 of 97, host2:eth1 0 of 97, host2:eth2 22 of 97, switch-b1:eth2 0 of 97, switch-b2:eth2 97 of 97 |
| 16.598 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.658 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.762 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.767 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:b9:5c:03 → 00:00:00:00:00:00; between 15.766 and 16.832 s |
| 21.918 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.274 | recovery | full lab state after reboot of switch-a2: fail |
| 23.769 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:b9:5c:03; between 22.768 and 23.824 s |
| 23.779 | switch-a2 log | interface,info inter-pair link up |
| 23.786 | switch-a2 log | interface,info host2 link up |
| 23.920 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.920 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.761 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.762 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.770 | host2 eth2 | aggregator 2 → 1; between 23.769 and 24.824 s |
| 26.770 | host2 eth2 | eligible no → yes; between 25.770 and 26.817 s |
| 28.425 | recovery | full lab state after reboot of switch-a2: pass |
| 44.425 | step | Reboot recovery |
| 47.426 | state | MLAG-state sampling stopped |
| 47.426 | state | host-bond sampling stopped |
| 47.427 | steps | last step ended |
| 48.282 | state | check after the steps: pass |
| 48.282 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.282 | state | All four switches run with spanning tree off. pass |
| 48.282 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.282 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.282 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.282 | streams | measurement ended; captures wait for final replies |
| 48.796 | stopped | captures and streams stopped |
| 48.830 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.865 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.909 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 48.940 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 48.942 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
