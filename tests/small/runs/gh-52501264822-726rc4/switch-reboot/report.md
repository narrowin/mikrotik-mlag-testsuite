# PASS — switch-reboot

Reboot switch1, the MLAG primary, while measuring two host streams through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 22 at one ping every 100 ms | 2.18399 to 2.39201 s | pass |
| Reboot switch1 | host2:via-switch1 → host3:bond0 | 4 s | 22 at one ping every 100 ms | 2.18399 to 2.39201 s | pass |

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

- Uptime before dispatch was 41 s. The switch reported 13 s at +16.1114 s.
- Full lab state was pass at +22.9955 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host2:eth2 · 38 of 38 delivered pings.
- host2-to-host3 requests at host3:eth2 · 38 of 38 delivered pings.
- host2-to-host3 replies at host3:eth2 · 38 of 38 delivered pings.
- host2-to-host3 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host3 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host3 requests at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 requests at host3:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 replies at host3:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 replies at host2:eth1 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 138 frames (70 from 52:54:00:8d:fa:01, 68 from 52:54:00:d2:c2:01), most in 10 s: 70, from 23.2169 s (Reboot switch1), most in 1 s: 31 · pass.
- switch2:eth1 · 138 frames (70 from 52:54:00:8d:fa:01, 68 from 52:54:00:d2:c2:01), most in 10 s: 70, from 23.2169 s (Reboot switch1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 25 samples, 3 unreachable, longest interval 6.00001 s.
- switch2 · 37 samples, 0 unreachable, longest interval 1.0001 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.863 s; first unreachable sample: switch1 at 8.863 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 10.606 s, host2-via-switch1-to-host3 at 10.606 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch2 connected, switch1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.137 | 3.863 | 134 | 91 |
| switch1 | ether2 | -0.137 | 3.863 | 16 | 12 |
| switch1 | ether3 | -0.137 | 3.863 | 38 | 34 |
| switch1 | ether4 | -0.137 | 3.863 | 38 | 34 |
| switch1 | ether5 | -0.137 | 3.863 | 68 | 64 |
| switch1 | host1 | -0.137 | 3.863 | 38 | 34 |
| switch1 | host2 | -0.137 | 3.863 | 38 | 34 |
| switch1 | host3 | -0.137 | 3.863 | 68 | 64 |
| switch1 | lo | -0.137 | 3.863 | 1 | 1 |
| switch1 | mgmt | -0.137 | 3.863 | 136 | 93 |
| switch2 | ether1 | -0.137 | 3.863 | 56 | 39 |
| switch2 | ether2 | -0.137 | 3.863 | 13 | 16 |
| switch2 | ether3 | -0.137 | 3.863 | 39 | 39 |
| switch2 | ether4 | -0.137 | 3.863 | 73 | 73 |
| switch2 | ether5 | -0.137 | 3.863 | 38 | 38 |
| switch2 | bridge | -0.137 | 3.863 | 0 | 4 |
| switch2 | host1 | -0.137 | 3.863 | 39 | 39 |
| switch2 | host2 | -0.137 | 3.863 | 73 | 73 |
| switch2 | host3 | -0.137 | 3.863 | 38 | 38 |
| switch2 | mgmt | -0.137 | 3.863 | 56 | 39 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.863 | 7.863 | 36 | 26 |
| switch1 | ether2 | 3.863 | 7.863 | 10 | 11 |
| switch1 | ether3 | 3.863 | 7.863 | 42 | 41 |
| switch1 | ether4 | 3.863 | 7.863 | 42 | 41 |
| switch1 | ether5 | 3.863 | 7.863 | 80 | 79 |
| switch1 | host1 | 3.863 | 7.863 | 42 | 41 |
| switch1 | host2 | 3.863 | 7.863 | 42 | 41 |
| switch1 | host3 | 3.863 | 7.863 | 80 | 79 |
| switch1 | mgmt | 3.863 | 7.863 | 36 | 26 |
| switch2 | ether1 | 3.863 | 7.863 | 37 | 25 |
| switch2 | ether2 | 3.863 | 7.863 | 10 | 10 |
| switch2 | ether3 | 3.863 | 7.863 | 42 | 42 |
| switch2 | ether4 | 3.863 | 7.863 | 80 | 80 |
| switch2 | ether5 | 3.863 | 7.863 | 42 | 42 |
| switch2 | host1 | 3.863 | 7.863 | 42 | 42 |
| switch2 | host2 | 3.863 | 7.863 | 80 | 80 |
| switch2 | host3 | 3.863 | 7.863 | 42 | 42 |
| switch2 | mgmt | 3.863 | 7.863 | 37 | 25 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.863 | 35.863 | 259 | 174 |
| switch1 | ether2 | 7.863 | 35.863 | 47 | 51 |
| switch1 | ether3 | 7.863 | 35.863 | 106 | 103 |
| switch1 | ether4 | 7.863 | 35.863 | 106 | 103 |
| switch1 | ether5 | 7.863 | 35.863 | 196 | 193 |
| switch1 | bridge | 7.863 | 35.863 | 2 | 8 |
| switch1 | host1 | 7.863 | 35.863 | 106 | 103 |
| switch1 | host2 | 7.863 | 35.863 | 106 | 103 |
| switch1 | host3 | 7.863 | 35.863 | 196 | 193 |
| switch1 | lo | 7.863 | 35.863 | 1 | 1 |
| switch1 | mgmt | 7.863 | 35.863 | 235 | 154 |
| switch2 | ether1 | 7.863 | 35.863 | 280 | 208 |
| switch2 | ether2 | 7.863 | 35.863 | 60 | 59 |
| switch2 | ether3 | 7.863 | 35.863 | 448 | 443 |
| switch2 | ether4 | 7.863 | 35.863 | 719 | 715 |
| switch2 | ether5 | 7.863 | 35.863 | 597 | 592 |
| switch2 | bridge | 7.863 | 35.863 | 4 | 9 |
| switch2 | host1 | 7.863 | 35.863 | 448 | 443 |
| switch2 | host2 | 7.863 | 35.863 | 719 | 715 |
| switch2 | host3 | 7.863 | 35.863 | 597 | 592 |
| switch2 | lo | 7.863 | 35.863 | 1 | 1 |
| switch2 | mgmt | 7.863 | 35.863 | 282 | 208 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 37 samples, 0 unreachable, longest interval 1.00045 s.
- host2 · 37 samples, 0 unreachable, longest interval 1.00062 s.
- host3 · 37 samples, 0 unreachable, longest interval 1.00141 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.136 | 3.864 | 42 | 47 |
| host1 | eth2 | -0.136 | 3.864 | 42 | 42 |
| host2 | eth1 | -0.136 | 3.865 | 42 | 47 |
| host2 | eth2 | -0.136 | 3.865 | 80 | 80 |
| host3 | eth1 | -0.136 | 3.864 | 80 | 85 |
| host3 | eth2 | -0.136 | 3.864 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.864 | 7.864 | 43 | 43 |
| host1 | eth2 | 3.864 | 7.864 | 42 | 42 |
| host2 | eth1 | 3.865 | 7.865 | 43 | 43 |
| host2 | eth2 | 3.865 | 7.865 | 82 | 82 |
| host3 | eth1 | 3.864 | 7.865 | 82 | 82 |
| host3 | eth2 | 3.864 | 7.865 | 43 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.864 | 35.867 | 144 | 124 |
| host1 | eth2 | 7.864 | 35.867 | 443 | 448 |
| host2 | eth1 | 7.865 | 35.869 | 145 | 124 |
| host2 | eth2 | 7.865 | 35.869 | 715 | 718 |
| host3 | eth1 | 7.865 | 35.869 | 226 | 226 |
| host3 | eth2 | 7.865 | 35.869 | 592 | 596 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.438492 to 37.5692 s, switch2 -0.402853 to 37.6065 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.994 | test | switch-reboot started in lab small-mlag |
| -0.479 | state | lab state before the test, try 1: pass |
| -0.438 | switch1 log | script,info networka switch-reboot start |
| -0.403 | switch2 log | script,info networka switch-reboot start |
| -0.393 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.138 | state | check before the steps: pass |
| -0.138 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.138 | state | Both switches run with spanning tree off. pass |
| -0.138 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.137 | state | watching MLAG state on switch1, switch2 |
| -0.137 | state | watching host bonds on host1, host2, host3 |
| -0.137 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.137 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.136 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:02 |
| -0.136 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:02 |
| -0.136 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:04 |
| -0.136 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:04 |
| -0.136 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:03 |
| -0.136 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:03 |
| -0.115 | capture | started at host1:bond0 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:eth2 |
| -0.115 | capture | started at host2:bond0 |
| -0.115 | capture | started at host2:eth1 |
| -0.115 | capture | started at host2:eth2 |
| -0.064 | capture | started at host2:via-switch1 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at host3:eth1 |
| -0.064 | capture | started at host3:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.103 | quiet window | clean |
| 4.103 | step | Baseline |
| 8.103 | step | Reboot switch1 |
| 8.184 | reboot | dispatching the reboot to switch1 |
| 8.220 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.220 | switch2 log | bridge,warning "bridge" peer link down |
| 8.222 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.222 | switch1 log | bridge,warning "bridge" peer link down |
| 8.228 | reboot | switch1 command returned: accepted |
| 8.422 | host1-to-host3 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.392 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 21 of 22, host1:eth2 1 of 22, host2:eth1 0 of 22, host2:eth2 0 of 22, host3:eth1 0 of 22, host3:eth2 1 of 22; lost replies seen at host1:eth1 0 of 22, host1:eth2 0 of 22, host2:eth1 0 of 22, host2:eth2 0 of 22, host3:eth1 1 of 22, host3:eth2 0 of 22 |
| 8.422 | host2-via-switch1-to-host3 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.392 s, request absent at destination; lost requests seen at host1:eth1 0 of 22, host1:eth2 0 of 22, host2:eth1 22 of 22, host2:eth2 0 of 22, host3:eth1 0 of 22, host3:eth2 0 of 22 |
| 8.863 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.863 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.865 | host1 eth1 | eligible yes → no; between 9.865 and 10.915 s |
| 10.866 | host3 eth1 | eligible yes → no; between 9.865 and 10.931 s |
| 10.866 | host2 eth1 | eligible yes → no; between 9.865 and 10.930 s |
| 13.865 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:d2:c2:02 → 00:00:00:00:00:00; between 12.865 and 13.911 s |
| 13.866 | host3 eth1 | aggregator 2 → 1, partner system 52:54:00:d2:c2:04 → 00:00:00:00:00:00; between 12.865 and 13.930 s |
| 13.866 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:d2:c2:03 → 00:00:00:00:00:00; between 12.865 and 13.920 s |
| 21.863 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.863 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.866 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:d2:c2:02; between 22.866 and 23.931 s |
| 23.867 | host3 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:d2:c2:04; between 22.866 and 23.921 s |
| 23.867 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:d2:c2:03; between 22.866 and 23.916 s |
| 24.026 | switch1 log | interface,info lo link up |
| 24.026 | switch1 log | interface,info mgmt link up |
| 24.026 | switch1 log | interface,info host1 link up |
| 24.026 | switch1 log | interface,info host3 link up |
| 24.026 | switch1 log | interface,info host2 link up |
| 24.026 | switch1 log | interface,info host1 link down |
| 24.026 | switch1 log | interface,info host1 link up |
| 24.026 | switch1 log | interface,info host2 link down |
| 24.026 | switch1 log | interface,info host2 link up |
| 24.026 | switch1 log | interface,info host3 link down |
| 24.026 | switch1 log | interface,info host3 link up |
| 24.026 | switch1 log | script,error collector logging could not find the active management route |
| 25.281 | recovery | full lab state after reboot of switch1: fail |
| 25.866 | host1 eth1 | eligible no → yes; between 24.866 and 25.922 s |
| 25.868 | host2 eth1 | eligible no → yes; between 24.866 and 25.933 s |
| 25.868 | host3 eth1 | eligible no → yes; between 24.866 and 25.915 s |
| 31.180 | recovery | full lab state after reboot of switch1: pass |
| 36.181 | state | MLAG-state sampling stopped |
| 36.181 | state | host-bond sampling stopped |
| 36.181 | steps | last step ended |
| 37.031 | state | check after the steps: pass |
| 37.031 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 37.031 | state | Both switches run with spanning tree off. pass |
| 37.031 | state | Both cables of every host are eligible in its LACP bond. pass |
| 37.031 | streams | measurement ended; captures wait for final replies |
| 37.542 | stopped | captures and streams stopped |
| 37.569 | switch1 log | script,info networka switch-reboot end |
| 37.606 | switch2 log | script,info networka switch-reboot end |
| 37.607 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
