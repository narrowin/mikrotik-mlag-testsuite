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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.496 to 2.70504 s | pass |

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

- Uptime before dispatch was 36 s. The switch reported 5 s at +8.35349 s.
- Full lab state was pass at +21.2158 s, against a 60 s limit.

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

- switch1 · 30 samples, 2 unreachable, longest interval 5.00793 s.
- switch2 · 35 samples, 0 unreachable, longest interval 1.00017 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.871 s; first unreachable sample: switch1 at 8.870 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 10.818 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.131 | 3.869 | 66 | 49 |
| switch1 | ether2 | -0.131 | 3.869 | 8 | 8 |
| switch1 | ether3 | -0.131 | 3.869 | 36 | 36 |
| switch1 | ether4 | -0.131 | 3.869 | 4 | 4 |
| switch1 | ether5 | -0.131 | 3.869 | 36 | 36 |
| switch1 | host1 | -0.131 | 3.869 | 36 | 36 |
| switch1 | host2 | -0.131 | 3.869 | 4 | 4 |
| switch1 | host3 | -0.131 | 3.869 | 36 | 36 |
| switch1 | mgmt | -0.131 | 3.869 | 66 | 49 |
| switch2 | ether1 | -0.130 | 3.870 | 117 | 82 |
| switch2 | ether2 | -0.130 | 3.870 | 8 | 8 |
| switch2 | ether3 | -0.130 | 3.870 | 34 | 34 |
| switch2 | ether4 | -0.130 | 3.870 | 64 | 64 |
| switch2 | ether5 | -0.130 | 3.870 | 34 | 34 |
| switch2 | host1 | -0.130 | 3.870 | 34 | 34 |
| switch2 | host2 | -0.130 | 3.870 | 64 | 64 |
| switch2 | host3 | -0.130 | 3.870 | 34 | 34 |
| switch2 | mgmt | -0.130 | 3.870 | 117 | 82 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.869 | 7.870 | 36 | 30 |
| switch1 | ether2 | 3.869 | 7.870 | 17 | 17 |
| switch1 | ether3 | 3.869 | 7.870 | 47 | 42 |
| switch1 | ether4 | 3.869 | 7.870 | 8 | 3 |
| switch1 | ether5 | 3.869 | 7.870 | 47 | 42 |
| switch1 | bridge | 3.869 | 7.870 | 0 | 6 |
| switch1 | host1 | 3.869 | 7.870 | 47 | 42 |
| switch1 | host2 | 3.869 | 7.870 | 8 | 3 |
| switch1 | host3 | 3.869 | 7.870 | 47 | 42 |
| switch1 | lo | 3.869 | 7.870 | 1 | 1 |
| switch1 | mgmt | 3.869 | 7.870 | 38 | 32 |
| switch2 | ether1 | 3.870 | 7.871 | 38 | 28 |
| switch2 | ether2 | 3.870 | 7.871 | 17 | 17 |
| switch2 | ether3 | 3.870 | 7.871 | 46 | 41 |
| switch2 | ether4 | 3.870 | 7.871 | 85 | 80 |
| switch2 | ether5 | 3.870 | 7.871 | 47 | 42 |
| switch2 | bridge | 3.870 | 7.871 | 0 | 6 |
| switch2 | host1 | 3.870 | 7.871 | 46 | 41 |
| switch2 | host2 | 3.870 | 7.871 | 85 | 80 |
| switch2 | host3 | 3.870 | 7.871 | 47 | 42 |
| switch2 | lo | 3.870 | 7.871 | 1 | 1 |
| switch2 | mgmt | 3.870 | 7.871 | 39 | 29 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.870 | 33.946 | 318 | 230 |
| switch1 | ether2 | 7.870 | 33.946 | 51 | 39 |
| switch1 | ether3 | 7.870 | 33.946 | 124 | 120 |
| switch1 | ether4 | 7.870 | 33.946 | 23 | 18 |
| switch1 | ether5 | 7.870 | 33.946 | 124 | 118 |
| switch1 | bridge | 7.870 | 33.946 | 8 | 2 |
| switch1 | host1 | 7.870 | 33.946 | 124 | 120 |
| switch1 | host2 | 7.870 | 33.946 | 23 | 18 |
| switch1 | host3 | 7.870 | 33.946 | 124 | 118 |
| switch1 | lo | 7.870 | 33.946 | 1 | 1 |
| switch1 | mgmt | 7.870 | 33.946 | 291 | 210 |
| switch2 | ether1 | 7.871 | 33.873 | 286 | 204 |
| switch2 | ether2 | 7.871 | 33.873 | 43 | 58 |
| switch2 | ether3 | 7.871 | 33.873 | 397 | 397 |
| switch2 | ether4 | 7.871 | 33.873 | 526 | 528 |
| switch2 | ether5 | 7.871 | 33.873 | 397 | 398 |
| switch2 | bridge | 7.871 | 33.873 | 4 | 13 |
| switch2 | host1 | 7.871 | 33.873 | 397 | 397 |
| switch2 | host2 | 7.871 | 33.873 | 526 | 528 |
| switch2 | host3 | 7.871 | 33.873 | 397 | 398 |
| switch2 | mgmt | 7.871 | 33.873 | 286 | 202 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 35 samples, 0 unreachable, longest interval 1.00013 s.
- host2 · 35 samples, 0 unreachable, longest interval 1.00019 s.
- host3 · 35 samples, 0 unreachable, longest interval 1.00092 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.131 | 3.870 | 42 | 41 |
| host1 | eth2 | -0.131 | 3.870 | 41 | 41 |
| host2 | eth1 | -0.130 | 3.870 | 4 | 3 |
| host2 | eth2 | -0.130 | 3.870 | 80 | 80 |
| host3 | eth1 | -0.129 | 3.872 | 42 | 41 |
| host3 | eth2 | -0.129 | 3.872 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.870 | 7.870 | 43 | 48 |
| host1 | eth2 | 3.870 | 7.870 | 43 | 48 |
| host2 | eth1 | 3.870 | 7.871 | 4 | 9 |
| host2 | eth2 | 3.870 | 7.871 | 82 | 86 |
| host3 | eth1 | 3.872 | 7.872 | 43 | 48 |
| host3 | eth2 | 3.872 | 7.872 | 43 | 47 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.870 | 33.872 | 157 | 133 |
| host1 | eth2 | 7.870 | 33.872 | 397 | 397 |
| host2 | eth1 | 7.871 | 33.873 | 26 | 28 |
| host2 | eth2 | 7.871 | 33.873 | 528 | 527 |
| host3 | eth1 | 7.872 | 33.875 | 130 | 133 |
| host3 | eth2 | 7.872 | 33.875 | 398 | 398 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.036 | test | switch-reboot started in lab small-mlag |
| -0.458 | state | lab state before the test, try 1: pass |
| -0.427 | switch1 log | script,info networka switch-reboot start |
| -0.396 | switch2 log | script,info networka switch-reboot start |
| -0.393 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.132 | state | check before the steps: pass |
| -0.132 | state | Both switches show MLAG connected. pass |
| -0.132 | state | Both switches run with spanning tree off. pass |
| -0.132 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.132 | state | watching MLAG state on switch1, switch2 |
| -0.132 | state | watching host bonds on host1, host2, host3 |
| -0.131 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.131 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:02 |
| -0.131 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:02 |
| -0.130 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.130 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:03 |
| -0.130 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:03 |
| -0.129 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:04 |
| -0.129 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:98:cd:04 |
| -0.114 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at host3:eth1 |
| -0.063 | capture | started at host3:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.019 | quiet window | clean |
| 4.019 | step | Baseline |
| 8.019 | step | Reboot switch1 |
| 8.114 | reboot | dispatching the reboot to switch1 |
| 8.146 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.146 | switch2 log | bridge,warning "bridge" peer link down |
| 8.147 | reboot | switch1 command returned: accepted |
| 8.148 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.148 | switch1 log | bridge,warning "bridge" peer link down |
| 8.322 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, request absent at destination; lost requests seen at host1:eth1 25 of 25, host1:eth2 0 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25 |
| 8.870 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.871 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.870 | host1 eth1 | eligible yes → no; between 9.870 and 10.921 s |
| 10.871 | host2 eth1 | eligible yes → no; between 9.871 and 10.918 s |
| 10.873 | host3 eth1 | eligible yes → no; between 9.872 and 10.928 s |
| 14.871 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:98:cd:02 → 00:00:00:00:00:00; between 13.870 and 14.935 s |
| 14.872 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:98:cd:03 → 00:00:00:00:00:00; between 13.871 and 14.936 s |
| 14.874 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:98:cd:04 → 00:00:00:00:00:00; between 13.873 and 14.921 s |
| 14.878 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.871 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:d6:a0:02; between 15.870 and 16.949 s |
| 16.872 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:d6:a0:03; between 15.871 and 16.927 s |
| 16.874 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:d6:a0:04; between 15.873 and 16.939 s |
| 17.420 | recovery | full lab state after reboot of switch1: fail |
| 20.889 | switch1 log | bridge,warning "bridge" peer link down |
| 23.152 | switch1 log | interface,info host1 link down |
| 23.152 | switch1 log | interface,info host1 link up |
| 23.157 | switch1 log | interface,info host2 link down |
| 23.157 | switch1 log | interface,info host2 link up |
| 23.162 | switch1 log | interface,info host3 link down |
| 23.162 | switch1 log | interface,info host3 link up |
| 23.385 | recovery | full lab state after reboot of switch1: fail |
| 23.402 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1 |
| 23.871 | host1 eth1 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:d6:a0:02 → 52:54:00:98:cd:02; between 22.871 and 23.936 s |
| 23.872 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 23.872 | host2 eth1 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:d6:a0:03 → 52:54:00:98:cd:03; between 22.872 and 23.927 s |
| 23.874 | host3 eth1 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:d6:a0:04 → 52:54:00:98:cd:04; between 22.874 and 23.924 s |
| 23.945 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 29.329 | recovery | full lab state after reboot of switch1: pass |
| 34.330 | state | MLAG-state sampling stopped |
| 34.330 | state | host-bond sampling stopped |
| 34.331 | steps | last step ended |
| 35.182 | state | check after the steps: pass |
| 35.182 | state | Both switches show MLAG connected. pass |
| 35.182 | state | Both switches run with spanning tree off. pass |
| 35.182 | state | Both cables of every host are eligible in its LACP bond. pass |
| 35.182 | streams | measurement ended; captures wait for final replies |
| 35.696 | stopped | captures and streams stopped |
| 35.718 | switch1 log | script,info networka switch-reboot end |
| 35.751 | switch2 log | script,info networka switch-reboot end |
| 35.752 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
