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
| Reboot switch-a1 with its cables down | host1:bond0 → host2:bond0 | 5 s | 126 at one ping every 100 ms | 12.688 to 12.897 s | fail |
| Reboot switch-a1 with its cables down | host2:bond0 → host1:bond0 | 5 s | 126 at one ping every 100 ms | 12.688 to 12.895 s | fail |
| Reboot switch-a1 with its cables down | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 54 s. The switch reported 7 s at +9.79904 s.
- QEMU reported the switch's reset at +0.279619 s, and its cables switch-a1:eth1, switch-a1:eth2, switch-a1:eth3 were down at both ends by +0.364477 s.
- The switch started its port behind switch-a1:eth1 at +4.7175 s, and that cable was up at both ends by +4.75444 s.
- The switch started its port behind switch-a1:eth2 at +4.7178 s, and that cable was up at both ends by +4.75529 s.
- The switch started its port behind switch-a1:eth3 at +4.71878 s, and that cable was up at both ends by +4.74936 s.
- Full lab state was pass at +23.2715 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 207 frames (107 from 52:54:00:85:32:01, 100 from 52:54:00:d4:6d:01), most in 10 s: 66, from 23.3714 s (Reboot switch-a1 with its cables down), most in 1 s: 27 · pass.
- switch-a2:eth1 · 207 frames (107 from 52:54:00:85:32:01, 100 from 52:54:00:d4:6d:01), most in 10 s: 66, from 23.3714 s (Reboot switch-a1 with its cables down), most in 1 s: 27 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 246 frames (123 from 52:54:00:21:0c:01, 123 from 52:54:00:dc:02:01), most in 10 s: 56, from 32.0217 s (Reboot switch-a1 with its cables down), most in 1 s: 12 · pass.
- switch-b2:eth1 · 246 frames (123 from 52:54:00:21:0c:01, 123 from 52:54:00:dc:02:01), most in 10 s: 56, from 32.0217 s (Reboot switch-a1 with its cables down), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 2 unreachable, longest interval 6 s.
- switch-a2 · 51 samples, 0 unreachable, longest interval 1.00026 s.
- switch-b1 · 51 samples, 0 unreachable, longest interval 1.00028 s.
- switch-b2 · 51 samples, 0 unreachable, longest interval 1.0037 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1 with its cables down**: first state other than connected: switch-a2 connecting at 8.827 s; first unreachable sample: switch-a1 at 8.827 s; traffic back: host1-to-host2 at 25.893 s, host2-to-host1 at 25.893 s, host1-via-secondaries-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.173 | 3.827 | 145 | 103 |
| switch-a1 | ether2 | -0.173 | 3.827 | 98 | 22 |
| switch-a1 | ether3 | -0.173 | 3.827 | 158 | 85 |
| switch-a1 | ether4 | -0.173 | 3.827 | 89 | 155 |
| switch-a1 | host2 | -0.173 | 3.827 | 89 | 155 |
| switch-a1 | inter-pair | -0.173 | 3.827 | 158 | 85 |
| switch-a1 | lo | -0.173 | 3.827 | 1 | 1 |
| switch-a1 | mgmt | -0.173 | 3.827 | 147 | 103 |
| switch-a2 | ether1 | -0.173 | 3.828 | 141 | 104 |
| switch-a2 | ether2 | -0.173 | 3.828 | 22 | 98 |
| switch-a2 | ether3 | -0.173 | 3.828 | 46 | 48 |
| switch-a2 | ether4 | -0.173 | 3.828 | 51 | 43 |
| switch-a2 | host2 | -0.173 | 3.828 | 51 | 43 |
| switch-a2 | inter-pair | -0.173 | 3.828 | 46 | 48 |
| switch-a2 | lo | -0.173 | 3.828 | 1 | 1 |
| switch-a2 | mgmt | -0.173 | 3.828 | 143 | 104 |
| switch-b1 | ether1 | -0.173 | 3.827 | 140 | 106 |
| switch-b1 | ether2 | -0.173 | 3.827 | 99 | 22 |
| switch-b1 | ether3 | -0.173 | 3.827 | 86 | 158 |
| switch-b1 | ether4 | -0.173 | 3.827 | 163 | 82 |
| switch-b1 | host1 | -0.173 | 3.827 | 163 | 82 |
| switch-b1 | inter-pair | -0.173 | 3.827 | 86 | 158 |
| switch-b1 | lo | -0.173 | 3.827 | 1 | 1 |
| switch-b1 | mgmt | -0.173 | 3.827 | 142 | 106 |
| switch-b2 | ether1 | -0.172 | 3.828 | 158 | 111 |
| switch-b2 | ether2 | -0.172 | 3.828 | 20 | 97 |
| switch-b2 | ether3 | -0.172 | 3.828 | 49 | 46 |
| switch-b2 | ether4 | -0.172 | 3.828 | 50 | 43 |
| switch-b2 | host1 | -0.172 | 3.828 | 50 | 43 |
| switch-b2 | inter-pair | -0.172 | 3.828 | 49 | 46 |
| switch-b2 | lo | -0.172 | 3.828 | 1 | 1 |
| switch-b2 | mgmt | -0.172 | 3.828 | 160 | 110 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.827 | 7.827 | 28 | 29 |
| switch-a1 | ether2 | 3.827 | 7.827 | 88 | 10 |
| switch-a1 | ether3 | 3.827 | 7.827 | 160 | 81 |
| switch-a1 | ether4 | 3.827 | 7.827 | 81 | 160 |
| switch-a1 | host2 | 3.827 | 7.827 | 81 | 160 |
| switch-a1 | inter-pair | 3.827 | 7.827 | 160 | 81 |
| switch-a1 | mgmt | 3.827 | 7.827 | 28 | 28 |
| switch-a2 | ether1 | 3.828 | 7.827 | 32 | 28 |
| switch-a2 | ether2 | 3.828 | 7.827 | 10 | 88 |
| switch-a2 | ether3 | 3.828 | 7.827 | 43 | 45 |
| switch-a2 | ether4 | 3.828 | 7.827 | 42 | 43 |
| switch-a2 | host2 | 3.828 | 7.827 | 42 | 43 |
| switch-a2 | inter-pair | 3.828 | 7.827 | 43 | 45 |
| switch-a2 | mgmt | 3.828 | 7.827 | 32 | 27 |
| switch-b1 | ether1 | 3.827 | 7.827 | 26 | 21 |
| switch-b1 | ether2 | 3.827 | 7.827 | 64 | 6 |
| switch-b1 | ether3 | 3.827 | 7.827 | 60 | 119 |
| switch-b1 | ether4 | 3.827 | 7.827 | 119 | 61 |
| switch-b1 | host1 | 3.827 | 7.827 | 119 | 61 |
| switch-b1 | inter-pair | 3.827 | 7.827 | 60 | 119 |
| switch-b1 | mgmt | 3.827 | 7.827 | 26 | 21 |
| switch-b2 | ether1 | 3.828 | 7.828 | 31 | 29 |
| switch-b2 | ether2 | 3.828 | 7.828 | 8 | 86 |
| switch-b2 | ether3 | 3.828 | 7.828 | 45 | 43 |
| switch-b2 | ether4 | 3.828 | 7.828 | 43 | 43 |
| switch-b2 | host1 | 3.828 | 7.828 | 43 | 43 |
| switch-b2 | inter-pair | 3.828 | 7.828 | 45 | 43 |
| switch-b2 | mgmt | 3.828 | 7.828 | 31 | 29 |

