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
| Reboot switch1 | host1:bond0 → host3:bond0 | 4 s | 83 at one ping every 100 ms | 5.61703 to 5.82402 s | fail |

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

- Uptime before dispatch was 164 s. The switch reported 5 s at +8.38703 s.
- Full lab state was pass at +23.141 s, against a 60 s limit.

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
- switch1:eth1 · 139 frames (72 from 52:54:00:e4:6e:01, 67 from 52:54:00:fc:a5:01), most in 10 s: 67, from 22.61 s (Reboot switch1), most in 1 s: 31 · pass.
- switch2:eth1 · 139 frames (72 from 52:54:00:e4:6e:01, 67 from 52:54:00:fc:a5:01), most in 10 s: 67, from 22.61 s (Reboot switch1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 32 samples, 2 unreachable, longest interval 5.00755 s.
- switch2 · 37 samples, 0 unreachable, longest interval 1.00029 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.859 s; first unreachable sample: switch1 at 8.859 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 23.187 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.142 | 3.858 | 270 | 210 |
| switch1 | ether2 | -0.142 | 3.858 | 30 | 30 |
| switch1 | ether3 | -0.142 | 3.858 | 78 | 79 |
| switch1 | ether4 | -0.142 | 3.858 | 12 | 12 |
| switch1 | ether5 | -0.142 | 3.858 | 78 | 79 |
| switch1 | host1 | -0.142 | 3.858 | 78 | 79 |
| switch1 | host2 | -0.142 | 3.858 | 12 | 12 |
| switch1 | host3 | -0.142 | 3.858 | 78 | 79 |
| switch1 | mgmt | -0.142 | 3.858 | 269 | 209 |
| switch2 | ether1 | -0.142 | 3.859 | 260 | 207 |
| switch2 | ether2 | -0.142 | 3.859 | 22 | 22 |
| switch2 | ether3 | -0.142 | 3.859 | 52 | 52 |
| switch2 | ether4 | -0.142 | 3.859 | 93 | 94 |
| switch2 | ether5 | -0.142 | 3.859 | 50 | 51 |
| switch2 | host1 | -0.142 | 3.859 | 52 | 52 |
| switch2 | host2 | -0.142 | 3.859 | 93 | 94 |
| switch2 | host3 | -0.142 | 3.859 | 50 | 51 |
| switch2 | mgmt | -0.142 | 3.859 | 259 | 206 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.858 | 7.858 | 30 | 21 |
| switch1 | ether2 | 3.858 | 7.858 | 6 | 6 |
| switch1 | ether3 | 3.858 | 7.858 | 32 | 31 |
| switch1 | ether4 | 3.858 | 7.858 | 2 | 3 |
| switch1 | ether5 | 3.858 | 7.858 | 31 | 32 |
| switch1 | host1 | 3.858 | 7.858 | 32 | 31 |
| switch1 | host2 | 3.858 | 7.858 | 2 | 3 |
| switch1 | host3 | 3.858 | 7.858 | 31 | 32 |
| switch1 | mgmt | 3.858 | 7.858 | 30 | 21 |
| switch2 | ether1 | 3.859 | 7.859 | 32 | 26 |
| switch2 | ether2 | 3.859 | 7.859 | 8 | 8 |
| switch2 | ether3 | 3.859 | 7.859 | 41 | 42 |
| switch2 | ether4 | 3.859 | 7.859 | 80 | 80 |
| switch2 | ether5 | 3.859 | 7.859 | 42 | 42 |
| switch2 | host1 | 3.859 | 7.859 | 41 | 42 |
| switch2 | host2 | 3.859 | 7.859 | 80 | 80 |
| switch2 | host3 | 3.859 | 7.859 | 42 | 42 |
| switch2 | mgmt | 3.859 | 7.859 | 32 | 26 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.858 | 35.926 | 502 | 339 |
| switch1 | ether2 | 7.858 | 35.926 | 48 | 43 |
| switch1 | ether3 | 7.858 | 35.926 | 139 | 189 |
| switch1 | ether4 | 7.858 | 35.926 | 26 | 20 |
| switch1 | ether5 | 7.858 | 35.926 | 139 | 137 |
| switch1 | bridge | 7.858 | 35.926 | 10 | 2 |
| switch1 | host1 | 7.858 | 35.926 | 139 | 189 |
| switch1 | host2 | 7.858 | 35.926 | 26 | 20 |
| switch1 | host3 | 7.858 | 35.926 | 139 | 137 |
| switch1 | lo | 7.858 | 35.926 | 1 | 1 |
| switch1 | mgmt | 7.858 | 35.926 | 474 | 316 |
| switch2 | ether1 | 7.859 | 35.862 | 430 | 336 |
| switch2 | ether2 | 7.859 | 35.862 | 48 | 57 |
| switch2 | ether3 | 7.859 | 35.862 | 365 | 363 |
| switch2 | ether4 | 7.859 | 35.862 | 575 | 569 |
| switch2 | ether5 | 7.859 | 35.862 | 370 | 360 |
| switch2 | bridge | 7.859 | 35.862 | 4 | 5 |
| switch2 | host1 | 7.859 | 35.862 | 365 | 363 |
| switch2 | host2 | 7.859 | 35.862 | 575 | 569 |
| switch2 | host3 | 7.859 | 35.862 | 370 | 360 |
| switch2 | lo | 7.859 | 35.862 | 1 | 1 |
| switch2 | mgmt | 7.859 | 35.862 | 431 | 335 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 37 samples, 0 unreachable, longest interval 1.00037 s.
- host2 · 37 samples, 0 unreachable, longest interval 1.00029 s.
- host3 · 37 samples, 0 unreachable, longest interval 1.00016 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.141 | 3.860 | 42 | 41 |
| host1 | eth2 | -0.141 | 3.860 | 42 | 42 |
| host2 | eth1 | -0.140 | 3.860 | 4 | 4 |
| host2 | eth2 | -0.140 | 3.860 | 80 | 79 |
| host3 | eth1 | -0.139 | 3.861 | 42 | 42 |
| host3 | eth2 | -0.139 | 3.861 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.860 | 7.860 | 43 | 44 |
| host1 | eth2 | 3.860 | 7.860 | 43 | 42 |
| host2 | eth1 | 3.860 | 7.861 | 4 | 3 |
| host2 | eth2 | 3.860 | 7.861 | 82 | 82 |
| host3 | eth1 | 3.861 | 7.862 | 44 | 43 |
| host3 | eth2 | 3.861 | 7.862 | 43 | 43 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.860 | 35.863 | 233 | 157 |
| host1 | eth2 | 7.860 | 35.863 | 363 | 365 |
| host2 | eth1 | 7.861 | 35.864 | 27 | 32 |
| host2 | eth2 | 7.861 | 35.864 | 569 | 575 |
| host3 | eth1 | 7.862 | 35.864 | 161 | 157 |
| host3 | eth2 | 7.862 | 35.864 | 360 | 370 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.591399 to 37.8326 s, switch2 -0.565007 to 37.8699 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.316 | test | switch-reboot started in lab small-mlag-rstp |
| -0.614 | state | lab state before the test, try 1: pass |
| -0.591 | switch1 log | script,info networka switch-reboot start |
| -0.565 | switch2 log | script,info networka switch-reboot start |
| -0.561 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.143 | state | check before the steps: pass |
| -0.143 | state | Both switches show MLAG connected. pass |
| -0.143 | state | Both switches run RSTP. pass |
| -0.143 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.143 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.143 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.143 | state | watching MLAG state on switch1, switch2 |
| -0.143 | state | watching host bonds on host1, host2, host3 |
| -0.142 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.142 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.141 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e4:6e:02 |
| -0.141 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e4:6e:02 |
| -0.140 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e4:6e:03 |
| -0.140 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e4:6e:03 |
| -0.139 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e4:6e:04 |
| -0.139 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e4:6e:04 |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:eth2 |
| -0.064 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at host3:eth1 |
| -0.063 | capture | started at host3:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.014 | quiet window | clean |
| 4.014 | step | Baseline |
| 8.014 | step | Reboot switch1 |
| 8.113 | reboot | dispatching the reboot to switch1 |
| 8.155 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.155 | switch2 log | bridge,warning "bridge" peer link down |
| 8.156 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.156 | switch1 log | bridge,warning "bridge" peer link down |
| 8.157 | reboot | switch1 command returned: accepted |
| 8.314 | host1-to-host3 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 24 of 28, host1:eth2 4 of 28, host2:eth2 0 of 28, host3:eth1 0 of 28, host3:eth2 4 of 28; lost replies seen at host1:eth1 0 of 28, host1:eth2 0 of 28, host2:eth2 0 of 28, host3:eth1 4 of 28, host3:eth2 0 of 28 |
| 8.859 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.859 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.861 | host1 eth1 | eligible yes → no; between 9.860 and 10.915 s |
| 10.861 | host2 eth1 | eligible yes → no; between 9.861 and 10.907 s |
| 11.862 | host3 eth1 | eligible yes → no; between 10.861 and 11.916 s |
| 13.861 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:e4:6e:02 → 00:00:00:00:00:00; between 12.861 and 13.926 s |
| 13.862 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:e4:6e:03 → 00:00:00:00:00:00; between 12.861 and 13.916 s |
| 14.862 | host3 eth1 | aggregator 1 → 2, partner system 52:54:00:e4:6e:04 → 00:00:00:00:00:00; between 13.862 and 14.917 s |
| 14.866 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.861 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:e4:6e:02; between 14.861 and 15.911 s |
| 15.862 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:e4:6e:03; between 14.861 and 15.908 s |
| 15.862 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:e4:6e:04; between 14.862 and 15.912 s |
| 15.975 | switch1 log | bridge,stp host1:0  becomes Designated |
| 15.975 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 15.975 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 15.975 | switch1 log | bridge,stp host1:0  learning |
| 15.975 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 15.975 | switch1 log | bridge,stp host1:0  forwarding |
| 15.975 | switch1 log | bridge,stp host2:0  becomes Designated |
| 15.975 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.975 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 15.975 | switch1 log | bridge,stp host2:0  learning |
| 15.975 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 15.975 | switch1 log | bridge,stp host2:0  forwarding |
| 15.975 | switch1 log | bridge,stp host3:0  becomes Designated |
| 15.975 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 15.975 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 15.975 | switch1 log | bridge,stp host3:0  learning |
| 15.975 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 15.975 | switch1 log | bridge,stp host3:0  forwarding |
| 15.975 | switch1 log | interface,info lo link up |
| 15.975 | switch1 log | interface,info mgmt link up |
| 15.975 | switch1 log | interface,info host1 link up |
| 15.975 | switch1 log | interface,info host2 link up |
| 15.975 | switch1 log | interface,info host3 link up |
| 17.570 | host1-to-host3 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.617 to 5.824 s, request absent at destination; lost requests seen at host1:eth1 55 of 55, host1:eth2 0 of 55, host2:eth2 0 of 55, host3:eth1 0 of 55, host3:eth2 0 of 55 |
| 18.100 | recovery | full lab state after reboot of switch1: fail |
| 20.612 | switch1 log | bridge,warning "bridge" peer link down |
| 23.156 | switch1 log | bridge,stp ether2:0  learning |
| 23.156 | switch2 log | bridge,stp ether2:0  learning |
| 23.157 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.158 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.158 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.158 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.162 | switch1 log | interface,info host1 link down |
| 23.162 | switch1 log | interface,info host1 link up |
| 23.167 | switch1 log | interface,info host2 link down |
| 23.167 | switch1 log | interface,info host2 link up |
| 23.172 | switch1 log | interface,info host3 link down |
| 23.172 | switch1 log | interface,info host3 link up |
| 23.173 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.185 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.187 | switch1 log | bridge,stp host1:0  becomes Designated |
| 23.187 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.187 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.187 | switch1 log | bridge,stp host1:0  learning |
| 23.187 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.187 | switch1 log | bridge,stp host1:0  forwarding |
| 23.189 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.189 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.189 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.189 | switch1 log | bridge,stp host2:0  learning |
| 23.189 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.189 | switch1 log | bridge,stp host2:0  forwarding |
| 23.195 | switch1 log | bridge,stp host3:0  becomes Designated |
| 23.195 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 23.195 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 23.196 | switch1 log | bridge,stp host3:0  learning |
| 23.196 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 23.196 | switch1 log | bridge,stp host3:0  forwarding |
| 23.861 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.862 | host1 eth1 | eligible no → yes; between 22.862 and 23.917 s |
| 23.862 | host2 eth1 | eligible no → yes; between 22.862 and 23.917 s |
| 23.863 | host3 eth1 | eligible no → yes; between 22.862 and 23.908 s |
| 23.925 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.652 | recovery | full lab state after reboot of switch1: fail |
| 25.186 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.921 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 31.255 | recovery | full lab state after reboot of switch1: pass |
| 36.255 | state | MLAG-state sampling stopped |
| 36.255 | state | host-bond sampling stopped |
| 36.256 | steps | last step ended |
| 37.284 | state | check after the steps: pass |
| 37.284 | state | Both switches show MLAG connected. pass |
| 37.284 | state | Both switches run RSTP. pass |
| 37.284 | state | Both MLAG peers are the RSTP root bridge. pass |
| 37.284 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 37.284 | state | Both cables of every host are eligible in its LACP bond. pass |
| 37.284 | streams | measurement ended; captures wait for final replies |
| 37.796 | stopped | captures and streams stopped |
| 37.833 | switch1 log | script,info networka switch-reboot end |
| 37.870 | switch2 log | script,info networka switch-reboot end |
| 37.872 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
