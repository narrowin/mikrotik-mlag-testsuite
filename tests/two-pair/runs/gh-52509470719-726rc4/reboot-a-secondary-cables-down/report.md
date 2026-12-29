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
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 94 at one ping every 100 ms | 9.36334 to 9.56767 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 10 s at +13.1976 s.
- QEMU reported the switch's reset at +0.300106 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.434503 s.
- The switch started its port behind switch-a2:eth1 at +8.10255 s, and that cable was up at both ends by +8.16229 s.
- The switch started its port behind switch-a2:eth2 at +8.10641 s, and that cable was up at both ends by +8.16998 s.
- The switch started its port behind switch-a2:eth3 at +8.11016 s, and that cable was up at both ends by +8.17121 s.
- Full lab state was pass at +21.4402 s, against a 60 s limit.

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
- switch-a1:eth1 · 197 frames (97 from 52:54:00:88:e2:01, 100 from 52:54:00:98:0a:01), most in 10 s: 66, from 23.8511 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 197 frames (97 from 52:54:00:88:e2:01, 100 from 52:54:00:98:0a:01), most in 10 s: 66, from 23.8511 s (Reboot switch-a2 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 240 frames (120 from 52:54:00:d4:36:01, 120 from 52:54:00:f6:6a:01), most in 10 s: 54, from 2.38307 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 240 frames (120 from 52:54:00:d4:36:01, 120 from 52:54:00:f6:6a:01), most in 10 s: 54, from 2.38308 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 50 samples, 0 unreachable, longest interval 1.00207 s.
- switch-a2 · 43 samples, 2 unreachable, longest interval 5.99994 s.
- switch-b1 · 50 samples, 0 unreachable, longest interval 1.00044 s.
- switch-b2 · 50 samples, 0 unreachable, longest interval 1.001 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.857 s; first unreachable sample: switch-a2 at 8.857 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 26.341 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.143 | 3.857 | 177 | 126 |
| switch-a1 | ether2 | -0.143 | 3.857 | 97 | 20 |
| switch-a1 | ether3 | -0.143 | 3.857 | 161 | 86 |
| switch-a1 | ether4 | -0.143 | 3.857 | 91 | 157 |
| switch-a1 | host2 | -0.143 | 3.857 | 91 | 157 |
| switch-a1 | inter-pair | -0.143 | 3.857 | 161 | 86 |
| switch-a1 | lo | -0.143 | 3.857 | 1 | 1 |
| switch-a1 | mgmt | -0.143 | 3.857 | 179 | 126 |
| switch-a2 | ether1 | -0.143 | 3.857 | 154 | 118 |
| switch-a2 | ether2 | -0.143 | 3.857 | 20 | 99 |
| switch-a2 | ether3 | -0.143 | 3.857 | 47 | 47 |
| switch-a2 | ether4 | -0.143 | 3.857 | 52 | 43 |
| switch-a2 | host2 | -0.143 | 3.857 | 52 | 43 |
| switch-a2 | inter-pair | -0.143 | 3.857 | 47 | 47 |
| switch-a2 | lo | -0.143 | 3.857 | 1 | 1 |
| switch-a2 | mgmt | -0.143 | 3.857 | 156 | 117 |
| switch-b1 | ether1 | -0.142 | 3.858 | 179 | 131 |
| switch-b1 | ether2 | -0.142 | 3.858 | 96 | 19 |
| switch-b1 | ether3 | -0.142 | 3.858 | 86 | 161 |
| switch-b1 | ether4 | -0.142 | 3.858 | 166 | 82 |
| switch-b1 | host1 | -0.142 | 3.858 | 166 | 82 |
| switch-b1 | inter-pair | -0.142 | 3.858 | 86 | 161 |
| switch-b1 | lo | -0.142 | 3.858 | 1 | 1 |
| switch-b1 | mgmt | -0.142 | 3.858 | 181 | 131 |
| switch-b2 | ether1 | -0.142 | 3.859 | 153 | 118 |
| switch-b2 | ether2 | -0.142 | 3.859 | 19 | 96 |
| switch-b2 | ether3 | -0.142 | 3.859 | 47 | 47 |
| switch-b2 | ether4 | -0.142 | 3.859 | 52 | 43 |
| switch-b2 | host1 | -0.142 | 3.859 | 52 | 43 |
| switch-b2 | inter-pair | -0.142 | 3.859 | 47 | 47 |
| switch-b2 | lo | -0.142 | 3.859 | 1 | 1 |
| switch-b2 | mgmt | -0.142 | 3.859 | 155 | 118 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.857 | 7.857 | 25 | 19 |
| switch-a1 | ether2 | 3.857 | 7.857 | 64 | 6 |
| switch-a1 | ether3 | 3.857 | 7.857 | 119 | 61 |
| switch-a1 | ether4 | 3.857 | 7.857 | 61 | 119 |
| switch-a1 | host2 | 3.857 | 7.857 | 82 | 157 |
| switch-a1 | inter-pair | 3.857 | 7.857 | 157 | 82 |
| switch-a1 | mgmt | 3.857 | 7.857 | 36 | 25 |
| switch-a2 | ether1 | 3.857 | 7.857 | 32 | 26 |
| switch-a2 | ether2 | 3.857 | 7.857 | 10 | 89 |
| switch-a2 | ether3 | 3.857 | 7.857 | 42 | 42 |
| switch-a2 | ether4 | 3.857 | 7.857 | 42 | 42 |
| switch-a2 | host2 | 3.857 | 7.857 | 42 | 42 |
| switch-a2 | inter-pair | 3.857 | 7.857 | 42 | 42 |
| switch-a2 | mgmt | 3.857 | 7.857 | 32 | 26 |
| switch-b1 | ether1 | 3.858 | 7.858 | 35 | 29 |
| switch-b1 | ether2 | 3.858 | 7.858 | 89 | 10 |
| switch-b1 | ether3 | 3.858 | 7.858 | 82 | 157 |
| switch-b1 | ether4 | 3.858 | 7.858 | 157 | 82 |
| switch-b1 | host1 | 3.858 | 7.858 | 157 | 82 |
| switch-b1 | inter-pair | 3.858 | 7.858 | 82 | 157 |
| switch-b1 | mgmt | 3.858 | 7.858 | 35 | 28 |
| switch-b2 | ether1 | 3.859 | 7.858 | 30 | 25 |
| switch-b2 | ether2 | 3.859 | 7.858 | 10 | 89 |
| switch-b2 | ether3 | 3.859 | 7.858 | 42 | 42 |
| switch-b2 | ether4 | 3.859 | 7.858 | 42 | 42 |
| switch-b2 | host1 | 3.859 | 7.858 | 42 | 42 |
| switch-b2 | inter-pair | 3.859 | 7.858 | 42 | 42 |
| switch-b2 | mgmt | 3.859 | 7.858 | 30 | 25 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.857 | 45.857 | 395 | 327 |
| switch-a1 | ether2 | 7.857 | 45.857 | 662 | 84 |
| switch-a1 | ether3 | 7.857 | 45.857 | 1578 | 849 |
| switch-a1 | ether4 | 7.857 | 45.857 | 853 | 1574 |
| switch-a1 | bridge | 7.857 | 45.857 | 4 | 0 |
| switch-a1 | host2 | 7.857 | 45.857 | 853 | 1577 |
| switch-a1 | inter-pair | 7.857 | 45.857 | 1581 | 848 |
| switch-a1 | lo | 7.857 | 45.857 | 1 | 1 |
| switch-a1 | mgmt | 7.857 | 45.857 | 391 | 325 |
| switch-a2 | ether1 | 7.857 | 45.857 | 412 | 329 |
| switch-a2 | ether2 | 7.857 | 45.857 | 77 | 556 |
| switch-a2 | ether3 | 7.857 | 45.857 | 221 | 315 |
| switch-a2 | ether4 | 7.857 | 45.857 | 244 | 214 |
| switch-a2 | bridge | 7.857 | 45.857 | 8 | 0 |
| switch-a2 | host2 | 7.857 | 45.857 | 244 | 214 |
| switch-a2 | inter-pair | 7.857 | 45.857 | 221 | 315 |
| switch-a2 | lo | 7.857 | 45.857 | 2 | 2 |
| switch-a2 | mgmt | 7.857 | 45.857 | 386 | 310 |
| switch-b1 | ether1 | 7.858 | 45.858 | 388 | 334 |
| switch-b1 | ether2 | 7.858 | 45.858 | 830 | 182 |
| switch-b1 | ether3 | 7.858 | 45.858 | 848 | 1581 |
| switch-b1 | ether4 | 7.858 | 45.858 | 1581 | 771 |
| switch-b1 | host1 | 7.858 | 45.858 | 1581 | 771 |
| switch-b1 | inter-pair | 7.858 | 45.858 | 848 | 1581 |
| switch-b1 | lo | 7.858 | 45.858 | 1 | 1 |
| switch-b1 | mgmt | 7.858 | 45.858 | 390 | 334 |
| switch-b2 | ether1 | 7.858 | 45.858 | 389 | 343 |
| switch-b2 | ether2 | 7.858 | 45.858 | 182 | 830 |
| switch-b2 | ether3 | 7.858 | 45.858 | 328 | 239 |
| switch-b2 | ether4 | 7.858 | 45.858 | 250 | 403 |
| switch-b2 | host1 | 7.858 | 45.858 | 250 | 403 |
| switch-b2 | inter-pair | 7.858 | 45.858 | 328 | 239 |
| switch-b2 | lo | 7.858 | 45.858 | 1 | 1 |
| switch-b2 | mgmt | 7.858 | 45.858 | 391 | 342 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 45.857 | 48.857 | 34 | 25 |
| switch-a1 | ether2 | 45.857 | 48.857 | 86 | 15 |
| switch-a1 | ether3 | 45.857 | 48.857 | 156 | 80 |
| switch-a1 | ether4 | 45.857 | 48.857 | 80 | 156 |
| switch-a1 | host2 | 45.857 | 48.857 | 59 | 115 |
| switch-a1 | inter-pair | 45.857 | 48.857 | 115 | 60 |
| switch-a1 | mgmt | 45.857 | 48.857 | 28 | 19 |
| switch-a2 | ether1 | 45.857 | 48.858 | 24 | 19 |
| switch-a2 | ether2 | 45.857 | 48.858 | 6 | 64 |
| switch-a2 | ether3 | 45.857 | 48.858 | 32 | 32 |
| switch-a2 | ether4 | 45.857 | 48.858 | 32 | 32 |
| switch-a2 | host2 | 45.857 | 48.858 | 32 | 32 |
| switch-a2 | inter-pair | 45.857 | 48.858 | 32 | 32 |
| switch-a2 | mgmt | 45.857 | 48.858 | 24 | 19 |
| switch-b1 | ether1 | 45.858 | 48.858 | 28 | 19 |
| switch-b1 | ether2 | 45.858 | 48.858 | 66 | 8 |
| switch-b1 | ether3 | 45.858 | 48.858 | 60 | 115 |
| switch-b1 | ether4 | 45.858 | 48.858 | 118 | 59 |
| switch-b1 | host1 | 45.858 | 48.858 | 118 | 59 |
| switch-b1 | inter-pair | 45.858 | 48.858 | 60 | 115 |
| switch-b1 | mgmt | 45.858 | 48.858 | 28 | 19 |
| switch-b2 | ether1 | 45.858 | 48.858 | 29 | 22 |
| switch-b2 | ether2 | 45.858 | 48.858 | 8 | 66 |
| switch-b2 | ether3 | 45.858 | 48.858 | 32 | 32 |
| switch-b2 | ether4 | 45.858 | 48.858 | 32 | 31 |
| switch-b2 | host1 | 45.858 | 48.858 | 32 | 31 |
| switch-b2 | inter-pair | 45.858 | 48.858 | 32 | 32 |
| switch-b2 | mgmt | 45.858 | 48.858 | 29 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00717 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00115 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.140 | 3.861 | 80 | 164 |
| host1 | eth2 | -0.140 | 3.861 | 42 | 50 |
| host2 | eth1 | -0.140 | 3.860 | 156 | 88 |
| host2 | eth2 | -0.140 | 3.860 | 42 | 50 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.861 | 7.861 | 84 | 161 |
| host1 | eth2 | 3.861 | 7.861 | 43 | 43 |
| host2 | eth1 | 3.860 | 7.861 | 161 | 84 |
| host2 | eth2 | 3.860 | 7.861 | 43 | 43 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.861 | 45.874 | 769 | 1579 |
| host1 | eth2 | 7.861 | 45.874 | 403 | 251 |
| host2 | eth1 | 7.861 | 45.866 | 1573 | 851 |
| host2 | eth2 | 7.861 | 45.866 | 226 | 262 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 45.874 | 48.874 | 60 | 119 |
| host1 | eth2 | 45.874 | 48.874 | 31 | 31 |
| host2 | eth1 | 45.866 | 48.867 | 118 | 60 |
| host2 | eth2 | 45.866 | 48.867 | 31 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 481 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 482 frames at one every 100 ms, 1 returned to the sender, 45 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.565876 to 50.6258 s, switch-a2 -0.536529 to 50.6775 s, switch-b1 -0.495961 to 50.7032 s, switch-b2 -0.463469 to 50.7252 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.383 | test | reboot-a-secondary-cables-down started in lab two-pair |
| -0.606 | state | lab state before the test, try 1: pass |
| -0.566 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.537 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.496 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.463 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.460 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.159 | state | check before the steps: pass |
| -0.159 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.159 | state | All four switches run with spanning tree off. pass |
| -0.159 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.159 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.159 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.159 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.159 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.144 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.143 | state | watching host bonds on host1, host2 |
| -0.143 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.143 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.142 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.142 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.140 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:88:e2:03 |
| -0.140 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:88:e2:03 |
| -0.140 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:36:03 |
| -0.140 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:36:03 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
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
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.600 | quiet window | clean |
| 4.600 | step | Baseline |
| 8.601 | step | Reboot switch-a2 with its cables down |
| 8.723 | reboot | dispatching the reboot to switch-a2 |
| 8.764 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.764 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.764 | reboot | switch-a2 command returned: accepted |
| 8.765 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.765 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.857 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.857 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.941 | host1-via-secondaries-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.42 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 2 of 3 |
| 9.023 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 9.133 | cable | switch-a2:eth3 set down |
| 9.146 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 12 ms |
| 9.149 | cable | switch-a2:eth2 set down |
| 9.149 | cable | switch-a2:eth2 down at both ends |
| 9.153 | switch-b2 log | interface,info inter-pair link down |
| 9.158 | cable | switch-a2:eth1 set down |
| 9.158 | cable | switch-a2:eth1 down at both ends |
| 9.268 | switch-a1 log | interface,info ether2 link down |
| 9.346 | switch-b2 log | interface,info ether3 link down |
| 9.861 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.860 and 9.926 s |
| 15.857 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.826 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 16.830 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 16.833 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 16.862 | host2 eth2 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:88:e2:03 → 00:00:00:00:00:00; between 15.861 and 16.922 s |
| 16.885 | cable | switch-a2:eth1 set up |
| 16.886 | cable | switch-a2:eth1 up at both ends |
| 16.890 | cable | switch-a2:eth3 set up |
| 16.893 | cable | switch-a2:eth2 set up |
| 16.893 | cable | switch-a2:eth2 up at both ends |
| 16.894 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 5 ms |
| 16.963 | switch-b2 log | interface,info inter-pair link up |
| 16.978 | host1-via-secondaries-to-host2 | 91 pings lost at one ping every 100 ms, traffic stopped for 9.363 to 9.568 s, request absent at destination; lost requests seen at host1:eth1 0 of 91, host1:eth2 91 of 91, host2:eth1 0 of 91, host2:eth2 23 of 91, switch-b1:eth2 0 of 91, switch-b2:eth2 90 of 91 |
| 17.265 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.356 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 17.835 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 22.844 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.540 | recovery | full lab state after reboot of switch-a2: fail |
| 23.857 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.857 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.860 | switch-a2 log | interface,info inter-pair link up |
| 23.871 | switch-a2 log | interface,info host2 link up |
| 24.829 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.829 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.863 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:88:e2:03; between 23.862 and 24.928 s |
| 26.863 | host2 eth2 | eligible no → yes; between 25.862 and 26.918 s |
| 30.163 | recovery | full lab state after reboot of switch-a2: pass |
| 46.164 | step | Reboot recovery |
| 49.165 | state | MLAG-state sampling stopped |
| 49.165 | state | host-bond sampling stopped |
| 49.165 | steps | last step ended |
| 50.077 | state | check after the steps: pass |
| 50.077 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.077 | state | All four switches run with spanning tree off. pass |
| 50.077 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 50.077 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.077 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 50.077 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.077 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.077 | streams | measurement ended; captures wait for final replies |
| 50.592 | stopped | captures and streams stopped |
| 50.626 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 50.678 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 50.703 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 50.725 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 50.728 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
