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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 78 at one ping every 100 ms | 5.92802 to 6.13602 s | fail |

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

- Uptime before dispatch was 168 s. The switch reported 5 s at +8.13105 s.
- Full lab state was pass at +16.3143 s, against a 60 s limit.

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

- switch1 · 26 samples, 2 unreachable, longest interval 5.00778 s.
- switch2 · 30 samples, 0 unreachable, longest interval 1.00015 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: none; first unreachable sample: switch1 at 8.874 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 23.091 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.127 | 3.874 | 88 | 72 |
| switch1 | ether2 | -0.127 | 3.874 | 12 | 12 |
| switch1 | ether3 | -0.127 | 3.874 | 42 | 43 |
| switch1 | ether4 | -0.127 | 3.874 | 5 | 5 |
| switch1 | ether5 | -0.127 | 3.874 | 44 | 43 |
| switch1 | host1 | -0.127 | 3.874 | 42 | 43 |
| switch1 | host2 | -0.127 | 3.874 | 5 | 5 |
| switch1 | host3 | -0.127 | 3.874 | 44 | 43 |
| switch1 | mgmt | -0.127 | 3.874 | 87 | 71 |
| switch2 | ether1 | -0.126 | 3.874 | 299 | 229 |
| switch2 | ether2 | -0.126 | 3.874 | 32 | 32 |
| switch2 | ether3 | -0.126 | 3.874 | 82 | 83 |
| switch2 | ether4 | -0.126 | 3.874 | 155 | 155 |
| switch2 | ether5 | -0.126 | 3.874 | 84 | 84 |
| switch2 | host1 | -0.126 | 3.874 | 82 | 83 |
| switch2 | host2 | -0.126 | 3.874 | 155 | 155 |
| switch2 | host3 | -0.126 | 3.874 | 84 | 84 |
| switch2 | mgmt | -0.126 | 3.874 | 297 | 227 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.874 | 7.874 | 38 | 28 |
| switch1 | ether2 | 3.874 | 7.874 | 9 | 8 |
| switch1 | ether3 | 3.874 | 7.874 | 43 | 42 |
| switch1 | ether4 | 3.874 | 7.874 | 4 | 4 |
| switch1 | ether5 | 3.874 | 7.874 | 41 | 43 |
| switch1 | host1 | 3.874 | 7.874 | 43 | 42 |
| switch1 | host2 | 3.874 | 7.874 | 4 | 4 |
| switch1 | host3 | 3.874 | 7.874 | 41 | 43 |
| switch1 | mgmt | 3.874 | 7.874 | 38 | 28 |
| switch2 | ether1 | 3.874 | 7.874 | 36 | 26 |
| switch2 | ether2 | 3.874 | 7.874 | 8 | 9 |
| switch2 | ether3 | 3.874 | 7.874 | 42 | 42 |
| switch2 | ether4 | 3.874 | 7.874 | 80 | 81 |
| switch2 | ether5 | 3.874 | 7.874 | 42 | 43 |
| switch2 | host1 | 3.874 | 7.874 | 42 | 42 |
| switch2 | host2 | 3.874 | 7.874 | 80 | 81 |
| switch2 | host3 | 3.874 | 7.874 | 42 | 43 |
| switch2 | mgmt | 3.874 | 7.874 | 36 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.874 | 29.141 | 343 | 254 |
| switch1 | ether2 | 7.874 | 29.141 | 31 | 32 |
| switch1 | ether3 | 7.874 | 29.141 | 70 | 128 |
| switch1 | ether4 | 7.874 | 29.141 | 18 | 15 |
| switch1 | ether5 | 7.874 | 29.141 | 70 | 69 |
| switch1 | bridge | 7.874 | 29.141 | 8 | 0 |
| switch1 | host1 | 7.874 | 29.141 | 70 | 128 |
| switch1 | host2 | 7.874 | 29.141 | 18 | 15 |
| switch1 | host3 | 7.874 | 29.141 | 70 | 69 |
| switch1 | mgmt | 7.874 | 29.141 | 313 | 233 |
| switch2 | ether1 | 7.874 | 28.877 | 318 | 241 |
| switch2 | ether2 | 7.874 | 28.877 | 62 | 54 |
| switch2 | ether3 | 7.874 | 28.877 | 292 | 289 |
| switch2 | ether4 | 7.874 | 28.877 | 428 | 426 |
| switch2 | ether5 | 7.874 | 28.877 | 291 | 287 |
| switch2 | bridge | 7.874 | 28.877 | 2 | 6 |
| switch2 | host1 | 7.874 | 28.877 | 292 | 289 |
| switch2 | host2 | 7.874 | 28.877 | 428 | 426 |
| switch2 | host3 | 7.874 | 28.877 | 291 | 287 |
| switch2 | mgmt | 7.874 | 28.877 | 319 | 240 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 30 samples, 0 unreachable, longest interval 1.00156 s.
- host2 · 30 samples, 0 unreachable, longest interval 1.00082 s.
- host3 · 30 samples, 0 unreachable, longest interval 1.00046 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.126 | 3.875 | 42 | 41 |
| host1 | eth2 | -0.126 | 3.875 | 42 | 41 |
| host2 | eth1 | -0.125 | 3.875 | 3 | 4 |
| host2 | eth2 | -0.125 | 3.875 | 79 | 80 |
| host3 | eth1 | -0.124 | 3.876 | 41 | 42 |
| host3 | eth2 | -0.124 | 3.876 | 41 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.875 | 7.875 | 43 | 44 |
| host1 | eth2 | 3.875 | 7.875 | 43 | 43 |
| host2 | eth1 | 3.875 | 7.876 | 4 | 4 |
| host2 | eth2 | 3.875 | 7.876 | 83 | 82 |
| host3 | eth1 | 3.876 | 7.877 | 44 | 42 |
| host3 | eth2 | 3.876 | 7.877 | 44 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.875 | 28.879 | 161 | 84 |
| host1 | eth2 | 7.875 | 28.879 | 289 | 292 |
| host2 | eth1 | 7.876 | 28.878 | 21 | 25 |
| host2 | eth2 | 7.876 | 28.878 | 426 | 429 |
| host3 | eth1 | 7.877 | 28.879 | 82 | 84 |
| host3 | eth2 | 7.877 | 28.879 | 287 | 292 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.460 | test | switch-reboot started in lab small-mlag-rstp |
| -1.729 | state | lab state before the test, try 1: pass |
| -1.695 | switch1 log | script,info networka switch-reboot start |
| -1.654 | switch2 log | script,info networka switch-reboot start |
| -1.654 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Both switches show MLAG connected. pass |
| -0.127 | state | Both switches run RSTP. pass |
| -0.127 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.127 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.127 | state | watching MLAG state on switch1, switch2 |
| -0.127 | state | watching host bonds on host1, host2, host3 |
| -0.127 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.126 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.126 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f1:84:02 |
| -0.126 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f1:84:02 |
| -0.125 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f1:84:03 |
| -0.125 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f1:84:03 |
| -0.124 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f1:84:04 |
| -0.124 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f1:84:04 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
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
| 3.991 | quiet window | clean |
| 3.991 | step | Baseline |
| 7.991 | step | Reboot switch1 |
| 8.076 | reboot | dispatching the reboot to switch1 |
| 8.109 | reboot | switch1 command returned: accepted |
| 8.323 | host1-to-host3 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.184 s, request absent at destination; lost requests seen at host1:eth1 20 of 20, host1:eth2 0 of 20, host2:eth2 0 of 20, host3:eth1 0 of 20, host3:eth2 0 of 20 |
| 8.874 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.877 | host2 eth1 | eligible yes → no; between 9.876 and 10.942 s |
| 10.877 | host1 eth1 | eligible yes → no; between 9.877 and 10.942 s |
| 10.877 | host3 eth1 | eligible yes → no; between 9.877 and 10.923 s |
| 13.877 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:f1:84:03 → 00:00:00:00:00:00; between 12.876 and 13.932 s |
| 13.877 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:f1:84:02 → 00:00:00:00:00:00; between 12.877 and 13.943 s |
| 13.878 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:f1:84:04 → 00:00:00:00:00:00; between 12.877 and 13.942 s |
| 14.513 | switch2 log | bridge,warning "bridge" peer disconnected |
| 14.513 | switch2 log | bridge,warning "bridge" peer link down |
| 14.514 | switch2 log | bridge,stp ether2:0  becomes Designated |
| 14.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_PROPOSE |
| 14.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 14.517 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 14.517 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.875 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 14.877 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:91:a1:03; between 13.877 and 14.942 s |
| 14.877 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:f1:84:03 → 52:54:00:91:a1:03; between 13.877 and 14.942 s |
| 14.877 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:91:a1:02; between 13.877 and 14.924 s |
| 14.877 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:f1:84:02 → 52:54:00:91:a1:02; between 13.877 and 14.924 s |
| 14.878 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:91:a1:04; between 13.877 and 14.923 s |
| 14.878 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:f1:84:04 → 52:54:00:91:a1:04; between 13.877 and 14.923 s |
| 14.882 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.989 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.163 | host1-to-host3 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination; lost requests seen at host1:eth1 58 of 58, host1:eth2 0 of 58, host2:eth2 0 of 58, host3:eth1 0 of 58, host3:eth2 0 of 58 |
| 17.405 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.761 | recovery | full lab state after reboot of switch1: fail |
| 23.878 | host2 eth1 | eligible no → yes; between 22.877 and 23.948 s |
| 23.878 | host1 eth1 | eligible no → yes; between 22.878 and 23.927 s |
| 23.878 | host3 eth1 | eligible no → yes; between 22.878 and 23.928 s |
| 24.390 | recovery | full lab state after reboot of switch1: pass |
| 29.391 | state | MLAG-state sampling stopped |
| 29.391 | state | host-bond sampling stopped |
| 29.391 | steps | last step ended |
| 31.516 | state | check after the steps: pass |
| 31.516 | state | Both switches show MLAG connected. pass |
| 31.516 | state | Both switches run RSTP. pass |
| 31.516 | state | Both MLAG peers are the RSTP root bridge. pass |
| 31.516 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 31.516 | state | Both cables of every host are eligible in its LACP bond. pass |
| 31.516 | streams | measurement ended; captures wait for final replies |
| 32.028 | stopped | captures and streams stopped |
| 32.067 | switch1 log | script,info networka switch-reboot end |
| 32.109 | switch2 log | script,info networka switch-reboot end |
| 32.114 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
