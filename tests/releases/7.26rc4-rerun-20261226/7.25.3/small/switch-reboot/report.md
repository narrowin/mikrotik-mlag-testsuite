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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 24 at one ping every 100 ms | 2.39201 to 2.60001 s | pass |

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

- Uptime before dispatch was 28 s. The switch reported 4 s at +7.31308 s.
- Full lab state was pass at +14.2151 s, against a 60 s limit.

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
- switch1:eth1 · 137 frames (76 from 52:54:00:60:32:01, 61 from 52:54:00:a5:0e:01), most in 10 s: 70, from 14.2348 s (Reboot switch1), most in 1 s: 34 · pass.
- switch2:eth1 · 137 frames (76 from 52:54:00:60:32:01, 61 from 52:54:00:a5:0e:01), most in 10 s: 70, from 14.2348 s (Reboot switch1), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 24 samples, 2 unreachable, longest interval 5.00682 s.
- switch2 · 28 samples, 0 unreachable, longest interval 1.00022 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: none; first unreachable sample: switch1 at 8.881 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 10.606 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.120 | 2.880 | 58 | 47 |
| switch1 | ether2 | -0.120 | 2.880 | 6 | 6 |
| switch1 | ether3 | -0.120 | 2.880 | 25 | 25 |
| switch1 | ether4 | -0.120 | 2.880 | 3 | 3 |
| switch1 | ether5 | -0.120 | 2.880 | 25 | 25 |
| switch1 | host1 | -0.120 | 2.880 | 25 | 25 |
| switch1 | host2 | -0.120 | 2.880 | 3 | 3 |
| switch1 | host3 | -0.120 | 2.880 | 25 | 25 |
| switch1 | mgmt | -0.120 | 2.880 | 58 | 47 |
| switch2 | ether1 | -0.120 | 2.881 | 27 | 21 |
| switch2 | ether2 | -0.120 | 2.881 | 6 | 6 |
| switch2 | ether3 | -0.120 | 2.881 | 30 | 30 |
| switch2 | ether4 | -0.120 | 2.881 | 57 | 57 |
| switch2 | ether5 | -0.120 | 2.881 | 30 | 30 |
| switch2 | host1 | -0.120 | 2.881 | 30 | 30 |
| switch2 | host2 | -0.120 | 2.881 | 57 | 57 |
| switch2 | host3 | -0.120 | 2.881 | 30 | 30 |
| switch2 | mgmt | -0.120 | 2.881 | 26 | 20 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 2.880 | 6.881 | 35 | 26 |
| switch1 | ether2 | 2.880 | 6.881 | 10 | 10 |
| switch1 | ether3 | 2.880 | 6.881 | 44 | 44 |
| switch1 | ether4 | 2.880 | 6.881 | 4 | 4 |
| switch1 | ether5 | 2.880 | 6.881 | 43 | 44 |
| switch1 | host1 | 2.880 | 6.881 | 44 | 44 |
| switch1 | host2 | 2.880 | 6.881 | 4 | 4 |
| switch1 | host3 | 2.880 | 6.881 | 43 | 44 |
| switch1 | mgmt | 2.880 | 6.881 | 35 | 26 |
| switch2 | ether1 | 2.881 | 6.881 | 34 | 26 |
| switch2 | ether2 | 2.881 | 6.881 | 10 | 10 |
| switch2 | ether3 | 2.881 | 6.881 | 43 | 44 |
| switch2 | ether4 | 2.881 | 6.881 | 83 | 84 |
| switch2 | ether5 | 2.881 | 6.881 | 43 | 44 |
| switch2 | host1 | 2.881 | 6.881 | 43 | 44 |
| switch2 | host2 | 2.881 | 6.881 | 83 | 84 |
| switch2 | host3 | 2.881 | 6.881 | 43 | 44 |
| switch2 | mgmt | 2.881 | 6.881 | 34 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 6.881 | 26.899 | 247 | 178 |
| switch1 | ether2 | 6.881 | 26.899 | 54 | 48 |
| switch1 | ether3 | 6.881 | 26.899 | 113 | 112 |
| switch1 | ether4 | 6.881 | 26.899 | 15 | 14 |
| switch1 | ether5 | 6.881 | 26.899 | 114 | 113 |
| switch1 | bridge | 6.881 | 26.899 | 9 | 5 |
| switch1 | host1 | 6.881 | 26.899 | 113 | 112 |
| switch1 | host2 | 6.881 | 26.899 | 15 | 14 |
| switch1 | host3 | 6.881 | 26.899 | 114 | 113 |
| switch1 | mgmt | 6.881 | 26.899 | 219 | 158 |
| switch2 | ether1 | 6.881 | 26.883 | 210 | 155 |
| switch2 | ether2 | 6.881 | 26.883 | 64 | 59 |
| switch2 | ether3 | 6.881 | 26.883 | 273 | 269 |
| switch2 | ether4 | 6.881 | 26.883 | 407 | 403 |
| switch2 | ether5 | 6.881 | 26.883 | 273 | 269 |
| switch2 | bridge | 6.881 | 26.883 | 2 | 11 |
| switch2 | host1 | 6.881 | 26.883 | 273 | 269 |
| switch2 | host2 | 6.881 | 26.883 | 407 | 403 |
| switch2 | host3 | 6.881 | 26.883 | 273 | 269 |
| switch2 | mgmt | 6.881 | 26.883 | 211 | 155 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 28 samples, 0 unreachable, longest interval 1.00122 s.
- host2 · 28 samples, 0 unreachable, longest interval 1.00056 s.
- host3 · 28 samples, 0 unreachable, longest interval 1.00103 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.119 | 2.883 | 32 | 32 |
| host1 | eth2 | -0.119 | 2.883 | 31 | 32 |
| host2 | eth1 | -0.119 | 2.881 | 3 | 3 |
| host2 | eth2 | -0.119 | 2.881 | 61 | 61 |
| host3 | eth1 | -0.118 | 2.883 | 31 | 31 |
| host3 | eth2 | -0.118 | 2.883 | 32 | 32 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 2.883 | 6.883 | 43 | 42 |
| host1 | eth2 | 2.883 | 6.883 | 43 | 43 |
| host2 | eth1 | 2.881 | 6.882 | 4 | 3 |
| host2 | eth2 | 2.881 | 6.882 | 82 | 82 |
| host3 | eth1 | 2.883 | 6.883 | 43 | 43 |
| host3 | eth2 | 2.883 | 6.883 | 43 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 6.883 | 26.885 | 157 | 130 |
| host1 | eth2 | 6.883 | 26.885 | 269 | 272 |
| host2 | eth1 | 6.882 | 26.884 | 23 | 20 |
| host2 | eth2 | 6.882 | 26.884 | 405 | 408 |
| host3 | eth1 | 6.883 | 26.885 | 134 | 131 |
| host3 | eth2 | 6.883 | 26.885 | 270 | 273 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.417568 to 28.5867 s, switch2 -0.380235 to 28.6204 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.992 | test | switch-reboot started in lab small-mlag |
| -0.457 | state | lab state before the test, try 1: pass |
| -0.418 | switch1 log | script,info networka switch-reboot start |
| -0.380 | switch2 log | script,info networka switch-reboot start |
| -0.371 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | Both switches show MLAG connected. pass |
| -0.121 | state | Both switches run with spanning tree off. pass |
| -0.121 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | state | watching MLAG state on switch1, switch2 |
| -0.120 | state | watching host bonds on host1, host2, host3 |
| -0.120 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.120 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.119 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:02 |
| -0.119 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:02 |
| -0.119 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:03 |
| -0.119 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:03 |
| -0.118 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:04 |
| -0.118 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:04 |
| -0.108 | capture | started at host1:bond0 |
| -0.058 | capture | started at host1:eth1 |
| -0.058 | capture | started at host1:eth2 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at host2:eth2 |
| -0.058 | capture | started at host3:bond0 |
| -0.058 | capture | started at host3:eth1 |
| -0.058 | capture | started at host3:eth2 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.003 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.875 | quiet window | clean |
| 3.875 | step | Baseline |
| 7.875 | step | Reboot switch1 |
| 7.965 | reboot | dispatching the reboot to switch1 |
| 7.998 | reboot | switch1 command returned: accepted |
| 8.214 | host1-to-host3 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination; lost requests seen at host1:eth1 24 of 24, host1:eth2 0 of 24, host2:eth2 0 of 24, host3:eth1 0 of 24, host3:eth2 0 of 24 |
| 8.881 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.882 | host2 eth1 | eligible yes → no; between 9.882 and 10.948 s |
| 10.884 | host3 eth1 | eligible yes → no; between 9.883 and 10.938 s |
| 10.884 | host1 eth1 | eligible yes → no; between 9.883 and 10.938 s |
| 13.883 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:60:32:03 → 00:00:00:00:00:00; between 12.882 and 13.932 s |
| 13.884 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:60:32:04 → 00:00:00:00:00:00; between 12.883 and 13.948 s |
| 13.884 | host1 eth1 | aggregator 1 → 2, partner system 52:54:00:60:32:02 → 00:00:00:00:00:00; between 12.884 and 13.929 s |
| 14.791 | switch2 log | bridge,warning "bridge" peer disconnected |
| 14.791 | switch2 log | bridge,warning "bridge" peer link down |
| 14.883 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:60:32:03; between 13.882 and 14.927 s |
| 14.884 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:60:32:04; between 13.883 and 14.949 s |
| 14.884 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:60:32:02; between 13.884 and 14.939 s |
| 14.888 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.883 | host2 eth1 | aggregator 2 → 1; between 14.882 and 15.950 s |
| 15.884 | host3 eth1 | aggregator 2 → 1; between 14.883 and 15.933 s |
| 15.884 | host1 eth1 | aggregator 2 → 1; between 14.884 and 15.939 s |
| 16.251 | recovery | full lab state after reboot of switch1: fail |
| 16.883 | host2 eth1 | eligible no → yes; between 15.882 and 16.937 s |
| 16.884 | host3 eth1 | eligible no → yes; between 15.883 and 16.949 s |
| 16.884 | host1 eth1 | eligible no → yes; between 15.884 and 16.933 s |
| 22.180 | recovery | full lab state after reboot of switch1: pass |
| 27.181 | state | MLAG-state sampling stopped |
| 27.181 | state | host-bond sampling stopped |
| 27.182 | steps | last step ended |
| 28.042 | state | check after the steps: pass |
| 28.042 | state | Both switches show MLAG connected. pass |
| 28.042 | state | Both switches run with spanning tree off. pass |
| 28.042 | state | Both cables of every host are eligible in its LACP bond. pass |
| 28.042 | streams | measurement ended; captures wait for final replies |
| 28.554 | stopped | captures and streams stopped |
| 28.587 | switch1 log | script,info networka switch-reboot end |
| 28.620 | switch2 log | script,info networka switch-reboot end |
| 28.630 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
