# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 104 at one ping every 100 ms | 7.69601 to 7.90402 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 104 at one ping every 100 ms | 7.69601 to 7.90402 s | fail |
| Reboot switch-b1 | host1:via-secondaries → host2:bond0 | 0 s | 33 at one ping every 100 ms | 3.32802 to 3.53601 s | fail |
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

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 58 s. The switch reported 4 s at +7.11892 s.
- Full lab state was pass at +24.4209 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 256 frames (128 from 52:54:00:05:aa:01, 128 from 52:54:00:89:68:01), most in 10 s: 66, from 19.7403 s (Reboot switch-b1), most in 1 s: 16 · pass.
- switch-a2:eth1 · 256 frames (128 from 52:54:00:05:aa:01, 128 from 52:54:00:89:68:01), most in 10 s: 66, from 19.7403 s (Reboot switch-b1), most in 1 s: 16 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 243 frames (119 from 52:54:00:a1:98:01, 124 from 52:54:00:c8:05:01), most in 10 s: 90, from 23.0677 s (Reboot switch-b1), most in 1 s: 36 · pass.
- switch-b2:eth1 · 243 frames (119 from 52:54:00:a1:98:01, 124 from 52:54:00:c8:05:01), most in 10 s: 90, from 23.0676 s (Reboot switch-b1), most in 1 s: 36 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 52 samples, 0 unreachable, longest interval 1.00011 s.
- switch-a2 · 52 samples, 0 unreachable, longest interval 1.00019 s.
- switch-b1 · 48 samples, 2 unreachable, longest interval 5.01727 s.
- switch-b2 · 52 samples, 0 unreachable, longest interval 1.00389 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b1**: first state other than connected: switch-b2 connecting at 8.825 s; first unreachable sample: switch-b1 at 8.824 s; traffic back: host1-to-host2 at 23.700 s, host2-to-host1 at 23.700 s, host1-via-secondaries-to-host2 at 23.700 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.177 | 3.823 | 229 | 165 |
| switch-a1 | ether2 | -0.177 | 3.823 | 33 | 30 |
| switch-a1 | ether3 | -0.177 | 3.823 | 92 | 88 |
| switch-a1 | ether4 | -0.177 | 3.823 | 92 | 86 |
| switch-a1 | host2 | -0.177 | 3.823 | 92 | 86 |
| switch-a1 | inter-pair | -0.177 | 3.823 | 92 | 88 |
| switch-a1 | lo | -0.177 | 3.823 | 1 | 1 |
| switch-a1 | mgmt | -0.177 | 3.823 | 231 | 165 |
| switch-a2 | ether1 | -0.177 | 3.823 | 241 | 170 |
| switch-a2 | ether2 | -0.177 | 3.823 | 28 | 31 |
| switch-a2 | ether3 | -0.177 | 3.823 | 53 | 48 |
| switch-a2 | ether4 | -0.177 | 3.823 | 53 | 45 |
| switch-a2 | host2 | -0.177 | 3.823 | 53 | 45 |
| switch-a2 | inter-pair | -0.177 | 3.823 | 53 | 48 |
| switch-a2 | lo | -0.177 | 3.823 | 1 | 1 |
| switch-a2 | mgmt | -0.177 | 3.823 | 243 | 170 |
| switch-b1 | ether1 | -0.177 | 3.824 | 236 | 167 |
| switch-b1 | ether2 | -0.177 | 3.824 | 45 | 38 |
| switch-b1 | ether3 | -0.177 | 3.824 | 95 | 94 |
| switch-b1 | ether4 | -0.177 | 3.824 | 93 | 92 |
| switch-b1 | host1 | -0.177 | 3.824 | 93 | 92 |
| switch-b1 | inter-pair | -0.177 | 3.824 | 95 | 94 |
| switch-b1 | lo | -0.177 | 3.824 | 1 | 1 |
| switch-b1 | mgmt | -0.177 | 3.824 | 238 | 165 |
| switch-b2 | ether1 | -0.177 | 3.824 | 230 | 170 |
| switch-b2 | ether2 | -0.177 | 3.824 | 38 | 45 |
| switch-b2 | ether3 | -0.177 | 3.824 | 51 | 54 |
| switch-b2 | ether4 | -0.177 | 3.824 | 55 | 49 |
| switch-b2 | host1 | -0.177 | 3.824 | 55 | 49 |
| switch-b2 | inter-pair | -0.177 | 3.824 | 51 | 54 |
| switch-b2 | lo | -0.177 | 3.824 | 1 | 1 |
| switch-b2 | mgmt | -0.177 | 3.824 | 232 | 166 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.823 | 7.823 | 33 | 30 |
| switch-a1 | ether2 | 3.823 | 7.823 | 12 | 10 |
| switch-a1 | ether3 | 3.823 | 7.823 | 84 | 83 |
| switch-a1 | ether4 | 3.823 | 7.823 | 82 | 83 |
| switch-a1 | host2 | 3.823 | 7.823 | 82 | 83 |
| switch-a1 | inter-pair | 3.823 | 7.823 | 84 | 83 |
| switch-a1 | mgmt | 3.823 | 7.823 | 33 | 30 |
| switch-a2 | ether1 | 3.823 | 7.824 | 32 | 31 |
| switch-a2 | ether2 | 3.823 | 7.824 | 10 | 12 |
| switch-a2 | ether3 | 3.823 | 7.824 | 42 | 42 |
| switch-a2 | ether4 | 3.823 | 7.824 | 42 | 43 |
| switch-a2 | host2 | 3.823 | 7.824 | 42 | 43 |
| switch-a2 | inter-pair | 3.823 | 7.824 | 42 | 42 |
| switch-a2 | mgmt | 3.823 | 7.824 | 32 | 31 |
| switch-b1 | ether1 | 3.824 | 7.824 | 35 | 30 |
| switch-b1 | ether2 | 3.824 | 7.824 | 12 | 10 |
| switch-b1 | ether3 | 3.824 | 7.824 | 83 | 84 |
| switch-b1 | ether4 | 3.824 | 7.824 | 82 | 83 |
| switch-b1 | host1 | 3.824 | 7.824 | 82 | 83 |
| switch-b1 | inter-pair | 3.824 | 7.824 | 83 | 84 |
| switch-b1 | mgmt | 3.824 | 7.824 | 35 | 30 |
| switch-b2 | ether1 | 3.824 | 7.825 | 35 | 30 |
| switch-b2 | ether2 | 3.824 | 7.825 | 10 | 12 |
| switch-b2 | ether3 | 3.824 | 7.825 | 42 | 42 |
| switch-b2 | ether4 | 3.824 | 7.825 | 42 | 43 |
| switch-b2 | host1 | 3.824 | 7.825 | 42 | 43 |
| switch-b2 | inter-pair | 3.824 | 7.825 | 42 | 42 |
| switch-b2 | mgmt | 3.824 | 7.825 | 35 | 30 |

