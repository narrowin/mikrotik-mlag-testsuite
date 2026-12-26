# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 80 at one ping every 100 ms | 5.617 to 5.823 s | fail |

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

- Uptime before dispatch was 35 s. The switch reported 5 s at +8.14677 s.
- Full lab state was pass at +20.9727 s, against a 60 s limit.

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
- switch1:eth1 · 136 frames (71 from 52:54:00:44:29:01, 65 from 52:54:00:9d:dd:01), most in 10 s: 72, from 22.5731 s (Reboot switch1), most in 1 s: 36 · pass.
- switch2:eth1 · 136 frames (71 from 52:54:00:44:29:01, 65 from 52:54:00:9d:dd:01), most in 10 s: 72, from 22.5731 s (Reboot switch1), most in 1 s: 36 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 30 samples, 2 unreachable, longest interval 5.00891 s.
- switch2 · 35 samples, 0 unreachable, longest interval 1.00037 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.870 s; first unreachable sample: switch1 at 8.869 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 23.089 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.132 | 3.868 | 111 | 70 |
| switch1 | ether2 | -0.132 | 3.868 | 8 | 8 |
| switch1 | ether3 | -0.132 | 3.868 | 34 | 35 |
| switch1 | ether4 | -0.132 | 3.868 | 3 | 4 |
| switch1 | ether5 | -0.132 | 3.868 | 34 | 35 |
| switch1 | host1 | -0.132 | 3.868 | 34 | 35 |
| switch1 | host2 | -0.132 | 3.868 | 3 | 4 |
| switch1 | host3 | -0.132 | 3.868 | 34 | 35 |
| switch1 | mgmt | -0.132 | 3.868 | 111 | 70 |
| switch2 | ether1 | -0.131 | 3.869 | 83 | 59 |
| switch2 | ether2 | -0.131 | 3.869 | 8 | 8 |
| switch2 | ether3 | -0.131 | 3.869 | 36 | 36 |
| switch2 | ether4 | -0.131 | 3.869 | 68 | 68 |
| switch2 | ether5 | -0.131 | 3.869 | 36 | 36 |
| switch2 | host1 | -0.131 | 3.869 | 36 | 36 |
| switch2 | host2 | -0.131 | 3.869 | 68 | 68 |
| switch2 | host3 | -0.131 | 3.869 | 36 | 36 |
| switch2 | mgmt | -0.131 | 3.869 | 82 | 58 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.868 | 7.869 | 37 | 28 |
| switch1 | ether2 | 3.868 | 7.869 | 15 | 10 |
| switch1 | ether3 | 3.868 | 7.869 | 48 | 43 |
| switch1 | ether4 | 3.868 | 7.869 | 9 | 4 |
| switch1 | ether5 | 3.868 | 7.869 | 48 | 43 |
| switch1 | host1 | 3.868 | 7.869 | 48 | 43 |
| switch1 | host2 | 3.868 | 7.869 | 9 | 4 |
| switch1 | host3 | 3.868 | 7.869 | 48 | 43 |
| switch1 | lo | 3.868 | 7.869 | 1 | 1 |
| switch1 | mgmt | 3.868 | 7.869 | 39 | 30 |
| switch2 | ether1 | 3.869 | 7.869 | 37 | 28 |
| switch2 | ether2 | 3.869 | 7.869 | 10 | 15 |
| switch2 | ether3 | 3.869 | 7.869 | 41 | 41 |
| switch2 | ether4 | 3.869 | 7.869 | 81 | 82 |
| switch2 | ether5 | 3.869 | 7.869 | 43 | 44 |
| switch2 | bridge | 3.869 | 7.869 | 0 | 4 |
| switch2 | host1 | 3.869 | 7.869 | 41 | 41 |
| switch2 | host2 | 3.869 | 7.869 | 81 | 82 |
| switch2 | host3 | 3.869 | 7.869 | 43 | 44 |
| switch2 | mgmt | 3.869 | 7.869 | 37 | 28 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.869 | 33.092 | 319 | 232 |
| switch1 | ether2 | 7.869 | 33.092 | 52 | 38 |
| switch1 | ether3 | 7.869 | 33.092 | 117 | 167 |
| switch1 | ether4 | 7.869 | 33.092 | 23 | 19 |
| switch1 | ether5 | 7.869 | 33.092 | 116 | 112 |
| switch1 | bridge | 7.869 | 33.092 | 10 | 2 |
| switch1 | host1 | 7.869 | 33.092 | 117 | 167 |
| switch1 | host2 | 7.869 | 33.092 | 23 | 19 |
| switch1 | host3 | 7.869 | 33.092 | 116 | 112 |
| switch1 | lo | 7.869 | 33.092 | 1 | 1 |
| switch1 | mgmt | 7.869 | 33.092 | 292 | 211 |
| switch2 | ether1 | 7.869 | 33.872 | 291 | 212 |
| switch2 | ether2 | 7.869 | 33.872 | 57 | 66 |
| switch2 | ether3 | 7.869 | 33.872 | 344 | 339 |
| switch2 | ether4 | 7.869 | 33.872 | 531 | 526 |
| switch2 | ether5 | 7.869 | 33.872 | 343 | 338 |
| switch2 | bridge | 7.869 | 33.872 | 4 | 14 |
| switch2 | host1 | 7.869 | 33.872 | 344 | 339 |
| switch2 | host2 | 7.869 | 33.872 | 531 | 526 |
| switch2 | host3 | 7.869 | 33.872 | 343 | 338 |
| switch2 | lo | 7.869 | 33.872 | 1 | 1 |
| switch2 | mgmt | 7.869 | 33.872 | 293 | 212 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 35 samples, 0 unreachable, longest interval 1.00015 s.
- host2 · 35 samples, 0 unreachable, longest interval 1.0016 s.
- host3 · 35 samples, 0 unreachable, longest interval 1.00066 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.132 | 3.869 | 42 | 42 |
| host1 | eth2 | -0.132 | 3.869 | 42 | 41 |
| host2 | eth1 | -0.131 | 3.870 | 4 | 4 |
| host2 | eth2 | -0.131 | 3.870 | 80 | 79 |
| host3 | eth1 | -0.130 | 3.870 | 42 | 42 |
| host3 | eth2 | -0.130 | 3.870 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.869 | 7.869 | 44 | 49 |
| host1 | eth2 | 3.869 | 7.869 | 43 | 48 |
| host2 | eth1 | 3.870 | 7.870 | 4 | 9 |
| host2 | eth2 | 3.870 | 7.870 | 84 | 89 |
| host3 | eth1 | 3.870 | 7.871 | 44 | 49 |
| host3 | eth2 | 3.870 | 7.871 | 45 | 50 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.869 | 33.872 | 214 | 137 |
| host1 | eth2 | 7.869 | 33.872 | 339 | 339 |
| host2 | eth1 | 7.870 | 33.875 | 27 | 29 |
| host2 | eth2 | 7.870 | 33.875 | 526 | 526 |
| host3 | eth1 | 7.871 | 33.874 | 134 | 136 |
| host3 | eth2 | 7.871 | 33.874 | 338 | 338 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.418333 to 35.4519 s, switch2 -0.380558 to 35.4847 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.013 | test | switch-reboot started in lab small-mlag |
| -0.449 | state | lab state before the test, try 1: pass |
| -0.418 | switch1 log | script,info networka switch-reboot start |
| -0.381 | switch2 log | script,info networka switch-reboot start |
| -0.374 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.133 | state | check before the steps: pass |
| -0.133 | state | Both switches show MLAG connected. pass |
| -0.133 | state | Both switches run with spanning tree off. pass |
| -0.133 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.132 | state | watching MLAG state on switch1, switch2 |
| -0.132 | state | watching host bonds on host1, host2, host3 |
| -0.132 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.132 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:02 |
| -0.132 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:02 |
| -0.131 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.131 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:03 |
| -0.131 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:03 |
| -0.130 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:04 |
| -0.130 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:04 |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host3:eth1 |
| -0.062 | capture | started at host3:eth2 |
| -0.062 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.991 | quiet window | clean |
| 3.991 | step | Baseline |
| 7.992 | step | Reboot switch1 |
| 8.086 | reboot | dispatching the reboot to switch1 |
| 8.123 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.123 | switch2 log | bridge,warning "bridge" peer link down |
| 8.125 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.125 | switch1 log | bridge,warning "bridge" peer link down |
| 8.129 | reboot | switch1 command returned: accepted |
| 8.320 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination; lost requests seen at host1:eth1 25 of 25, host1:eth2 0 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25 |
| 8.869 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.870 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.870 | host1 eth1 | eligible yes → no; between 9.869 and 10.924 s |
| 10.872 | host3 eth1 | eligible yes → no; between 9.871 and 10.920 s |
| 10.872 | host2 eth1 | eligible yes → no; between 9.871 and 10.927 s |
| 14.870 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:44:29:02 → 00:00:00:00:00:00; between 13.869 and 14.918 s |
| 14.872 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:44:29:04 → 00:00:00:00:00:00; between 13.872 and 14.919 s |
| 14.873 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:44:29:03 → 00:00:00:00:00:00; between 13.872 and 14.937 s |
| 14.878 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.847 | switch1 log | interface,info lo link up |
| 15.847 | switch1 log | interface,info mgmt link up |
| 15.847 | switch1 log | interface,info host1 link up |
| 15.847 | switch1 log | interface,info host2 link up |
| 15.847 | switch1 log | interface,info host3 link up |
| 15.870 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:44:29:02; between 14.869 and 15.921 s |
| 15.872 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:44:29:04; between 14.872 and 15.922 s |
| 15.873 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:44:29:03; between 14.872 and 15.927 s |
| 17.158 | recovery | full lab state after reboot of switch1: fail |
| 17.472 | host1-to-host3 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.617 to 5.823 s, request absent at destination; lost requests seen at host1:eth1 55 of 55, host1:eth2 0 of 55, host2:eth2 0 of 55, host3:eth1 0 of 55, host3:eth2 0 of 55 |
| 20.576 | switch1 log | bridge,warning "bridge" peer link down |
| 23.122 | recovery | full lab state after reboot of switch1: fail |
| 23.131 | switch1 log | interface,info host1 link down |
| 23.131 | switch1 log | interface,info host1 link up |
| 23.137 | switch1 log | interface,info host2 link down |
| 23.137 | switch1 log | interface,info host2 link up |
| 23.141 | switch1 log | interface,info host3 link down |
| 23.145 | switch1 log | interface,info host3 link up |
| 23.871 | host1 eth1 | eligible no → yes; between 22.870 and 23.918 s |
| 23.871 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.873 | host3 eth1 | eligible no → yes; between 22.873 and 23.928 s |
| 23.874 | host2 eth1 | eligible no → yes; between 22.873 and 23.924 s |
| 24.091 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.058 | recovery | full lab state after reboot of switch1: pass |
| 34.059 | state | MLAG-state sampling stopped |
| 34.059 | state | host-bond sampling stopped |
| 34.060 | steps | last step ended |
| 34.912 | state | check after the steps: pass |
| 34.912 | state | Both switches show MLAG connected. pass |
| 34.912 | state | Both switches run with spanning tree off. pass |
| 34.912 | state | Both cables of every host are eligible in its LACP bond. pass |
| 34.912 | streams | measurement ended; captures wait for final replies |
| 35.427 | stopped | captures and streams stopped |
| 35.452 | switch1 log | script,info networka switch-reboot end |
| 35.485 | switch2 log | script,info networka switch-reboot end |
| 35.488 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
