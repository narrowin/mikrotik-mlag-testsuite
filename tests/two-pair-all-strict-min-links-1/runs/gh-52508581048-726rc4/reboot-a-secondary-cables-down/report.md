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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104063 to 0.312018 s | pass |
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

- Uptime before dispatch was 59 s. The switch reported 19 s at +22.4732 s.
- QEMU reported the switch's reset at +0.296851 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.387622 s.
- The switch started its port behind switch-a2:eth1 at +17.4085 s, and that cable was up at both ends by +17.4471 s.
- The switch started its port behind switch-a2:eth2 at +17.4131 s, and that cable was up at both ends by +17.4474 s.
- The switch started its port behind switch-a2:eth3 at +17.4161 s, and that cable was up at both ends by +17.4467 s.
- Full lab state was pass at +24.2208 s, against a 60 s limit.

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
- switch-a1:eth1 · 193 frames (96 from 52:54:00:49:3d:01, 97 from 52:54:00:aa:25:01), most in 10 s: 75, from 26.7768 s (Reboot switch-a2 with its cables down), most in 1 s: 28 · pass.
- switch-a2:eth1 · 193 frames (96 from 52:54:00:49:3d:01, 97 from 52:54:00:aa:25:01), most in 10 s: 75, from 26.7768 s (Reboot switch-a2 with its cables down), most in 1 s: 28 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 252 frames (126 from 52:54:00:3a:a5:01, 126 from 52:54:00:ef:94:01), most in 10 s: 56, from 19.612 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 252 frames (126 from 52:54:00:3a:a5:01, 126 from 52:54:00:ef:94:01), most in 10 s: 56, from 19.612 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 52 samples, 0 unreachable, longest interval 1.0001 s.
- switch-a2 · 37 samples, 4 unreachable, longest interval 6 s.
- switch-b1 · 52 samples, 0 unreachable, longest interval 1.00019 s.
- switch-b2 · 52 samples, 0 unreachable, longest interval 1.00028 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.777 s; first unreachable sample: switch-a2 at 8.778 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 8.733 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.223 | 3.777 | 176 | 139 |
| switch-a1 | ether2 | -0.223 | 3.777 | 110 | 34 |
| switch-a1 | ether3 | -0.223 | 3.777 | 166 | 88 |
| switch-a1 | ether4 | -0.223 | 3.777 | 93 | 161 |
| switch-a1 | host2 | -0.223 | 3.777 | 91 | 156 |
| switch-a1 | inter-pair | -0.223 | 3.777 | 165 | 87 |
| switch-a1 | lo | -0.223 | 3.777 | 1 | 1 |
| switch-a1 | mgmt | -0.223 | 3.777 | 178 | 136 |
| switch-a2 | ether1 | -0.223 | 3.778 | 182 | 141 |
| switch-a2 | ether2 | -0.223 | 3.778 | 34 | 110 |
| switch-a2 | ether3 | -0.223 | 3.778 | 49 | 54 |
| switch-a2 | ether4 | -0.223 | 3.778 | 54 | 46 |
| switch-a2 | host2 | -0.223 | 3.778 | 53 | 44 |
| switch-a2 | inter-pair | -0.223 | 3.778 | 48 | 53 |
| switch-a2 | lo | -0.223 | 3.778 | 1 | 1 |
| switch-a2 | mgmt | -0.223 | 3.778 | 184 | 137 |
| switch-b1 | ether1 | -0.222 | 3.778 | 196 | 146 |
| switch-b1 | ether2 | -0.222 | 3.778 | 109 | 31 |
| switch-b1 | ether3 | -0.222 | 3.778 | 88 | 166 |
| switch-b1 | ether4 | -0.222 | 3.778 | 166 | 86 |
| switch-b1 | host1 | -0.222 | 3.778 | 165 | 83 |
| switch-b1 | inter-pair | -0.222 | 3.778 | 87 | 165 |
| switch-b1 | lo | -0.222 | 3.778 | 1 | 1 |
| switch-b1 | mgmt | -0.222 | 3.778 | 198 | 144 |
| switch-b2 | ether1 | -0.222 | 3.778 | 190 | 144 |
| switch-b2 | ether2 | -0.222 | 3.778 | 31 | 109 |
| switch-b2 | ether3 | -0.222 | 3.778 | 54 | 49 |
| switch-b2 | ether4 | -0.222 | 3.778 | 53 | 46 |
| switch-b2 | host1 | -0.222 | 3.778 | 52 | 44 |
| switch-b2 | inter-pair | -0.222 | 3.778 | 53 | 48 |
| switch-b2 | lo | -0.222 | 3.778 | 1 | 1 |
| switch-b2 | mgmt | -0.222 | 3.778 | 192 | 141 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.777 | 7.777 | 36 | 27 |
| switch-a1 | ether2 | 3.777 | 7.777 | 85 | 8 |
| switch-a1 | ether3 | 3.777 | 7.777 | 156 | 80 |
| switch-a1 | ether4 | 3.777 | 7.777 | 81 | 156 |
| switch-a1 | host2 | 3.777 | 7.777 | 81 | 156 |
| switch-a1 | inter-pair | 3.777 | 7.777 | 156 | 80 |
| switch-a1 | mgmt | 3.777 | 7.777 | 37 | 27 |
| switch-a2 | ether1 | 3.778 | 7.778 | 35 | 26 |
| switch-a2 | ether2 | 3.778 | 7.778 | 8 | 85 |
| switch-a2 | ether3 | 3.778 | 7.778 | 42 | 41 |
| switch-a2 | ether4 | 3.778 | 7.778 | 42 | 42 |
| switch-a2 | host2 | 3.778 | 7.778 | 42 | 42 |
| switch-a2 | inter-pair | 3.778 | 7.778 | 42 | 41 |
| switch-a2 | mgmt | 3.778 | 7.778 | 34 | 26 |
| switch-b1 | ether1 | 3.778 | 7.778 | 34 | 27 |
| switch-b1 | ether2 | 3.778 | 7.778 | 87 | 10 |
| switch-b1 | ether3 | 3.778 | 7.778 | 80 | 156 |
| switch-b1 | ether4 | 3.778 | 7.778 | 156 | 81 |
| switch-b1 | host1 | 3.778 | 7.778 | 156 | 81 |
| switch-b1 | inter-pair | 3.778 | 7.778 | 80 | 156 |
| switch-b1 | mgmt | 3.778 | 7.778 | 34 | 26 |
| switch-b2 | ether1 | 3.778 | 7.778 | 36 | 29 |
| switch-b2 | ether2 | 3.778 | 7.778 | 10 | 87 |
| switch-b2 | ether3 | 3.778 | 7.778 | 41 | 42 |
| switch-b2 | ether4 | 3.778 | 7.778 | 42 | 42 |
| switch-b2 | host1 | 3.778 | 7.778 | 42 | 42 |
| switch-b2 | inter-pair | 3.778 | 7.778 | 41 | 42 |
| switch-b2 | mgmt | 3.778 | 7.778 | 36 | 29 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.777 | 47.777 | 357 | 296 |
| switch-a1 | ether2 | 7.777 | 47.777 | 495 | 85 |
| switch-a1 | ether3 | 7.777 | 47.777 | 1741 | 991 |
| switch-a1 | ether4 | 7.777 | 47.777 | 997 | 1738 |
| switch-a1 | bridge | 7.777 | 47.777 | 4 | 0 |
| switch-a1 | host2 | 7.777 | 47.777 | 1018 | 1778 |
| switch-a1 | inter-pair | 7.777 | 47.777 | 1782 | 1012 |
| switch-a1 | lo | 7.777 | 47.777 | 1 | 1 |
| switch-a1 | mgmt | 7.777 | 47.777 | 367 | 302 |
| switch-a2 | ether1 | 7.778 | 47.778 | 313 | 240 |
| switch-a2 | ether2 | 7.778 | 47.778 | 75 | 436 |
| switch-a2 | ether3 | 7.778 | 47.778 | 198 | 194 |
| switch-a2 | ether4 | 7.778 | 47.778 | 197 | 191 |
| switch-a2 | bridge | 7.778 | 47.778 | 2 | 0 |
| switch-a2 | host2 | 7.778 | 47.778 | 197 | 191 |
| switch-a2 | inter-pair | 7.778 | 47.778 | 198 | 194 |
| switch-a2 | lo | 7.778 | 47.778 | 2 | 2 |
| switch-a2 | mgmt | 7.778 | 47.778 | 290 | 222 |
| switch-b1 | ether1 | 7.778 | 47.778 | 358 | 307 |
| switch-b1 | ether2 | 7.778 | 47.778 | 879 | 308 |
| switch-b1 | ether3 | 7.778 | 47.778 | 1012 | 1782 |
| switch-b1 | ether4 | 7.778 | 47.778 | 1785 | 811 |
| switch-b1 | host1 | 7.778 | 47.778 | 1785 | 811 |
| switch-b1 | inter-pair | 7.778 | 47.778 | 1012 | 1782 |
| switch-b1 | lo | 7.778 | 47.778 | 1 | 1 |
| switch-b1 | mgmt | 7.778 | 47.778 | 360 | 307 |
| switch-b2 | ether1 | 7.778 | 47.778 | 351 | 314 |
| switch-b2 | ether2 | 7.778 | 47.778 | 308 | 879 |
| switch-b2 | ether3 | 7.778 | 47.778 | 215 | 223 |
| switch-b2 | ether4 | 7.778 | 47.778 | 236 | 424 |
| switch-b2 | host1 | 7.778 | 47.778 | 236 | 424 |
| switch-b2 | inter-pair | 7.778 | 47.778 | 215 | 223 |
| switch-b2 | lo | 7.778 | 47.778 | 1 | 1 |
| switch-b2 | mgmt | 7.778 | 47.778 | 352 | 313 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 47.777 | 50.777 | 28 | 19 |
| switch-a1 | ether2 | 47.777 | 50.777 | 64 | 6 |
| switch-a1 | ether3 | 47.777 | 50.777 | 119 | 61 |
| switch-a1 | ether4 | 47.777 | 50.777 | 61 | 118 |
| switch-a1 | host2 | 47.777 | 50.777 | 61 | 119 |
| switch-a1 | inter-pair | 47.777 | 50.777 | 119 | 61 |
| switch-a1 | mgmt | 47.777 | 50.777 | 28 | 20 |
| switch-a2 | ether1 | 47.778 | 50.778 | 22 | 19 |
| switch-a2 | ether2 | 47.778 | 50.778 | 6 | 64 |
| switch-a2 | ether3 | 47.778 | 50.778 | 30 | 31 |
| switch-a2 | ether4 | 47.778 | 50.778 | 31 | 30 |
| switch-a2 | host2 | 47.778 | 50.778 | 31 | 30 |
| switch-a2 | inter-pair | 47.778 | 50.778 | 30 | 31 |
| switch-a2 | mgmt | 47.778 | 50.778 | 22 | 19 |
| switch-b1 | ether1 | 47.778 | 50.778 | 23 | 17 |
| switch-b1 | ether2 | 47.778 | 50.778 | 66 | 8 |
| switch-b1 | ether3 | 47.778 | 50.778 | 61 | 119 |
| switch-b1 | ether4 | 47.778 | 50.778 | 119 | 61 |
| switch-b1 | host1 | 47.778 | 50.778 | 119 | 61 |
| switch-b1 | inter-pair | 47.778 | 50.778 | 61 | 119 |
| switch-b1 | mgmt | 47.778 | 50.778 | 23 | 17 |
| switch-b2 | ether1 | 47.778 | 50.778 | 28 | 20 |
| switch-b2 | ether2 | 47.778 | 50.778 | 8 | 66 |
| switch-b2 | ether3 | 47.778 | 50.778 | 32 | 32 |
| switch-b2 | ether4 | 47.778 | 50.778 | 32 | 31 |
| switch-b2 | host1 | 47.778 | 50.778 | 32 | 31 |
| switch-b2 | inter-pair | 47.778 | 50.778 | 32 | 32 |
| switch-b2 | mgmt | 47.778 | 50.778 | 28 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 52 samples, 0 unreachable, longest interval 1.00191 s.
- host2 · 52 samples, 0 unreachable, longest interval 1.00139 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.221 | 3.779 | 78 | 156 |
| host1 | eth2 | -0.221 | 3.779 | 41 | 43 |
| host2 | eth1 | -0.219 | 3.781 | 152 | 80 |
| host2 | eth2 | -0.219 | 3.781 | 41 | 45 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.779 | 7.779 | 83 | 160 |
| host1 | eth2 | 3.779 | 7.779 | 43 | 43 |
| host2 | eth1 | 3.781 | 7.783 | 160 | 83 |
| host2 | eth2 | 3.781 | 7.783 | 43 | 43 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.779 | 47.787 | 812 | 1784 |
| host1 | eth2 | 7.779 | 47.787 | 424 | 236 |
| host2 | eth1 | 7.783 | 47.787 | 1777 | 1018 |
| host2 | eth2 | 7.783 | 47.787 | 210 | 223 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 47.787 | 50.787 | 58 | 116 |
| host1 | eth2 | 47.787 | 50.787 | 30 | 31 |
| host2 | eth1 | 47.787 | 50.787 | 116 | 59 |
| host2 | eth2 | 47.787 | 50.787 | 30 | 30 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 506 frames at one every 100 ms, 2 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 506 frames at one every 100 ms, 1 returned to the sender, 42 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.687621 to 53.0791 s, switch-a2 -0.652005 to 53.1186 s, switch-b1 -0.613012 to 53.1632 s, switch-b2 -0.574268 to 53.1991 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.454 | test | reboot-a-secondary-cables-down started in lab two-pair-all-strict-min-links-1 |
| -0.716 | state | lab state before the test, try 1: pass |
| -0.688 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.652 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.613 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.574 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.565 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.234 | state | check before the steps: pass |
| -0.234 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.234 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.234 | state | All four switches run with spanning tree off. pass |
| -0.234 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.234 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.234 | state | The MLAG bonds to the hosts run with lacp-strict=yes and min-links=1. pass |
| -0.234 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.234 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.223 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.223 | state | watching host bonds on host1, host2 |
| -0.223 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.223 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.222 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.222 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.221 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ef:94:03 |
| -0.221 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ef:94:03 |
| -0.219 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:25:03 |
| -0.219 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:aa:25:03 |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host1:eth1 |
| -0.059 | capture | started at host1:eth2 |
| -0.059 | capture | started at host1:via-secondaries |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b1:eth2 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.059 | capture | started at switch-b2:eth2 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.269 | quiet window | clean |
| 4.269 | step | Baseline |
| 8.269 | step | Reboot switch-a2 with its cables down |
| 8.372 | reboot | dispatching the reboot to switch-a2 |
| 8.411 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.411 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.412 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.412 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.413 | reboot | switch-a2 command returned: accepted |
| 8.629 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 8.669 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 8.746 | cable | switch-a2:eth3 set down |
| 8.758 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 12 ms |
| 8.759 | cable | switch-a2:eth1 set down |
| 8.759 | cable | switch-a2:eth1 down at both ends |
| 8.760 | cable | switch-a2:eth2 set down |
| 8.760 | cable | switch-a2:eth2 down at both ends |
| 8.777 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.778 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.783 | host2 eth2 | carrier yes → no, eligible yes → no; between 7.782 and 8.832 s |
| 8.806 | switch-b2 log | interface,info inter-pair link down |
| 9.328 | switch-a1 log | interface,info ether2 link down |
| 9.740 | switch-b2 log | interface,info ether3 link down |
| 23.777 | switch-a1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 25.780 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 25.785 | host2 eth2 | carrier no → yes; between 24.784 and 25.830 s |
| 25.785 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 25.788 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 25.814 | cable | switch-a2:eth3 set up |
| 25.819 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 4 ms |
| 25.819 | cable | switch-a2:eth1 set up |
| 25.819 | cable | switch-a2:eth1 up at both ends |
| 25.819 | cable | switch-a2:eth2 set up |
| 25.819 | cable | switch-a2:eth2 up at both ends |
| 26.328 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.748 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.775 | switch-a2 log | interface,info lo link up |
| 26.775 | switch-a2 log | interface,info mgmt link up |
| 26.775 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.777 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 26.785 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:aa:25:03 → 00:00:00:00:00:00; between 25.784 and 26.839 s |
| 26.902 | switch-a2 log | script,error collector logging could not find the active management route |
| 27.777 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.777 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 27.778 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 27.785 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:aa:25:03; between 26.785 and 27.850 s |
| 29.195 | switch-a2 log | interface,info inter-pair link up |
| 29.205 | switch-a2 log | interface,info host2 link up |
| 29.377 | switch-b2 log | interface,info inter-pair link up |
| 29.785 | host2 eth2 | eligible no → yes; between 28.785 and 29.835 s |
| 32.593 | recovery | full lab state after reboot of switch-a2: pass |
| 48.593 | step | Reboot recovery |
| 51.594 | state | MLAG-state sampling stopped |
| 51.594 | state | host-bond sampling stopped |
| 51.594 | steps | last step ended |
| 52.537 | state | check after the steps: pass |
| 52.537 | state | All four switches run RouterOS 7.26rc4. pass |
| 52.537 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.537 | state | All four switches run with spanning tree off. pass |
| 52.537 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 52.537 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 52.537 | state | The MLAG bonds to the hosts run with lacp-strict=yes and min-links=1. pass |
| 52.537 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.537 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.537 | streams | measurement ended; captures wait for final replies |
| 53.056 | stopped | captures and streams stopped |
| 53.079 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 53.119 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 53.163 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 53.199 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 53.200 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
