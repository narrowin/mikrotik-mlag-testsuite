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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 21 at one ping every 100 ms | 2.08001 to 2.28802 s | pass |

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

- Uptime before dispatch was 36 s. The switch reported 4 s at +7.11655 s.
- Full lab state was pass at +19.9749 s, against a 60 s limit.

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

- switch1 · 30 samples, 2 unreachable, longest interval 5.00798 s.
- switch2 · 34 samples, 0 unreachable, longest interval 1.0003 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.870 s; first unreachable sample: switch1 at 8.871 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 10.398 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.131 | 3.870 | 34 | 28 |
| switch1 | ether2 | -0.131 | 3.870 | 8 | 8 |
| switch1 | ether3 | -0.131 | 3.870 | 37 | 38 |
| switch1 | ether4 | -0.131 | 3.870 | 3 | 4 |
| switch1 | ether5 | -0.131 | 3.870 | 37 | 38 |
| switch1 | host1 | -0.131 | 3.870 | 37 | 38 |
| switch1 | host2 | -0.131 | 3.870 | 3 | 4 |
| switch1 | host3 | -0.131 | 3.870 | 37 | 38 |
| switch1 | mgmt | -0.131 | 3.870 | 34 | 28 |
| switch2 | ether1 | -0.131 | 3.870 | 34 | 26 |
| switch2 | ether2 | -0.131 | 3.870 | 8 | 8 |
| switch2 | ether3 | -0.131 | 3.870 | 41 | 41 |
| switch2 | ether4 | -0.131 | 3.870 | 77 | 78 |
| switch2 | ether5 | -0.131 | 3.870 | 41 | 41 |
| switch2 | host1 | -0.131 | 3.870 | 41 | 41 |
| switch2 | host2 | -0.131 | 3.870 | 77 | 78 |
| switch2 | host3 | -0.131 | 3.870 | 41 | 41 |
| switch2 | mgmt | -0.131 | 3.870 | 34 | 26 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.870 | 7.871 | 34 | 25 |
| switch1 | ether2 | 3.870 | 7.871 | 18 | 19 |
| switch1 | ether3 | 3.870 | 7.871 | 48 | 43 |
| switch1 | ether4 | 3.870 | 7.871 | 9 | 4 |
| switch1 | ether5 | 3.870 | 7.871 | 48 | 43 |
| switch1 | bridge | 3.870 | 7.871 | 0 | 6 |
| switch1 | host1 | 3.870 | 7.871 | 48 | 43 |
| switch1 | host2 | 3.870 | 7.871 | 9 | 4 |
| switch1 | host3 | 3.870 | 7.871 | 48 | 43 |
| switch1 | lo | 3.870 | 7.871 | 1 | 1 |
| switch1 | mgmt | 3.870 | 7.871 | 36 | 27 |
| switch2 | ether1 | 3.870 | 7.870 | 37 | 27 |
| switch2 | ether2 | 3.870 | 7.870 | 19 | 18 |
| switch2 | ether3 | 3.870 | 7.870 | 48 | 43 |
| switch2 | ether4 | 3.870 | 7.870 | 86 | 81 |
| switch2 | ether5 | 3.870 | 7.870 | 46 | 42 |
| switch2 | bridge | 3.870 | 7.870 | 0 | 4 |
| switch2 | host1 | 3.870 | 7.870 | 48 | 43 |
| switch2 | host2 | 3.870 | 7.870 | 86 | 81 |
| switch2 | host3 | 3.870 | 7.870 | 46 | 42 |
| switch2 | lo | 3.870 | 7.870 | 1 | 1 |
| switch2 | mgmt | 3.870 | 7.870 | 39 | 29 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.871 | 32.880 | 318 | 229 |
| switch1 | ether2 | 7.871 | 32.880 | 49 | 35 |
| switch1 | ether3 | 7.871 | 32.880 | 113 | 108 |
| switch1 | ether4 | 7.871 | 32.880 | 23 | 18 |
| switch1 | ether5 | 7.871 | 32.880 | 113 | 108 |
| switch1 | bridge | 7.871 | 32.880 | 9 | 2 |
| switch1 | host1 | 7.871 | 32.880 | 113 | 108 |
| switch1 | host2 | 7.871 | 32.880 | 23 | 18 |
| switch1 | host3 | 7.871 | 32.880 | 113 | 108 |
| switch1 | lo | 7.871 | 32.880 | 1 | 1 |
| switch1 | mgmt | 7.871 | 32.880 | 289 | 210 |
| switch2 | ether1 | 7.870 | 32.873 | 281 | 204 |
| switch2 | ether2 | 7.870 | 32.873 | 43 | 59 |
| switch2 | ether3 | 7.870 | 32.873 | 388 | 388 |
| switch2 | ether4 | 7.870 | 32.873 | 507 | 506 |
| switch2 | ether5 | 7.870 | 32.873 | 387 | 388 |
| switch2 | bridge | 7.870 | 32.873 | 4 | 13 |
| switch2 | host1 | 7.870 | 32.873 | 388 | 388 |
| switch2 | host2 | 7.870 | 32.873 | 507 | 506 |
| switch2 | host3 | 7.870 | 32.873 | 387 | 388 |
| switch2 | mgmt | 7.870 | 32.873 | 281 | 200 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 34 samples, 0 unreachable, longest interval 1.00101 s.
- host2 · 34 samples, 0 unreachable, longest interval 1.00055 s.
- host3 · 34 samples, 0 unreachable, longest interval 1.00045 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.130 | 3.870 | 41 | 41 |
| host1 | eth2 | -0.130 | 3.870 | 42 | 41 |
| host2 | eth1 | -0.130 | 3.871 | 3 | 3 |
| host2 | eth2 | -0.130 | 3.871 | 79 | 80 |
| host3 | eth1 | -0.129 | 3.871 | 41 | 41 |
| host3 | eth2 | -0.129 | 3.871 | 41 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.870 | 7.870 | 44 | 49 |
| host1 | eth2 | 3.870 | 7.870 | 44 | 49 |
| host2 | eth1 | 3.871 | 7.871 | 4 | 9 |
| host2 | eth2 | 3.871 | 7.871 | 83 | 87 |
| host3 | eth1 | 3.871 | 7.871 | 44 | 49 |
| host3 | eth2 | 3.871 | 7.871 | 43 | 47 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.870 | 32.874 | 143 | 124 |
| host1 | eth2 | 7.870 | 32.874 | 387 | 388 |
| host2 | eth1 | 7.871 | 32.874 | 26 | 28 |
| host2 | eth2 | 7.871 | 32.874 | 504 | 505 |
| host3 | eth1 | 7.871 | 32.875 | 122 | 124 |
| host3 | eth2 | 7.871 | 32.875 | 387 | 386 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.644 | test | switch-reboot started in lab small-mlag |
| -1.088 | state | lab state before the test, try 1: pass |
| -1.065 | switch1 log | script,info networka switch-reboot start |
| -1.042 | switch2 log | script,info networka switch-reboot start |
| -1.040 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.132 | state | check before the steps: pass |
| -0.132 | state | Both switches show MLAG connected. pass |
| -0.132 | state | Both switches run with spanning tree off. pass |
| -0.132 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.131 | state | watching MLAG state on switch1, switch2 |
| -0.131 | state | watching host bonds on host1, host2, host3 |
| -0.131 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.131 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.130 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:83:02 |
| -0.130 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:83:02 |
| -0.130 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:83:03 |
| -0.130 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:83:03 |
| -0.129 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:31:83:04 |
| -0.129 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:31:83:04 |
| -0.113 | capture | started at host1:bond0 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.112 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host3:eth1 |
| -0.062 | capture | started at host3:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.009 | quiet window | clean |
| 4.009 | step | Baseline |
| 8.009 | step | Reboot switch1 |
| 8.101 | reboot | dispatching the reboot to switch1 |
| 8.130 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.132 | switch2 log | bridge,warning "bridge" peer link down |
| 8.133 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.134 | switch1 log | bridge,warning "bridge" peer link down |
| 8.134 | reboot | switch1 command returned: accepted |
| 8.318 | host1-to-host3 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.08 to 2.288 s, request absent at destination; lost requests seen at host1:eth1 21 of 21, host1:eth2 0 of 21, host2:eth2 0 of 21, host3:eth1 0 of 21, host3:eth2 0 of 21 |
| 8.870 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.871 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.871 | host1 eth1 | eligible yes → no; between 9.870 and 10.936 s |
| 10.872 | host2 eth1 | eligible yes → no; between 9.871 and 10.937 s |
| 10.872 | host3 eth1 | eligible yes → no; between 9.872 and 10.937 s |
| 13.871 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:31:83:02 → 00:00:00:00:00:00; between 12.870 and 13.926 s |
| 13.872 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:31:83:03 → 00:00:00:00:00:00; between 12.872 and 13.922 s |
| 13.873 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:31:83:04 → 00:00:00:00:00:00; between 12.872 and 13.927 s |
| 14.871 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:d9:46:02; between 13.871 and 14.920 s |
| 14.872 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:d9:46:03; between 13.872 and 14.919 s |
| 14.873 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:d9:46:04; between 13.872 and 14.927 s |
| 14.879 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.179 | recovery | full lab state after reboot of switch1: fail |
| 19.644 | switch1 log | bridge,warning "bridge" peer link down |
| 22.140 | recovery | full lab state after reboot of switch1: fail |
| 23.140 | switch1 log | interface,info host1 link down |
| 23.140 | switch1 log | interface,info host1 link up |
| 23.145 | switch1 log | interface,info host2 link down |
| 23.145 | switch1 log | interface,info host2 link up |
| 23.149 | switch1 log | interface,info host3 link down |
| 23.150 | switch1 log | interface,info host3 link up |
| 23.872 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 23.872 | host1 eth1 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:d9:46:02 → 52:54:00:31:83:02; between 22.871 and 23.926 s |
| 23.873 | host2 eth1 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:d9:46:03 → 52:54:00:31:83:03; between 22.873 and 23.927 s |
| 23.874 | host3 eth1 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:d9:46:04 → 52:54:00:31:83:04; between 22.873 and 23.923 s |
| 23.880 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 28.076 | recovery | full lab state after reboot of switch1: pass |
| 33.077 | state | MLAG-state sampling stopped |
| 33.077 | state | host-bond sampling stopped |
| 33.077 | steps | last step ended |
| 34.542 | state | check after the steps: pass |
| 34.542 | state | Both switches show MLAG connected. pass |
| 34.542 | state | Both switches run with spanning tree off. pass |
| 34.542 | state | Both cables of every host are eligible in its LACP bond. pass |
| 34.542 | streams | measurement ended; captures wait for final replies |
| 35.057 | stopped | captures and streams stopped |
| 35.096 | switch1 log | script,info networka switch-reboot end |
| 35.135 | switch2 log | script,info networka switch-reboot end |
| 35.143 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
