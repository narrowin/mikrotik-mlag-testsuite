# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 58 at one ping every 100 ms | 5.80817 to 6.01602 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 58 at one ping every 100 ms | 5.80808 to 6.01604 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 59 at one ping every 100 ms | 5.808 to 6.01602 s | fail |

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

- Uptime before dispatch was 38 s. The switch reported 5 s at +8.1488 s.
- Full lab state was pass at +20.974 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 30 samples, 2 unreachable, longest interval 5.00875 s.
- switch2 · 35 samples, 0 unreachable, longest interval 1.00015 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.873 s; first unreachable sample: switch1 at 8.872 s; traffic back: host1-to-host2 at 14.125 s, host2-to-host3 at 14.125 s, host1-to-host3 at 14.125 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.128 | 3.872 | 33 | 23 |
| switch1 | ether2 | -0.128 | 3.872 | 15 | 10 |
| switch1 | ether3 | -0.128 | 3.872 | 42 | 37 |
| switch1 | ether4 | -0.128 | 3.872 | 9 | 4 |
| switch1 | ether5 | -0.128 | 3.872 | 42 | 37 |
| switch1 | host1 | -0.128 | 3.872 | 42 | 37 |
| switch1 | host2 | -0.128 | 3.872 | 9 | 4 |
| switch1 | host3 | -0.128 | 3.872 | 42 | 37 |
| switch1 | lo | -0.128 | 3.872 | 1 | 1 |
| switch1 | mgmt | -0.128 | 3.872 | 35 | 25 |
| switch2 | ether1 | -0.128 | 3.872 | 35 | 23 |
| switch2 | ether2 | -0.128 | 3.872 | 10 | 15 |
| switch2 | ether3 | -0.128 | 3.872 | 41 | 41 |
| switch2 | ether4 | -0.128 | 3.872 | 79 | 79 |
| switch2 | ether5 | -0.128 | 3.872 | 41 | 41 |
| switch2 | bridge | -0.128 | 3.872 | 0 | 4 |
| switch2 | host1 | -0.128 | 3.872 | 41 | 41 |
| switch2 | host2 | -0.128 | 3.872 | 79 | 79 |
| switch2 | host3 | -0.128 | 3.872 | 41 | 41 |
| switch2 | mgmt | -0.128 | 3.872 | 35 | 23 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.872 | 7.872 | 37 | 28 |
| switch1 | ether2 | 3.872 | 7.872 | 10 | 10 |
| switch1 | ether3 | 3.872 | 7.872 | 42 | 42 |
| switch1 | ether4 | 3.872 | 7.872 | 3 | 3 |
| switch1 | ether5 | 3.872 | 7.872 | 42 | 42 |
| switch1 | host1 | 3.872 | 7.872 | 42 | 42 |
| switch1 | host2 | 3.872 | 7.872 | 3 | 3 |
| switch1 | host3 | 3.872 | 7.872 | 42 | 42 |
| switch1 | mgmt | 3.872 | 7.872 | 37 | 28 |
| switch2 | ether1 | 3.872 | 7.873 | 36 | 26 |
| switch2 | ether2 | 3.872 | 7.873 | 10 | 10 |
| switch2 | ether3 | 3.872 | 7.873 | 42 | 42 |
| switch2 | ether4 | 3.872 | 7.873 | 80 | 80 |
| switch2 | ether5 | 3.872 | 7.873 | 42 | 42 |
| switch2 | host1 | 3.872 | 7.873 | 42 | 42 |
| switch2 | host2 | 3.872 | 7.873 | 80 | 80 |
| switch2 | host3 | 3.872 | 7.873 | 42 | 42 |
| switch2 | mgmt | 3.872 | 7.873 | 35 | 25 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.872 | 33.132 | 313 | 221 |
| switch1 | ether2 | 7.872 | 33.132 | 51 | 38 |
| switch1 | ether3 | 7.872 | 33.132 | 108 | 105 |
| switch1 | ether4 | 7.872 | 33.132 | 22 | 17 |
| switch1 | ether5 | 7.872 | 33.132 | 108 | 103 |
| switch1 | bridge | 7.872 | 33.132 | 9 | 2 |
| switch1 | host1 | 7.872 | 33.132 | 108 | 105 |
| switch1 | host2 | 7.872 | 33.132 | 22 | 17 |
| switch1 | host3 | 7.872 | 33.132 | 108 | 103 |
| switch1 | lo | 7.872 | 33.132 | 1 | 1 |
| switch1 | mgmt | 7.872 | 33.132 | 284 | 201 |
| switch2 | ether1 | 7.873 | 33.875 | 295 | 215 |
| switch2 | ether2 | 7.873 | 33.875 | 48 | 63 |
| switch2 | ether3 | 7.873 | 33.875 | 318 | 316 |
| switch2 | ether4 | 7.873 | 33.875 | 423 | 420 |
| switch2 | ether5 | 7.873 | 33.875 | 319 | 312 |
| switch2 | bridge | 7.873 | 33.875 | 4 | 14 |
| switch2 | host1 | 7.873 | 33.875 | 318 | 316 |
| switch2 | host2 | 7.873 | 33.875 | 423 | 420 |
| switch2 | host3 | 7.873 | 33.875 | 319 | 312 |
| switch2 | lo | 7.873 | 33.875 | 1 | 1 |
| switch2 | mgmt | 7.873 | 33.875 | 297 | 214 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 35 samples, 0 unreachable, longest interval 1.0002 s.
- host2 · 35 samples, 0 unreachable, longest interval 1.00153 s.
- host3 · 35 samples, 0 unreachable, longest interval 1.00078 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.128 | 3.873 | 42 | 47 |
| host1 | eth2 | -0.128 | 3.873 | 41 | 41 |
| host2 | eth1 | -0.127 | 3.874 | 4 | 9 |
| host2 | eth2 | -0.127 | 3.874 | 79 | 79 |
| host3 | eth1 | -0.126 | 3.874 | 42 | 47 |
| host3 | eth2 | -0.126 | 3.874 | 41 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.873 | 7.873 | 43 | 42 |
| host1 | eth2 | 3.873 | 7.873 | 43 | 43 |
| host2 | eth1 | 3.874 | 7.874 | 4 | 3 |
| host2 | eth2 | 3.874 | 7.874 | 82 | 82 |
| host3 | eth1 | 3.874 | 7.874 | 43 | 42 |
| host3 | eth2 | 3.874 | 7.874 | 43 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.873 | 33.876 | 182 | 133 |
| host1 | eth2 | 7.873 | 33.876 | 316 | 318 |
| host2 | eth1 | 7.874 | 33.878 | 51 | 29 |
| host2 | eth2 | 7.874 | 33.878 | 420 | 423 |
| host3 | eth1 | 7.874 | 33.877 | 130 | 133 |
| host3 | eth2 | 7.874 | 33.877 | 312 | 319 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.642 | test | switch-reboot started in lab small-mlag |
| -1.087 | state | lab state before the test, try 1: pass |
| -1.053 | switch1 log | script,info networka switch-reboot start |
| -1.019 | switch2 log | script,info networka switch-reboot start |
| -1.004 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.129 | state | check before the steps: pass |
| -0.129 | state | Both switches show MLAG connected. pass |
| -0.129 | state | Both switches run with spanning tree off. pass |
| -0.129 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.129 | state | watching MLAG state on switch1, switch2 |
| -0.129 | state | watching host bonds on host1, host2, host3 |
| -0.128 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.128 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.128 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:02 |
| -0.128 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:02 |
| -0.127 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:03 |
| -0.127 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:03 |
| -0.126 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:04 |
| -0.126 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:08:b7:04 |
| -0.112 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host3:eth1 |
| -0.061 | capture | started at host3:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.982 | quiet window | clean |
| 3.983 | step | Baseline |
| 7.983 | step | Reboot switch1 |
| 8.066 | reboot | dispatching the reboot to switch1 |
| 8.106 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.108 | switch2 log | bridge,warning "bridge" peer link down |
| 8.109 | reboot | switch1 command returned: accepted |
| 8.109 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.111 | switch1 log | bridge,warning "bridge" peer link down |
| 8.317 | host1-to-host3 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.808 to 6.016 s, request absent at destination |
| 8.317 | host2-to-host3 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.808 to 6.016 s, request absent at destination |
| 8.317 | host1-to-host2 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.808 to 6.016 s, request absent at destination |
| 8.872 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.873 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.873 | host1 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:08:b7:02 → 52:54:00:2d:0d:02 |
| 8.874 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:08:b7:03 → 52:54:00:2d:0d:03 |
| 8.875 | host3 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:08:b7:04 → 52:54:00:2d:0d:04 |
| 11.873 | host1 eth1 | eligible yes → no |
| 11.876 | host3 eth1 | eligible yes → no |
| 11.876 | host2 eth1 | eligible yes → no |
| 14.874 | host1 eth1 | partner system 52:54:00:08:b7:02 → 00:00:00:00:00:00 |
| 14.874 | host1 eth2 | eligible no → yes |
| 14.876 | host3 eth1 | partner system 52:54:00:08:b7:04 → 00:00:00:00:00:00 |
| 14.876 | host3 eth2 | eligible no → yes |
| 14.876 | host2 eth1 | partner system 52:54:00:08:b7:03 → 00:00:00:00:00:00 |
| 14.876 | host2 eth2 | eligible no → yes |
| 14.881 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.874 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:08:b7:02 |
| 15.876 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:08:b7:04 |
| 15.876 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:08:b7:03 |
| 17.169 | recovery | full lab state after reboot of switch1: fail |
| 20.395 | switch1 log | bridge,warning "bridge" peer link down |
| 23.107 | recovery | full lab state after reboot of switch1: fail |
| 23.114 | switch1 log | interface,info host1 link down |
| 23.115 | switch1 log | interface,info host1 link up |
| 23.121 | switch1 log | interface,info host2 link down |
| 23.121 | switch1 log | interface,info host2 link up |
| 23.125 | switch1 log | interface,info host3 link down |
| 23.129 | switch1 log | interface,info host3 link up |
| 23.131 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.381 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 23.874 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.875 | host1 eth1 | eligible no → yes |
| 23.875 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:2d:0d:02 → 52:54:00:08:b7:02 |
| 23.877 | host3 eth1 | eligible no → yes |
| 23.877 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:2d:0d:04 → 52:54:00:08:b7:04 |
| 23.877 | host2 eth1 | eligible no → yes |
| 23.877 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:2d:0d:03 → 52:54:00:08:b7:03 |
| 29.040 | recovery | full lab state after reboot of switch1: pass |
| 34.040 | state | MLAG-state sampling stopped |
| 34.041 | state | host-bond sampling stopped |
| 34.041 | steps | last step ended |
| 35.520 | state | check after the steps: pass |
| 35.520 | state | Both switches show MLAG connected. pass |
| 35.520 | state | Both switches run with spanning tree off. pass |
| 35.520 | state | Both cables of every host are eligible in its LACP bond. pass |
| 35.520 | streams | measurement ended; captures wait for final replies |
| 36.037 | stopped | captures and streams stopped |
| 36.060 | switch1 log | script,info networka switch-reboot end |
| 36.098 | switch2 log | script,info networka switch-reboot end |
| 36.107 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
