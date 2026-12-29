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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 92 at one ping every 100 ms | 9.257 to 9.46401 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 10 s at +13.9943 s.
- QEMU reported the switch's reset at +0.283347 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.363256 s.
- The switch started its port behind switch-a2:eth1 at +8.92314 s, and that cable was up at both ends by +8.95208 s.
- The switch started its port behind switch-a2:eth2 at +8.92564 s, and that cable was up at both ends by +8.95922 s.
- The switch started its port behind switch-a2:eth3 at +8.92707 s, and that cable was up at both ends by +8.95598 s.
- Full lab state was pass at +22.6928 s, against a 60 s limit.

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
- switch-a1:eth1 · 206 frames (101 from 52:54:00:13:30:01, 105 from 52:54:00:ea:a0:01), most in 10 s: 70, from 24.3904 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 206 frames (101 from 52:54:00:13:30:01, 105 from 52:54:00:ea:a0:01), most in 10 s: 70, from 24.3903 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 244 frames (122 from 52:54:00:8f:89:01, 122 from 52:54:00:a6:a5:01), most in 10 s: 52, from 4.40414 s (Baseline), most in 1 s: 10 · pass.
- switch-b2:eth1 · 244 frames (122 from 52:54:00:8f:89:01, 122 from 52:54:00:a6:a5:01), most in 10 s: 52, from 4.40413 s (Baseline), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 51 samples, 0 unreachable, longest interval 1.00104 s.
- switch-a2 · 44 samples, 2 unreachable, longest interval 6 s.
- switch-b1 · 51 samples, 0 unreachable, longest interval 1.00009 s.
- switch-b2 · 51 samples, 0 unreachable, longest interval 1.00063 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.777 s; first unreachable sample: switch-a2 at 8.775 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 26.831 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a2 connected, switch-b1 connected, switch-a1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.224 | 3.776 | 177 | 130 |
| switch-a1 | ether2 | -0.224 | 3.776 | 98 | 22 |
| switch-a1 | ether3 | -0.224 | 3.776 | 164 | 86 |
| switch-a1 | ether4 | -0.224 | 3.776 | 90 | 155 |
| switch-a1 | host2 | -0.224 | 3.776 | 90 | 155 |
| switch-a1 | inter-pair | -0.224 | 3.776 | 164 | 86 |
| switch-a1 | lo | -0.224 | 3.776 | 1 | 1 |
| switch-a1 | mgmt | -0.224 | 3.776 | 180 | 130 |
| switch-a2 | ether1 | -0.225 | 3.775 | 176 | 136 |
| switch-a2 | ether2 | -0.225 | 3.775 | 24 | 100 |
| switch-a2 | ether3 | -0.225 | 3.775 | 48 | 51 |
| switch-a2 | ether4 | -0.225 | 3.775 | 52 | 44 |
| switch-a2 | host2 | -0.225 | 3.775 | 52 | 44 |
| switch-a2 | inter-pair | -0.225 | 3.775 | 48 | 51 |
| switch-a2 | lo | -0.225 | 3.775 | 1 | 1 |
| switch-a2 | mgmt | -0.225 | 3.775 | 178 | 136 |
| switch-b1 | ether1 | -0.224 | 3.776 | 179 | 136 |
| switch-b1 | ether2 | -0.224 | 3.776 | 107 | 27 |
| switch-b1 | ether3 | -0.224 | 3.776 | 89 | 167 |
| switch-b1 | ether4 | -0.224 | 3.776 | 167 | 86 |
| switch-b1 | host1 | -0.224 | 3.776 | 167 | 86 |
| switch-b1 | inter-pair | -0.224 | 3.776 | 89 | 167 |
| switch-b1 | lo | -0.224 | 3.776 | 1 | 1 |
| switch-b1 | mgmt | -0.224 | 3.776 | 181 | 134 |
| switch-b2 | ether1 | -0.224 | 3.776 | 191 | 139 |
| switch-b2 | ether2 | -0.224 | 3.776 | 25 | 105 |
| switch-b2 | ether3 | -0.224 | 3.776 | 51 | 48 |
| switch-b2 | ether4 | -0.224 | 3.776 | 53 | 45 |
| switch-b2 | host1 | -0.224 | 3.776 | 53 | 45 |
| switch-b2 | inter-pair | -0.224 | 3.776 | 51 | 48 |
| switch-b2 | lo | -0.224 | 3.776 | 1 | 1 |
| switch-b2 | mgmt | -0.224 | 3.776 | 194 | 138 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.776 | 7.776 | 36 | 26 |
| switch-a1 | ether2 | 3.776 | 7.776 | 88 | 10 |
| switch-a1 | ether3 | 3.776 | 7.776 | 156 | 81 |
| switch-a1 | ether4 | 3.776 | 7.776 | 81 | 157 |
| switch-a1 | host2 | 3.776 | 7.776 | 81 | 157 |
| switch-a1 | inter-pair | 3.776 | 7.776 | 156 | 81 |
| switch-a1 | mgmt | 3.776 | 7.776 | 35 | 26 |
| switch-a2 | ether1 | 3.775 | 7.775 | 37 | 29 |
| switch-a2 | ether2 | 3.775 | 7.775 | 10 | 88 |
| switch-a2 | ether3 | 3.775 | 7.775 | 41 | 44 |
| switch-a2 | ether4 | 3.775 | 7.775 | 42 | 42 |
| switch-a2 | host2 | 3.775 | 7.775 | 42 | 42 |
| switch-a2 | inter-pair | 3.775 | 7.775 | 41 | 44 |
| switch-a2 | mgmt | 3.775 | 7.775 | 38 | 28 |
| switch-b1 | ether1 | 3.776 | 7.776 | 35 | 26 |
| switch-b1 | ether2 | 3.776 | 7.776 | 88 | 10 |
| switch-b1 | ether3 | 3.776 | 7.776 | 81 | 156 |
| switch-b1 | ether4 | 3.776 | 7.776 | 157 | 81 |
| switch-b1 | host1 | 3.776 | 7.776 | 157 | 81 |
| switch-b1 | inter-pair | 3.776 | 7.776 | 81 | 156 |
| switch-b1 | mgmt | 3.776 | 7.776 | 35 | 26 |
| switch-b2 | ether1 | 3.776 | 7.776 | 38 | 30 |
| switch-b2 | ether2 | 3.776 | 7.776 | 10 | 88 |
| switch-b2 | ether3 | 3.776 | 7.776 | 44 | 41 |
| switch-b2 | ether4 | 3.776 | 7.776 | 41 | 42 |
| switch-b2 | host1 | 3.776 | 7.776 | 41 | 42 |
| switch-b2 | inter-pair | 3.776 | 7.776 | 44 | 41 |
| switch-b2 | mgmt | 3.776 | 7.776 | 37 | 30 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.776 | 46.776 | 388 | 343 |
| switch-a1 | ether2 | 7.776 | 46.776 | 659 | 90 |
| switch-a1 | ether3 | 7.776 | 46.776 | 1626 | 876 |
| switch-a1 | ether4 | 7.776 | 46.776 | 881 | 1623 |
| switch-a1 | bridge | 7.776 | 46.776 | 4 | 0 |
| switch-a1 | host2 | 7.776 | 46.776 | 881 | 1623 |
| switch-a1 | inter-pair | 7.776 | 46.776 | 1626 | 876 |
| switch-a1 | lo | 7.776 | 46.776 | 1 | 1 |
| switch-a1 | mgmt | 7.776 | 46.776 | 392 | 342 |
| switch-a2 | ether1 | 7.775 | 46.775 | 419 | 323 |
| switch-a2 | ether2 | 7.775 | 46.775 | 82 | 561 |
| switch-a2 | ether3 | 7.775 | 46.775 | 220 | 314 |
| switch-a2 | ether4 | 7.775 | 46.775 | 245 | 216 |
| switch-a2 | bridge | 7.775 | 46.775 | 8 | 0 |
| switch-a2 | host2 | 7.775 | 46.775 | 245 | 216 |
| switch-a2 | inter-pair | 7.775 | 46.775 | 220 | 314 |
| switch-a2 | lo | 7.775 | 46.775 | 2 | 2 |
| switch-a2 | mgmt | 7.775 | 46.775 | 393 | 302 |
| switch-b1 | ether1 | 7.776 | 46.776 | 388 | 340 |
| switch-b1 | ether2 | 7.776 | 46.776 | 854 | 191 |
| switch-b1 | ether3 | 7.776 | 46.776 | 876 | 1626 |
| switch-b1 | ether4 | 7.776 | 46.776 | 1629 | 791 |
| switch-b1 | host1 | 7.776 | 46.776 | 1629 | 791 |
| switch-b1 | inter-pair | 7.776 | 46.776 | 876 | 1626 |
| switch-b1 | lo | 7.776 | 46.776 | 1 | 1 |
| switch-b1 | mgmt | 7.776 | 46.776 | 392 | 339 |
| switch-b2 | ether1 | 7.776 | 46.777 | 388 | 346 |
| switch-b2 | ether2 | 7.776 | 46.777 | 191 | 854 |
| switch-b2 | ether3 | 7.776 | 46.777 | 329 | 239 |
| switch-b2 | ether4 | 7.776 | 46.777 | 251 | 413 |
| switch-b2 | host1 | 7.776 | 46.777 | 251 | 413 |
| switch-b2 | inter-pair | 7.776 | 46.777 | 329 | 239 |
| switch-b2 | lo | 7.776 | 46.777 | 1 | 1 |
| switch-b2 | mgmt | 7.776 | 46.777 | 392 | 346 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.776 | 49.776 | 24 | 20 |
| switch-a1 | ether2 | 46.776 | 49.776 | 66 | 8 |
| switch-a1 | ether3 | 46.776 | 49.776 | 118 | 61 |
| switch-a1 | ether4 | 46.776 | 49.776 | 61 | 118 |
| switch-a1 | host2 | 46.776 | 49.776 | 61 | 118 |
| switch-a1 | inter-pair | 46.776 | 49.776 | 118 | 61 |
| switch-a1 | mgmt | 46.776 | 49.776 | 24 | 20 |
| switch-a2 | ether1 | 46.775 | 49.775 | 21 | 20 |
| switch-a2 | ether2 | 46.775 | 49.775 | 6 | 60 |
| switch-a2 | ether3 | 46.775 | 49.775 | 31 | 31 |
| switch-a2 | ether4 | 46.775 | 49.775 | 31 | 30 |
| switch-a2 | host2 | 46.775 | 49.775 | 31 | 30 |
| switch-a2 | inter-pair | 46.775 | 49.775 | 31 | 31 |
| switch-a2 | mgmt | 46.775 | 49.775 | 21 | 20 |
| switch-b1 | ether1 | 46.776 | 49.776 | 26 | 22 |
| switch-b1 | ether2 | 46.776 | 49.776 | 66 | 8 |
| switch-b1 | ether3 | 46.776 | 49.776 | 61 | 118 |
| switch-b1 | ether4 | 46.776 | 49.776 | 119 | 60 |
| switch-b1 | host1 | 46.776 | 49.776 | 119 | 60 |
| switch-b1 | inter-pair | 46.776 | 49.776 | 61 | 118 |
| switch-b1 | mgmt | 46.776 | 49.776 | 24 | 22 |
| switch-b2 | ether1 | 46.777 | 49.776 | 25 | 20 |
| switch-b2 | ether2 | 46.777 | 49.776 | 8 | 66 |
| switch-b2 | ether3 | 46.777 | 49.776 | 31 | 31 |
| switch-b2 | ether4 | 46.777 | 49.776 | 31 | 31 |
| switch-b2 | host1 | 46.777 | 49.776 | 31 | 31 |
| switch-b2 | inter-pair | 46.777 | 49.776 | 31 | 31 |
| switch-b2 | mgmt | 46.777 | 49.776 | 24 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00403 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00314 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.222 | 3.778 | 79 | 156 |
| host1 | eth2 | -0.222 | 3.778 | 41 | 49 |
| host2 | eth1 | -0.223 | 3.780 | 152 | 81 |
| host2 | eth2 | -0.223 | 3.780 | 41 | 49 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.778 | 7.778 | 83 | 161 |
| host1 | eth2 | 3.778 | 7.778 | 43 | 42 |
| host2 | eth1 | 3.780 | 7.781 | 161 | 83 |
| host2 | eth2 | 3.780 | 7.781 | 43 | 43 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.778 | 46.786 | 791 | 1629 |
| host1 | eth2 | 7.778 | 46.786 | 413 | 251 |
| host2 | eth1 | 7.781 | 46.786 | 1623 | 881 |
| host2 | eth2 | 7.781 | 46.786 | 228 | 265 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.786 | 49.786 | 61 | 119 |
| host1 | eth2 | 46.786 | 49.786 | 32 | 31 |
| host2 | eth1 | 46.786 | 49.787 | 119 | 61 |
| host2 | eth2 | 46.786 | 49.787 | 32 | 31 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 492 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 492 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.686762 to 51.6637 s, switch-a2 -0.66169 to 51.6987 s, switch-b1 -0.636757 to 51.7204 s, switch-b2 -0.592434 to 51.7603 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.463 | test | reboot-a-secondary-cables-down started in lab two-pair-min-links-1 |
| -0.716 | state | lab state before the test, try 1: pass |
| -0.687 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.662 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.637 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.592 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.590 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.236 | state | check before the steps: pass |
| -0.236 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.236 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.236 | state | All four switches run with spanning tree off. pass |
| -0.236 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.236 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.236 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.236 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.236 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.225 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.225 | state | watching host bonds on host1, host2 |
| -0.225 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.224 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.224 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.224 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.223 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:13:30:03 |
| -0.223 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:13:30:03 |
| -0.222 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a6:a5:03 |
| -0.222 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a6:a5:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-secondaries |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b1:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.061 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.374 | quiet window | clean |
| 4.374 | step | Baseline |
| 8.375 | step | Reboot switch-a2 with its cables down |
| 8.470 | reboot | dispatching the reboot to switch-a2 |
| 8.503 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.503 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.504 | reboot | switch-a2 command returned: accepted |
| 8.505 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.505 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.631 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.313 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 8.753 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 8.775 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.777 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.783 | host2 eth2 | carrier yes → no; between 7.780 and 8.850 s |
| 8.826 | switch-b2 log | interface,info inter-pair link down |
| 8.830 | cable | switch-a2:eth3 set down |
| 8.831 | cable | switch-a2:eth1 set down |
| 8.831 | cable | switch-a2:eth1 down at both ends |
| 8.831 | cable | switch-a2:eth2 set down |
| 8.831 | cable | switch-a2:eth2 down at both ends |
| 8.833 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 3 ms |
| 8.918 | switch-a1 log | interface,info ether2 link down |
| 9.381 | switch-b2 log | interface,info ether3 link down |
| 9.783 | host2 eth2 | eligible yes → no; between 8.782 and 9.848 s |
| 15.775 | switch-a2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 17.393 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 17.395 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 17.397 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 17.422 | cable | switch-a2:eth1 set up |
| 17.422 | cable | switch-a2:eth1 up at both ends |
| 17.424 | cable | switch-a2:eth3 set up |
| 17.426 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 2 ms |
| 17.429 | cable | switch-a2:eth2 set up |
| 17.429 | cable | switch-a2:eth2 up at both ends |
| 17.515 | switch-b2 log | interface,info inter-pair link up |
| 17.574 | host1-via-secondaries-to-host2 | 90 pings lost at one ping every 100 ms, traffic stopped for 9.257 to 9.464 s, request absent at destination; lost requests seen at host1:eth1 0 of 90, host1:eth2 90 of 90, host2:eth1 0 of 90, host2:eth2 23 of 90, switch-b1:eth2 0 of 90, switch-b2:eth2 89 of 90 |
| 17.784 | host2 eth2 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:13:30:03 → 00:00:00:00:00:00; between 16.783 and 17.828 s |
| 17.910 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.381 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 18.388 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.775 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 23.391 | switch-a2 log | bridge,warning "bridge" peer link down |
| 24.320 | recovery | full lab state after reboot of switch-a2: fail |
| 24.396 | switch-a2 log | interface,info inter-pair link up |
| 24.401 | switch-a2 log | interface,info host2 link up |
| 24.775 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.776 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.785 | host2 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:13:30:03; between 23.784 and 24.839 s |
| 25.387 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 25.387 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 27.785 | host2 eth2 | eligible no → yes; between 26.784 and 27.850 s |
| 31.163 | recovery | full lab state after reboot of switch-a2: pass |
| 47.163 | step | Reboot recovery |
| 50.164 | state | MLAG-state sampling stopped |
| 50.164 | state | host-bond sampling stopped |
| 50.164 | steps | last step ended |
| 51.108 | state | check after the steps: pass |
| 51.108 | state | All four switches run RouterOS 7.26rc4. pass |
| 51.108 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.108 | state | All four switches run with spanning tree off. pass |
| 51.108 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 51.108 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 51.108 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 51.108 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.108 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.108 | streams | measurement ended; captures wait for final replies |
| 51.623 | stopped | captures and streams stopped |
| 51.664 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 51.699 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 51.720 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 51.760 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 51.766 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
