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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 26 at one ping every 100 ms | 2.60008 to 2.80801 s | fail. 1 duplicated ping |
| Reboot switch1 | host2:via-switch1 → host3:bond0 | 4 s | 27 at one ping every 100 ms | 2.60003 to 2.80801 s | fail. 1 duplicated ping |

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

- Uptime before dispatch was 162 s. The switch reported 4 s at +7.16468 s.
- Full lab state was pass at +21.3816 s, against a 60 s limit.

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
- switch1:eth1 · 128 frames (67 from 52:54:00:09:e8:01, 61 from 52:54:00:e7:5d:01), most in 10 s: 67, from 22.3819 s (Reboot switch1), most in 1 s: 31 · pass.
- switch2:eth1 · 128 frames (67 from 52:54:00:09:e8:01, 61 from 52:54:00:e7:5d:01), most in 10 s: 67, from 22.3819 s (Reboot switch1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 31 samples, 2 unreachable, longest interval 5.00767 s.
- switch2 · 35 samples, 0 unreachable, longest interval 1.0002 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.867 s; first unreachable sample: switch1 at 8.866 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 10.920 s, host2-via-switch1-to-host3 at 10.920 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.134 | 3.866 | 264 | 187 |
| switch1 | ether2 | -0.134 | 3.866 | 25 | 24 |
| switch1 | ether3 | -0.134 | 3.866 | 59 | 61 |
| switch1 | ether4 | -0.134 | 3.866 | 60 | 59 |
| switch1 | ether5 | -0.134 | 3.866 | 110 | 109 |
| switch1 | host1 | -0.134 | 3.866 | 59 | 61 |
| switch1 | host2 | -0.134 | 3.866 | 60 | 59 |
| switch1 | host3 | -0.134 | 3.866 | 110 | 109 |
| switch1 | mgmt | -0.134 | 3.866 | 262 | 185 |
| switch2 | ether1 | -0.134 | 3.866 | 183 | 127 |
| switch2 | ether2 | -0.134 | 3.866 | 18 | 19 |
| switch2 | ether3 | -0.134 | 3.866 | 46 | 46 |
| switch2 | ether4 | -0.134 | 3.866 | 84 | 84 |
| switch2 | ether5 | -0.134 | 3.866 | 45 | 45 |
| switch2 | host1 | -0.134 | 3.866 | 46 | 46 |
| switch2 | host2 | -0.134 | 3.866 | 84 | 84 |
| switch2 | host3 | -0.134 | 3.866 | 45 | 45 |
| switch2 | mgmt | -0.134 | 3.866 | 183 | 127 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.866 | 7.866 | 36 | 28 |
| switch1 | ether2 | 3.866 | 7.866 | 10 | 10 |
| switch1 | ether3 | 3.866 | 7.866 | 42 | 42 |
| switch1 | ether4 | 3.866 | 7.866 | 43 | 43 |
| switch1 | ether5 | 3.866 | 7.866 | 81 | 81 |
| switch1 | host1 | 3.866 | 7.866 | 42 | 42 |
| switch1 | host2 | 3.866 | 7.866 | 43 | 43 |
| switch1 | host3 | 3.866 | 7.866 | 81 | 81 |
| switch1 | mgmt | 3.866 | 7.866 | 36 | 28 |
| switch2 | ether1 | 3.866 | 7.866 | 37 | 28 |
| switch2 | ether2 | 3.866 | 7.866 | 10 | 10 |
| switch2 | ether3 | 3.866 | 7.866 | 42 | 42 |
| switch2 | ether4 | 3.866 | 7.866 | 80 | 80 |
| switch2 | ether5 | 3.866 | 7.866 | 42 | 42 |
| switch2 | host1 | 3.866 | 7.866 | 42 | 42 |
| switch2 | host2 | 3.866 | 7.866 | 80 | 80 |
| switch2 | host3 | 3.866 | 7.866 | 42 | 42 |
| switch2 | mgmt | 3.866 | 7.866 | 37 | 28 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.866 | 33.875 | 409 | 305 |
| switch1 | ether2 | 7.866 | 33.875 | 56 | 40 |
| switch1 | ether3 | 7.866 | 33.875 | 132 | 127 |
| switch1 | ether4 | 7.866 | 33.875 | 134 | 129 |
| switch1 | ether5 | 7.866 | 33.875 | 239 | 237 |
| switch1 | bridge | 7.866 | 33.875 | 9 | 2 |
| switch1 | host1 | 7.866 | 33.875 | 131 | 126 |
| switch1 | host2 | 7.866 | 33.875 | 129 | 128 |
| switch1 | host3 | 7.866 | 33.875 | 236 | 236 |
| switch1 | lo | 7.866 | 33.875 | 1 | 1 |
| switch1 | mgmt | 7.866 | 33.875 | 382 | 284 |
| switch2 | ether1 | 7.866 | 33.869 | 368 | 278 |
| switch2 | ether2 | 7.866 | 33.869 | 45 | 63 |
| switch2 | ether3 | 7.866 | 33.869 | 397 | 396 |
| switch2 | ether4 | 7.866 | 33.869 | 645 | 641 |
| switch2 | ether5 | 7.866 | 33.869 | 516 | 503 |
| switch2 | bridge | 7.866 | 33.869 | 4 | 13 |
| switch2 | host1 | 7.866 | 33.869 | 397 | 396 |
| switch2 | host2 | 7.866 | 33.869 | 645 | 641 |
| switch2 | host3 | 7.866 | 33.869 | 516 | 503 |
| switch2 | lo | 7.866 | 33.869 | 1 | 1 |
| switch2 | mgmt | 7.866 | 33.869 | 370 | 278 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 35 samples, 0 unreachable, longest interval 1.00042 s.
- host2 · 35 samples, 0 unreachable, longest interval 1.00019 s.
- host3 · 35 samples, 0 unreachable, longest interval 1.0013 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.134 | 3.866 | 43 | 42 |
| host1 | eth2 | -0.134 | 3.866 | 41 | 42 |
| host2 | eth1 | -0.134 | 3.867 | 41 | 43 |
| host2 | eth2 | -0.134 | 3.867 | 79 | 80 |
| host3 | eth1 | -0.133 | 3.867 | 80 | 81 |
| host3 | eth2 | -0.133 | 3.867 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.866 | 7.867 | 43 | 42 |
| host1 | eth2 | 3.866 | 7.867 | 43 | 42 |
| host2 | eth1 | 3.867 | 7.867 | 44 | 44 |
| host2 | eth2 | 3.867 | 7.867 | 82 | 82 |
| host3 | eth1 | 3.867 | 7.868 | 83 | 83 |
| host3 | eth2 | 3.867 | 7.868 | 43 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.867 | 33.869 | 160 | 143 |
| host1 | eth2 | 7.867 | 33.869 | 396 | 397 |
| host2 | eth1 | 7.867 | 33.870 | 169 | 145 |
| host2 | eth2 | 7.867 | 33.870 | 641 | 645 |
| host3 | eth1 | 7.868 | 33.871 | 268 | 256 |
| host3 | eth2 | 7.868 | 33.871 | 503 | 516 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.509358 to 35.9917 s, switch2 -0.477105 to 36.0345 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.129 | test | switch-reboot started in lab small-strict |
| -0.545 | state | lab state before the test, try 1: pass |
| -0.509 | switch1 log | script,info networka switch-reboot start |
| -0.477 | switch2 log | script,info networka switch-reboot start |
| -0.475 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.135 | state | check before the steps: pass |
| -0.135 | state | Both switches show MLAG connected. pass |
| -0.135 | state | Both switches run with spanning tree off. pass |
| -0.135 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.135 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.135 | state | watching MLAG state on switch1, switch2 |
| -0.135 | state | watching host bonds on host1, host2, host3 |
| -0.134 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.134 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.134 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:09:e8:02 |
| -0.134 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:09:e8:02 |
| -0.134 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:09:e8:03 |
| -0.134 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:09:e8:03 |
| -0.133 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:09:e8:04 |
| -0.133 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:09:e8:04 |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.114 | capture | started at host2:bond0 |
| -0.114 | capture | started at host2:eth1 |
| -0.114 | capture | started at host2:eth2 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host2:via-switch1 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at host3:eth1 |
| -0.063 | capture | started at host3:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.046 | quiet window | clean |
| 4.046 | step | Baseline |
| 8.046 | step | Reboot switch1 |
| 8.125 | reboot | dispatching the reboot to switch1 |
| 8.164 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.164 | switch2 log | bridge,warning "bridge" peer link down |
| 8.166 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.166 | switch1 log | bridge,warning "bridge" peer link down |
| 8.168 | reboot | switch1 command returned: accepted |
| 8.320 | host1-to-host3 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 19 of 26, host1:eth2 7 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 7 of 26; lost replies seen at host1:eth1 0 of 26, host1:eth2 0 of 26, host2:eth1 0 of 26, host2:eth2 0 of 26, host3:eth1 7 of 26, host3:eth2 0 of 26 |
| 8.320 | host2-via-switch1-to-host3 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination; lost requests seen at host1:eth1 0 of 26, host1:eth2 0 of 26, host2:eth1 26 of 26, host2:eth2 0 of 26, host3:eth1 0 of 26, host3:eth2 0 of 26 |
| 8.866 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.867 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.867 | host1 eth1 | eligible yes → no; between 9.867 and 10.932 s |
| 11.868 | host2 eth1 | eligible yes → no; between 10.867 and 11.933 s |
| 11.869 | host3 eth1 | eligible yes → no; between 10.869 and 11.934 s |
| 14.874 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.647 | recovery | full lab state after reboot of switch1: fail |
| 19.388 | switch1 log | bridge,warning "bridge" peer link down |
| 22.288 | switch1 log | interface,info host1 link up |
| 22.297 | switch1 log | interface,info host2 link up |
| 22.297 | switch1 log | interface,info host3 link up |
| 22.868 | host1 eth1 | eligible no → yes; between 21.868 and 22.922 s |
| 22.869 | host2 eth1 | eligible no → yes; between 21.868 and 22.918 s |
| 22.870 | host3 eth1 | eligible no → yes; between 21.870 and 22.985 s |
| 23.104 | recovery | full lab state after reboot of switch1: fail |
| 23.176 | switch1 log | interface,info host1 link down |
| 23.176 | switch1 log | interface,info host1 link up |
| 23.181 | switch1 log | interface,info host2 link down |
| 23.182 | switch1 log | interface,info host2 link up |
| 23.185 | switch1 log | interface,info host3 link down |
| 23.188 | switch1 log | interface,info host3 link up |
| 23.192 | host2-via-switch1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1 |
| 23.868 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.875 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 29.506 | recovery | full lab state after reboot of switch1: pass |
| 34.507 | state | MLAG-state sampling stopped |
| 34.507 | state | host-bond sampling stopped |
| 34.508 | steps | last step ended |
| 35.440 | state | check after the steps: pass |
| 35.440 | state | Both switches show MLAG connected. pass |
| 35.440 | state | Both switches run with spanning tree off. pass |
| 35.440 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 35.440 | state | Both cables of every host are eligible in its LACP bond. pass |
| 35.440 | streams | measurement ended; captures wait for final replies |
| 35.957 | stopped | captures and streams stopped |
| 35.992 | switch1 log | script,info networka switch-reboot end |
| 36.034 | switch2 log | script,info networka switch-reboot end |
| 36.043 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
