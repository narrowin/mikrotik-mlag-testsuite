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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 103 at one ping every 100 ms | 10.295 to 10.5027 s | fail |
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

- Uptime before dispatch was 55 s. The switch reported 9 s at +12.0753 s.
- QEMU reported the switch's reset at +0.304636 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.429931 s.
- The switch started its port behind switch-a2:eth1 at +6.96908 s, and that cable was up at both ends by +7.01901 s.
- The switch started its port behind switch-a2:eth2 at +6.97623 s, and that cable was up at both ends by +7.02495 s.
- The switch started its port behind switch-a2:eth3 at +6.9873 s, and that cable was up at both ends by +7.03072 s.
- Full lab state was pass at +20.6865 s, against a 60 s limit.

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
- switch-a1:eth1 · 198 frames (97 from 52:54:00:6e:de:01, 101 from 52:54:00:a6:5c:01), most in 10 s: 70, from 23.7456 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 198 frames (97 from 52:54:00:6e:de:01, 101 from 52:54:00:a6:5c:01), most in 10 s: 70, from 23.7456 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 232 frames (116 from 52:54:00:4e:cf:01, 116 from 52:54:00:a7:24:01), most in 10 s: 56, from 21.8546 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 232 frames (116 from 52:54:00:4e:cf:01, 116 from 52:54:00:a7:24:01), most in 10 s: 56, from 21.8546 s (Reboot switch-a2 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 49 samples, 0 unreachable, longest interval 1.00016 s.
- switch-a2 · 43 samples, 2 unreachable, longest interval 6.00001 s.
- switch-b1 · 49 samples, 0 unreachable, longest interval 1.00083 s.
- switch-b2 · 49 samples, 0 unreachable, longest interval 1.00062 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.855 s; first unreachable sample: switch-a2 at 8.856 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 26.117 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.145 | 3.855 | 168 | 131 |
| switch-a1 | ether2 | -0.145 | 3.855 | 100 | 21 |
| switch-a1 | ether3 | -0.145 | 3.855 | 163 | 88 |
| switch-a1 | ether4 | -0.145 | 3.855 | 92 | 159 |
| switch-a1 | host2 | -0.145 | 3.855 | 92 | 159 |
| switch-a1 | inter-pair | -0.145 | 3.855 | 163 | 88 |
| switch-a1 | lo | -0.145 | 3.855 | 1 | 1 |
| switch-a1 | mgmt | -0.145 | 3.855 | 170 | 131 |
| switch-a2 | ether1 | -0.144 | 3.856 | 168 | 127 |
| switch-a2 | ether2 | -0.144 | 3.856 | 21 | 100 |
| switch-a2 | ether3 | -0.144 | 3.856 | 47 | 48 |
| switch-a2 | ether4 | -0.144 | 3.856 | 51 | 44 |
| switch-a2 | host2 | -0.144 | 3.856 | 51 | 44 |
| switch-a2 | inter-pair | -0.144 | 3.856 | 47 | 48 |
| switch-a2 | lo | -0.144 | 3.856 | 1 | 1 |
| switch-a2 | mgmt | -0.144 | 3.856 | 171 | 127 |
| switch-b1 | ether1 | -0.144 | 3.856 | 170 | 132 |
| switch-b1 | ether2 | -0.144 | 3.856 | 76 | 17 |
| switch-b1 | ether3 | -0.144 | 3.856 | 67 | 117 |
| switch-b1 | ether4 | -0.144 | 3.856 | 123 | 63 |
| switch-b1 | host1 | -0.144 | 3.856 | 167 | 84 |
| switch-b1 | inter-pair | -0.144 | 3.856 | 88 | 163 |
| switch-b1 | lo | -0.144 | 3.856 | 1 | 1 |
| switch-b1 | mgmt | -0.144 | 3.856 | 180 | 139 |
| switch-b2 | ether1 | -0.144 | 3.857 | 175 | 136 |
| switch-b2 | ether2 | -0.144 | 3.857 | 20 | 98 |
| switch-b2 | ether3 | -0.144 | 3.857 | 47 | 47 |
| switch-b2 | ether4 | -0.144 | 3.857 | 51 | 43 |
| switch-b2 | host1 | -0.144 | 3.857 | 51 | 43 |
| switch-b2 | inter-pair | -0.144 | 3.857 | 47 | 47 |
| switch-b2 | lo | -0.144 | 3.857 | 1 | 1 |
| switch-b2 | mgmt | -0.144 | 3.857 | 177 | 136 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.855 | 7.855 | 34 | 26 |
| switch-a1 | ether2 | 3.855 | 7.855 | 89 | 10 |
| switch-a1 | ether3 | 3.855 | 7.855 | 156 | 82 |
| switch-a1 | ether4 | 3.855 | 7.855 | 82 | 157 |
| switch-a1 | host2 | 3.855 | 7.855 | 82 | 157 |
| switch-a1 | inter-pair | 3.855 | 7.855 | 156 | 82 |
| switch-a1 | mgmt | 3.855 | 7.855 | 34 | 26 |
| switch-a2 | ether1 | 3.856 | 7.856 | 39 | 31 |
| switch-a2 | ether2 | 3.856 | 7.856 | 10 | 89 |
| switch-a2 | ether3 | 3.856 | 7.856 | 42 | 42 |
| switch-a2 | ether4 | 3.856 | 7.856 | 42 | 42 |
| switch-a2 | host2 | 3.856 | 7.856 | 42 | 42 |
| switch-a2 | inter-pair | 3.856 | 7.856 | 42 | 42 |
| switch-a2 | mgmt | 3.856 | 7.856 | 38 | 30 |
| switch-b1 | ether1 | 3.856 | 7.856 | 39 | 35 |
| switch-b1 | ether2 | 3.856 | 7.856 | 114 | 15 |
| switch-b1 | ether3 | 3.856 | 7.856 | 103 | 202 |
| switch-b1 | ether4 | 3.856 | 7.856 | 201 | 103 |
| switch-b1 | host1 | 3.856 | 7.856 | 157 | 82 |
| switch-b1 | inter-pair | 3.856 | 7.856 | 82 | 156 |
| switch-b1 | mgmt | 3.856 | 7.856 | 33 | 27 |
| switch-b2 | ether1 | 3.857 | 7.856 | 36 | 24 |
| switch-b2 | ether2 | 3.857 | 7.856 | 10 | 89 |
| switch-b2 | ether3 | 3.857 | 7.856 | 42 | 42 |
| switch-b2 | ether4 | 3.857 | 7.856 | 42 | 42 |
| switch-b2 | host1 | 3.857 | 7.856 | 42 | 42 |
| switch-b2 | inter-pair | 3.857 | 7.856 | 42 | 42 |
| switch-b2 | mgmt | 3.857 | 7.856 | 36 | 24 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.855 | 44.855 | 376 | 324 |
| switch-a1 | ether2 | 7.855 | 44.855 | 654 | 82 |
| switch-a1 | ether3 | 7.855 | 44.855 | 1528 | 815 |
| switch-a1 | ether4 | 7.855 | 44.855 | 820 | 1525 |
| switch-a1 | bridge | 7.855 | 44.855 | 4 | 0 |
| switch-a1 | host2 | 7.855 | 44.855 | 820 | 1525 |
| switch-a1 | inter-pair | 7.855 | 44.855 | 1528 | 815 |
| switch-a1 | lo | 7.855 | 44.855 | 1 | 1 |
| switch-a1 | mgmt | 7.855 | 44.855 | 378 | 323 |
| switch-a2 | ether1 | 7.856 | 44.856 | 414 | 333 |
| switch-a2 | ether2 | 7.856 | 44.856 | 72 | 545 |
| switch-a2 | ether3 | 7.856 | 44.856 | 208 | 315 |
| switch-a2 | ether4 | 7.856 | 44.856 | 230 | 206 |
| switch-a2 | bridge | 7.856 | 44.856 | 8 | 0 |
| switch-a2 | host2 | 7.856 | 44.856 | 230 | 206 |
| switch-a2 | inter-pair | 7.856 | 44.856 | 208 | 315 |
| switch-a2 | lo | 7.856 | 44.856 | 1 | 1 |
| switch-a2 | mgmt | 7.856 | 44.856 | 386 | 311 |
| switch-b1 | ether1 | 7.856 | 44.856 | 380 | 336 |
| switch-b1 | ether2 | 7.856 | 44.856 | 808 | 163 |
| switch-b1 | ether3 | 7.856 | 44.856 | 815 | 1528 |
| switch-b1 | ether4 | 7.856 | 44.856 | 1530 | 750 |
| switch-b1 | host1 | 7.856 | 44.856 | 1530 | 750 |
| switch-b1 | inter-pair | 7.856 | 44.856 | 815 | 1528 |
| switch-b1 | lo | 7.856 | 44.856 | 1 | 1 |
| switch-b1 | mgmt | 7.856 | 44.856 | 380 | 336 |
| switch-b2 | ether1 | 7.856 | 44.857 | 386 | 332 |
| switch-b2 | ether2 | 7.856 | 44.857 | 163 | 808 |
| switch-b2 | ether3 | 7.856 | 44.857 | 329 | 226 |
| switch-b2 | ether4 | 7.856 | 44.857 | 237 | 393 |
| switch-b2 | host1 | 7.856 | 44.857 | 237 | 393 |
| switch-b2 | inter-pair | 7.856 | 44.857 | 329 | 226 |
| switch-b2 | lo | 7.856 | 44.857 | 1 | 1 |
| switch-b2 | mgmt | 7.856 | 44.857 | 389 | 330 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 44.855 | 47.855 | 27 | 20 |
| switch-a1 | ether2 | 44.855 | 47.855 | 64 | 11 |
| switch-a1 | ether3 | 44.855 | 47.855 | 119 | 61 |
| switch-a1 | ether4 | 44.855 | 47.855 | 60 | 118 |
| switch-a1 | host2 | 44.855 | 47.855 | 60 | 118 |
| switch-a1 | inter-pair | 44.855 | 47.855 | 119 | 61 |
| switch-a1 | mgmt | 44.855 | 47.855 | 27 | 20 |
| switch-a2 | ether1 | 44.856 | 47.856 | 23 | 21 |
| switch-a2 | ether2 | 44.856 | 47.856 | 11 | 64 |
| switch-a2 | ether3 | 44.856 | 47.856 | 35 | 31 |
| switch-a2 | ether4 | 44.856 | 47.856 | 35 | 30 |
| switch-a2 | host2 | 44.856 | 47.856 | 35 | 30 |
| switch-a2 | inter-pair | 44.856 | 47.856 | 35 | 31 |
| switch-a2 | lo | 44.856 | 47.856 | 1 | 1 |
| switch-a2 | mgmt | 44.856 | 47.856 | 25 | 23 |
| switch-b1 | ether1 | 44.856 | 47.856 | 27 | 21 |
| switch-b1 | ether2 | 44.856 | 47.856 | 66 | 12 |
| switch-b1 | ether3 | 44.856 | 47.856 | 61 | 119 |
| switch-b1 | ether4 | 44.856 | 47.856 | 119 | 60 |
| switch-b1 | host1 | 44.856 | 47.856 | 119 | 60 |
| switch-b1 | inter-pair | 44.856 | 47.856 | 61 | 119 |
| switch-b1 | mgmt | 44.856 | 47.856 | 27 | 21 |
| switch-b2 | ether1 | 44.857 | 47.856 | 32 | 23 |
| switch-b2 | ether2 | 44.857 | 47.856 | 12 | 66 |
| switch-b2 | ether3 | 44.857 | 47.856 | 32 | 36 |
| switch-b2 | ether4 | 44.857 | 47.856 | 36 | 31 |
| switch-b2 | host1 | 44.857 | 47.856 | 36 | 31 |
| switch-b2 | inter-pair | 44.857 | 47.856 | 32 | 36 |
| switch-b2 | mgmt | 44.857 | 47.856 | 30 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 49 samples, 0 unreachable, longest interval 1.00081 s.
- host2 · 49 samples, 0 unreachable, longest interval 1.00243 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.143 | 3.857 | 80 | 163 |
| host1 | eth2 | -0.143 | 3.857 | 42 | 49 |
| host2 | eth1 | -0.142 | 3.861 | 156 | 88 |
| host2 | eth2 | -0.142 | 3.861 | 42 | 49 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.857 | 7.858 | 83 | 158 |
| host1 | eth2 | 3.857 | 7.858 | 43 | 43 |
| host2 | eth1 | 3.861 | 7.861 | 161 | 84 |
| host2 | eth2 | 3.861 | 7.861 | 43 | 43 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.858 | 44.864 | 750 | 1530 |
| host1 | eth2 | 7.858 | 44.864 | 392 | 236 |
| host2 | eth1 | 7.861 | 44.868 | 1524 | 820 |
| host2 | eth2 | 7.861 | 44.868 | 217 | 248 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 44.864 | 47.864 | 59 | 118 |
| host1 | eth2 | 44.864 | 47.864 | 31 | 36 |
| host2 | eth1 | 44.868 | 47.869 | 115 | 58 |
| host2 | eth2 | 44.868 | 47.869 | 32 | 36 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 474 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 475 frames at one every 100 ms, 1 returned to the sender, 45 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.625447 to 49.8981 s, switch-a2 -0.584773 to 49.9272 s, switch-b1 -0.546115 to 49.9528 s, switch-b2 -0.521092 to 49.9784 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.485 | test | reboot-a-secondary-cables-down started in lab two-pair-strict |
| -0.661 | state | lab state before the test, try 1: pass |
| -0.625 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.585 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.546 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.521 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.519 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.161 | state | check before the steps: pass |
| -0.161 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.161 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.161 | state | All four switches run with spanning tree off. pass |
| -0.161 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.161 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.161 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.161 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.161 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.145 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.145 | state | watching host bonds on host1, host2 |
| -0.145 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.144 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.144 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.144 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.143 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4e:cf:03 |
| -0.143 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4e:cf:03 |
| -0.142 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:6e:de:03 |
| -0.142 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:6e:de:03 |
| -0.067 | capture | started at host1:bond0 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:eth2 |
| -0.066 | capture | started at host1:via-secondaries |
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
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.581 | quiet window | clean |
| 4.581 | step | Baseline |
| 8.581 | step | Reboot switch-a2 with its cables down |
| 8.703 | reboot | dispatching the reboot to switch-a2 |
| 8.743 | reboot | switch-a2 command returned: accepted |
| 8.743 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.743 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.745 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.745 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.855 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.856 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.926 | host1-via-secondaries-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 2 of 3 |
| 9.008 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.114 | cable | switch-a2:eth3 set down |
| 9.117 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 4 ms |
| 9.131 | cable | switch-a2:eth2 set down |
| 9.131 | cable | switch-a2:eth2 down at both ends |
| 9.133 | cable | switch-a2:eth1 set down |
| 9.133 | cable | switch-a2:eth1 down at both ends |
| 9.185 | switch-b2 log | interface,info inter-pair link down |
| 9.314 | switch-a1 log | interface,info ether2 link down |
| 9.864 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.863 and 9.929 s |
| 9.886 | switch-b2 log | interface,info ether3 link down |
| 15.672 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 15.680 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 15.691 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 15.721 | cable | switch-a2:eth1 set up |
| 15.722 | cable | switch-a2:eth1 up at both ends |
| 15.728 | cable | switch-a2:eth2 set up |
| 15.728 | cable | switch-a2:eth2 up at both ends |
| 15.731 | cable | switch-a2:eth3 set up |
| 15.734 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 3 ms |
| 15.786 | switch-b2 log | interface,info inter-pair link up |
| 15.822 | host1-via-secondaries-to-host2 | 100 pings lost at one ping every 100 ms, traffic stopped for 10.295 to 10.503 s, request absent at destination; lost requests seen at host1:eth1 0 of 100, host1:eth2 100 of 100, host2:eth1 0 of 100, host2:eth2 22 of 100, switch-b1:eth2 0 of 100, switch-b2:eth2 99 of 100 |
| 15.856 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.865 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:6e:de:03 → 00:00:00:00:00:00; between 14.865 and 15.930 s |
| 15.885 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.313 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 21.663 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.546 | recovery | full lab state after reboot of switch-a2: fail |
| 23.753 | switch-a2 log | interface,info inter-pair link up |
| 23.761 | switch-a2 log | interface,info host2 link up |
| 23.855 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.856 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.866 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:6e:de:03; between 22.866 and 23.922 s |
| 24.665 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.665 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.866 | host2 eth2 | aggregator 2 → 1; between 23.866 and 24.931 s |
| 26.867 | host2 eth2 | eligible no → yes; between 25.866 and 26.931 s |
| 29.390 | recovery | full lab state after reboot of switch-a2: pass |
| 45.390 | step | Reboot recovery |
| 48.391 | state | MLAG-state sampling stopped |
| 48.391 | state | host-bond sampling stopped |
| 48.392 | steps | last step ended |
| 49.342 | state | check after the steps: pass |
| 49.342 | state | All four switches run RouterOS 7.26rc4. pass |
| 49.342 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.342 | state | All four switches run with spanning tree off. pass |
| 49.342 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 49.342 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 49.342 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 49.342 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.342 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.343 | streams | measurement ended; captures wait for final replies |
| 49.855 | stopped | captures and streams stopped |
| 49.898 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.927 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.953 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 49.978 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 49.980 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
