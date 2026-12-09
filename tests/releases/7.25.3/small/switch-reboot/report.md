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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 25 at one ping every 100 ms | 2.392 to 2.60002 s | pass |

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

- Uptime before dispatch was 28 s. The switch reported 13 s at +15.1656 s.
- Full lab state was pass at +22.0434 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host3:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host3:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host3 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at host1:eth1 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 25 samples, 3 unreachable, longest interval 5.00507 s.
- switch2 · 36 samples, 0 unreachable, longest interval 1.00011 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: none; first unreachable sample: switch1 at 8.875 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 10.612 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.126 | 3.875 | 36 | 24 |
| switch1 | ether2 | -0.126 | 3.875 | 10 | 10 |
| switch1 | ether3 | -0.126 | 3.875 | 36 | 36 |
| switch1 | ether4 | -0.126 | 3.875 | 4 | 4 |
| switch1 | ether5 | -0.126 | 3.875 | 36 | 36 |
| switch1 | host1 | -0.126 | 3.875 | 36 | 36 |
| switch1 | host2 | -0.126 | 3.875 | 4 | 4 |
| switch1 | host3 | -0.126 | 3.875 | 36 | 36 |
| switch1 | mgmt | -0.126 | 3.875 | 36 | 24 |
| switch2 | ether1 | -0.125 | 3.875 | 51 | 42 |
| switch2 | ether2 | -0.125 | 3.875 | 8 | 8 |
| switch2 | ether3 | -0.125 | 3.875 | 34 | 34 |
| switch2 | ether4 | -0.125 | 3.875 | 63 | 63 |
| switch2 | ether5 | -0.125 | 3.875 | 33 | 33 |
| switch2 | host1 | -0.125 | 3.875 | 34 | 34 |
| switch2 | host2 | -0.125 | 3.875 | 63 | 63 |
| switch2 | host3 | -0.125 | 3.875 | 33 | 33 |
| switch2 | mgmt | -0.125 | 3.875 | 51 | 42 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.875 | 7.875 | 35 | 24 |
| switch1 | ether2 | 3.875 | 7.875 | 8 | 8 |
| switch1 | ether3 | 3.875 | 7.875 | 43 | 43 |
| switch1 | ether4 | 3.875 | 7.875 | 3 | 3 |
| switch1 | ether5 | 3.875 | 7.875 | 43 | 43 |
| switch1 | host1 | 3.875 | 7.875 | 43 | 43 |
| switch1 | host2 | 3.875 | 7.875 | 3 | 3 |
| switch1 | host3 | 3.875 | 7.875 | 43 | 43 |
| switch1 | mgmt | 3.875 | 7.875 | 35 | 24 |
| switch2 | ether1 | 3.875 | 7.875 | 37 | 27 |
| switch2 | ether2 | 3.875 | 7.875 | 10 | 10 |
| switch2 | ether3 | 3.875 | 7.875 | 41 | 42 |
| switch2 | ether4 | 3.875 | 7.875 | 81 | 81 |
| switch2 | ether5 | 3.875 | 7.875 | 43 | 43 |
| switch2 | host1 | 3.875 | 7.875 | 41 | 42 |
| switch2 | host2 | 3.875 | 7.875 | 81 | 81 |
| switch2 | host3 | 3.875 | 7.875 | 43 | 43 |
| switch2 | mgmt | 3.875 | 7.875 | 36 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.875 | 34.128 | 250 | 171 |
| switch1 | ether2 | 7.875 | 34.128 | 43 | 42 |
| switch1 | ether3 | 7.875 | 34.128 | 97 | 96 |
| switch1 | ether4 | 7.875 | 34.128 | 13 | 12 |
| switch1 | ether5 | 7.875 | 34.128 | 97 | 95 |
| switch1 | bridge | 7.875 | 34.128 | 2 | 3 |
| switch1 | host1 | 7.875 | 34.128 | 97 | 96 |
| switch1 | host2 | 7.875 | 34.128 | 13 | 12 |
| switch1 | host3 | 7.875 | 34.128 | 97 | 95 |
| switch1 | mgmt | 7.875 | 34.128 | 224 | 153 |
| switch2 | ether1 | 7.875 | 34.878 | 275 | 198 |
| switch2 | ether2 | 7.875 | 34.878 | 92 | 48 |
| switch2 | ether3 | 7.875 | 34.878 | 431 | 428 |
| switch2 | ether4 | 7.875 | 34.878 | 552 | 550 |
| switch2 | ether5 | 7.875 | 34.878 | 430 | 428 |
| switch2 | bridge | 7.875 | 34.878 | 2 | 6 |
| switch2 | host1 | 7.875 | 34.878 | 431 | 428 |
| switch2 | host2 | 7.875 | 34.878 | 552 | 550 |
| switch2 | host3 | 7.875 | 34.878 | 430 | 428 |
| switch2 | mgmt | 7.875 | 34.878 | 276 | 197 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 36 samples, 0 unreachable, longest interval 1.00027 s.
- host2 · 36 samples, 0 unreachable, longest interval 1.00111 s.
- host3 · 36 samples, 0 unreachable, longest interval 1.00072 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.125 | 3.875 | 42 | 42 |
| host1 | eth2 | -0.125 | 3.875 | 42 | 41 |
| host2 | eth1 | -0.125 | 3.876 | 4 | 4 |
| host2 | eth2 | -0.125 | 3.876 | 80 | 79 |
| host3 | eth1 | -0.125 | 3.876 | 42 | 42 |
| host3 | eth2 | -0.125 | 3.876 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.875 | 7.876 | 44 | 44 |
| host1 | eth2 | 3.875 | 7.876 | 43 | 43 |
| host2 | eth1 | 3.876 | 7.876 | 4 | 4 |
| host2 | eth2 | 3.876 | 7.876 | 83 | 83 |
| host3 | eth1 | 3.876 | 7.876 | 44 | 44 |
| host3 | eth2 | 3.876 | 7.876 | 44 | 44 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.876 | 34.878 | 141 | 114 |
| host1 | eth2 | 7.876 | 34.878 | 427 | 430 |
| host2 | eth1 | 7.876 | 34.879 | 20 | 18 |
| host2 | eth2 | 7.876 | 34.879 | 548 | 549 |
| host3 | eth1 | 7.876 | 34.880 | 116 | 115 |
| host3 | eth2 | 7.876 | 34.880 | 427 | 428 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.593 | test | switch-reboot started in lab small-mlag |
| -1.081 | state | lab state before the test, try 1: pass |
| -1.051 | switch1 log | script,info networka switch-reboot start |
| -1.023 | switch2 log | script,info networka switch-reboot start |
| -1.021 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | Both switches show MLAG connected. pass |
| -0.126 | state | Both switches run with spanning tree off. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.126 | state | watching MLAG state on switch1, switch2 |
| -0.126 | state | watching host bonds on host1, host2, host3 |
| -0.126 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:9a:79:02 |
| -0.125 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:9a:79:02 |
| -0.125 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9a:79:03 |
| -0.125 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9a:79:03 |
| -0.125 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9a:79:04 |
| -0.125 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9a:79:04 |
| -0.111 | capture | started at host1:bond0 |
| -0.111 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at host3:bond0 |
| -0.060 | capture | started at host3:eth1 |
| -0.060 | capture | started at host3:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.923 | quiet window | clean |
| 3.923 | step | Baseline |
| 7.923 | step | Reboot switch1 |
| 8.004 | reboot | dispatching the reboot to switch1 |
| 8.037 | reboot | switch1 command returned: accepted |
| 8.220 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination; lost requests seen at host1:eth1 24 of 24, host1:eth2 0 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24 |
| 8.875 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.876 | host1 eth1 | eligible yes → no; between 9.876 and 10.922 s |
| 10.878 | host2 eth1 | eligible yes → no; between 9.877 and 10.925 s |
| 10.878 | host3 eth1 | eligible yes → no; between 9.877 and 10.925 s |
| 13.876 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:9a:79:02 → 00:00:00:00:00:00; between 12.876 and 13.931 s |
| 13.878 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:9a:79:03 → 00:00:00:00:00:00; between 12.877 and 13.927 s |
| 13.878 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:9a:79:04 → 00:00:00:00:00:00; between 12.878 and 13.932 s |
| 19.883 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 22.705 | switch2 log | bridge,warning "bridge" peer disconnected |
| 22.707 | switch2 log | bridge,warning "bridge" peer link down |
| 22.877 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:9a:79:02; between 21.876 and 22.942 s |
| 23.730 | switch1 log | interface,info lo link up |
| 23.730 | switch1 log | interface,info mgmt link up |
| 23.730 | switch1 log | interface,info host1 link up |
| 23.730 | switch1 log | interface,info host1 link down |
| 23.730 | switch1 log | interface,info host1 link up |
| 23.730 | switch1 log | interface,info host2 link up |
| 23.730 | switch1 log | interface,info host3 link up |
| 23.767 | switch1 log | script,error collector logging could not find the active management route |
| 23.879 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:9a:79:03; between 22.878 and 23.926 s |
| 23.879 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:9a:79:04; between 22.878 and 23.949 s |
| 24.122 | recovery | full lab state after reboot of switch1: fail |
| 25.276 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1 |
| 25.877 | host1 eth1 | eligible no → yes; between 24.877 and 25.942 s |
| 25.879 | host2 eth1 | eligible no → yes; between 24.878 and 25.927 s |
| 25.879 | host3 eth1 | eligible no → yes; between 24.879 and 25.927 s |
| 30.047 | recovery | full lab state after reboot of switch1: pass |
| 35.048 | state | MLAG-state sampling stopped |
| 35.048 | state | host-bond sampling stopped |
| 35.048 | steps | last step ended |
| 36.515 | state | check after the steps: pass |
| 36.515 | state | Both switches show MLAG connected. pass |
| 36.515 | state | Both switches run with spanning tree off. pass |
| 36.515 | state | Both cables of every host are eligible in its LACP bond. pass |
| 36.516 | streams | measurement ended; captures wait for final replies |
| 37.029 | stopped | captures and streams stopped |
| 37.066 | switch1 log | script,info networka switch-reboot end |
| 37.100 | switch2 log | script,info networka switch-reboot end |
| 37.105 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
