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
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 186 at one ping every 100 ms | 19.24 to 19.448 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 186 at one ping every 100 ms | 19.239 to 19.448 s | fail |
| Reboot switch-a1 | host1:via-secondaries → host2:bond0 | 0 s | 29 at one ping every 100 ms | 2.911 to 3.11902 s | fail |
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

- Uptime before dispatch was 60 s. The switch reported 14 s at +17.3487 s.
- Full lab state was pass at +24.7118 s, against a 60 s limit.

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
- switch-a1:eth1 · 202 frames (102 from 52:54:00:12:41:01, 100 from 52:54:00:1e:9d:01), most in 10 s: 64, from 24.7485 s (Reboot switch-a1), most in 1 s: 28 · pass.
- switch-a2:eth1 · 202 frames (102 from 52:54:00:12:41:01, 100 from 52:54:00:1e:9d:01), most in 10 s: 64, from 24.7485 s (Reboot switch-a1), most in 1 s: 28 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 260 frames (130 from 52:54:00:04:cc:01, 130 from 52:54:00:0a:16:01), most in 10 s: 56, from 12.5234 s (Reboot switch-a1), most in 1 s: 12 · pass.
- switch-b2:eth1 · 260 frames (130 from 52:54:00:04:cc:01, 130 from 52:54:00:0a:16:01), most in 10 s: 56, from 12.5234 s (Reboot switch-a1), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 39 samples, 3 unreachable, longest interval 6 s.
- switch-a2 · 53 samples, 0 unreachable, longest interval 1.00015 s.
- switch-b1 · 53 samples, 0 unreachable, longest interval 1.00043 s.
- switch-b2 · 53 samples, 0 unreachable, longest interval 1.00558 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.762 s; first unreachable sample: switch-a1 at 8.762 s; traffic back: host1-to-host2 at 28.161 s, host2-to-host1 at 28.177 s, host1-via-secondaries-to-host2 at 11.841 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.238 | 3.762 | 140 | 103 |
| switch-a1 | ether2 | -0.238 | 3.762 | 81 | 24 |
| switch-a1 | ether3 | -0.238 | 3.762 | 120 | 68 |
| switch-a1 | ether4 | -0.238 | 3.762 | 71 | 116 |
| switch-a1 | host2 | -0.238 | 3.762 | 92 | 157 |
| switch-a1 | inter-pair | -0.238 | 3.762 | 160 | 89 |
| switch-a1 | lo | -0.238 | 3.762 | 1 | 1 |
| switch-a1 | mgmt | -0.238 | 3.762 | 150 | 110 |
| switch-a2 | ether1 | -0.238 | 3.763 | 143 | 111 |
| switch-a2 | ether2 | -0.238 | 3.763 | 26 | 102 |
| switch-a2 | ether3 | -0.238 | 3.763 | 48 | 53 |
| switch-a2 | ether4 | -0.238 | 3.763 | 53 | 45 |
| switch-a2 | host2 | -0.238 | 3.763 | 53 | 45 |
| switch-a2 | inter-pair | -0.238 | 3.763 | 48 | 53 |
| switch-a2 | lo | -0.238 | 3.763 | 1 | 1 |
| switch-a2 | mgmt | -0.238 | 3.763 | 145 | 110 |
| switch-b1 | ether1 | -0.237 | 3.763 | 157 | 125 |
| switch-b1 | ether2 | -0.237 | 3.763 | 119 | 35 |
| switch-b1 | ether3 | -0.237 | 3.763 | 93 | 167 |
| switch-b1 | ether4 | -0.237 | 3.763 | 172 | 91 |
| switch-b1 | host1 | -0.237 | 3.763 | 172 | 91 |
| switch-b1 | inter-pair | -0.237 | 3.763 | 93 | 167 |
| switch-b1 | lo | -0.237 | 3.763 | 1 | 1 |
| switch-b1 | mgmt | -0.237 | 3.763 | 159 | 120 |
| switch-b2 | ether1 | -0.236 | 3.764 | 142 | 115 |
| switch-b2 | ether2 | -0.236 | 3.764 | 31 | 112 |
| switch-b2 | ether3 | -0.236 | 3.764 | 56 | 50 |
| switch-b2 | ether4 | -0.236 | 3.764 | 54 | 48 |
| switch-b2 | host1 | -0.236 | 3.764 | 54 | 48 |
| switch-b2 | inter-pair | -0.236 | 3.764 | 56 | 50 |
| switch-b2 | lo | -0.236 | 3.764 | 1 | 1 |
| switch-b2 | mgmt | -0.236 | 3.764 | 144 | 110 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.762 | 7.762 | 33 | 29 |
| switch-a1 | ether2 | 3.762 | 7.762 | 90 | 10 |
| switch-a1 | ether3 | 3.762 | 7.762 | 160 | 83 |
| switch-a1 | ether4 | 3.762 | 7.762 | 83 | 161 |
| switch-a1 | host2 | 3.762 | 7.762 | 82 | 157 |
| switch-a1 | inter-pair | 3.762 | 7.762 | 157 | 81 |
| switch-a1 | mgmt | 3.762 | 7.762 | 31 | 28 |
| switch-a2 | ether1 | 3.763 | 7.762 | 28 | 26 |
| switch-a2 | ether2 | 3.763 | 7.762 | 10 | 89 |
| switch-a2 | ether3 | 3.763 | 7.762 | 42 | 41 |
| switch-a2 | ether4 | 3.763 | 7.762 | 42 | 42 |
| switch-a2 | host2 | 3.763 | 7.762 | 42 | 42 |
| switch-a2 | inter-pair | 3.763 | 7.762 | 42 | 41 |
| switch-a2 | mgmt | 3.763 | 7.762 | 28 | 26 |
| switch-b1 | ether1 | 3.763 | 7.763 | 31 | 30 |
| switch-b1 | ether2 | 3.763 | 7.763 | 89 | 10 |
| switch-b1 | ether3 | 3.763 | 7.763 | 81 | 157 |
| switch-b1 | ether4 | 3.763 | 7.763 | 157 | 82 |
| switch-b1 | host1 | 3.763 | 7.763 | 157 | 82 |
| switch-b1 | inter-pair | 3.763 | 7.763 | 81 | 157 |
| switch-b1 | mgmt | 3.763 | 7.763 | 31 | 30 |
| switch-b2 | ether1 | 3.764 | 7.764 | 30 | 29 |
| switch-b2 | ether2 | 3.764 | 7.764 | 10 | 89 |
| switch-b2 | ether3 | 3.764 | 7.764 | 41 | 42 |
| switch-b2 | ether4 | 3.764 | 7.764 | 42 | 42 |
| switch-b2 | host1 | 3.764 | 7.764 | 42 | 42 |
| switch-b2 | inter-pair | 3.764 | 7.764 | 41 | 42 |
| switch-b2 | mgmt | 3.764 | 7.764 | 30 | 29 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.762 | 48.762 | 340 | 263 |
| switch-a1 | ether2 | 7.762 | 48.762 | 475 | 122 |
| switch-a1 | ether3 | 7.762 | 48.762 | 819 | 468 |
| switch-a1 | ether4 | 7.762 | 48.762 | 475 | 807 |
| switch-a1 | bridge | 7.762 | 48.762 | 2 | 0 |
| switch-a1 | host2 | 7.762 | 48.762 | 475 | 807 |
| switch-a1 | inter-pair | 7.762 | 48.762 | 819 | 468 |
| switch-a1 | lo | 7.762 | 48.762 | 2 | 2 |
| switch-a1 | mgmt | 7.762 | 48.762 | 317 | 246 |
| switch-a2 | ether1 | 7.762 | 48.762 | 371 | 311 |
| switch-a2 | ether2 | 7.762 | 48.762 | 426 | 507 |
| switch-a2 | ether3 | 7.762 | 48.762 | 884 | 438 |
| switch-a2 | ether4 | 7.762 | 48.762 | 415 | 880 |
| switch-a2 | bridge | 7.762 | 48.762 | 4 | 0 |
| switch-a2 | host2 | 7.762 | 48.762 | 415 | 880 |
| switch-a2 | inter-pair | 7.762 | 48.762 | 884 | 438 |
| switch-a2 | lo | 7.762 | 48.762 | 1 | 1 |
| switch-a2 | mgmt | 7.762 | 48.762 | 373 | 311 |
| switch-b1 | ether1 | 7.763 | 48.763 | 374 | 327 |
| switch-b1 | ether2 | 7.763 | 48.763 | 532 | 424 |
| switch-b1 | ether3 | 7.763 | 48.763 | 736 | 874 |
| switch-b1 | ether4 | 7.763 | 48.763 | 887 | 804 |
| switch-b1 | host1 | 7.763 | 48.763 | 887 | 804 |
| switch-b1 | inter-pair | 7.763 | 48.763 | 736 | 874 |
| switch-b1 | lo | 7.763 | 48.763 | 1 | 1 |
| switch-b1 | mgmt | 7.763 | 48.763 | 377 | 327 |
| switch-b2 | ether1 | 7.764 | 48.764 | 378 | 336 |
| switch-b2 | ether2 | 7.764 | 48.764 | 424 | 532 |
| switch-b2 | ether3 | 7.764 | 48.764 | 438 | 884 |
| switch-b2 | ether4 | 7.764 | 48.764 | 888 | 434 |
| switch-b2 | host1 | 7.764 | 48.764 | 888 | 434 |
| switch-b2 | inter-pair | 7.764 | 48.764 | 438 | 884 |
| switch-b2 | lo | 7.764 | 48.764 | 1 | 1 |
| switch-b2 | mgmt | 7.764 | 48.764 | 381 | 336 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 48.762 | 51.762 | 28 | 20 |
| switch-a1 | ether2 | 48.762 | 51.762 | 66 | 9 |
| switch-a1 | ether3 | 48.762 | 51.762 | 119 | 61 |
| switch-a1 | ether4 | 48.762 | 51.762 | 61 | 119 |
| switch-a1 | host2 | 48.762 | 51.762 | 61 | 119 |
| switch-a1 | inter-pair | 48.762 | 51.762 | 119 | 61 |
| switch-a1 | mgmt | 48.762 | 51.762 | 28 | 20 |
| switch-a2 | ether1 | 48.762 | 51.763 | 26 | 20 |
| switch-a2 | ether2 | 48.762 | 51.763 | 8 | 66 |
| switch-a2 | ether3 | 48.762 | 51.763 | 31 | 30 |
| switch-a2 | ether4 | 48.762 | 51.763 | 31 | 31 |
| switch-a2 | host2 | 48.762 | 51.763 | 31 | 31 |
| switch-a2 | inter-pair | 48.762 | 51.763 | 31 | 30 |
| switch-a2 | mgmt | 48.762 | 51.763 | 27 | 20 |
| switch-b1 | ether1 | 48.763 | 51.763 | 26 | 20 |
| switch-b1 | ether2 | 48.763 | 51.763 | 64 | 6 |
| switch-b1 | ether3 | 48.763 | 51.763 | 60 | 117 |
| switch-b1 | ether4 | 48.763 | 51.763 | 117 | 59 |
| switch-b1 | host1 | 48.763 | 51.763 | 117 | 59 |
| switch-b1 | inter-pair | 48.763 | 51.763 | 60 | 117 |
| switch-b1 | mgmt | 48.763 | 51.763 | 25 | 20 |
| switch-b2 | ether1 | 48.764 | 51.764 | 29 | 21 |
| switch-b2 | ether2 | 48.764 | 51.764 | 6 | 64 |
| switch-b2 | ether3 | 48.764 | 51.764 | 30 | 31 |
| switch-b2 | ether4 | 48.764 | 51.764 | 31 | 31 |
| switch-b2 | host1 | 48.764 | 51.764 | 31 | 31 |
| switch-b2 | inter-pair | 48.764 | 51.764 | 30 | 31 |
| switch-b2 | mgmt | 48.764 | 51.764 | 28 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 53 samples, 0 unreachable, longest interval 1.00224 s.
- host2 · 53 samples, 0 unreachable, longest interval 1.00256 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.235 | 3.766 | 78 | 154 |
| host1 | eth2 | -0.235 | 3.766 | 41 | 43 |
| host2 | eth1 | -0.236 | 3.765 | 152 | 82 |
| host2 | eth2 | -0.236 | 3.765 | 41 | 45 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.766 | 7.766 | 84 | 161 |
| host1 | eth2 | 3.766 | 7.766 | 43 | 43 |
| host2 | eth1 | 3.765 | 7.766 | 161 | 84 |
| host2 | eth2 | 3.765 | 7.766 | 43 | 43 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.766 | 48.775 | 802 | 885 |
| host1 | eth2 | 7.766 | 48.775 | 433 | 887 |
| host2 | eth1 | 7.766 | 48.773 | 948 | 505 |
| host2 | eth2 | 7.766 | 48.773 | 879 | 414 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 48.775 | 51.775 | 61 | 119 |
| host1 | eth2 | 48.775 | 51.775 | 32 | 32 |
| host2 | eth1 | 48.773 | 51.774 | 118 | 61 |
| host2 | eth2 | 48.773 | 51.774 | 32 | 32 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 512 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 512 frames at one every 100 ms, 1 returned to the sender, 44 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.594622 to 53.8285 s, switch-a2 -0.570615 to 53.858 s, switch-b1 -0.530576 to 53.8826 s, switch-b2 -0.496539 to 53.9211 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.280 | test | reboot-a-primary started in lab two-pair |
| -0.625 | state | lab state before the test, try 1: pass |
| -0.595 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.571 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.531 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.497 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.492 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.254 | state | check before the steps: pass |
| -0.254 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.254 | state | All four switches run with spanning tree off. pass |
| -0.254 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.254 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.254 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.238 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.238 | state | watching host bonds on host1, host2 |
| -0.238 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.238 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.237 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.236 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.236 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1e:9d:03 |
| -0.236 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1e:9d:03 |
| -0.235 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:0a:16:03 |
| -0.235 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:0a:16:03 |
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
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.604 | quiet window | clean |
| 4.604 | step | Baseline |
| 8.604 | step | Reboot switch-a1 |
| 8.711 | reboot | dispatching the reboot to switch-a1 |
| 8.743 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.743 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.744 | reboot | switch-a1 command returned: accepted |
| 8.745 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.745 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.762 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.762 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.921 | host1-to-host2 | 186 pings lost at one ping every 100 ms, traffic stopped for 19.24 to 19.448 s, request absent at destination; lost requests seen at host1:eth1 186 of 186, host1:eth2 0 of 186, host2:eth1 24 of 186, host2:eth2 0 of 186, switch-b1:eth2 154 of 186, switch-b2:eth2 0 of 186 |
| 8.930 | host1-via-secondaries-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.911 to 3.119 s, request absent at destination; lost requests seen at host1:eth1 0 of 29, host1:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29, switch-b1:eth2 0 of 29, switch-b2:eth2 29 of 29 |
| 8.938 | host2-to-host1 | 186 pings lost at one ping every 100 ms, traffic stopped for 19.239 to 19.448 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 186, host1:eth2 158 of 186, host2:eth1 28 of 186, host2:eth2 158 of 186, switch-b1:eth2 0 of 186, switch-b2:eth2 158 of 186; lost replies seen at host1:eth1 158 of 186, host1:eth2 0 of 186, host2:eth1 24 of 186, host2:eth2 0 of 186, switch-b1:eth2 129 of 186, switch-b2:eth2 0 of 186 |
| 12.769 | host2 eth1 | eligible yes → no; between 11.768 and 12.823 s |
| 15.769 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:1e:9d:03 → 00:00:00:00:00:00; between 14.768 and 15.824 s |
| 21.762 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.762 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.624 | switch-a1 log | interface,info lo link up |
| 26.624 | switch-a1 log | interface,info mgmt link up |
| 26.624 | switch-a1 log | interface,info inter-pair link up |
| 26.624 | switch-a1 log | interface,info host2 link up |
| 26.705 | switch-a1 log | script,error collector logging could not find the active management route |
| 26.770 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:1e:9d:03; between 25.770 and 26.836 s |
| 27.249 | recovery | full lab state after reboot of switch-a1: fail |
| 28.771 | host2 eth1 | eligible no → yes; between 27.770 and 28.836 s |
| 33.423 | recovery | full lab state after reboot of switch-a1: pass |
| 49.423 | step | Reboot recovery |
| 52.424 | state | MLAG-state sampling stopped |
| 52.424 | state | host-bond sampling stopped |
| 52.424 | steps | last step ended |
| 53.280 | state | check after the steps: pass |
| 53.280 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 53.280 | state | All four switches run with spanning tree off. pass |
| 53.280 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 53.280 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 53.280 | state | Both cables of every host are eligible in its LACP bond. pass |
| 53.280 | streams | measurement ended; captures wait for final replies |
| 53.795 | stopped | captures and streams stopped |
| 53.829 | switch-a1 log | script,info networka reboot-a-primary end |
| 53.858 | switch-a2 log | script,info networka reboot-a-primary end |
| 53.883 | switch-b1 log | script,info networka reboot-a-primary end |
| 53.921 | switch-b2 log | script,info networka reboot-a-primary end |
| 53.927 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
