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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 83 at one ping every 100 ms | 5.92801 to 6.13602 s | fail |
| Reboot switch1 | host2:via-switch1 → host3:bond0 | 4 s | 80 at one ping every 100 ms | 5.92802 to 6.13502 s | fail |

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

- Uptime before dispatch was 164 s. The switch reported 4 s at +7.14476 s.
- Full lab state was pass at +21.9939 s, against a 60 s limit.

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
- host2-via-switch1-to-host3 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 requests at host3:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 replies at host3:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 replies at host2:eth1 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 141 frames (73 from 52:54:00:2c:cf:01, 68 from 52:54:00:99:1b:01), most in 10 s: 72, from 23.1829 s (Reboot switch1), most in 1 s: 29 · pass.
- switch2:eth1 · 141 frames (73 from 52:54:00:2c:cf:01, 68 from 52:54:00:99:1b:01), most in 10 s: 72, from 23.1829 s (Reboot switch1), most in 1 s: 29 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 32 samples, 2 unreachable, longest interval 5.00665 s.
- switch2 · 36 samples, 0 unreachable, longest interval 1.00014 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.868 s; first unreachable sample: switch1 at 8.868 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 22.142 s, host2-via-switch1-to-host3 at 22.150 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.133 | 3.867 | 302 | 224 |
| switch1 | ether2 | -0.133 | 3.867 | 31 | 29 |
| switch1 | ether3 | -0.133 | 3.867 | 76 | 75 |
| switch1 | ether4 | -0.133 | 3.867 | 76 | 75 |
| switch1 | ether5 | -0.133 | 3.867 | 139 | 138 |
| switch1 | host1 | -0.133 | 3.867 | 76 | 75 |
| switch1 | host2 | -0.133 | 3.867 | 76 | 75 |
| switch1 | host3 | -0.133 | 3.867 | 139 | 138 |
| switch1 | mgmt | -0.133 | 3.867 | 301 | 223 |
| switch2 | ether1 | -0.133 | 3.867 | 301 | 230 |
| switch2 | ether2 | -0.133 | 3.867 | 23 | 25 |
| switch2 | ether3 | -0.133 | 3.867 | 55 | 55 |
| switch2 | ether4 | -0.133 | 3.867 | 97 | 99 |
| switch2 | ether5 | -0.133 | 3.867 | 53 | 53 |
| switch2 | host1 | -0.133 | 3.867 | 55 | 55 |
| switch2 | host2 | -0.133 | 3.867 | 97 | 99 |
| switch2 | host3 | -0.133 | 3.867 | 53 | 53 |
| switch2 | mgmt | -0.133 | 3.867 | 300 | 228 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.867 | 7.867 | 35 | 29 |
| switch1 | ether2 | 3.867 | 7.867 | 8 | 8 |
| switch1 | ether3 | 3.867 | 7.867 | 43 | 43 |
| switch1 | ether4 | 3.867 | 7.867 | 43 | 43 |
| switch1 | ether5 | 3.867 | 7.867 | 82 | 82 |
| switch1 | host1 | 3.867 | 7.867 | 43 | 43 |
| switch1 | host2 | 3.867 | 7.867 | 43 | 43 |
| switch1 | host3 | 3.867 | 7.867 | 82 | 82 |
| switch1 | mgmt | 3.867 | 7.867 | 35 | 29 |
| switch2 | ether1 | 3.867 | 7.868 | 36 | 26 |
| switch2 | ether2 | 3.867 | 7.868 | 8 | 8 |
| switch2 | ether3 | 3.867 | 7.868 | 41 | 42 |
| switch2 | ether4 | 3.867 | 7.868 | 81 | 81 |
| switch2 | ether5 | 3.867 | 7.868 | 43 | 43 |
| switch2 | host1 | 3.867 | 7.868 | 41 | 42 |
| switch2 | host2 | 3.867 | 7.868 | 81 | 81 |
| switch2 | host3 | 3.867 | 7.868 | 43 | 43 |
| switch2 | mgmt | 3.867 | 7.868 | 36 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.867 | 34.876 | 492 | 342 |
| switch1 | ether2 | 7.867 | 34.876 | 47 | 41 |
| switch1 | ether3 | 7.867 | 34.876 | 147 | 201 |
| switch1 | ether4 | 7.867 | 34.876 | 148 | 200 |
| switch1 | ether5 | 7.867 | 34.876 | 268 | 263 |
| switch1 | bridge | 7.867 | 34.876 | 10 | 2 |
| switch1 | host1 | 7.867 | 34.876 | 147 | 201 |
| switch1 | host2 | 7.867 | 34.876 | 148 | 200 |
| switch1 | host3 | 7.867 | 34.876 | 268 | 263 |
| switch1 | lo | 7.867 | 34.876 | 1 | 1 |
| switch1 | mgmt | 7.867 | 34.876 | 464 | 322 |
| switch2 | ether1 | 7.868 | 34.870 | 422 | 328 |
| switch2 | ether2 | 7.868 | 34.870 | 48 | 57 |
| switch2 | ether3 | 7.868 | 34.870 | 343 | 339 |
| switch2 | ether4 | 7.868 | 34.870 | 608 | 604 |
| switch2 | ether5 | 7.868 | 34.870 | 397 | 393 |
| switch2 | bridge | 7.868 | 34.870 | 4 | 5 |
| switch2 | host1 | 7.868 | 34.870 | 343 | 339 |
| switch2 | host2 | 7.868 | 34.870 | 608 | 604 |
| switch2 | host3 | 7.868 | 34.870 | 397 | 393 |
| switch2 | lo | 7.868 | 34.870 | 1 | 1 |
| switch2 | mgmt | 7.868 | 34.870 | 423 | 327 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 36 samples, 0 unreachable, longest interval 1.00073 s.
- host2 · 36 samples, 0 unreachable, longest interval 1.00158 s.
- host3 · 36 samples, 0 unreachable, longest interval 1.00089 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.132 | 3.868 | 42 | 42 |
| host1 | eth2 | -0.132 | 3.868 | 42 | 43 |
| host2 | eth1 | -0.132 | 3.868 | 42 | 42 |
| host2 | eth2 | -0.132 | 3.868 | 81 | 79 |
| host3 | eth1 | -0.132 | 3.868 | 80 | 80 |
| host3 | eth2 | -0.132 | 3.868 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.868 | 7.869 | 44 | 44 |
| host1 | eth2 | 3.868 | 7.869 | 43 | 42 |
| host2 | eth1 | 3.868 | 7.869 | 44 | 44 |
| host2 | eth2 | 3.868 | 7.869 | 83 | 83 |
| host3 | eth1 | 3.868 | 7.869 | 84 | 84 |
| host3 | eth2 | 3.868 | 7.869 | 44 | 44 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.869 | 34.872 | 239 | 158 |
| host1 | eth2 | 7.869 | 34.872 | 338 | 342 |
| host2 | eth1 | 7.869 | 34.874 | 235 | 159 |
| host2 | eth2 | 7.869 | 34.874 | 602 | 606 |
| host3 | eth1 | 7.869 | 34.873 | 282 | 285 |
| host3 | eth2 | 7.869 | 34.873 | 392 | 396 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.588209 to 36.7052 s, switch2 -0.548334 to 36.7341 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.308 | test | switch-reboot started in lab small-mlag-rstp |
| -0.620 | state | lab state before the test, try 1: pass |
| -0.588 | switch1 log | script,info networka switch-reboot start |
| -0.548 | switch2 log | script,info networka switch-reboot start |
| -0.544 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.134 | state | check before the steps: pass |
| -0.134 | state | Both switches show MLAG connected. pass |
| -0.134 | state | Both switches run RSTP. pass |
| -0.134 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.134 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.134 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.134 | state | watching MLAG state on switch1, switch2 |
| -0.134 | state | watching host bonds on host1, host2, host3 |
| -0.133 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.132 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:cf:02 |
| -0.132 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:cf:02 |
| -0.132 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:cf:04 |
| -0.132 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:cf:04 |
| -0.132 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:cf:03 |
| -0.132 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:2c:cf:03 |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.114 | capture | started at host1:eth2 |
| -0.114 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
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
| 4.063 | quiet window | clean |
| 4.064 | step | Baseline |
| 8.064 | step | Reboot switch1 |
| 8.144 | reboot | dispatching the reboot to switch1 |
| 8.182 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.182 | switch2 log | bridge,warning "bridge" peer link down |
| 8.183 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.183 | switch1 log | bridge,warning "bridge" peer link down |
| 8.187 | reboot | switch1 command returned: accepted |
| 8.310 | host1-to-host3 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, request absent at destination; lost requests seen at host1:eth1 25 of 25, host1:eth2 0 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25, host3:eth1 0 of 25, host3:eth2 0 of 25 |
| 8.318 | host2-via-switch1-to-host3 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.392 s, request absent at destination; lost requests seen at host1:eth1 0 of 22, host1:eth2 0 of 22, host2:eth1 22 of 22, host2:eth2 0 of 22, host3:eth1 0 of 22, host3:eth2 0 of 22 |
| 8.868 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.868 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.870 | host1 eth1 | eligible yes → no; between 9.869 and 10.934 s |
| 10.870 | host2 eth1 | eligible yes → no; between 9.869 and 10.935 s |
| 10.870 | host3 eth1 | eligible yes → no; between 9.869 and 10.920 s |
| 14.874 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.214 | host1-to-host3 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination; lost requests seen at host1:eth1 58 of 58, host1:eth2 0 of 58, host2:eth1 0 of 58, host2:eth2 0 of 58, host3:eth1 0 of 58, host3:eth2 0 of 58 |
| 16.222 | host2-via-switch1-to-host3 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.135 s, request absent at destination; lost requests seen at host1:eth1 0 of 58, host1:eth2 0 of 58, host2:eth1 58 of 58, host2:eth2 0 of 58, host3:eth1 0 of 58, host3:eth2 0 of 58 |
| 16.901 | recovery | full lab state after reboot of switch1: fail |
| 19.268 | switch1 log | bridge,warning "bridge" peer link down |
| 22.870 | host1 eth1 | eligible no → yes; between 21.870 and 22.954 s |
| 22.871 | host3 eth1 | eligible no → yes; between 21.870 and 22.926 s |
| 22.873 | host2 eth1 | eligible no → yes; between 21.872 and 22.927 s |
| 23.184 | switch2 log | bridge,stp ether2:0  learning |
| 23.184 | switch1 log | bridge,stp ether2:0  learning |
| 23.185 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.185 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.185 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.188 | switch1 log | interface,info host1 link down |
| 23.188 | switch1 log | interface,info host1 link up |
| 23.192 | switch1 log | interface,info host2 link down |
| 23.192 | switch1 log | interface,info host2 link up |
| 23.195 | switch1 log | interface,info host3 link down |
| 23.196 | switch1 log | interface,info host3 link up |
| 23.197 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.204 | switch1 log | bridge,stp host1:0  becomes Designated |
| 23.204 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.204 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.204 | switch1 log | bridge,stp host1:0  learning |
| 23.204 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.204 | switch1 log | bridge,stp host1:0  forwarding |
| 23.206 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.206 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.206 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.206 | switch1 log | bridge,stp host2:0  learning |
| 23.206 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.206 | switch1 log | bridge,stp host2:0  forwarding |
| 23.211 | switch1 log | bridge,stp host3:0  becomes Designated |
| 23.211 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 23.211 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 23.211 | switch1 log | bridge,stp host3:0  learning |
| 23.211 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 23.211 | switch1 log | bridge,stp host3:0  forwarding |
| 23.513 | recovery | full lab state after reboot of switch1: fail |
| 23.869 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.875 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.449 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.953 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 30.138 | recovery | full lab state after reboot of switch1: pass |
| 35.139 | state | MLAG-state sampling stopped |
| 35.139 | state | host-bond sampling stopped |
| 35.139 | steps | last step ended |
| 36.163 | state | check after the steps: pass |
| 36.163 | state | Both switches show MLAG connected. pass |
| 36.163 | state | Both switches run RSTP. pass |
| 36.163 | state | Both MLAG peers are the RSTP root bridge. pass |
| 36.163 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 36.163 | state | Both cables of every host are eligible in its LACP bond. pass |
| 36.164 | streams | measurement ended; captures wait for final replies |
| 36.674 | stopped | captures and streams stopped |
| 36.705 | switch1 log | script,info networka switch-reboot end |
| 36.734 | switch2 log | script,info networka switch-reboot end |
| 36.735 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
