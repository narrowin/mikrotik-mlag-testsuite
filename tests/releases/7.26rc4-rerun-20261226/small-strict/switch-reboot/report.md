# PASS — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.28802 to 2.49601 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 160 s. The switch reported 4 s at +7.33302 s.
- Full lab state was pass at +21.5958 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host2-to-host3 requests at host2:eth2 · 38 of 38 delivered pings.
- host2-to-host3 requests at host3:eth2 · 38 of 38 delivered pings.
- host2-to-host3 replies at host3:eth2 · 38 of 38 delivered pings.
- host2-to-host3 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host3 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host3 requests at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host1:eth1 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 135 frames (71 from 52:54:00:37:ac:01, 64 from 52:54:00:71:6e:01), most in 10 s: 64, from 23.1025 s (Reboot switch1), most in 1 s: 26 · pass.
- switch2:eth1 · 135 frames (71 from 52:54:00:37:ac:01, 64 from 52:54:00:71:6e:01), most in 10 s: 64, from 23.1025 s (Reboot switch1), most in 1 s: 26 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 31 samples, 2 unreachable, longest interval 5.00741 s.
- switch2 · 35 samples, 0 unreachable, longest interval 1.00113 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.876 s; first unreachable sample: switch1 at 8.875 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 10.608 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.126 | 3.874 | 258 | 179 |
| switch1 | ether2 | -0.126 | 3.874 | 21 | 21 |
| switch1 | ether3 | -0.126 | 3.874 | 52 | 53 |
| switch1 | ether4 | -0.126 | 3.874 | 8 | 8 |
| switch1 | ether5 | -0.126 | 3.874 | 52 | 52 |
| switch1 | host1 | -0.126 | 3.874 | 52 | 53 |
| switch1 | host2 | -0.126 | 3.874 | 8 | 8 |
| switch1 | host3 | -0.126 | 3.874 | 52 | 52 |
| switch1 | mgmt | -0.126 | 3.874 | 257 | 178 |
| switch2 | ether1 | -0.125 | 3.875 | 186 | 124 |
| switch2 | ether2 | -0.125 | 3.875 | 14 | 14 |
| switch2 | ether3 | -0.125 | 3.875 | 43 | 44 |
| switch2 | ether4 | -0.125 | 3.875 | 82 | 82 |
| switch2 | ether5 | -0.125 | 3.875 | 44 | 44 |
| switch2 | host1 | -0.125 | 3.875 | 43 | 44 |
| switch2 | host2 | -0.125 | 3.875 | 82 | 82 |
| switch2 | host3 | -0.125 | 3.875 | 44 | 44 |
| switch2 | mgmt | -0.125 | 3.875 | 186 | 124 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.874 | 7.875 | 36 | 27 |
| switch1 | ether2 | 3.874 | 7.875 | 10 | 10 |
| switch1 | ether3 | 3.874 | 7.875 | 43 | 43 |
| switch1 | ether4 | 3.874 | 7.875 | 4 | 4 |
| switch1 | ether5 | 3.874 | 7.875 | 43 | 43 |
| switch1 | host1 | 3.874 | 7.875 | 43 | 43 |
| switch1 | host2 | 3.874 | 7.875 | 4 | 4 |
| switch1 | host3 | 3.874 | 7.875 | 43 | 43 |
| switch1 | mgmt | 3.874 | 7.875 | 36 | 27 |
| switch2 | ether1 | 3.875 | 7.876 | 37 | 24 |
| switch2 | ether2 | 3.875 | 7.876 | 10 | 10 |
| switch2 | ether3 | 3.875 | 7.876 | 43 | 43 |
| switch2 | ether4 | 3.875 | 7.876 | 82 | 82 |
| switch2 | ether5 | 3.875 | 7.876 | 43 | 43 |
| switch2 | host1 | 3.875 | 7.876 | 43 | 43 |
| switch2 | host2 | 3.875 | 7.876 | 82 | 82 |
| switch2 | host3 | 3.875 | 7.876 | 43 | 43 |
| switch2 | mgmt | 3.875 | 7.876 | 37 | 24 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.875 | 33.926 | 391 | 286 |
| switch1 | ether2 | 7.875 | 33.926 | 55 | 39 |
| switch1 | ether3 | 7.875 | 33.926 | 122 | 121 |
| switch1 | ether4 | 7.875 | 33.926 | 21 | 19 |
| switch1 | ether5 | 7.875 | 33.926 | 122 | 121 |
| switch1 | bridge | 7.875 | 33.926 | 8 | 2 |
| switch1 | host1 | 7.875 | 33.926 | 122 | 121 |
| switch1 | host2 | 7.875 | 33.926 | 21 | 19 |
| switch1 | host3 | 7.875 | 33.926 | 122 | 121 |
| switch1 | lo | 7.875 | 33.926 | 1 | 1 |
| switch1 | mgmt | 7.875 | 33.926 | 363 | 266 |
| switch2 | ether1 | 7.876 | 33.879 | 368 | 284 |
| switch2 | ether2 | 7.876 | 33.879 | 44 | 63 |
| switch2 | ether3 | 7.876 | 33.879 | 402 | 400 |
| switch2 | ether4 | 7.876 | 33.879 | 533 | 529 |
| switch2 | ether5 | 7.876 | 33.879 | 406 | 397 |
| switch2 | bridge | 7.876 | 33.879 | 4 | 16 |
| switch2 | host1 | 7.876 | 33.879 | 402 | 400 |
| switch2 | host2 | 7.876 | 33.879 | 533 | 529 |
| switch2 | host3 | 7.876 | 33.879 | 406 | 397 |
| switch2 | lo | 7.876 | 33.879 | 1 | 1 |
| switch2 | mgmt | 7.876 | 33.879 | 370 | 284 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 35 samples, 0 unreachable, longest interval 1.00023 s.
- host2 · 35 samples, 0 unreachable, longest interval 1.00139 s.
- host3 · 35 samples, 0 unreachable, longest interval 1.00161 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.126 | 3.875 | 42 | 41 |
| host1 | eth2 | -0.126 | 3.875 | 42 | 41 |
| host2 | eth1 | -0.125 | 3.876 | 4 | 4 |
| host2 | eth2 | -0.125 | 3.876 | 80 | 80 |
| host3 | eth1 | -0.125 | 3.875 | 42 | 42 |
| host3 | eth2 | -0.125 | 3.875 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.875 | 7.875 | 44 | 44 |
| host1 | eth2 | 3.875 | 7.875 | 44 | 44 |
| host2 | eth1 | 3.876 | 7.876 | 3 | 4 |
| host2 | eth2 | 3.876 | 7.876 | 83 | 84 |
| host3 | eth1 | 3.875 | 7.875 | 43 | 44 |
| host3 | eth2 | 3.875 | 7.875 | 43 | 44 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.875 | 33.878 | 155 | 133 |
| host1 | eth2 | 7.875 | 33.878 | 400 | 402 |
| host2 | eth1 | 7.876 | 33.880 | 28 | 26 |
| host2 | eth2 | 7.876 | 33.880 | 529 | 533 |
| host3 | eth1 | 7.875 | 33.879 | 139 | 133 |
| host3 | eth2 | 7.875 | 33.879 | 397 | 406 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.503528 to 36.1521 s, switch2 -0.469172 to 36.1784 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.140 | test | switch-reboot started in lab small-strict |
| -0.537 | state | lab state before the test, try 1: pass |
| -0.504 | switch1 log | script,info networka switch-reboot start |
| -0.469 | switch2 log | script,info networka switch-reboot start |
| -0.467 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Both switches show MLAG connected. pass |
| -0.127 | state | Both switches run with spanning tree off. pass |
| -0.127 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.126 | state | watching MLAG state on switch1, switch2 |
| -0.126 | state | watching host bonds on host1, host2, host3 |
| -0.126 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.126 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:37:ac:02 |
| -0.126 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:37:ac:02 |
| -0.125 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:37:ac:04 |
| -0.125 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:37:ac:04 |
| -0.125 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:37:ac:03 |
| -0.125 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:37:ac:03 |
| -0.125 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.112 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host3:eth1 |
| -0.061 | capture | started at host3:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.973 | quiet window | clean |
| 3.973 | step | Baseline |
| 7.973 | step | Reboot switch1 |
| 8.070 | reboot | dispatching the reboot to switch1 |
| 8.108 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.108 | switch2 log | bridge,warning "bridge" peer link down |
| 8.109 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.109 | switch1 log | bridge,warning "bridge" peer link down |
| 8.113 | reboot | switch1 command returned: accepted |
| 8.320 | host1-to-host3 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 20 of 23, host1:eth2 3 of 23, host2:eth2 0 of 23, host3:eth1 0 of 23, host3:eth2 3 of 23; lost replies seen at host1:eth1 0 of 23, host1:eth2 0 of 23, host2:eth2 0 of 23, host3:eth1 3 of 23, host3:eth2 0 of 23 |
| 8.875 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.876 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.875 | host1 eth1 | eligible yes → no; between 9.875 and 10.940 s |
| 10.877 | host3 eth1 | eligible yes → no; between 9.877 and 10.942 s |
| 10.878 | host2 eth1 | eligible yes → no; between 9.877 and 10.932 s |
| 13.876 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:37:ac:02 → 00:00:00:00:00:00; between 12.875 and 13.940 s |
| 13.877 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:37:ac:04 → 00:00:00:00:00:00; between 12.877 and 13.942 s |
| 13.878 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:37:ac:03 → 00:00:00:00:00:00; between 12.877 and 13.943 s |
| 14.876 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:37:ac:02; between 13.875 and 14.941 s |
| 14.882 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.876 | host1 eth1 | aggregator 2 → 1; between 14.875 and 15.930 s |
| 15.878 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:37:ac:04; between 14.877 and 15.932 s |
| 15.878 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:37:ac:03; between 14.878 and 15.933 s |
| 16.774 | recovery | full lab state after reboot of switch1: fail |
| 19.689 | switch1 log | bridge,warning "bridge" peer link down |
| 23.107 | switch1 log | interface,info host1 link up |
| 23.111 | switch1 log | interface,info host2 link up |
| 23.115 | switch1 log | interface,info host3 link up |
| 23.192 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1 |
| 23.238 | recovery | full lab state after reboot of switch1: fail |
| 23.877 | host1 eth1 | eligible no → yes; between 22.876 and 23.931 s |
| 23.878 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.878 | host3 eth1 | eligible no → yes; between 22.878 and 23.943 s |
| 23.879 | host2 eth1 | eligible no → yes; between 22.878 and 23.943 s |
| 23.925 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.665 | recovery | full lab state after reboot of switch1: pass |
| 34.666 | state | MLAG-state sampling stopped |
| 34.666 | state | host-bond sampling stopped |
| 34.667 | steps | last step ended |
| 35.609 | state | check after the steps: pass |
| 35.609 | state | Both switches show MLAG connected. pass |
| 35.609 | state | Both switches run with spanning tree off. pass |
| 35.609 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 35.609 | state | Both cables of every host are eligible in its LACP bond. pass |
| 35.609 | streams | measurement ended; captures wait for final replies |
| 36.123 | stopped | captures and streams stopped |
| 36.152 | switch1 log | script,info networka switch-reboot end |
| 36.178 | switch2 log | script,info networka switch-reboot end |
| 36.194 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