**Reboot switch-a1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.827 | 46.827 | 424 | 352 |
| switch-a1 | ether2 | 7.827 | 46.827 | 472 | 216 |
| switch-a1 | ether3 | 7.827 | 46.827 | 807 | 673 |
| switch-a1 | ether4 | 7.827 | 46.827 | 470 | 800 |
| switch-a1 | bridge | 7.827 | 46.827 | 8 | 0 |
| switch-a1 | host2 | 7.827 | 46.827 | 470 | 800 |
| switch-a1 | inter-pair | 7.827 | 46.827 | 807 | 673 |
| switch-a1 | lo | 7.827 | 46.827 | 2 | 2 |
| switch-a1 | mgmt | 7.827 | 46.827 | 399 | 333 |
| switch-a2 | ether1 | 7.827 | 46.827 | 386 | 309 |
| switch-a2 | ether2 | 7.827 | 46.827 | 321 | 510 |
| switch-a2 | ether3 | 7.827 | 46.827 | 958 | 501 |
| switch-a2 | ether4 | 7.827 | 46.827 | 507 | 953 |
| switch-a2 | bridge | 7.827 | 46.827 | 4 | 0 |
| switch-a2 | host2 | 7.827 | 46.827 | 507 | 953 |
| switch-a2 | inter-pair | 7.827 | 46.827 | 958 | 501 |
| switch-a2 | lo | 7.827 | 46.827 | 1 | 1 |
| switch-a2 | mgmt | 7.827 | 46.827 | 388 | 309 |
| switch-b1 | ether1 | 7.827 | 46.827 | 384 | 325 |
| switch-b1 | ether2 | 7.827 | 46.827 | 610 | 434 |
| switch-b1 | ether3 | 7.827 | 46.827 | 705 | 869 |
| switch-b1 | ether4 | 7.827 | 46.827 | 880 | 789 |
| switch-b1 | host1 | 7.827 | 46.827 | 880 | 789 |
| switch-b1 | inter-pair | 7.827 | 46.827 | 705 | 869 |
| switch-b1 | lo | 7.827 | 46.827 | 1 | 1 |
| switch-b1 | mgmt | 7.827 | 46.827 | 386 | 324 |
| switch-b2 | ether1 | 7.828 | 46.828 | 390 | 331 |
| switch-b2 | ether2 | 7.828 | 46.828 | 434 | 610 |
| switch-b2 | ether3 | 7.828 | 46.828 | 501 | 958 |
| switch-b2 | ether4 | 7.828 | 46.828 | 961 | 412 |
| switch-b2 | host1 | 7.828 | 46.828 | 961 | 412 |
| switch-b2 | inter-pair | 7.828 | 46.828 | 501 | 958 |
| switch-b2 | lo | 7.828 | 46.828 | 1 | 1 |
| switch-b2 | mgmt | 7.828 | 46.828 | 392 | 330 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.827 | 49.827 | 24 | 23 |
| switch-a1 | ether2 | 46.827 | 49.827 | 66 | 8 |
| switch-a1 | ether3 | 46.827 | 49.827 | 119 | 60 |
| switch-a1 | ether4 | 46.827 | 49.827 | 61 | 119 |
| switch-a1 | host2 | 46.827 | 49.827 | 61 | 119 |
| switch-a1 | inter-pair | 46.827 | 49.827 | 119 | 60 |
| switch-a1 | mgmt | 46.827 | 49.827 | 24 | 23 |
| switch-a2 | ether1 | 46.827 | 49.827 | 29 | 22 |
| switch-a2 | ether2 | 46.827 | 49.827 | 8 | 66 |
| switch-a2 | ether3 | 46.827 | 49.827 | 32 | 32 |
| switch-a2 | ether4 | 46.827 | 49.827 | 32 | 32 |
| switch-a2 | host2 | 46.827 | 49.827 | 32 | 32 |
| switch-a2 | inter-pair | 46.827 | 49.827 | 32 | 32 |
| switch-a2 | mgmt | 46.827 | 49.827 | 29 | 22 |
| switch-b1 | ether1 | 46.827 | 49.827 | 27 | 22 |
| switch-b1 | ether2 | 46.827 | 49.827 | 66 | 8 |
| switch-b1 | ether3 | 46.827 | 49.827 | 61 | 119 |
| switch-b1 | ether4 | 46.827 | 49.827 | 119 | 61 |
| switch-b1 | host1 | 46.827 | 49.827 | 119 | 61 |
| switch-b1 | inter-pair | 46.827 | 49.827 | 61 | 119 |
| switch-b1 | mgmt | 46.827 | 49.827 | 27 | 22 |
| switch-b2 | ether1 | 46.828 | 49.828 | 30 | 22 |
| switch-b2 | ether2 | 46.828 | 49.828 | 8 | 66 |
| switch-b2 | ether3 | 46.828 | 49.828 | 32 | 32 |
| switch-b2 | ether4 | 46.828 | 49.828 | 32 | 32 |
| switch-b2 | host1 | 46.828 | 49.828 | 32 | 32 |
| switch-b2 | inter-pair | 46.828 | 49.828 | 32 | 32 |
| switch-b2 | mgmt | 46.828 | 49.828 | 30 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00144 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00187 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.172 | 3.828 | 81 | 164 |
| host1 | eth2 | -0.172 | 3.828 | 42 | 50 |
| host2 | eth1 | -0.171 | 3.829 | 156 | 89 |
| host2 | eth2 | -0.171 | 3.829 | 42 | 51 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.828 | 7.829 | 80 | 155 |
| host1 | eth2 | 3.828 | 7.829 | 42 | 42 |
| host2 | eth1 | 3.829 | 7.831 | 156 | 80 |
| host2 | eth2 | 3.829 | 7.831 | 42 | 41 |

