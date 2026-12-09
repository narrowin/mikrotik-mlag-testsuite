# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Not valid: host2-to-host3 sent a ping at least every 450 ms.
- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 134 at one ping every 100 ms | 13.624 to 13.832 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 66 at one ping every 100 ms | at least 6.59423 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 136 at one ping every 100 ms | 13.824 to 14.032 s | fail |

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

- Uptime before dispatch was 36 s. The switch reported 4 s at +7.12649 s.
- Full lab state was pass at +19.9752 s, against a 60 s limit.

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

- switch1 · 30 samples, 2 unreachable, longest interval 5.00621 s.
- switch2 · 34 samples, 0 unreachable, longest interval 1.00036 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.875 s; first unreachable sample: switch1 at 8.875 s; traffic back: host1-to-host2 at 22.143 s, host2-to-host3 at 15.118 s, host1-to-host3 at 22.143 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.126 | 3.875 | 35 | 25 |
| switch1 | ether2 | -0.126 | 3.875 | 8 | 8 |
| switch1 | ether3 | -0.126 | 3.875 | 40 | 40 |
| switch1 | ether4 | -0.126 | 3.875 | 4 | 4 |
| switch1 | ether5 | -0.126 | 3.875 | 40 | 40 |
| switch1 | host1 | -0.126 | 3.875 | 40 | 40 |
| switch1 | host2 | -0.126 | 3.875 | 4 | 4 |
| switch1 | host3 | -0.126 | 3.875 | 40 | 40 |
| switch1 | mgmt | -0.126 | 3.875 | 35 | 25 |
| switch2 | ether1 | -0.126 | 3.875 | 38 | 28 |
| switch2 | ether2 | -0.126 | 3.875 | 10 | 10 |
| switch2 | ether3 | -0.126 | 3.875 | 35 | 35 |
| switch2 | ether4 | -0.126 | 3.875 | 66 | 66 |
| switch2 | ether5 | -0.126 | 3.875 | 35 | 35 |
| switch2 | host1 | -0.126 | 3.875 | 35 | 35 |
| switch2 | host2 | -0.126 | 3.875 | 66 | 66 |
| switch2 | host3 | -0.126 | 3.875 | 35 | 35 |
| switch2 | mgmt | -0.126 | 3.875 | 38 | 28 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.875 | 7.875 | 36 | 28 |
| switch1 | ether2 | 3.875 | 7.875 | 16 | 10 |
| switch1 | ether3 | 3.875 | 7.875 | 50 | 44 |
| switch1 | ether4 | 3.875 | 7.875 | 10 | 4 |
| switch1 | ether5 | 3.875 | 7.875 | 49 | 45 |
| switch1 | host1 | 3.875 | 7.875 | 50 | 44 |
| switch1 | host2 | 3.875 | 7.875 | 10 | 4 |
| switch1 | host3 | 3.875 | 7.875 | 49 | 45 |
| switch1 | lo | 3.875 | 7.875 | 1 | 1 |
| switch1 | mgmt | 3.875 | 7.875 | 37 | 29 |
| switch2 | ether1 | 3.875 | 7.875 | 35 | 25 |
| switch2 | ether2 | 3.875 | 7.875 | 10 | 15 |
| switch2 | ether3 | 3.875 | 7.875 | 43 | 43 |
| switch2 | ether4 | 3.875 | 7.875 | 81 | 81 |
| switch2 | ether5 | 3.875 | 7.875 | 42 | 42 |
| switch2 | bridge | 3.875 | 7.875 | 0 | 4 |
| switch2 | host1 | 3.875 | 7.875 | 43 | 43 |
| switch2 | host2 | 3.875 | 7.875 | 81 | 81 |
| switch2 | host3 | 3.875 | 7.875 | 42 | 42 |
| switch2 | mgmt | 3.875 | 7.875 | 35 | 25 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.875 | 32.883 | 322 | 231 |
| switch1 | ether2 | 7.875 | 32.883 | 54 | 36 |
| switch1 | ether3 | 7.875 | 32.883 | 136 | 247 |
| switch1 | ether4 | 7.875 | 32.883 | 52 | 53 |
| switch1 | ether5 | 7.875 | 32.883 | 141 | 136 |
| switch1 | bridge | 7.875 | 32.883 | 11 | 2 |
| switch1 | host1 | 7.875 | 32.883 | 136 | 247 |
| switch1 | host2 | 7.875 | 32.883 | 52 | 53 |
| switch1 | host3 | 7.875 | 32.883 | 141 | 136 |
| switch1 | lo | 7.875 | 32.883 | 1 | 1 |
| switch1 | mgmt | 7.875 | 32.883 | 293 | 210 |
| switch2 | ether1 | 7.875 | 32.878 | 275 | 203 |
| switch2 | ether2 | 7.875 | 32.878 | 43 | 65 |
| switch2 | ether3 | 7.875 | 32.878 | 125 | 125 |
| switch2 | ether4 | 7.875 | 32.878 | 223 | 223 |
| switch2 | ether5 | 7.875 | 32.878 | 123 | 123 |
| switch2 | bridge | 7.875 | 32.878 | 4 | 15 |
| switch2 | host1 | 7.875 | 32.878 | 125 | 125 |
| switch2 | host2 | 7.875 | 32.878 | 223 | 223 |
| switch2 | host3 | 7.875 | 32.878 | 123 | 123 |
| switch2 | lo | 7.875 | 32.878 | 1 | 1 |
| switch2 | mgmt | 7.875 | 32.878 | 277 | 201 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 34 samples, 0 unreachable, longest interval 1.00076 s.
- host2 · 34 samples, 0 unreachable, longest interval 1.00078 s.
- host3 · 34 samples, 0 unreachable, longest interval 1.00076 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.125 | 3.876 | 42 | 42 |
| host1 | eth2 | -0.125 | 3.876 | 42 | 42 |
| host2 | eth1 | -0.124 | 3.876 | 4 | 4 |
| host2 | eth2 | -0.124 | 3.876 | 80 | 80 |
| host3 | eth1 | -0.125 | 3.876 | 42 | 42 |
| host3 | eth2 | -0.125 | 3.876 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.876 | 7.877 | 44 | 50 |
| host1 | eth2 | 3.876 | 7.877 | 44 | 44 |
| host2 | eth1 | 3.876 | 7.877 | 4 | 10 |
| host2 | eth2 | 3.876 | 7.877 | 83 | 83 |
| host3 | eth1 | 3.876 | 7.877 | 45 | 49 |
| host3 | eth2 | 3.876 | 7.877 | 43 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.877 | 32.879 | 308 | 149 |
| host1 | eth2 | 7.877 | 32.879 | 124 | 124 |
| host2 | eth1 | 7.877 | 32.880 | 81 | 57 |
| host2 | eth2 | 7.877 | 32.880 | 222 | 222 |
| host3 | eth1 | 7.877 | 32.881 | 150 | 154 |
| host3 | eth2 | 7.877 | 32.881 | 123 | 123 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.584 | test | switch-reboot started in lab small-mlag |
| -1.072 | state | lab state before the test, try 1: pass |
| -1.044 | switch1 log | script,info networka switch-reboot start |
| -1.000 | switch2 log | script,info networka switch-reboot start |
| -0.996 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | Both switches show MLAG connected. pass |
| -0.126 | state | Both switches run with spanning tree off. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.126 | state | watching MLAG state on switch1, switch2 |
| -0.126 | state | watching host bonds on host1, host2, host3 |
| -0.126 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.126 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:02 |
| -0.125 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:02 |
| -0.125 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:04 |
| -0.125 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:04 |
| -0.124 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:03 |
| -0.124 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:4e:07:03 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host3:eth1 |
| -0.062 | capture | started at host3:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.014 | quiet window | clean |
| 4.014 | step | Baseline |
| 8.014 | step | Reboot switch1 |
| 8.088 | reboot | dispatching the reboot to switch1 |
| 8.125 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.127 | switch2 log | bridge,warning "bridge" peer link down |
| 8.128 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.129 | switch1 log | bridge,warning "bridge" peer link down |
| 8.131 | reboot | switch1 command returned: accepted |
| 8.319 | host1-to-host3 | 136 pings lost at one ping every 100 ms, traffic stopped for 13.824 to 14.032 s, request absent at destination |
| 8.519 | host1-to-host2 | 134 pings lost at one ping every 100 ms, traffic stopped for 13.624 to 13.832 s, request absent at destination |
| 8.524 | host2-to-host3 | 66 pings lost at one ping every 100 ms, traffic stopped for 6.594 to 14 s, request absent at destination |
| 8.875 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.875 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.877 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:4e:07:03 → 52:54:00:59:d2:03 |
| 8.877 | host1 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:4e:07:02 → 52:54:00:59:d2:02 |
| 8.877 | host3 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:4e:07:04 → 52:54:00:59:d2:04 |
| 10.877 | host1 eth1 | eligible yes → no |
| 10.878 | host2 eth1 | eligible yes → no |
| 10.879 | host3 eth1 | eligible yes → no |
| 14.548 | switch1 log | interface,info lo link up |
| 14.548 | switch1 log | interface,info mgmt link up |
| 14.548 | switch1 log | interface,info host1 link up |
| 14.548 | switch1 log | interface,info host2 link up |
| 14.548 | switch1 log | interface,info host3 link up |
| 14.881 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.164 | recovery | full lab state after reboot of switch1: fail |
| 19.275 | switch1 log | bridge,warning "bridge" peer link down |
| 22.111 | recovery | full lab state after reboot of switch1: fail |
| 22.878 | host1 eth1 | eligible no → yes |
| 22.879 | host2 eth1 | eligible no → yes |
| 22.880 | host3 eth1 | eligible no → yes |
| 23.135 | switch1 log | interface,info host1 link down |
| 23.135 | switch1 log | interface,info host1 link up |
| 23.140 | switch1 log | interface,info host2 link down |
| 23.140 | switch1 log | interface,info host2 link up |
| 23.144 | switch1 log | interface,info host3 link down |
| 23.147 | switch1 log | interface,info host3 link up |
| 23.877 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.878 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:59:d2:02 → 52:54:00:4e:07:02 |
| 23.879 | host2 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:59:d2:03 → 52:54:00:4e:07:03 |
| 23.880 | host3 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:59:d2:04 → 52:54:00:4e:07:04 |
| 23.882 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.063 | recovery | full lab state after reboot of switch1: pass |
| 33.064 | state | MLAG-state sampling stopped |
| 33.064 | state | host-bond sampling stopped |
| 33.065 | steps | last step ended |
| 34.557 | state | check after the steps: pass |
| 34.557 | state | Both switches show MLAG connected. pass |
| 34.557 | state | Both switches run with spanning tree off. pass |
| 34.557 | state | Both cables of every host are eligible in its LACP bond. pass |
| 34.557 | streams | measurement ended; captures wait for final replies |
| 35.067 | stopped | captures and streams stopped |
| 35.089 | switch1 log | script,info networka switch-reboot end |
| 35.116 | switch2 log | script,info networka switch-reboot end |
| 35.130 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
