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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 86 at one ping every 100 ms | 5.92802 to 6.13602 s | fail |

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

- Uptime before dispatch was 35 s. The switch reported 4 s at +7.14732 s.
- Full lab state was pass at +20.018 s, against a 60 s limit.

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

- switch1 · 30 samples, 2 unreachable, longest interval 5.00764 s.
- switch2 · 34 samples, 0 unreachable, longest interval 1.00016 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: none; first unreachable sample: switch1 at 8.875 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 23.090 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.126 | 3.874 | 36 | 26 |
| switch1 | ether2 | -0.126 | 3.874 | 10 | 10 |
| switch1 | ether3 | -0.126 | 3.874 | 41 | 41 |
| switch1 | ether4 | -0.126 | 3.874 | 4 | 4 |
| switch1 | ether5 | -0.126 | 3.874 | 41 | 40 |
| switch1 | host1 | -0.126 | 3.874 | 41 | 41 |
| switch1 | host2 | -0.126 | 3.874 | 4 | 4 |
| switch1 | host3 | -0.126 | 3.874 | 41 | 40 |
| switch1 | mgmt | -0.126 | 3.874 | 36 | 26 |
| switch2 | ether1 | -0.126 | 3.874 | 37 | 29 |
| switch2 | ether2 | -0.126 | 3.874 | 10 | 10 |
| switch2 | ether3 | -0.126 | 3.874 | 34 | 35 |
| switch2 | ether4 | -0.126 | 3.874 | 66 | 66 |
| switch2 | ether5 | -0.126 | 3.874 | 35 | 35 |
| switch2 | host1 | -0.126 | 3.874 | 34 | 35 |
| switch2 | host2 | -0.126 | 3.874 | 66 | 66 |
| switch2 | host3 | -0.126 | 3.874 | 35 | 35 |
| switch2 | mgmt | -0.126 | 3.874 | 36 | 28 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.874 | 7.875 | 35 | 25 |
| switch1 | ether2 | 3.874 | 7.875 | 13 | 13 |
| switch1 | ether3 | 3.874 | 7.875 | 44 | 42 |
| switch1 | ether4 | 3.874 | 7.875 | 6 | 4 |
| switch1 | ether5 | 3.874 | 7.875 | 44 | 42 |
| switch1 | bridge | 3.874 | 7.875 | 0 | 2 |
| switch1 | host1 | 3.874 | 7.875 | 44 | 42 |
| switch1 | host2 | 3.874 | 7.875 | 6 | 4 |
| switch1 | host3 | 3.874 | 7.875 | 44 | 42 |
| switch1 | mgmt | 3.874 | 7.875 | 36 | 27 |
| switch2 | ether1 | 3.874 | 7.875 | 35 | 26 |
| switch2 | ether2 | 3.874 | 7.875 | 13 | 13 |
| switch2 | ether3 | 3.874 | 7.875 | 46 | 43 |
| switch2 | ether4 | 3.874 | 7.875 | 83 | 81 |
| switch2 | ether5 | 3.874 | 7.875 | 44 | 42 |
| switch2 | bridge | 3.874 | 7.875 | 0 | 2 |
| switch2 | host1 | 3.874 | 7.875 | 46 | 43 |
| switch2 | host2 | 3.874 | 7.875 | 83 | 81 |
| switch2 | host3 | 3.874 | 7.875 | 44 | 42 |
| switch2 | mgmt | 3.874 | 7.875 | 36 | 28 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.875 | 32.884 | 302 | 222 |
| switch1 | ether2 | 7.875 | 32.884 | 59 | 54 |
| switch1 | ether3 | 7.875 | 32.884 | 109 | 165 |
| switch1 | ether4 | 7.875 | 32.884 | 20 | 18 |
| switch1 | ether5 | 7.875 | 32.884 | 109 | 107 |
| switch1 | bridge | 7.875 | 32.884 | 6 | 3 |
| switch1 | host1 | 7.875 | 32.884 | 109 | 165 |
| switch1 | host2 | 7.875 | 32.884 | 20 | 18 |
| switch1 | host3 | 7.875 | 32.884 | 109 | 107 |
| switch1 | mgmt | 7.875 | 32.884 | 274 | 204 |
| switch2 | ether1 | 7.875 | 32.877 | 276 | 205 |
| switch2 | ether2 | 7.875 | 32.877 | 65 | 64 |
| switch2 | ether3 | 7.875 | 32.877 | 323 | 324 |
| switch2 | ether4 | 7.875 | 32.877 | 508 | 508 |
| switch2 | ether5 | 7.875 | 32.877 | 326 | 326 |
| switch2 | bridge | 7.875 | 32.877 | 2 | 10 |
| switch2 | host1 | 7.875 | 32.877 | 323 | 324 |
| switch2 | host2 | 7.875 | 32.877 | 508 | 508 |
| switch2 | host3 | 7.875 | 32.877 | 326 | 326 |
| switch2 | mgmt | 7.875 | 32.877 | 276 | 203 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 34 samples, 0 unreachable, longest interval 1.00026 s.
- host2 · 34 samples, 0 unreachable, longest interval 1.00109 s.
- host3 · 34 samples, 0 unreachable, longest interval 1.00081 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.125 | 3.875 | 41 | 42 |
| host1 | eth2 | -0.125 | 3.875 | 42 | 42 |
| host2 | eth1 | -0.125 | 3.876 | 3 | 4 |
| host2 | eth2 | -0.125 | 3.876 | 80 | 79 |
| host3 | eth1 | -0.124 | 3.876 | 42 | 42 |
| host3 | eth2 | -0.124 | 3.876 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.875 | 7.876 | 43 | 45 |
| host1 | eth2 | 3.875 | 7.876 | 44 | 46 |
| host2 | eth1 | 3.876 | 7.876 | 4 | 6 |
| host2 | eth2 | 3.876 | 7.876 | 83 | 86 |
| host3 | eth1 | 3.876 | 7.876 | 42 | 45 |
| host3 | eth2 | 3.876 | 7.876 | 43 | 46 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.876 | 32.878 | 208 | 120 |
| host1 | eth2 | 7.876 | 32.878 | 323 | 322 |
| host2 | eth1 | 7.876 | 32.879 | 26 | 24 |
| host2 | eth2 | 7.876 | 32.879 | 506 | 506 |
| host3 | eth1 | 7.876 | 32.880 | 123 | 120 |
| host3 | eth2 | 7.876 | 32.880 | 325 | 325 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.653 | test | switch-reboot started in lab small-mlag |
| -1.097 | state | lab state before the test, try 1: pass |
| -1.064 | switch1 log | script,info networka switch-reboot start |
| -1.025 | switch2 log | script,info networka switch-reboot start |
| -1.022 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Both switches show MLAG connected. pass |
| -0.127 | state | Both switches run with spanning tree off. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.127 | state | watching MLAG state on switch1, switch2 |
| -0.127 | state | watching host bonds on host1, host2, host3 |
| -0.126 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.126 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.125 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:02 |
| -0.125 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:02 |
| -0.125 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:03 |
| -0.125 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:03 |
| -0.124 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:04 |
| -0.124 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:04 |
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
| 3.969 | quiet window | clean |
| 3.969 | step | Baseline |
| 7.970 | step | Reboot switch1 |
| 8.041 | reboot | dispatching the reboot to switch1 |
| 8.084 | reboot | switch1 command returned: accepted |
| 8.218 | host1-to-host3 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.017 s, request absent at destination; lost requests seen at host1:eth1 28 of 28, host1:eth2 0 of 28, host2:eth2 0 of 28, host3:eth1 0 of 28, host3:eth2 0 of 28 |
| 8.875 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 11.876 | host1 eth1 | eligible yes → no; between 10.876 and 11.931 s |
| 11.878 | host2 eth1 | eligible yes → no; between 10.877 and 11.927 s |
| 11.878 | host3 eth1 | eligible yes → no; between 10.877 and 11.927 s |
| 14.444 | switch2 log | bridge,warning "bridge" peer disconnected |
| 14.446 | switch2 log | bridge,warning "bridge" peer link down |
| 14.882 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.144 | recovery | full lab state after reboot of switch1: fail |
| 17.162 | host1-to-host3 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination; lost requests seen at host1:eth1 58 of 58, host1:eth2 0 of 58, host2:eth2 0 of 58, host3:eth1 0 of 58, host3:eth2 0 of 58 |
| 22.093 | recovery | full lab state after reboot of switch1: fail |
| 23.877 | host1 eth1 | eligible no → yes; between 22.877 and 23.926 s |
| 23.878 | host2 eth1 | eligible no → yes; between 22.878 and 23.934 s |
| 23.879 | host3 eth1 | eligible no → yes; between 22.878 and 23.924 s |
| 28.059 | recovery | full lab state after reboot of switch1: pass |
| 33.060 | state | MLAG-state sampling stopped |
| 33.060 | state | host-bond sampling stopped |
| 33.060 | steps | last step ended |
| 34.548 | state | check after the steps: pass |
| 34.548 | state | Both switches show MLAG connected. pass |
| 34.548 | state | Both switches run with spanning tree off. pass |
| 34.548 | state | Both cables of every host are eligible in its LACP bond. pass |
| 34.548 | streams | measurement ended; captures wait for final replies |
| 35.058 | stopped | captures and streams stopped |
| 35.080 | switch1 log | script,info networka switch-reboot end |
| 35.103 | switch2 log | script,info networka switch-reboot end |
| 35.104 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
