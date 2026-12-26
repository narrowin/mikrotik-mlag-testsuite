# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.207895 to 0.416101 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 23 at one ping every 100 ms | 1.977 to 2.18395 s | pass |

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

- Uptime before dispatch was 161 s. The switch reported 5 s at +9.18326 s.
- Full lab state was pass at +17.3265 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 157 frames (69 from 52:54:00:22:84:01, 88 from 52:54:00:c8:f3:01), most in 10 s: 70, from 16.4316 s (Reboot switch1), most in 1 s: 34 · pass.
- switch2:eth1 · 157 frames (69 from 52:54:00:22:84:01, 88 from 52:54:00:c8:f3:01), most in 10 s: 70, from 16.4316 s (Reboot switch1), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 26 samples, 2 unreachable, longest interval 5.00727 s.
- switch2 · 31 samples, 0 unreachable, longest interval 1.0003 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: none; first unreachable sample: switch1 at 8.877 s; traffic back: host1-to-host2 at 17.050 s, host2-to-host3 no outage, host1-to-host3 at 10.195 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.124 | 3.876 | 295 | 217 |
| switch1 | ether2 | -0.124 | 3.876 | 22 | 22 |
| switch1 | ether3 | -0.124 | 3.876 | 55 | 56 |
| switch1 | ether4 | -0.124 | 3.876 | 8 | 9 |
| switch1 | ether5 | -0.124 | 3.876 | 55 | 56 |
| switch1 | host1 | -0.124 | 3.876 | 55 | 56 |
| switch1 | host2 | -0.124 | 3.876 | 8 | 9 |
| switch1 | host3 | -0.124 | 3.876 | 55 | 56 |
| switch1 | mgmt | -0.124 | 3.876 | 294 | 216 |
| switch2 | ether1 | -0.124 | 3.876 | 229 | 167 |
| switch2 | ether2 | -0.124 | 3.876 | 16 | 16 |
| switch2 | ether3 | -0.124 | 3.876 | 44 | 44 |
| switch2 | ether4 | -0.124 | 3.876 | 82 | 83 |
| switch2 | ether5 | -0.124 | 3.876 | 44 | 45 |
| switch2 | host1 | -0.124 | 3.876 | 44 | 44 |
| switch2 | host2 | -0.124 | 3.876 | 82 | 83 |
| switch2 | host3 | -0.124 | 3.876 | 44 | 45 |
| switch2 | mgmt | -0.124 | 3.876 | 228 | 165 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.876 | 7.877 | 34 | 25 |
| switch1 | ether2 | 3.876 | 7.877 | 10 | 11 |
| switch1 | ether3 | 3.876 | 7.877 | 42 | 42 |
| switch1 | ether4 | 3.876 | 7.877 | 4 | 4 |
| switch1 | ether5 | 3.876 | 7.877 | 42 | 42 |
| switch1 | host1 | 3.876 | 7.877 | 42 | 42 |
| switch1 | host2 | 3.876 | 7.877 | 4 | 4 |
| switch1 | host3 | 3.876 | 7.877 | 42 | 42 |
| switch1 | mgmt | 3.876 | 7.877 | 34 | 25 |
| switch2 | ether1 | 3.876 | 7.877 | 36 | 26 |
| switch2 | ether2 | 3.876 | 7.877 | 11 | 10 |
| switch2 | ether3 | 3.876 | 7.877 | 43 | 42 |
| switch2 | ether4 | 3.876 | 7.877 | 80 | 81 |
| switch2 | ether5 | 3.876 | 7.877 | 43 | 42 |
| switch2 | host1 | 3.876 | 7.877 | 43 | 42 |
| switch2 | host2 | 3.876 | 7.877 | 80 | 81 |
| switch2 | host3 | 3.876 | 7.877 | 43 | 42 |
| switch2 | mgmt | 3.876 | 7.877 | 36 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.877 | 30.123 | 348 | 245 |
| switch1 | ether2 | 7.877 | 30.123 | 51 | 45 |
| switch1 | ether3 | 7.877 | 30.123 | 118 | 116 |
| switch1 | ether4 | 7.877 | 30.123 | 16 | 14 |
| switch1 | ether5 | 7.877 | 30.123 | 117 | 117 |
| switch1 | bridge | 7.877 | 30.123 | 7 | 3 |
| switch1 | host1 | 7.877 | 30.123 | 118 | 116 |
| switch1 | host2 | 7.877 | 30.123 | 16 | 14 |
| switch1 | host3 | 7.877 | 30.123 | 117 | 117 |
| switch1 | mgmt | 7.877 | 30.123 | 318 | 224 |
| switch2 | ether1 | 7.877 | 29.880 | 325 | 244 |
| switch2 | ether2 | 7.877 | 29.880 | 69 | 56 |
| switch2 | ether3 | 7.877 | 29.880 | 318 | 322 |
| switch2 | ether4 | 7.877 | 29.880 | 449 | 444 |
| switch2 | ether5 | 7.877 | 29.880 | 322 | 317 |
| switch2 | bridge | 7.877 | 29.880 | 2 | 11 |
| switch2 | host1 | 7.877 | 29.880 | 318 | 322 |
| switch2 | host2 | 7.877 | 29.880 | 449 | 444 |
| switch2 | host3 | 7.877 | 29.880 | 322 | 317 |
| switch2 | mgmt | 7.877 | 29.880 | 326 | 243 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 31 samples, 0 unreachable, longest interval 1.00027 s.
- host2 · 31 samples, 0 unreachable, longest interval 1.0003 s.
- host3 · 31 samples, 0 unreachable, longest interval 1.00261 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.124 | 3.877 | 42 | 42 |
| host1 | eth2 | -0.124 | 3.877 | 42 | 41 |
| host2 | eth1 | -0.123 | 3.877 | 4 | 3 |
| host2 | eth2 | -0.123 | 3.877 | 80 | 79 |
| host3 | eth1 | -0.123 | 3.878 | 42 | 41 |
| host3 | eth2 | -0.123 | 3.878 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.877 | 7.877 | 43 | 42 |
| host1 | eth2 | 3.877 | 7.877 | 43 | 44 |
| host2 | eth1 | 3.877 | 7.878 | 4 | 4 |
| host2 | eth2 | 3.877 | 7.878 | 83 | 82 |
| host3 | eth1 | 3.878 | 7.878 | 43 | 43 |
| host3 | eth2 | 3.878 | 7.878 | 43 | 44 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.877 | 29.880 | 146 | 125 |
| host1 | eth2 | 7.877 | 29.880 | 321 | 317 |
| host2 | eth1 | 7.878 | 29.880 | 20 | 19 |
| host2 | eth2 | 7.878 | 29.880 | 442 | 447 |
| host3 | eth1 | 7.878 | 29.883 | 127 | 124 |
| host3 | eth2 | 7.878 | 29.883 | 316 | 321 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.580136 to 31.8775 s, switch2 -0.547158 to 31.9107 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.282 | test | switch-reboot started in lab small-mlag-rstp |
| -0.618 | state | lab state before the test, try 1: pass |
| -0.580 | switch1 log | script,info networka switch-reboot start |
| -0.547 | switch2 log | script,info networka switch-reboot start |
| -0.542 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | Both switches show MLAG connected. pass |
| -0.125 | state | Both switches run RSTP. pass |
| -0.125 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.125 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.125 | state | watching MLAG state on switch1, switch2 |
| -0.125 | state | watching host bonds on host1, host2, host3 |
| -0.124 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:22:84:02 |
| -0.124 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:22:84:02 |
| -0.123 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:22:84:03 |
| -0.123 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:22:84:03 |
| -0.123 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:22:84:04 |
| -0.123 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:22:84:04 |
| -0.109 | capture | started at host1:bond0 |
| -0.109 | capture | started at host1:eth1 |
| -0.109 | capture | started at host1:eth2 |
| -0.109 | capture | started at host2:bond0 |
| -0.109 | capture | started at host2:eth2 |
| -0.059 | capture | started at host3:bond0 |
| -0.059 | capture | started at host3:eth1 |
| -0.058 | capture | started at host3:eth2 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.909 | quiet window | clean |
| 3.909 | step | Baseline |
| 7.909 | step | Reboot switch1 |
| 7.980 | reboot | dispatching the reboot to switch1 |
| 8.023 | reboot | switch1 command returned: accepted |
| 8.218 | host1-to-host3 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.977 to 2.184 s, request absent at destination; lost requests seen at host1:eth1 20 of 20, host1:eth2 0 of 20, host2:eth2 0 of 20, host3:eth1 0 of 20, host3:eth2 0 of 20 |
| 8.877 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.878 | host1 eth1 | eligible yes → no; between 9.877 and 10.927 s |
| 10.878 | host2 eth1 | eligible yes → no; between 9.877 and 10.943 s |
| 10.882 | host3 eth1 | eligible yes → no; between 9.879 and 10.936 s |
| 13.878 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:22:84:02 → 00:00:00:00:00:00; between 12.877 and 13.943 s |
| 13.878 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:22:84:03 → 00:00:00:00:00:00; between 12.878 and 13.943 s |
| 13.882 | host3 eth1 | aggregator 2 → 1, partner system 52:54:00:22:84:04 → 00:00:00:00:00:00; between 12.881 and 13.931 s |
| 14.884 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 16.683 | switch2 log | bridge,warning "bridge" peer disconnected |
| 16.683 | switch2 log | bridge,warning "bridge" peer link down |
| 16.686 | switch2 log | bridge,stp ether2:0  learning |
| 16.686 | switch2 log | bridge,stp ether2:0  forwarding |
| 16.686 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 16.686 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.686 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 16.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 16.686 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 16.688 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 16.688 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.688 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 16.842 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3 |
| 16.851 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 3 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3 |
| 16.878 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:22:84:02; between 15.878 and 16.925 s |
| 16.878 | host1 eth2 | partner system 52:54:00:22:84:02 → c2:27:6f:bb:bb:0f; between 15.878 and 16.925 s |
| 16.879 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:22:84:03; between 15.878 and 16.943 s |
| 16.879 | host2 eth2 | partner system 52:54:00:22:84:03 → 8e:8a:84:ec:34:d0; between 15.878 and 16.943 s |
| 16.882 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:22:84:04; between 15.882 and 16.929 s |
| 16.882 | host3 eth2 | partner system 52:54:00:22:84:04 → a2:53:90:56:c6:0d; between 15.882 and 16.929 s |
| 17.879 | host1 eth2 | aggregator 2 → 1, partner system c2:27:6f:bb:bb:0f → 52:54:00:22:84:02; between 16.878 and 17.933 s |
| 17.879 | host2 eth2 | aggregator 2 → 1, partner system 8e:8a:84:ec:34:d0 → 52:54:00:22:84:03; between 16.878 and 17.933 s |
| 17.882 | host3 eth2 | aggregator 2 → 1, partner system a2:53:90:56:c6:0d → 52:54:00:22:84:04; between 16.882 and 17.926 s |
| 18.714 | recovery | full lab state after reboot of switch1: fail |
| 19.022 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 19.655 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 19.879 | host1 eth1 | eligible no → yes; between 18.878 and 19.933 s |
| 19.879 | host2 eth1 | eligible no → yes; between 18.878 and 19.933 s |
| 19.883 | host3 eth1 | eligible no → yes; between 18.882 and 19.928 s |
| 25.307 | recovery | full lab state after reboot of switch1: pass |
| 30.307 | state | MLAG-state sampling stopped |
| 30.307 | state | host-bond sampling stopped |
| 30.308 | steps | last step ended |
| 31.337 | state | check after the steps: pass |
| 31.337 | state | Both switches show MLAG connected. pass |
| 31.337 | state | Both switches run RSTP. pass |
| 31.337 | state | Both MLAG peers are the RSTP root bridge. pass |
| 31.337 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 31.337 | state | Both cables of every host are eligible in its LACP bond. pass |
| 31.337 | streams | measurement ended; captures wait for final replies |
| 31.854 | stopped | captures and streams stopped |
| 31.878 | switch1 log | script,info networka switch-reboot end |
| 31.911 | switch2 log | script,info networka switch-reboot end |
| 31.914 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
