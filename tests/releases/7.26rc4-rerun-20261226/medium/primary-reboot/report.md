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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 78 at one ping every 100 ms | 5.61602 to 5.82402 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 78 at one ping every 100 ms | 5.72002 to 5.92802 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 80 at one ping every 100 ms | 5.71902 to 5.92802 s | fail |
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

- Uptime before dispatch was 51 s. The switch reported 5 s at +8.37627 s.
- Full lab state was pass at +19.9625 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 193 frames (94 from 52:54:00:56:ee:01, 99 from 52:54:00:a0:f0:01), most in 10 s: 67, from 22.6781 s (Reboot switch1), most in 1 s: 31 · pass.
- switch2:eth1 · 193 frames (94 from 52:54:00:56:ee:01, 99 from 52:54:00:a0:f0:01), most in 10 s: 67, from 22.6781 s (Reboot switch1), most in 1 s: 31 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 43 samples, 2 unreachable, longest interval 5.008 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00231 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00031 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 8.851 s; first unreachable sample: switch1 at 8.851 s; traffic back: host1-to-host2 at 23.275 s, host2-to-host1 at 23.291 s, host1-via-switch1-to-host2 at 23.291 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.150 | 3.850 | 127 | 94 |
| switch1 | ether2 | -0.150 | 3.850 | 11 | 15 |
| switch1 | ether3 | -0.150 | 3.850 | 92 | 33 |
| switch1 | ether4 | -0.150 | 3.850 | 33 | 92 |
| switch1 | access-switch | -0.150 | 3.850 | 92 | 33 |
| switch1 | host2 | -0.150 | 3.850 | 33 | 92 |
| switch1 | mgmt | -0.150 | 3.850 | 127 | 93 |
| switch2 | ether1 | -0.150 | 3.853 | 31 | 30 |
| switch2 | ether2 | -0.150 | 3.853 | 8 | 9 |
| switch2 | ether3 | -0.150 | 3.853 | 41 | 115 |
| switch2 | ether4 | -0.150 | 3.853 | 115 | 41 |
| switch2 | access-switch | -0.150 | 3.853 | 41 | 115 |
| switch2 | host2 | -0.150 | 3.853 | 115 | 41 |
| switch2 | mgmt | -0.150 | 3.853 | 31 | 29 |
| access-switch | ether1 | -0.150 | 3.851 | 32 | 29 |
| access-switch | ether2 | -0.150 | 3.851 | 41 | 116 |
| access-switch | ether3 | -0.150 | 3.851 | 115 | 41 |
| access-switch | ether4 | -0.150 | 3.851 | 149 | 148 |
| access-switch | mgmt | -0.150 | 3.851 | 32 | 28 |
| access-switch | uplink | -0.150 | 3.851 | 156 | 157 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.850 | 7.851 | 30 | 28 |
| switch1 | ether2 | 3.850 | 7.851 | 10 | 10 |
| switch1 | ether3 | 3.850 | 7.851 | 122 | 43 |
| switch1 | ether4 | 3.850 | 7.851 | 44 | 122 |
| switch1 | access-switch | 3.850 | 7.851 | 122 | 43 |
| switch1 | host2 | 3.850 | 7.851 | 44 | 122 |
| switch1 | mgmt | 3.850 | 7.851 | 30 | 28 |
| switch2 | ether1 | 3.853 | 7.854 | 32 | 30 |
| switch2 | ether2 | 3.853 | 7.854 | 10 | 10 |
| switch2 | ether3 | 3.853 | 7.854 | 44 | 120 |
| switch2 | ether4 | 3.853 | 7.854 | 120 | 45 |
| switch2 | access-switch | 3.853 | 7.854 | 44 | 120 |
| switch2 | host2 | 3.853 | 7.854 | 120 | 45 |
| switch2 | mgmt | 3.853 | 7.854 | 32 | 30 |
| access-switch | ether1 | 3.851 | 7.851 | 29 | 28 |
| access-switch | ether2 | 3.851 | 7.851 | 42 | 119 |
| access-switch | ether3 | 3.851 | 7.851 | 120 | 44 |
| access-switch | ether4 | 3.851 | 7.851 | 156 | 156 |
| access-switch | mgmt | 3.851 | 7.851 | 29 | 28 |
| access-switch | uplink | 3.851 | 7.851 | 162 | 163 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.851 | 43.932 | 389 | 317 |
| switch1 | ether2 | 7.851 | 43.932 | 73 | 68 |
| switch1 | ether3 | 7.851 | 43.932 | 629 | 286 |
| switch1 | ether4 | 7.851 | 43.932 | 236 | 735 |
| switch1 | access-switch | 7.851 | 43.932 | 629 | 286 |
| switch1 | bridge | 7.851 | 43.932 | 10 | 0 |
| switch1 | host2 | 7.851 | 43.932 | 236 | 735 |
| switch1 | lo | 7.851 | 43.932 | 1 | 1 |
| switch1 | mgmt | 7.851 | 43.932 | 363 | 299 |
| switch2 | ether1 | 7.854 | 43.857 | 343 | 307 |
| switch2 | ether2 | 7.854 | 43.857 | 77 | 82 |
| switch2 | ether3 | 7.854 | 43.857 | 582 | 1072 |
| switch2 | ether4 | 7.854 | 43.857 | 1075 | 578 |
| switch2 | access-switch | 7.854 | 43.857 | 582 | 1072 |
| switch2 | bridge | 7.854 | 43.857 | 4 | 0 |
| switch2 | host2 | 7.854 | 43.857 | 1075 | 578 |
| switch2 | lo | 7.854 | 43.857 | 1 | 1 |
| switch2 | mgmt | 7.854 | 43.857 | 344 | 306 |
| access-switch | ether1 | 7.851 | 43.855 | 323 | 286 |
| access-switch | ether2 | 7.851 | 43.855 | 323 | 650 |
| access-switch | ether3 | 7.851 | 43.855 | 1072 | 582 |
| access-switch | ether4 | 7.851 | 43.855 | 1173 | 1314 |
| access-switch | lo | 7.851 | 43.855 | 2 | 2 |
| access-switch | mgmt | 7.851 | 43.855 | 327 | 288 |
| access-switch | uplink | 7.851 | 43.855 | 1395 | 1232 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.932 | 46.932 | 24 | 24 |
| switch1 | ether2 | 43.932 | 46.932 | 11 | 6 |
| switch1 | ether3 | 43.932 | 46.932 | 98 | 33 |
| switch1 | ether4 | 43.932 | 46.932 | 38 | 91 |
| switch1 | access-switch | 43.932 | 46.932 | 98 | 33 |
| switch1 | host2 | 43.932 | 46.932 | 38 | 91 |
| switch1 | lo | 43.932 | 46.932 | 1 | 1 |
| switch1 | mgmt | 43.932 | 46.932 | 26 | 26 |
| switch2 | ether1 | 43.857 | 46.857 | 23 | 22 |
| switch2 | ether2 | 43.857 | 46.857 | 6 | 11 |
| switch2 | ether3 | 43.857 | 46.857 | 32 | 89 |
| switch2 | ether4 | 43.857 | 46.857 | 89 | 32 |
| switch2 | access-switch | 43.857 | 46.857 | 32 | 89 |
| switch2 | host2 | 43.857 | 46.857 | 89 | 32 |
| switch2 | mgmt | 43.857 | 46.857 | 23 | 22 |
| access-switch | ether1 | 43.855 | 46.855 | 24 | 22 |
| access-switch | ether2 | 43.855 | 46.855 | 33 | 97 |
| access-switch | ether3 | 43.855 | 46.855 | 89 | 32 |
| access-switch | ether4 | 43.855 | 46.855 | 120 | 116 |
| access-switch | mgmt | 43.855 | 46.855 | 24 | 22 |
| access-switch | uplink | 43.855 | 46.855 | 122 | 129 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.001 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00111 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.148 | 3.853 | 119 | 42 |
| host2 | eth2 | -0.148 | 3.853 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.853 | 7.853 | 119 | 43 |
| host2 | eth2 | 3.853 | 7.853 | 45 | 121 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.853 | 43.859 | 804 | 247 |
| host2 | eth2 | 7.853 | 43.859 | 579 | 1076 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.859 | 46.859 | 91 | 38 |
| host2 | eth2 | 43.859 | 46.859 | 31 | 89 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.451733 to 48.6246 s, switch1 -0.418764 to 48.6628 s, switch2 -0.382879 to 48.6884 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.451733 to 48.6246 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.451733 to 48.6246 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.382879 to 48.6884 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.026 | test | primary-reboot started in lab medium-mlag |
| -0.490 | state | lab state before the test, try 1: pass |
| -0.452 | access-switch log | script,info networka primary-reboot start |
| -0.419 | switch1 log | script,info networka primary-reboot start |
| -0.383 | switch2 log | script,info networka primary-reboot start |
| -0.381 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.151 | state | check before the steps: pass |
| -0.151 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.151 | state | All three switches run with spanning tree off. pass |
| -0.151 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.151 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.151 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.151 | state | watching host bonds on host1, host2 |
| -0.150 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.150 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.150 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.149 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.148 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a0:f0:03 |
| -0.148 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a0:f0:03 |
| -0.118 | capture | started at access-switch:eth1 |
| -0.118 | capture | started at access-switch:eth2 |
| -0.118 | capture | started at host1:eth1 |
| -0.118 | capture | started at host1:via-switch1 |
| -0.118 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.169 | quiet window | clean |
| 4.169 | step | Baseline |
| 8.169 | step | Reboot switch1 |
| 8.268 | reboot | dispatching the reboot to switch1 |
| 8.304 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.304 | switch2 log | bridge,warning "bridge" peer link down |
| 8.306 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.306 | switch1 log | bridge,warning "bridge" peer link down |
| 8.312 | reboot | switch1 command returned: accepted |
| 8.507 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.496 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 23, access-switch:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 23 of 23; lost replies seen at access-switch:eth1 0 of 23, access-switch:eth2 0 of 23, host2:eth1 23 of 23, host2:eth2 0 of 23 |
| 8.523 | host2-to-host1 | 22 pings lost at one ping every 100 ms, traffic stopped for 2.184 to 2.393 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 22, access-switch:eth2 0 of 22, host2:eth1 22 of 22, host2:eth2 0 of 22 |
| 8.524 | host1-via-switch1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.601 s, request absent at destination; lost requests seen at access-switch:eth1 24 of 24, access-switch:eth2 0 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24 |
| 8.851 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.854 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 10.854 | host2 eth1 | eligible yes → no; between 9.853 and 10.919 s |
| 14.855 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:a0:f0:03 → 00:00:00:00:00:00; between 13.854 and 14.903 s |
| 14.859 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.855 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:a0:f0:03; between 14.855 and 15.920 s |
| 15.975 | switch1 log | interface,info lo link up |
| 15.975 | switch1 log | interface,info mgmt link up |
| 15.975 | switch1 log | interface,info access-switch link up |
| 15.975 | switch1 log | interface,info host2 link up |
| 17.183 | recovery | full lab state after reboot of switch1: fail |
| 17.571 | host2-to-host1 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.928 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 56, access-switch:eth2 0 of 56, host2:eth1 56 of 56, host2:eth2 0 of 56 |
| 17.572 | host1-via-switch1-to-host2 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.719 to 5.928 s, request absent at destination; lost requests seen at access-switch:eth1 56 of 56, access-switch:eth2 0 of 56, host2:eth1 0 of 56, host2:eth2 0 of 56 |
| 17.659 | host1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.616 to 5.824 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 55, access-switch:eth2 55 of 55, host2:eth1 0 of 55, host2:eth2 55 of 55; lost replies seen at access-switch:eth1 0 of 55, access-switch:eth2 0 of 55, host2:eth1 55 of 55, host2:eth2 0 of 55 |
| 20.675 | switch1 log | bridge,warning "bridge" peer link down |
| 22.714 | recovery | full lab state after reboot of switch1: fail |
| 23.315 | switch1 log | interface,info access-switch link down |
| 23.315 | switch1 log | interface,info access-switch link up |
| 23.321 | switch1 log | interface,info host2 link down |
| 23.322 | switch1 log | interface,info host2 link up |
| 23.856 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.856 | host2 eth1 | eligible no → yes; between 22.855 and 23.910 s |
| 23.930 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 28.231 | recovery | full lab state after reboot of switch1: pass |
| 44.231 | step | Reboot recovery |
| 47.232 | state | MLAG-state sampling stopped |
| 47.232 | state | host-bond sampling stopped |
| 47.233 | steps | last step ended |
| 48.074 | state | check after the steps: pass |
| 48.074 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.074 | state | All three switches run with spanning tree off. pass |
| 48.074 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.074 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.074 | streams | measurement ended; captures wait for final replies |
| 48.589 | stopped | captures and streams stopped |
| 48.625 | access-switch log | script,info networka primary-reboot end |
| 48.663 | switch1 log | script,info networka primary-reboot end |
| 48.688 | switch2 log | script,info networka primary-reboot end |
| 48.692 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
