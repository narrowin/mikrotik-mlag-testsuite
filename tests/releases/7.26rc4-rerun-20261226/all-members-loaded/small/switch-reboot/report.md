# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring two host streams through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 69 at one ping every 100 ms | 4.57604 to 4.78401 s | fail |
| Reboot switch1 | host2:via-switch1 → host3:bond0 | 4 s | 69 at one ping every 100 ms | 4.57602 to 4.784 s | fail |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 37 s. The switch reported 5 s at +8.38356 s.
- Full lab state was pass at +21.2844 s, against a 60 s limit.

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
- host2-via-switch1-to-host3 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 replies at host2:eth1 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 136 frames (71 from 52:54:00:24:49:01, 65 from 52:54:00:ed:a6:01), most in 10 s: 72, from 23.0559 s (Reboot switch1), most in 1 s: 36 · pass.
- switch2:eth1 · 136 frames (71 from 52:54:00:24:49:01, 65 from 52:54:00:ed:a6:01), most in 10 s: 72, from 23.0559 s (Reboot switch1), most in 1 s: 36 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 30 samples, 2 unreachable, longest interval 5.00844 s.
- switch2 · 35 samples, 0 unreachable, longest interval 1.00125 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.863 s; first unreachable sample: switch1 at 8.862 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 23.296 s, host2-via-switch1-to-host3 at 23.296 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.139 | 3.861 | 60 | 50 |
| switch1 | ether2 | -0.139 | 3.861 | 8 | 9 |
| switch1 | ether3 | -0.139 | 3.861 | 35 | 36 |
| switch1 | ether4 | -0.139 | 3.861 | 35 | 36 |
| switch1 | ether5 | -0.139 | 3.861 | 67 | 68 |
| switch1 | host1 | -0.139 | 3.861 | 35 | 36 |
| switch1 | host2 | -0.139 | 3.861 | 35 | 36 |
| switch1 | host3 | -0.139 | 3.861 | 67 | 68 |
| switch1 | mgmt | -0.139 | 3.861 | 60 | 50 |
| switch2 | ether1 | -0.139 | 3.862 | 137 | 86 |
| switch2 | ether2 | -0.139 | 3.862 | 9 | 8 |
| switch2 | ether3 | -0.139 | 3.862 | 35 | 34 |
| switch2 | ether4 | -0.139 | 3.862 | 63 | 65 |
| switch2 | ether5 | -0.139 | 3.862 | 34 | 34 |
| switch2 | host1 | -0.139 | 3.862 | 35 | 34 |
| switch2 | host2 | -0.139 | 3.862 | 63 | 65 |
| switch2 | host3 | -0.139 | 3.862 | 34 | 34 |
| switch2 | mgmt | -0.139 | 3.862 | 137 | 86 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.861 | 7.862 | 36 | 26 |
| switch1 | ether2 | 3.861 | 7.862 | 19 | 18 |
| switch1 | ether3 | 3.861 | 7.862 | 49 | 44 |
| switch1 | ether4 | 3.861 | 7.862 | 49 | 44 |
| switch1 | ether5 | 3.861 | 7.862 | 89 | 84 |
| switch1 | bridge | 3.861 | 7.862 | 0 | 6 |
| switch1 | host1 | 3.861 | 7.862 | 49 | 44 |
| switch1 | host2 | 3.861 | 7.862 | 49 | 44 |
| switch1 | host3 | 3.861 | 7.862 | 89 | 84 |
| switch1 | lo | 3.861 | 7.862 | 1 | 1 |
| switch1 | mgmt | 3.861 | 7.862 | 38 | 28 |
| switch2 | ether1 | 3.862 | 7.862 | 35 | 24 |
| switch2 | ether2 | 3.862 | 7.862 | 18 | 18 |
| switch2 | ether3 | 3.862 | 7.862 | 47 | 42 |
| switch2 | ether4 | 3.862 | 7.862 | 86 | 81 |
| switch2 | ether5 | 3.862 | 7.862 | 48 | 43 |
| switch2 | bridge | 3.862 | 7.862 | 0 | 6 |
| switch2 | host1 | 3.862 | 7.862 | 47 | 42 |
| switch2 | host2 | 3.862 | 7.862 | 86 | 81 |
| switch2 | host3 | 3.862 | 7.862 | 48 | 43 |
| switch2 | lo | 3.862 | 7.862 | 1 | 1 |
| switch2 | mgmt | 3.862 | 7.862 | 37 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.862 | 33.953 | 312 | 229 |
| switch1 | ether2 | 7.862 | 33.953 | 55 | 38 |
| switch1 | ether3 | 7.862 | 33.953 | 115 | 156 |
| switch1 | ether4 | 7.862 | 33.953 | 115 | 156 |
| switch1 | ether5 | 7.862 | 33.953 | 208 | 206 |
| switch1 | bridge | 7.862 | 33.953 | 8 | 2 |
| switch1 | host1 | 7.862 | 33.953 | 115 | 156 |
| switch1 | host2 | 7.862 | 33.953 | 115 | 156 |
| switch1 | host3 | 7.862 | 33.953 | 208 | 206 |
| switch1 | lo | 7.862 | 33.953 | 1 | 1 |
| switch1 | mgmt | 7.862 | 33.953 | 284 | 210 |
| switch2 | ether1 | 7.862 | 33.866 | 289 | 219 |
| switch2 | ether2 | 7.862 | 33.866 | 46 | 67 |
| switch2 | ether3 | 7.862 | 33.866 | 352 | 353 |
| switch2 | ether4 | 7.862 | 33.866 | 604 | 604 |
| switch2 | ether5 | 7.862 | 33.866 | 430 | 428 |
| switch2 | bridge | 7.862 | 33.866 | 4 | 15 |
| switch2 | host1 | 7.862 | 33.866 | 352 | 353 |
| switch2 | host2 | 7.862 | 33.866 | 604 | 604 |
| switch2 | host3 | 7.862 | 33.866 | 430 | 428 |
| switch2 | mgmt | 7.862 | 33.866 | 289 | 217 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 35 samples, 0 unreachable, longest interval 1.00204 s.
- host2 · 35 samples, 0 unreachable, longest interval 1.00067 s.
- host3 · 35 samples, 0 unreachable, longest interval 1.00099 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.138 | 3.862 | 42 | 42 |
| host1 | eth2 | -0.138 | 3.862 | 42 | 48 |
| host2 | eth1 | -0.138 | 3.863 | 42 | 42 |
| host2 | eth2 | -0.138 | 3.863 | 81 | 84 |
| host3 | eth1 | -0.137 | 3.864 | 80 | 80 |
| host3 | eth2 | -0.137 | 3.864 | 42 | 47 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.862 | 7.863 | 44 | 49 |
| host1 | eth2 | 3.862 | 7.863 | 43 | 42 |
| host2 | eth1 | 3.863 | 7.863 | 44 | 49 |
| host2 | eth2 | 3.863 | 7.863 | 83 | 83 |
| host3 | eth1 | 3.864 | 7.864 | 84 | 89 |
| host3 | eth2 | 3.864 | 7.864 | 44 | 44 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.863 | 33.868 | 199 | 134 |
| host1 | eth2 | 7.863 | 33.868 | 353 | 358 |
| host2 | eth1 | 7.863 | 33.867 | 199 | 134 |
| host2 | eth2 | 7.863 | 33.867 | 604 | 608 |
| host3 | eth1 | 7.864 | 33.868 | 238 | 240 |
| host3 | eth2 | 7.864 | 33.868 | 428 | 434 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.439049 to 35.9049 s, switch2 -0.397999 to 35.9367 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.032 | test | switch-reboot started in lab small-mlag |
| -0.464 | state | lab state before the test, try 1: pass |
| -0.439 | switch1 log | script,info networka switch-reboot start |
| -0.398 | switch2 log | script,info networka switch-reboot start |
| -0.393 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | Both switches show MLAG connected. pass |
| -0.140 | state | Both switches run with spanning tree off. pass |
| -0.140 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch1, switch2 |
| -0.140 | state | watching host bonds on host1, host2, host3 |
| -0.139 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.138 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:02 |
| -0.138 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:02 |
| -0.138 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:03 |
| -0.138 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:03 |
| -0.137 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:04 |
| -0.137 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:04 |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.115 | capture | started at host2:bond0 |
| -0.115 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.064 | capture | started at host2:via-switch1 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at host3:eth1 |
| -0.064 | capture | started at host3:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.138 | quiet window | clean |
| 4.138 | step | Baseline |
| 8.138 | step | Reboot switch1 |
| 8.223 | reboot | dispatching the reboot to switch1 |
| 8.263 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.263 | switch2 log | bridge,warning "bridge" peer link down |
| 8.265 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.265 | switch1 log | bridge,warning "bridge" peer link down |
| 8.266 | reboot | switch1 command returned: accepted |
| 8.424 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.601 s, request absent at destination; lost requests seen at host1:eth1 24 of 24, host1:eth2 0 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24 |
| 8.424 | host2-via-switch1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.393 to 2.601 s, request absent at destination; lost requests seen at host1:eth1 0 of 24, host1:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24 |
| 8.862 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.863 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.864 | host2 eth1 | eligible yes → no; between 9.864 and 10.929 s |
| 10.865 | host3 eth1 | eligible yes → no; between 9.864 and 10.930 s |
| 10.865 | host1 eth1 | eligible yes → no; between 9.865 and 10.920 s |
| 14.865 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:24:49:03 → 00:00:00:00:00:00; between 13.864 and 14.919 s |
| 14.865 | host3 eth1 | aggregator 2 → 1, partner system 52:54:00:24:49:04 → 00:00:00:00:00:00; between 13.865 and 14.911 s |
| 14.866 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:24:49:02 → 00:00:00:00:00:00; between 13.865 and 14.931 s |
| 14.870 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.865 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:24:49:03; between 15.864 and 16.930 s |
| 16.866 | host3 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:24:49:04; between 15.865 and 16.930 s |
| 16.866 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:24:49:02; between 15.866 and 16.960 s |
| 17.562 | recovery | full lab state after reboot of switch1: fail |
| 18.720 | host1-to-host3 | 45 pings lost at one ping every 100 ms, traffic stopped for 4.576 to 4.784 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 45 of 45, host1:eth2 0 of 45, host2:eth1 0 of 45, host2:eth2 0 of 45, host3:eth1 0 of 45, host3:eth2 1 of 45; lost replies seen at host1:eth1 0 of 45, host1:eth2 0 of 45, host2:eth1 0 of 45, host2:eth2 0 of 45, host3:eth1 1 of 45, host3:eth2 0 of 45 |
| 18.720 | host2-via-switch1-to-host3 | 45 pings lost at one ping every 100 ms, traffic stopped for 4.576 to 4.784 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 45, host1:eth2 0 of 45, host2:eth1 45 of 45, host2:eth2 0 of 45, host3:eth1 0 of 45, host3:eth2 1 of 45; lost replies seen at host1:eth1 0 of 45, host1:eth2 0 of 45, host2:eth1 0 of 45, host2:eth2 0 of 45, host3:eth1 1 of 45, host3:eth2 0 of 45 |
| 21.048 | switch1 log | bridge,warning "bridge" peer link down |
| 23.277 | switch1 log | interface,info host1 link down |
| 23.277 | switch1 log | interface,info host1 link up |
| 23.282 | switch1 log | interface,info host2 link down |
| 23.282 | switch1 log | interface,info host2 link up |
| 23.287 | switch1 log | interface,info host3 link down |
| 23.290 | switch1 log | interface,info host3 link up |
| 23.517 | recovery | full lab state after reboot of switch1: fail |
| 23.865 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.866 | host2 eth1 | eligible no → yes; between 22.865 and 23.930 s |
| 23.866 | host3 eth1 | eligible no → yes; between 22.866 and 23.915 s |
| 23.867 | host1 eth1 | eligible no → yes; between 22.867 and 23.932 s |
| 23.952 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.507 | recovery | full lab state after reboot of switch1: pass |
| 34.508 | state | MLAG-state sampling stopped |
| 34.508 | state | host-bond sampling stopped |
| 34.509 | steps | last step ended |
| 35.352 | state | check after the steps: pass |
| 35.352 | state | Both switches show MLAG connected. pass |
| 35.352 | state | Both switches run with spanning tree off. pass |
| 35.352 | state | Both cables of every host are eligible in its LACP bond. pass |
| 35.352 | streams | measurement ended; captures wait for final replies |
| 35.868 | stopped | captures and streams stopped |
| 35.905 | switch1 log | script,info networka switch-reboot end |
| 35.937 | switch2 log | script,info networka switch-reboot end |
| 35.940 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