**Reboot switch-b1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.823 | 47.827 | 572 | 440 |
| switch-a1 | ether2 | 7.823 | 47.827 | 208 | 107 |
| switch-a1 | ether3 | 7.823 | 47.827 | 574 | 522 |
| switch-a1 | ether4 | 7.823 | 47.827 | 519 | 704 |
| switch-a1 | host2 | 7.823 | 47.827 | 519 | 704 |
| switch-a1 | inter-pair | 7.823 | 47.827 | 574 | 522 |
| switch-a1 | lo | 7.823 | 47.827 | 1 | 1 |
| switch-a1 | mgmt | 7.823 | 47.827 | 573 | 438 |
| switch-a2 | ether1 | 7.824 | 47.827 | 559 | 437 |
| switch-a2 | ether2 | 7.824 | 47.827 | 107 | 208 |
| switch-a2 | ether3 | 7.824 | 47.827 | 490 | 522 |
| switch-a2 | ether4 | 7.824 | 47.827 | 493 | 393 |
| switch-a2 | host2 | 7.824 | 47.827 | 493 | 393 |
| switch-a2 | inter-pair | 7.824 | 47.827 | 490 | 522 |
| switch-a2 | lo | 7.824 | 47.827 | 1 | 1 |
| switch-a2 | mgmt | 7.824 | 47.827 | 560 | 435 |
| switch-b1 | ether1 | 7.824 | 47.845 | 649 | 471 |
| switch-b1 | ether2 | 7.824 | 47.845 | 111 | 99 |
| switch-b1 | ether3 | 7.824 | 47.845 | 500 | 521 |
| switch-b1 | ether4 | 7.824 | 47.845 | 498 | 562 |
| switch-b1 | bridge | 7.824 | 47.845 | 10 | 0 |
| switch-b1 | host1 | 7.824 | 47.845 | 498 | 562 |
| switch-b1 | inter-pair | 7.824 | 47.845 | 500 | 521 |
| switch-b1 | lo | 7.824 | 47.845 | 2 | 2 |
| switch-b1 | mgmt | 7.824 | 47.845 | 624 | 452 |
| switch-b2 | ether1 | 7.825 | 47.835 | 582 | 435 |
| switch-b2 | ether2 | 7.825 | 47.835 | 104 | 120 |
| switch-b2 | ether3 | 7.825 | 47.835 | 523 | 491 |
| switch-b2 | ether4 | 7.825 | 47.835 | 492 | 516 |
| switch-b2 | bridge | 7.825 | 47.835 | 4 | 0 |
| switch-b2 | host1 | 7.825 | 47.835 | 492 | 516 |
| switch-b2 | inter-pair | 7.825 | 47.835 | 523 | 491 |
| switch-b2 | lo | 7.825 | 47.835 | 1 | 1 |
| switch-b2 | mgmt | 7.825 | 47.835 | 583 | 433 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 47.827 | 50.827 | 24 | 24 |
| switch-a1 | ether2 | 47.827 | 50.827 | 7 | 6 |
| switch-a1 | ether3 | 47.827 | 50.827 | 61 | 61 |
| switch-a1 | ether4 | 47.827 | 50.827 | 61 | 61 |
| switch-a1 | host2 | 47.827 | 50.827 | 61 | 61 |
| switch-a1 | inter-pair | 47.827 | 50.827 | 61 | 61 |
| switch-a1 | mgmt | 47.827 | 50.827 | 24 | 24 |
| switch-a2 | ether1 | 47.827 | 50.828 | 24 | 22 |
| switch-a2 | ether2 | 47.827 | 50.828 | 6 | 7 |
| switch-a2 | ether3 | 47.827 | 50.828 | 32 | 32 |
| switch-a2 | ether4 | 47.827 | 50.828 | 32 | 32 |
| switch-a2 | host2 | 47.827 | 50.828 | 32 | 32 |
| switch-a2 | inter-pair | 47.827 | 50.828 | 32 | 32 |
| switch-a2 | mgmt | 47.827 | 50.828 | 24 | 22 |
| switch-b1 | ether1 | 47.845 | 50.845 | 28 | 24 |
| switch-b1 | ether2 | 47.845 | 50.845 | 10 | 9 |
| switch-b1 | ether3 | 47.845 | 50.845 | 62 | 63 |
| switch-b1 | ether4 | 47.845 | 50.845 | 61 | 62 |
| switch-b1 | host1 | 47.845 | 50.845 | 61 | 62 |
| switch-b1 | inter-pair | 47.845 | 50.845 | 62 | 63 |
| switch-b1 | mgmt | 47.845 | 50.845 | 28 | 24 |
| switch-b2 | ether1 | 47.835 | 50.836 | 25 | 23 |
| switch-b2 | ether2 | 47.835 | 50.836 | 8 | 9 |
| switch-b2 | ether3 | 47.835 | 50.836 | 31 | 31 |
| switch-b2 | ether4 | 47.835 | 50.836 | 31 | 31 |
| switch-b2 | host1 | 47.835 | 50.836 | 31 | 31 |
| switch-b2 | inter-pair | 47.835 | 50.836 | 31 | 31 |
| switch-b2 | mgmt | 47.835 | 50.836 | 25 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 52 samples, 0 unreachable, longest interval 1.00322 s.
- host2 · 52 samples, 0 unreachable, longest interval 1.0039 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.176 | 3.825 | 80 | 83 |
| host1 | eth2 | -0.176 | 3.825 | 42 | 42 |
| host2 | eth1 | -0.176 | 3.825 | 80 | 85 |
| host2 | eth2 | -0.176 | 3.825 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.825 | 7.826 | 81 | 80 |
| host1 | eth2 | 3.825 | 7.826 | 42 | 42 |
| host2 | eth1 | 3.825 | 7.826 | 81 | 80 |
| host2 | eth2 | 3.825 | 7.826 | 42 | 42 |

