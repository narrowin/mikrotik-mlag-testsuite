# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 73 at one ping every 100 ms | 5.72004 to 5.92802 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 73 at one ping every 100 ms | 5.72002 to 5.92802 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 76 at one ping every 100 ms | 5.82403 to 6.03199 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 56 s. The switch reported 5 s at +8.1583 s.
- Full lab state was pass at +19.8089 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 199 frames (102 from 52:54:00:b7:60:01, 97 from 52:54:00:ba:9e:01), most in 10 s: 67, from 22.5915 s (Reboot switch1), most in 1 s: 31 · pass.
- switch2:eth1 · 199 frames (102 from 52:54:00:b7:60:01, 97 from 52:54:00:ba:9e:01), most in 10 s: 67, from 22.5915 s (Reboot switch1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 43 samples, 2 unreachable, longest interval 5.00673 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00013 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00133 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.853 s; first unreachable sample: switch1 at 8.853 s; traffic back: host1-to-host2 at 23.185 s, host2-to-host1 at 23.185 s, host1-via-switch1-to-host2 at 23.193 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.148 | 3.853 | 31 | 31 |
| switch1 | ether2 | -0.148 | 3.853 | 8 | 8 |
| switch1 | ether3 | -0.148 | 3.853 | 114 | 40 |
| switch1 | ether4 | -0.148 | 3.853 | 40 | 114 |
| switch1 | access-switch | -0.148 | 3.853 | 114 | 40 |
| switch1 | host2 | -0.148 | 3.853 | 40 | 114 |
| switch1 | mgmt | -0.148 | 3.853 | 31 | 30 |
| switch2 | ether1 | -0.148 | 3.852 | 32 | 28 |
| switch2 | ether2 | -0.148 | 3.852 | 8 | 8 |
| switch2 | ether3 | -0.148 | 3.852 | 41 | 115 |
| switch2 | ether4 | -0.148 | 3.852 | 115 | 41 |
| switch2 | access-switch | -0.148 | 3.852 | 41 | 115 |
| switch2 | host2 | -0.148 | 3.852 | 115 | 41 |
| switch2 | mgmt | -0.148 | 3.852 | 32 | 27 |
| access-switch | ether1 | -0.147 | 3.854 | 32 | 28 |
| access-switch | ether2 | -0.147 | 3.854 | 40 | 114 |
| access-switch | ether3 | -0.147 | 3.854 | 115 | 41 |
| access-switch | ether4 | -0.147 | 3.854 | 148 | 148 |
| access-switch | mgmt | -0.147 | 3.854 | 32 | 27 |
| access-switch | uplink | -0.147 | 3.854 | 155 | 155 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.853 | 7.853 | 31 | 30 |
| switch1 | ether2 | 3.853 | 7.853 | 10 | 10 |
| switch1 | ether3 | 3.853 | 7.853 | 119 | 43 |
| switch1 | ether4 | 3.853 | 7.853 | 43 | 119 |
| switch1 | access-switch | 3.853 | 7.853 | 119 | 43 |
| switch1 | host2 | 3.853 | 7.853 | 43 | 119 |
| switch1 | mgmt | 3.853 | 7.853 | 31 | 30 |
| switch2 | ether1 | 3.852 | 7.853 | 32 | 26 |
| switch2 | ether2 | 3.852 | 7.853 | 10 | 10 |
| switch2 | ether3 | 3.852 | 7.853 | 43 | 120 |
| switch2 | ether4 | 3.852 | 7.853 | 119 | 44 |
| switch2 | access-switch | 3.852 | 7.853 | 43 | 120 |
| switch2 | host2 | 3.852 | 7.853 | 119 | 44 |
| switch2 | mgmt | 3.852 | 7.853 | 32 | 26 |
| access-switch | ether1 | 3.854 | 7.854 | 32 | 27 |
| access-switch | ether2 | 3.854 | 7.854 | 43 | 119 |
| access-switch | ether3 | 3.854 | 7.854 | 120 | 43 |
| access-switch | ether4 | 3.854 | 7.854 | 155 | 155 |
| access-switch | mgmt | 3.854 | 7.854 | 32 | 27 |
| access-switch | uplink | 3.854 | 7.854 | 163 | 162 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.853 | 43.089 | 382 | 313 |
| switch1 | ether2 | 7.853 | 43.089 | 72 | 67 |
| switch1 | ether3 | 7.853 | 43.089 | 601 | 277 |
| switch1 | ether4 | 7.853 | 43.089 | 225 | 705 |
| switch1 | access-switch | 7.853 | 43.089 | 601 | 277 |
| switch1 | bridge | 7.853 | 43.089 | 10 | 0 |
| switch1 | host2 | 7.853 | 43.089 | 225 | 705 |
| switch1 | lo | 7.853 | 43.089 | 1 | 1 |
| switch1 | mgmt | 7.853 | 43.089 | 356 | 296 |
| switch2 | ether1 | 7.853 | 43.856 | 341 | 308 |
| switch2 | ether2 | 7.853 | 43.856 | 80 | 89 |
| switch2 | ether3 | 7.853 | 43.856 | 593 | 1077 |
| switch2 | ether4 | 7.853 | 43.856 | 1081 | 589 |
| switch2 | access-switch | 7.853 | 43.856 | 593 | 1077 |
| switch2 | bridge | 7.853 | 43.856 | 4 | 0 |
| switch2 | host2 | 7.853 | 43.856 | 1081 | 589 |
| switch2 | lo | 7.853 | 43.856 | 1 | 1 |
| switch2 | mgmt | 7.853 | 43.856 | 343 | 308 |
| access-switch | ether1 | 7.854 | 43.859 | 324 | 304 |
| access-switch | ether2 | 7.854 | 43.859 | 321 | 652 |
| access-switch | ether3 | 7.854 | 43.859 | 1076 | 593 |
| access-switch | ether4 | 7.854 | 43.859 | 1183 | 1314 |
| access-switch | lo | 7.854 | 43.859 | 2 | 2 |
| access-switch | mgmt | 7.854 | 43.859 | 328 | 306 |
| access-switch | uplink | 7.854 | 43.859 | 1397 | 1245 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.089 | 46.089 | 22 | 22 |
| switch1 | ether2 | 43.089 | 46.089 | 13 | 8 |
| switch1 | ether3 | 43.089 | 46.089 | 95 | 31 |
| switch1 | ether4 | 43.089 | 46.089 | 37 | 90 |
| switch1 | access-switch | 43.089 | 46.089 | 95 | 31 |
| switch1 | host2 | 43.089 | 46.089 | 37 | 90 |
| switch1 | lo | 43.089 | 46.089 | 1 | 1 |
| switch1 | mgmt | 43.089 | 46.089 | 24 | 24 |
| switch2 | ether1 | 43.856 | 46.857 | 24 | 22 |
| switch2 | ether2 | 43.856 | 46.857 | 6 | 11 |
| switch2 | ether3 | 43.856 | 46.857 | 32 | 89 |
| switch2 | ether4 | 43.856 | 46.857 | 89 | 32 |
| switch2 | access-switch | 43.856 | 46.857 | 32 | 89 |
| switch2 | host2 | 43.856 | 46.857 | 89 | 32 |
| switch2 | mgmt | 43.856 | 46.857 | 24 | 22 |
| access-switch | ether1 | 43.859 | 46.860 | 27 | 23 |
| access-switch | ether2 | 43.859 | 46.860 | 32 | 95 |
| access-switch | ether3 | 43.859 | 46.860 | 90 | 32 |
| access-switch | ether4 | 43.859 | 46.860 | 120 | 116 |
| access-switch | mgmt | 43.859 | 46.860 | 27 | 23 |
| access-switch | uplink | 43.859 | 46.860 | 122 | 127 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.001 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00327 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.144 | 3.860 | 118 | 42 |
| host2 | eth2 | -0.144 | 3.860 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.860 | 7.862 | 121 | 43 |
| host2 | eth2 | 3.860 | 7.862 | 45 | 122 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.862 | 43.866 | 792 | 250 |
| host2 | eth2 | 7.862 | 43.866 | 590 | 1080 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.866 | 46.867 | 90 | 37 |
| host2 | eth2 | 43.866 | 46.867 | 31 | 90 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.461518 to 48.4025 s, switch1 -0.429759 to 48.4296 s, switch2 -0.387284 to 48.4604 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.461518 to 48.4025 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.461518 to 48.4025 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.387284 to 48.4604 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.999 | test | primary-reboot started in lab medium-mlag |
| -0.483 | state | lab state before the test, try 1: pass |
| -0.462 | access-switch log | script,info networka primary-reboot start |
| -0.430 | switch1 log | script,info networka primary-reboot start |
| -0.387 | switch2 log | script,info networka primary-reboot start |
| -0.385 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.150 | state | check before the steps: pass |
| -0.150 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.150 | state | All three switches run with spanning tree off. pass |
| -0.150 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.150 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.149 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.149 | state | watching host bonds on host1, host2 |
| -0.148 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.148 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.147 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.146 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.144 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:60:03 |
| -0.144 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:b7:60:03 |
| -0.116 | capture | started at access-switch:eth1 |
| -0.116 | capture | started at access-switch:eth2 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.121 | quiet window | clean |
| 4.121 | step | Baseline |
| 8.122 | step | Reboot switch1 |
| 8.205 | reboot | dispatching the reboot to switch1 |
| 8.243 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.243 | switch2 log | bridge,warning "bridge" peer link down |
| 8.244 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.244 | switch1 log | bridge,warning "bridge" peer link down |
| 8.248 | reboot | switch1 command returned: accepted |
| 8.417 | host1-to-host2 | 17 pings lost at one ping every 100 ms, traffic stopped for 1.665 to 1.871 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 17, access-switch:eth2 17 of 17, host2:eth1 0 of 17, host2:eth2 17 of 17; lost replies seen at access-switch:eth1 0 of 17, access-switch:eth2 0 of 17, host2:eth1 17 of 17, host2:eth2 0 of 17 |
| 8.417 | host2-to-host1 | 17 pings lost at one ping every 100 ms, traffic stopped for 1.665 to 1.871 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 17, access-switch:eth2 0 of 17, host2:eth1 17 of 17, host2:eth2 0 of 17 |
| 8.425 | host1-via-switch1-to-host2 | 19 pings lost at one ping every 100 ms, traffic stopped for 1.872 to 2.08 s, request absent at destination; lost requests seen at access-switch:eth1 19 of 19, access-switch:eth2 0 of 19, host2:eth1 0 of 19, host2:eth2 0 of 19 |
| 8.853 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.853 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 10.862 | host2 eth1 | eligible yes → no; between 9.862 and 10.908 s |
| 13.863 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:b7:60:03 → 00:00:00:00:00:00; between 12.862 and 13.917 s |
| 14.860 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.863 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:b7:60:03; between 14.862 and 15.928 s |
| 16.891 | recovery | full lab state after reboot of switch1: fail |
| 17.369 | host1-via-switch1-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.824 to 6.032 s, request absent at destination; lost requests seen at access-switch:eth1 57 of 57, access-switch:eth2 0 of 57, host2:eth1 0 of 57, host2:eth2 0 of 57 |
| 17.465 | host1-to-host2 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.928 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 56, access-switch:eth2 56 of 56, host2:eth1 0 of 56, host2:eth2 56 of 56; lost replies seen at access-switch:eth1 0 of 56, access-switch:eth2 0 of 56, host2:eth1 56 of 56, host2:eth2 0 of 56 |
| 17.465 | host2-to-host1 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.928 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 56, access-switch:eth2 0 of 56, host2:eth1 56 of 56, host2:eth2 0 of 56 |
| 20.592 | switch1 log | bridge,warning "bridge" peer link down |
| 22.421 | recovery | full lab state after reboot of switch1: fail |
| 23.246 | switch1 log | interface,info access-switch link down |
| 23.246 | switch1 log | interface,info access-switch link up |
| 23.250 | switch1 log | interface,info host2 link down |
| 23.252 | switch1 log | interface,info host2 link up |
| 23.854 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.863 | host2 eth1 | eligible no → yes; between 22.863 and 23.918 s |
| 24.087 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.014 | recovery | full lab state after reboot of switch1: pass |
| 44.014 | step | Reboot recovery |
| 47.015 | state | MLAG-state sampling stopped |
| 47.015 | state | host-bond sampling stopped |
| 47.015 | steps | last step ended |
| 47.848 | state | check after the steps: pass |
| 47.848 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.848 | state | All three switches run with spanning tree off. pass |
| 47.848 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.848 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.848 | streams | measurement ended; captures wait for final replies |
| 48.360 | stopped | captures and streams stopped |
| 48.403 | access-switch log | script,info networka primary-reboot end |
| 48.430 | switch1 log | script,info networka primary-reboot end |
| 48.460 | switch2 log | script,info networka primary-reboot end |
| 48.464 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