**Reboot switch-a1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.829 | 46.834 | 789 | 881 |
| host1 | eth2 | 7.829 | 46.834 | 412 | 961 |
| host2 | eth1 | 7.831 | 46.834 | 864 | 506 |
| host2 | eth2 | 7.831 | 46.834 | 953 | 507 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.834 | 49.834 | 61 | 119 |
| host1 | eth2 | 46.834 | 49.834 | 32 | 32 |
| host2 | eth1 | 46.834 | 49.835 | 119 | 60 |
| host2 | eth2 | 46.834 | 49.835 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 494 frames at one every 100 ms, 1 returned to the sender, 40 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 494 frames at one every 100 ms, 1 returned to the sender, 40 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.526338 to 52.0175 s, switch-a2 -0.491963 to 52.0522 s, switch-b1 -0.467282 to 52.0915 s, switch-b2 -0.436698 to 52.1286 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.105 | test | reboot-a-primary-cables-down started in lab two-pair |
| -0.554 | state | lab state before the test, try 1: pass |
| -0.526 | switch-a1 log | script,info networka reboot-a-primary-cables-down start |
| -0.492 | switch-a2 log | script,info networka reboot-a-primary-cables-down start |
| -0.467 | switch-b1 log | script,info networka reboot-a-primary-cables-down start |
| -0.437 | switch-b2 log | script,info networka reboot-a-primary-cables-down start |
| -0.433 | switch log | marker 'networka reboot-a-primary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.184 | state | check before the steps: pass |
| -0.184 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.184 | state | All four switches run with spanning tree off. pass |
| -0.184 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.184 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.184 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.173 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.173 | state | watching host bonds on host1, host2 |
| -0.173 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.173 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.173 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.172 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.172 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:21:0c:03 |
| -0.172 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:21:0c:03 |
| -0.171 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:85:32:03 |
| -0.171 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:85:32:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:eth1 |
| -0.060 | capture | started at host1:eth2 |
| -0.060 | capture | started at host1:via-secondaries |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at switch-a1:eth1 |
| -0.060 | capture | started at switch-a2:eth1 |
| -0.060 | capture | started at switch-b1:eth1 |
| -0.060 | capture | started at switch-b1:eth2 |
| -0.060 | capture | started at switch-b2:eth1 |
| -0.060 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.245 | quiet window | clean |
| 4.245 | step | Baseline |
| 8.246 | step | Reboot switch-a1 with its cables down |
| 8.340 | reboot | dispatching the reboot to switch-a1 |
| 8.372 | reboot | switch-a1 command returned: accepted |
| 8.372 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.372 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.373 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.373 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.525 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 1 of 3, host2:eth1 2 of 3, host2:eth2 1 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 1 of 3; lost replies seen at host1:eth1 1 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 0 of 3, switch-b2:eth2 0 of 3 |
| 8.525 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch-b1:eth2 2 of 3, switch-b2:eth2 0 of 3 |
| 8.619 | reboot | switch-a1 reset; setting switch-a1:eth1, switch-a1:eth2, switch-a1:eth3 down |
| 8.695 | cable | switch-a1:eth3 set down |
| 8.699 | cable | switch-a1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.703 | cable | switch-a1:eth1 set down |
| 8.703 | cable | switch-a1:eth1 down at both ends |
| 8.704 | cable | switch-a1:eth2 set down |
| 8.704 | cable | switch-a1:eth2 down at both ends |
| 8.801 | switch-b1 log | interface,info inter-pair link down |
| 8.827 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.827 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.831 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.831 and 8.878 s |
| 9.357 | switch-b1 log | interface,info ether3 link down |
| 9.595 | switch-a2 log | interface,info ether2 link down |
| 13.057 | reboot | switch-a1 started its port behind switch-a1:eth1; setting the cable up |
| 13.058 | reboot | switch-a1 started its port behind switch-a1:eth2; setting the cable up |
| 13.058 | reboot | switch-a1 started its port behind switch-a1:eth3; setting the cable up |
| 13.086 | cable | switch-a1:eth3 set up |
| 13.089 | cable | switch-a1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 13.094 | cable | switch-a1:eth1 set up |
| 13.094 | cable | switch-a1:eth1 up at both ends |
| 13.095 | cable | switch-a1:eth2 set up |
| 13.095 | cable | switch-a1:eth2 up at both ends |
| 13.201 | switch-b1 log | interface,info inter-pair link up |
| 13.205 | host2-to-host1 | 123 pings lost at one ping every 100 ms, traffic stopped for 12.688 to 12.895 s, reply absent at source; lost requests seen at host1:eth1 0 of 123, host1:eth2 123 of 123, host2:eth1 0 of 123, host2:eth2 123 of 123, switch-b1:eth2 0 of 123, switch-b2:eth2 123 of 123; lost replies seen at host1:eth1 123 of 123, host1:eth2 0 of 123, host2:eth1 23 of 123, host2:eth2 0 of 123, switch-b1:eth2 123 of 123, switch-b2:eth2 0 of 123 |
| 13.205 | host1-to-host2 | 123 pings lost at one ping every 100 ms, traffic stopped for 12.688 to 12.897 s, request absent at destination; lost requests seen at host1:eth1 123 of 123, host1:eth2 0 of 123, host2:eth1 23 of 123, host2:eth2 0 of 123, switch-b1:eth2 123 of 123, switch-b2:eth2 0 of 123 |
| 13.372 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 13.592 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.832 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:85:32:03 → 00:00:00:00:00:00; between 12.831 and 13.896 s |
| 15.827 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.056 | switch-a1 log | bridge,warning "bridge" peer link down |
| 19.337 | recovery | full lab state after reboot of switch-a1: fail |
| 23.375 | switch-a1 log | interface,info inter-pair link up |
| 23.379 | switch-a1 log | interface,info host2 link up |
| 23.827 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.827 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.833 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:85:32:03; between 22.832 and 23.877 s |
| 24.051 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.051 | switch-a1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.479 | recovery | full lab state after reboot of switch-a1: fail |
| 26.833 | host2 eth1 | eligible no → yes; between 25.833 and 26.880 s |
| 31.611 | recovery | full lab state after reboot of switch-a1: pass |
| 47.611 | step | Reboot recovery |
| 50.612 | state | MLAG-state sampling stopped |
| 50.612 | state | host-bond sampling stopped |
| 50.612 | steps | last step ended |
| 51.473 | state | check after the steps: pass |
| 51.473 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.473 | state | All four switches run with spanning tree off. pass |
| 51.473 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 51.473 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.473 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.473 | streams | measurement ended; captures wait for final replies |
| 51.984 | stopped | captures and streams stopped |
| 52.017 | switch-a1 log | script,info networka reboot-a-primary-cables-down end |
| 52.052 | switch-a2 log | script,info networka reboot-a-primary-cables-down end |
| 52.091 | switch-b1 log | script,info networka reboot-a-primary-cables-down end |
| 52.129 | switch-b2 log | script,info networka reboot-a-primary-cables-down end |
| 52.133 | switch log | marker 'networka reboot-a-primary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
