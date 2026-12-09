# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Not valid: host1-to-host2 sent a ping at least every 450 ms.
- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 37 at one ping every 100 ms | at least 3.68492 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 60 at one ping every 100 ms | 6.01437 to 6.21853 s | fail |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 60 at one ping every 100 ms | 6.00802 to 6.216 s | fail |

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

- Uptime before dispatch was 170 s. The switch reported 5 s at +8.38067 s.
- Full lab state was pass at +22.6862 s, against a 60 s limit.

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

- switch1 · 31 samples, 2 unreachable, longest interval 5.00805 s.
- switch2 · 36 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.866 s; first unreachable sample: switch1 at 8.866 s; traffic back: host1-to-host2 at 12.101 s, host2-to-host3 at 14.334 s, host1-to-host3 at 14.327 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.135 | 3.865 | 77 | 61 |
| switch1 | ether2 | -0.135 | 3.865 | 12 | 13 |
| switch1 | ether3 | -0.135 | 3.865 | 43 | 43 |
| switch1 | ether4 | -0.135 | 3.865 | 5 | 5 |
| switch1 | ether5 | -0.135 | 3.865 | 43 | 43 |
| switch1 | host1 | -0.135 | 3.865 | 43 | 43 |
| switch1 | host2 | -0.135 | 3.865 | 5 | 5 |
| switch1 | host3 | -0.135 | 3.865 | 43 | 43 |
| switch1 | mgmt | -0.135 | 3.865 | 76 | 60 |
| switch2 | ether1 | -0.135 | 3.865 | 247 | 181 |
| switch2 | ether2 | -0.135 | 3.865 | 31 | 31 |
| switch2 | ether3 | -0.135 | 3.865 | 85 | 85 |
| switch2 | ether4 | -0.135 | 3.865 | 156 | 157 |
| switch2 | ether5 | -0.135 | 3.865 | 85 | 84 |
| switch2 | host1 | -0.135 | 3.865 | 85 | 85 |
| switch2 | host2 | -0.135 | 3.865 | 156 | 157 |
| switch2 | host3 | -0.135 | 3.865 | 85 | 84 |
| switch2 | mgmt | -0.135 | 3.865 | 246 | 180 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.865 | 7.865 | 36 | 29 |
| switch1 | ether2 | 3.865 | 7.865 | 14 | 13 |
| switch1 | ether3 | 3.865 | 7.865 | 48 | 44 |
| switch1 | ether4 | 3.865 | 7.865 | 10 | 4 |
| switch1 | ether5 | 3.865 | 7.865 | 49 | 43 |
| switch1 | bridge | 3.865 | 7.865 | 0 | 3 |
| switch1 | host1 | 3.865 | 7.865 | 48 | 44 |
| switch1 | host2 | 3.865 | 7.865 | 10 | 4 |
| switch1 | host3 | 3.865 | 7.865 | 49 | 43 |
| switch1 | lo | 3.865 | 7.865 | 1 | 1 |
| switch1 | mgmt | 3.865 | 7.865 | 38 | 31 |
| switch2 | ether1 | 3.865 | 7.866 | 38 | 27 |
| switch2 | ether2 | 3.865 | 7.866 | 13 | 14 |
| switch2 | ether3 | 3.865 | 7.866 | 48 | 43 |
| switch2 | ether4 | 3.865 | 7.866 | 87 | 82 |
| switch2 | ether5 | 3.865 | 7.866 | 48 | 43 |
| switch2 | bridge | 3.865 | 7.866 | 0 | 3 |
| switch2 | host1 | 3.865 | 7.866 | 48 | 43 |
| switch2 | host2 | 3.865 | 7.866 | 87 | 82 |
| switch2 | host3 | 3.865 | 7.866 | 48 | 43 |
| switch2 | lo | 3.865 | 7.866 | 1 | 1 |
| switch2 | mgmt | 3.865 | 7.866 | 40 | 29 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.865 | 34.928 | 414 | 307 |
| switch1 | ether2 | 7.865 | 34.928 | 53 | 39 |
| switch1 | ether3 | 7.865 | 34.928 | 121 | 119 |
| switch1 | ether4 | 7.865 | 34.928 | 25 | 19 |
| switch1 | ether5 | 7.865 | 34.928 | 123 | 119 |
| switch1 | bridge | 7.865 | 34.928 | 9 | 2 |
| switch1 | host1 | 7.865 | 34.928 | 120 | 118 |
| switch1 | host2 | 7.865 | 34.928 | 20 | 18 |
| switch1 | host3 | 7.865 | 34.928 | 122 | 118 |
| switch1 | lo | 7.865 | 34.928 | 1 | 1 |
| switch1 | mgmt | 7.865 | 34.928 | 384 | 283 |
| switch2 | ether1 | 7.866 | 34.868 | 389 | 295 |
| switch2 | ether2 | 7.866 | 34.868 | 56 | 62 |
| switch2 | ether3 | 7.866 | 34.868 | 310 | 319 |
| switch2 | ether4 | 7.866 | 34.868 | 432 | 427 |
| switch2 | ether5 | 7.866 | 34.868 | 327 | 320 |
| switch2 | bridge | 7.866 | 34.868 | 4 | 13 |
| switch2 | host1 | 7.866 | 34.868 | 310 | 319 |
| switch2 | host2 | 7.866 | 34.868 | 432 | 427 |
| switch2 | host3 | 7.866 | 34.868 | 327 | 320 |
| switch2 | mgmt | 7.866 | 34.868 | 389 | 292 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 36 samples, 0 unreachable, longest interval 1.00146 s.
- host2 · 36 samples, 0 unreachable, longest interval 1.00101 s.
- host3 · 36 samples, 0 unreachable, longest interval 1.00107 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.135 | 3.866 | 42 | 42 |
| host1 | eth2 | -0.135 | 3.866 | 42 | 42 |
| host2 | eth1 | -0.134 | 3.866 | 4 | 4 |
| host2 | eth2 | -0.134 | 3.866 | 80 | 79 |
| host3 | eth1 | -0.134 | 3.867 | 42 | 42 |
| host3 | eth2 | -0.134 | 3.867 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.866 | 7.867 | 45 | 49 |
| host1 | eth2 | 3.866 | 7.867 | 43 | 48 |
| host2 | eth1 | 3.866 | 7.867 | 4 | 9 |
| host2 | eth2 | 3.866 | 7.867 | 82 | 87 |
| host3 | eth1 | 3.867 | 7.867 | 44 | 49 |
| host3 | eth2 | 3.867 | 7.867 | 43 | 48 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.867 | 34.870 | 181 | 137 |
| host1 | eth2 | 7.867 | 34.870 | 319 | 310 |
| host2 | eth1 | 7.867 | 34.871 | 53 | 31 |
| host2 | eth2 | 7.867 | 34.871 | 427 | 433 |
| host3 | eth1 | 7.867 | 34.871 | 139 | 141 |
| host3 | eth2 | 7.867 | 34.871 | 320 | 328 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.186 | test | switch-reboot started in lab small-strict |
| -1.581 | state | lab state before the test, try 1: pass |
| -1.553 | switch1 log | script,info networka switch-reboot start |
| -1.510 | switch2 log | script,info networka switch-reboot start |
| -1.506 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.136 | state | check before the steps: pass |
| -0.136 | state | Both switches show MLAG connected. pass |
| -0.136 | state | Both switches run with spanning tree off. pass |
| -0.136 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.136 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.136 | state | watching MLAG state on switch1, switch2 |
| -0.136 | state | watching host bonds on host1, host2, host3 |
| -0.135 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.135 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.135 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:72:02 |
| -0.135 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:72:02 |
| -0.134 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:72:03 |
| -0.134 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:72:03 |
| -0.134 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:72:04 |
| -0.134 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:7c:72:04 |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at host3:eth1 |
| -0.064 | capture | started at host3:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.044 | quiet window | clean |
| 4.044 | step | Baseline |
| 8.045 | step | Reboot switch1 |
| 8.138 | reboot | dispatching the reboot to switch1 |
| 8.177 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.178 | switch2 log | bridge,warning "bridge" peer link down |
| 8.179 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.180 | switch1 log | bridge,warning "bridge" peer link down |
| 8.181 | reboot | switch1 command returned: accepted |
| 8.317 | switch2 log | interface,info host2 link down |
| 8.319 | host1-to-host3 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.008 to 6.216 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 22 of 60, host1:eth2 6 of 60, host2:eth2 6 of 60, host3:eth1 0 of 60, host3:eth2 6 of 60; lost replies seen at host1:eth1 0 of 60, host1:eth2 0 of 60, host2:eth2 0 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60 |
| 8.319 | host2-to-host3 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.014 to 6.219 s, request absent at destination; lost requests seen at host1:eth1 0 of 60, host1:eth2 0 of 60, host2:eth2 2 of 60, host3:eth1 0 of 60, host3:eth2 0 of 60 |
| 8.327 | switch2 log | interface,info host3 link down |
| 8.416 | host1-to-host2 | 37 pings lost at one ping every 100 ms, traffic stopped for 3.685 to 6.975 s, request absent at destination; lost requests seen at host1:eth1 20 of 37, host1:eth2 1 of 37, host2:eth2 0 of 37, host3:eth1 0 of 37, host3:eth2 0 of 37 |
| 8.647 | switch2 log | interface,info host2 link up |
| 8.657 | switch2 log | interface,info host3 link up |
| 8.866 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.866 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.867 | host1 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:7c:72:02 → 52:54:00:ef:f6:02; between 7.866 and 8.917 s |
| 8.867 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:7c:72:03 → 52:54:00:ef:f6:03; between 7.866 and 8.932 s |
| 8.868 | host3 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:7c:72:04 → 52:54:00:ef:f6:04; between 7.867 and 8.915 s |
| 10.868 | host1 eth1 | eligible yes → no; between 9.868 and 10.918 s |
| 11.869 | host2 eth1 | eligible yes → no; between 10.868 and 11.923 s |
| 11.869 | host3 eth1 | eligible yes → no; between 10.868 and 11.933 s |
| 13.869 | host1 eth1 | partner system 52:54:00:7c:72:02 → 00:00:00:00:00:00; between 12.868 and 13.934 s |
| 13.869 | host1 eth2 | eligible no → yes; between 12.868 and 13.934 s |
| 14.869 | host2 eth1 | partner system 52:54:00:7c:72:03 → 00:00:00:00:00:00; between 13.868 and 14.934 s |
| 14.869 | host2 eth2 | eligible no → yes; between 13.868 and 14.934 s |
| 14.869 | host3 eth1 | partner system 52:54:00:7c:72:04 → 00:00:00:00:00:00; between 13.868 and 14.924 s |
| 14.869 | host3 eth2 | eligible no → yes; between 13.868 and 14.924 s |
| 14.874 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.869 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:7c:72:02; between 14.868 and 15.920 s |
| 15.869 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:7c:72:03; between 14.868 and 15.923 s |
| 15.869 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:7c:72:04; between 14.869 and 15.924 s |
| 17.999 | recovery | full lab state after reboot of switch1: fail |
| 20.782 | switch1 log | bridge,warning "bridge" peer link down |
| 23.404 | switch1 log | interface,info host1 link up |
| 23.404 | switch1 log | interface,info host2 link up |
| 23.524 | switch1 log | interface,info host3 link up |
| 23.867 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.869 | host1 eth1 | eligible no → yes; between 22.869 and 23.954 s |
| 23.869 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:ef:f6:02 → 52:54:00:7c:72:02; between 22.869 and 23.954 s |
| 23.870 | host2 eth1 | eligible no → yes; between 22.869 and 23.934 s |
| 23.870 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:ef:f6:03 → 52:54:00:7c:72:03; between 22.869 and 23.934 s |
| 23.870 | host3 eth1 | eligible no → yes; between 22.869 and 23.934 s |
| 23.870 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:ef:f6:04 → 52:54:00:7c:72:04; between 22.869 and 23.934 s |
| 23.927 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.420 | recovery | full lab state after reboot of switch1: fail |
| 30.825 | recovery | full lab state after reboot of switch1: pass |
| 35.825 | state | MLAG-state sampling stopped |
| 35.825 | state | host-bond sampling stopped |
| 35.826 | steps | last step ended |
| 37.836 | state | check after the steps: pass |
| 37.836 | state | Both switches show MLAG connected. pass |
| 37.836 | state | Both switches run with spanning tree off. pass |
| 37.836 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 37.836 | state | Both cables of every host are eligible in its LACP bond. pass |
| 37.836 | streams | measurement ended; captures wait for final replies |
| 38.348 | stopped | captures and streams stopped |
| 38.387 | switch1 log | script,info networka switch-reboot end |
| 38.428 | switch2 log | script,info networka switch-reboot end |
| 38.434 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