**Reboot switch-b1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.826 | 47.835 | 619 | 523 |
| host1 | eth2 | 7.826 | 47.835 | 516 | 491 |
| host2 | eth1 | 7.826 | 47.835 | 706 | 521 |
| host2 | eth2 | 7.826 | 47.835 | 394 | 493 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 47.835 | 50.835 | 62 | 61 |
| host1 | eth2 | 47.835 | 50.835 | 32 | 32 |
| host2 | eth1 | 47.835 | 50.835 | 61 | 62 |
| host2 | eth2 | 47.835 | 50.835 | 32 | 32 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.80382 to 53.1133 s, switch-a2 -0.776119 to 53.1528 s, switch-b1 -0.737987 to 53.1878 s, switch-b2 -0.687427 to 53.2239 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.757 | test | reboot-b-primary started in lab two-pair-rstp-strict-min-links-1 |
| -0.831 | state | lab state before the test, try 1: pass |
| -0.804 | switch-a1 log | script,info networka reboot-b-primary start |
| -0.776 | switch-a2 log | script,info networka reboot-b-primary start |
| -0.738 | switch-b1 log | script,info networka reboot-b-primary start |
| -0.687 | switch-b2 log | script,info networka reboot-b-primary start |
| -0.685 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.178 | state | check before the steps: pass |
| -0.178 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.178 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.178 | state | All four switches run RSTP. pass |
| -0.178 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.178 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.178 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.178 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.178 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.178 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.178 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.178 | state | watching host bonds on host1, host2 |
| -0.177 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.177 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.177 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.177 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.176 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c8:05:03 |
| -0.176 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c8:05:03 |
| -0.176 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:05:aa:03 |
| -0.176 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:05:aa:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-secondaries |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a1:eth2 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.739 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.739 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.739 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 0.739 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.739 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.737 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.738 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.738 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.738 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.738 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.954 | quiet window | clean |
| 3.954 | step | Baseline |
| 4.733 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.733 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.733 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.733 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.733 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.739 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.739 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.739 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.739 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.739 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.954 | step | Reboot switch-b1 |
| 8.033 | reboot | dispatching the reboot to switch-b1 |
| 8.071 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.071 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.071 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.072 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.072 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.072 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.072 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.072 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.073 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.073 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.076 | reboot | switch-b1 command returned: accepted |
| 8.212 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, request absent at destination; lost requests seen at host1:eth1 29 of 29, host1:eth2 0 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29, switch-a1:eth2 0 of 29, switch-a2:eth2 0 of 29 |
| 8.212 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.121 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 29, host1:eth2 2 of 29, host2:eth1 29 of 29, host2:eth2 0 of 29, switch-a1:eth2 27 of 29, switch-a2:eth2 2 of 29; lost replies seen at host1:eth1 2 of 29, host1:eth2 0 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29, switch-a1:eth2 0 of 29, switch-a2:eth2 0 of 29 |
| 8.733 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.824 | switch-b1 MLAG | unreachable: Device did not acknowledge the command |
| 8.825 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.747 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.918 | switch-a1 log | interface,info inter-pair link down |
| 10.981 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.981 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.981 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.829 | host1 eth1 | eligible yes → no; between 10.828 and 11.879 s |
| 12.979 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.979 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.979 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.399 | switch-b1 log | bridge,stp host1:0  becomes Designated |
| 14.399 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 14.399 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 14.399 | switch-b1 log | bridge,stp host1:0  learning |
| 14.399 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 14.399 | switch-b1 log | bridge,stp host1:0  forwarding |
| 14.399 | switch-b1 log | interface,info lo link up |
| 14.399 | switch-b1 log | interface,info mgmt link up |
| 14.399 | switch-b1 log | interface,info host1 link up |
| 14.841 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.978 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.978 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.978 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.977 | switch-a1 log | interface,info inter-pair link up |
| 15.980 | switch-a1 log | bridge,stp inter-pair:0  becomes Designated |
| 15.980 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 15.980 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 15.980 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.980 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.980 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 16.004 | host1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 74 of 75, host1:eth2 1 of 75, host2:eth1 0 of 75, host2:eth2 1 of 75, switch-a1:eth2 0 of 75, switch-a2:eth2 1 of 75; lost replies seen at host1:eth1 0 of 75, host1:eth2 0 of 75, host2:eth1 1 of 75, host2:eth2 0 of 75, switch-a1:eth2 0 of 75, switch-a2:eth2 0 of 75 |
| 16.004 | host2-to-host1 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.904 s, request absent at destination; lost requests seen at host1:eth1 0 of 75, host1:eth2 0 of 75, host2:eth1 75 of 75, host2:eth2 0 of 75, switch-a1:eth2 15 of 75, switch-a2:eth2 0 of 75 |
| 17.579 | recovery | full lab state after reboot of switch-b1: fail |
| 17.749 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.749 | switch-a1 log | bridge,stp,debug inter-pair becomes edge port |
| 18.749 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 18.749 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 18.749 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 18.750 | switch-a1 log | bridge,stp inter-pair:0  forwarding |
| 19.126 | switch-b1 log | bridge,warning "bridge" peer link down |
| 19.741 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.336 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 20.336 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 20.336 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.337 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.337 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 20.337 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 20.337 | switch-a2 log | bridge,stp inter-pair:0  discarding |
| 20.337 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 20.337 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.337 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 20.337 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 20.337 | switch-a1 log | bridge,stp inter-pair:0  discarding |
| 20.372 | host1-via-secondaries-to-host2 | 33 pings lost at one ping every 100 ms, traffic stopped for 3.328 to 3.536 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 33, host1:eth2 33 of 33, host2:eth1 0 of 33, host2:eth2 4 of 33, switch-a1:eth2 0 of 33, switch-a2:eth2 33 of 33; lost replies seen at host1:eth1 0 of 33, host1:eth2 0 of 33, host2:eth1 0 of 33, host2:eth2 4 of 33, switch-a1:eth2 0 of 33, switch-a2:eth2 0 of 33 |
| 21.750 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 21.750 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.979 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 22.081 | switch-b1 log | interface,info inter-pair link up |
| 22.084 | switch-b1 log | bridge,stp inter-pair:0  becomes Designated |
| 22.084 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 22.084 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 22.084 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.084 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.084 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 22.084 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.084 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 22.356 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.356 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.356 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 22.356 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 22.357 | switch-a2 log | bridge,stp inter-pair:0  discarding |
| 22.357 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.357 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 22.357 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 22.357 | switch-a1 log | bridge,stp inter-pair:0  discarding |
| 22.833 | host1 eth1 | eligible no → yes; between 21.832 and 22.898 s |
| 23.068 | switch-b1 log | bridge,stp ether2:0  learning |
| 23.068 | switch-b2 log | bridge,stp ether2:0  learning |
| 23.069 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.069 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.069 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.069 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.070 | switch-b1 log | bridge,stp ether2:0  forwarding |
| 23.070 | switch-b2 log | bridge,stp ether2:0  forwarding |
| 23.070 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.070 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.070 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.070 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.070 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.073 | switch-b1 log | interface,info inter-pair link down |
| 23.073 | switch-b1 log | interface,info inter-pair link up |
| 23.076 | switch-b1 log | interface,info host1 link down |
| 23.076 | switch-b1 log | interface,info host1 link up |
| 23.077 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.080 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.081 | switch-b1 log | bridge,stp inter-pair:0  becomes Designated |
| 23.081 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.081 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.081 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.082 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.082 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.082 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x4000:020000210012 cistEpc: 0 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.082 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorDesignated |
| 23.084 | switch-b1 log | bridge,stp host1:0  becomes Designated |
| 23.084 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.084 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.084 | switch-b1 log | bridge,stp host1:0  learning |
| 23.084 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.084 | switch-b1 log | bridge,stp host1:0  forwarding |
| 23.743 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 23.743 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.743 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.743 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.743 | switch-b1 log | bridge,stp inter-pair:0  becomes Root |
| 23.743 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.743 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_PROPOSED |
| 23.743 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.743 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.743 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.743 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 23.743 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 23.743 | switch-b1 log | bridge,stp inter-pair:0  learning |
| 23.743 | switch-b1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 23.743 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 23.743 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 23.744 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.744 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.744 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.744 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 23.744 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.744 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.744 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_PROPOSED |
| 23.744 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.744 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.744 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 23.744 | switch-a1 log | bridge,stp inter-pair:0  discarding |
| 23.744 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.744 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.744 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.744 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 23.744 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.744 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.744 | switch-a1 log | bridge,stp inter-pair:0  forwarding |
| 23.744 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.744 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.744 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.744 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.745 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.745 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.745 | switch-b1 log | bridge,stp inter-pair:0  forwarding |
| 23.745 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 23.745 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.745 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.745 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 23.745 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_DISCARD |
| 23.745 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.745 | switch-a2 log | bridge,stp inter-pair:0  discarding |
| 23.745 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.745 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 23.745 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.746 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.746 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.746 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.746 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.746 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.747 | switch-a2 log | bridge,stp inter-pair:0  forwarding |
| 23.747 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.747 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.747 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.747 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.747 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.747 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.747 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.834 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.842 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.295 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.295 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.295 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.295 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.295 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.295 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.295 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.044 | recovery | full lab state after reboot of switch-b1: fail |
| 25.286 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.357 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.357 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.750 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.750 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.750 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.750 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 25.750 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.751 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.751 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.751 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 25.751 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.751 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 25.751 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 25.751 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 25.979 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.979 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.286 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.286 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.287 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.287 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 26.287 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.287 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 26.748 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.748 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 27.750 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.750 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.750 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 27.751 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.751 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.287 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 28.357 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 28.357 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 29.751 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.751 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.751 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.751 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.751 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.750 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.751 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.751 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.751 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.751 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.454 | recovery | full lab state after reboot of switch-b1: pass |
| 33.741 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.741 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.741 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.741 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.741 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.751 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.751 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.751 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.751 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.751 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.751 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.751 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.751 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.751 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.751 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.751 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.751 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.751 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.752 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.752 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.751 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.751 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.751 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.751 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.751 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.761 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.761 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.761 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.761 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.761 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.763 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.763 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.763 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.763 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.763 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 47.761 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.761 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.761 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 47.761 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.761 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 48.454 | step | Reboot recovery |
| 49.762 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.762 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.762 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 49.763 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.763 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 51.455 | state | MLAG-state sampling stopped |
| 51.455 | state | host-bond sampling stopped |
| 51.456 | steps | last step ended |
| 51.762 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.762 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.762 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 51.763 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.763 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 52.568 | state | check after the steps: pass |
| 52.568 | state | All four switches run RouterOS 7.26rc4. pass |
| 52.568 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 52.568 | state | All four switches run RSTP. pass |
| 52.568 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 52.568 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 52.568 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 52.568 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 52.568 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 52.568 | state | Both cables of every host are eligible in its LACP bond. pass |
| 52.568 | streams | measurement ended; captures wait for final replies |
| 53.082 | stopped | captures and streams stopped |
| 53.113 | switch-a1 log | script,info networka reboot-b-primary end |
| 53.153 | switch-a2 log | script,info networka reboot-b-primary end |
| 53.188 | switch-b1 log | script,info networka reboot-b-primary end |
| 53.224 | switch-b2 log | script,info networka reboot-b-primary end |
| 53.233 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
