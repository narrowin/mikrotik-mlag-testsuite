# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 58 at one ping every 100 ms | 5.49852 to 5.705 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 55 at one ping every 100 ms | 5.49852 to 5.70402 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 59 at one ping every 100 ms | 5.49837 to 5.704 s | fail |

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

- Uptime before dispatch was 162 s. The switch reported 4 s at +7.12886 s.
- Full lab state was pass at +19.9451 s, against a 60 s limit.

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
- host1-to-host3 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host3 requests at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host1:eth1 · 38 of 38 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 30 samples, 2 unreachable, longest interval 5.00708 s.
- switch2 · 34 samples, 0 unreachable, longest interval 1.00036 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.878 s; first unreachable sample: switch1 at 8.878 s; traffic back: host1-to-host2 at 13.710 s, host2-to-host3 at 13.710 s, host1-to-host3 at 13.718 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.123 | 3.878 | 148 | 97 |
| switch1 | ether2 | -0.123 | 3.878 | 17 | 17 |
| switch1 | ether3 | -0.123 | 3.878 | 51 | 53 |
| switch1 | ether4 | -0.123 | 3.878 | 8 | 9 |
| switch1 | ether5 | -0.123 | 3.878 | 52 | 53 |
| switch1 | host1 | -0.123 | 3.878 | 51 | 53 |
| switch1 | host2 | -0.123 | 3.878 | 8 | 9 |
| switch1 | host3 | -0.123 | 3.878 | 52 | 53 |
| switch1 | mgmt | -0.123 | 3.878 | 147 | 96 |
| switch2 | ether1 | -0.122 | 3.878 | 139 | 92 |
| switch2 | ether2 | -0.122 | 3.878 | 13 | 13 |
| switch2 | ether3 | -0.122 | 3.878 | 44 | 44 |
| switch2 | ether4 | -0.122 | 3.878 | 82 | 83 |
| switch2 | ether5 | -0.122 | 3.878 | 44 | 45 |
| switch2 | host1 | -0.122 | 3.878 | 44 | 44 |
| switch2 | host2 | -0.122 | 3.878 | 82 | 83 |
| switch2 | host3 | -0.122 | 3.878 | 44 | 45 |
| switch2 | mgmt | -0.122 | 3.878 | 138 | 91 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.878 | 7.878 | 36 | 25 |
| switch1 | ether2 | 3.878 | 7.878 | 10 | 10 |
| switch1 | ether3 | 3.878 | 7.878 | 42 | 41 |
| switch1 | ether4 | 3.878 | 7.878 | 4 | 3 |
| switch1 | ether5 | 3.878 | 7.878 | 42 | 41 |
| switch1 | host1 | 3.878 | 7.878 | 42 | 41 |
| switch1 | host2 | 3.878 | 7.878 | 4 | 3 |
| switch1 | host3 | 3.878 | 7.878 | 42 | 41 |
| switch1 | mgmt | 3.878 | 7.878 | 36 | 25 |
| switch2 | ether1 | 3.878 | 7.878 | 35 | 24 |
| switch2 | ether2 | 3.878 | 7.878 | 10 | 10 |
| switch2 | ether3 | 3.878 | 7.878 | 42 | 42 |
| switch2 | ether4 | 3.878 | 7.878 | 80 | 79 |
| switch2 | ether5 | 3.878 | 7.878 | 42 | 41 |
| switch2 | host1 | 3.878 | 7.878 | 42 | 42 |
| switch2 | host2 | 3.878 | 7.878 | 80 | 79 |
| switch2 | host3 | 3.878 | 7.878 | 42 | 41 |
| switch2 | mgmt | 3.878 | 7.878 | 35 | 24 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.878 | 32.887 | 318 | 231 |
| switch1 | ether2 | 7.878 | 32.887 | 51 | 37 |
| switch1 | ether3 | 7.878 | 32.887 | 107 | 104 |
| switch1 | ether4 | 7.878 | 32.887 | 25 | 19 |
| switch1 | ether5 | 7.878 | 32.887 | 108 | 102 |
| switch1 | bridge | 7.878 | 32.887 | 9 | 2 |
| switch1 | host1 | 7.878 | 32.887 | 107 | 104 |
| switch1 | host2 | 7.878 | 32.887 | 25 | 19 |
| switch1 | host3 | 7.878 | 32.887 | 108 | 102 |
| switch1 | lo | 7.878 | 32.887 | 1 | 1 |
| switch1 | mgmt | 7.878 | 32.887 | 289 | 211 |
| switch2 | ether1 | 7.878 | 32.881 | 273 | 200 |
| switch2 | ether2 | 7.878 | 32.881 | 44 | 60 |
| switch2 | ether3 | 7.878 | 32.881 | 310 | 312 |
| switch2 | ether4 | 7.878 | 32.881 | 406 | 403 |
| switch2 | ether5 | 7.878 | 32.881 | 313 | 307 |
| switch2 | bridge | 7.878 | 32.881 | 4 | 13 |
| switch2 | host1 | 7.878 | 32.881 | 310 | 312 |
| switch2 | host2 | 7.878 | 32.881 | 406 | 403 |
| switch2 | host3 | 7.878 | 32.881 | 313 | 307 |
| switch2 | lo | 7.878 | 32.881 | 1 | 1 |
| switch2 | mgmt | 7.878 | 32.881 | 275 | 199 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 34 samples, 0 unreachable, longest interval 1.00119 s.
- host2 · 34 samples, 0 unreachable, longest interval 1.00116 s.
- host3 · 34 samples, 0 unreachable, longest interval 1.00095 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.122 | 3.879 | 42 | 41 |
| host1 | eth2 | -0.122 | 3.879 | 42 | 41 |
| host2 | eth1 | -0.122 | 3.879 | 4 | 3 |
| host2 | eth2 | -0.122 | 3.879 | 80 | 79 |
| host3 | eth1 | -0.122 | 3.879 | 42 | 41 |
| host3 | eth2 | -0.122 | 3.879 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.879 | 7.879 | 42 | 43 |
| host1 | eth2 | 3.879 | 7.879 | 43 | 43 |
| host2 | eth1 | 3.879 | 7.880 | 3 | 4 |
| host2 | eth2 | 3.879 | 7.880 | 81 | 82 |
| host3 | eth1 | 3.879 | 7.879 | 42 | 43 |
| host3 | eth2 | 3.879 | 7.879 | 42 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.879 | 32.882 | 166 | 122 |
| host1 | eth2 | 7.879 | 32.882 | 311 | 310 |
| host2 | eth1 | 7.880 | 32.884 | 49 | 31 |
| host2 | eth2 | 7.880 | 32.884 | 401 | 405 |
| host3 | eth1 | 7.879 | 32.883 | 118 | 123 |
| host3 | eth2 | 7.879 | 32.883 | 306 | 313 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.585 | test | switch-reboot started in lab small-mlag |
| -1.070 | state | lab state before the test, try 1: pass |
| -1.049 | switch1 log | script,info networka switch-reboot start |
| -1.008 | switch2 log | script,info networka switch-reboot start |
| -1.004 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | Both switches show MLAG connected. pass |
| -0.124 | state | Both switches run with spanning tree off. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.123 | state | watching MLAG state on switch1, switch2 |
| -0.123 | state | watching host bonds on host1, host2, host3 |
| -0.123 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.122 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ce:d5:02 |
| -0.122 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ce:d5:02 |
| -0.122 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ce:d5:03 |
| -0.122 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ce:d5:03 |
| -0.122 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ce:d5:04 |
| -0.122 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:ce:d5:04 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host3:eth1 |
| -0.061 | capture | started at host3:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.907 | quiet window | clean |
| 3.907 | step | Baseline |
| 7.907 | step | Reboot switch1 |
| 7.979 | reboot | dispatching the reboot to switch1 |
| 8.018 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.018 | switch2 log | bridge,warning "bridge" peer link down |
| 8.019 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.020 | switch1 log | bridge,warning "bridge" peer link down |
| 8.022 | reboot | switch1 command returned: accepted |
| 8.211 | host1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.499 to 5.705 s, request absent at destination |
| 8.211 | host2-to-host3 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.499 to 5.704 s, request absent at destination |
| 8.219 | host1-to-host3 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.498 to 5.704 s, request absent at destination |
| 8.878 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.878 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.879 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:ce:d5:02 → 52:54:00:d6:5f:02 |
| 8.880 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:ce:d5:04 → 52:54:00:d6:5f:04 |
| 8.880 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:ce:d5:03 → 52:54:00:d6:5f:03 |
| 10.880 | host1 eth1 | eligible yes → no |
| 10.880 | host2 eth1 | eligible yes → no |
| 10.881 | host3 eth1 | eligible yes → no |
| 13.880 | host1 eth1 | partner system 52:54:00:ce:d5:02 → 00:00:00:00:00:00 |
| 13.880 | host1 eth2 | eligible no → yes |
| 13.881 | host2 eth1 | partner system 52:54:00:ce:d5:03 → 00:00:00:00:00:00 |
| 13.881 | host2 eth2 | eligible no → yes |
| 13.881 | host3 eth1 | partner system 52:54:00:ce:d5:04 → 00:00:00:00:00:00 |
| 13.881 | host3 eth2 | eligible no → yes |
| 14.881 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:ce:d5:02 |
| 14.881 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:ce:d5:04 |
| 14.882 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:ce:d5:03 |
| 14.885 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.076 | recovery | full lab state after reboot of switch1: fail |
| 19.179 | switch1 log | bridge,warning "bridge" peer link down |
| 22.021 | recovery | full lab state after reboot of switch1: fail |
| 23.017 | switch1 log | interface,info host1 link down |
| 23.017 | switch1 log | interface,info host1 link up |
| 23.021 | switch1 log | interface,info host2 link down |
| 23.021 | switch1 log | interface,info host2 link up |
| 23.024 | switch1 log | interface,info host3 link down |
| 23.026 | switch1 log | interface,info host3 link up |
| 23.172 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination |
| 23.179 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 23.880 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.882 | host1 eth1 | eligible no → yes |
| 23.882 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:d6:5f:02 → 52:54:00:ce:d5:02 |
| 23.882 | host3 eth1 | eligible no → yes |
| 23.882 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:d6:5f:04 → 52:54:00:ce:d5:04 |
| 23.883 | host2 eth1 | eligible no → yes |
| 23.883 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:d6:5f:03 → 52:54:00:ce:d5:03 |
| 23.886 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 27.924 | recovery | full lab state after reboot of switch1: pass |
| 32.925 | state | MLAG-state sampling stopped |
| 32.938 | state | host-bond sampling stopped |
| 32.938 | steps | last step ended |
| 34.419 | state | check after the steps: pass |
| 34.419 | state | Both switches show MLAG connected. pass |
| 34.419 | state | Both switches run with spanning tree off. pass |
| 34.419 | state | Both cables of every host are eligible in its LACP bond. pass |
| 34.419 | streams | measurement ended; captures wait for final replies |
| 34.933 | stopped | captures and streams stopped |
| 34.965 | switch1 log | script,info networka switch-reboot end |
| 35.000 | switch2 log | script,info networka switch-reboot end |
| 35.008 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
