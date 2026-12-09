# PASS — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 28 at one ping every 100 ms | 2.80705 to 3.01702 s | pass |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 28 at one ping every 100 ms | 2.80803 to 3.01582 s | pass |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 31 at one ping every 100 ms | 3.01602 to 3.22385 s | pass |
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

- Uptime before dispatch was 43 s. The switch reported 5 s at +9.17986 s.
- Full lab state was pass at +15.2107 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 2 unreachable, longest interval 5.00781 s.
- switch2 · 43 samples, 0 unreachable, longest interval 1.00037 s.
- access-switch · 43 samples, 0 unreachable, longest interval 1.00032 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: access-switch None at 8.872 s; first unreachable sample: switch1 at 8.871 s; traffic back: host1-to-host2 at 11.123 s, host2-to-host1 at 11.123 s, host1-via-switch1-to-host2 at 11.331 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.130 | 3.870 | 33 | 30 |
| switch1 | ether2 | -0.130 | 3.870 | 8 | 8 |
| switch1 | ether3 | -0.130 | 3.870 | 111 | 39 |
| switch1 | ether4 | -0.130 | 3.870 | 39 | 112 |
| switch1 | access-switch | -0.130 | 3.870 | 111 | 39 |
| switch1 | host2 | -0.130 | 3.870 | 39 | 112 |
| switch1 | mgmt | -0.130 | 3.870 | 32 | 28 |
| switch2 | ether1 | -0.130 | 3.871 | 112 | 79 |
| switch2 | ether2 | -0.130 | 3.871 | 12 | 12 |
| switch2 | ether3 | -0.130 | 3.871 | 32 | 91 |
| switch2 | ether4 | -0.130 | 3.871 | 90 | 32 |
| switch2 | access-switch | -0.130 | 3.871 | 32 | 91 |
| switch2 | host2 | -0.130 | 3.871 | 90 | 32 |
| switch2 | mgmt | -0.130 | 3.871 | 112 | 78 |
| access-switch | ether1 | -0.129 | 3.871 | 109 | 73 |
| access-switch | ether2 | -0.129 | 3.871 | 36 | 91 |
| access-switch | ether3 | -0.129 | 3.871 | 94 | 33 |
| access-switch | ether4 | -0.129 | 3.871 | 119 | 116 |
| access-switch | mgmt | -0.129 | 3.871 | 110 | 74 |
| access-switch | uplink | -0.129 | 3.871 | 130 | 124 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.870 | 7.871 | 32 | 31 |
| switch1 | ether2 | 3.870 | 7.871 | 10 | 10 |
| switch1 | ether3 | 3.870 | 7.871 | 122 | 44 |
| switch1 | ether4 | 3.870 | 7.871 | 44 | 122 |
| switch1 | access-switch | 3.870 | 7.871 | 122 | 44 |
| switch1 | host2 | 3.870 | 7.871 | 44 | 122 |
| switch1 | mgmt | 3.870 | 7.871 | 32 | 31 |
| switch2 | ether1 | 3.871 | 7.871 | 32 | 31 |
| switch2 | ether2 | 3.871 | 7.871 | 10 | 10 |
| switch2 | ether3 | 3.871 | 7.871 | 43 | 121 |
| switch2 | ether4 | 3.871 | 7.871 | 121 | 44 |
| switch2 | access-switch | 3.871 | 7.871 | 43 | 121 |
| switch2 | host2 | 3.871 | 7.871 | 121 | 44 |
| switch2 | mgmt | 3.871 | 7.871 | 31 | 30 |
| access-switch | ether1 | 3.871 | 7.872 | 30 | 27 |
| access-switch | ether2 | 3.871 | 7.872 | 42 | 118 |
| access-switch | ether3 | 3.871 | 7.872 | 118 | 42 |
| access-switch | ether4 | 3.871 | 7.872 | 154 | 154 |
| access-switch | mgmt | 3.871 | 7.872 | 29 | 26 |
| access-switch | uplink | 3.871 | 7.872 | 160 | 160 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.871 | 39.105 | 318 | 260 |
| switch1 | ether2 | 7.871 | 39.105 | 72 | 68 |
| switch1 | ether3 | 7.871 | 39.105 | 588 | 213 |
| switch1 | ether4 | 7.871 | 39.105 | 214 | 583 |
| switch1 | access-switch | 7.871 | 39.105 | 588 | 213 |
| switch1 | bridge | 7.871 | 39.105 | 7 | 0 |
| switch1 | host2 | 7.871 | 39.105 | 214 | 583 |
| switch1 | mgmt | 7.871 | 39.105 | 290 | 241 |
| switch2 | ether1 | 7.871 | 38.875 | 288 | 257 |
| switch2 | ether2 | 7.871 | 38.875 | 89 | 77 |
| switch2 | ether3 | 7.871 | 38.875 | 564 | 978 |
| switch2 | ether4 | 7.871 | 38.875 | 981 | 562 |
| switch2 | access-switch | 7.871 | 38.875 | 564 | 978 |
| switch2 | bridge | 7.871 | 38.875 | 2 | 0 |
| switch2 | host2 | 7.871 | 38.875 | 981 | 562 |
| switch2 | mgmt | 7.871 | 38.875 | 289 | 257 |
| access-switch | ether1 | 7.872 | 38.876 | 271 | 252 |
| access-switch | ether2 | 7.872 | 38.876 | 258 | 614 |
| access-switch | ether3 | 7.872 | 38.876 | 978 | 564 |
| access-switch | ether4 | 7.872 | 38.876 | 1121 | 1173 |
| access-switch | mgmt | 7.872 | 38.876 | 272 | 252 |
| access-switch | uplink | 7.872 | 38.876 | 1236 | 1178 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 39.105 | 42.106 | 26 | 22 |
| switch1 | ether2 | 39.105 | 42.106 | 6 | 6 |
| switch1 | ether3 | 39.105 | 42.106 | 90 | 32 |
| switch1 | ether4 | 39.105 | 42.106 | 32 | 90 |
| switch1 | access-switch | 39.105 | 42.106 | 90 | 32 |
| switch1 | host2 | 39.105 | 42.106 | 32 | 90 |
| switch1 | mgmt | 39.105 | 42.106 | 26 | 22 |
| switch2 | ether1 | 38.875 | 41.876 | 24 | 23 |
| switch2 | ether2 | 38.875 | 41.876 | 6 | 6 |
| switch2 | ether3 | 38.875 | 41.876 | 31 | 90 |
| switch2 | ether4 | 38.875 | 41.876 | 89 | 31 |
| switch2 | access-switch | 38.875 | 41.876 | 31 | 90 |
| switch2 | host2 | 38.875 | 41.876 | 89 | 31 |
| switch2 | mgmt | 38.875 | 41.876 | 24 | 23 |
| access-switch | ether1 | 38.876 | 41.876 | 23 | 22 |
| access-switch | ether2 | 38.876 | 41.876 | 31 | 90 |
| access-switch | ether3 | 38.876 | 41.876 | 90 | 31 |
| access-switch | ether4 | 38.876 | 41.876 | 116 | 116 |
| access-switch | mgmt | 38.876 | 41.876 | 23 | 22 |
| access-switch | uplink | 38.876 | 41.876 | 121 | 121 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 43 samples, 0 unreachable, longest interval 1.0008 s.
- host2 · 43 samples, 0 unreachable, longest interval 1.00081 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.129 | 3.872 | 118 | 42 |
| host2 | eth2 | -0.129 | 3.872 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.872 | 7.872 | 122 | 43 |
| host2 | eth2 | 3.872 | 7.872 | 46 | 123 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.872 | 38.876 | 671 | 226 |
| host2 | eth2 | 7.872 | 38.876 | 560 | 979 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 38.876 | 41.876 | 90 | 32 |
| host2 | eth2 | 38.876 | 41.876 | 31 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.235 | test | primary-reboot started in lab medium-mlag |
| -0.747 | state | lab state before the test, try 1: pass |
| -0.725 | access-switch log | script,info networka primary-reboot start |
| -0.693 | switch1 log | script,info networka primary-reboot start |
| -0.665 | switch2 log | script,info networka primary-reboot start |
| -0.664 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.131 | state | check before the steps: pass |
| -0.131 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.131 | state | All three switches run with spanning tree off. pass |
| -0.131 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.131 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.130 | state | watching host bonds on host1, host2 |
| -0.130 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.130 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.129 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:47:e2:03 |
| -0.129 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:47:e2:03 |
| -0.129 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.111 | capture | started at access-switch:eth1 |
| -0.111 | capture | started at access-switch:eth2 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:via-switch1 |
| -0.061 | capture | started at host1:via-switch2 |
| -0.061 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.008 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.011 | quiet window | clean |
| 4.011 | step | Baseline |
| 8.012 | step | Reboot switch1 |
| 8.089 | reboot | dispatching the reboot to switch1 |
| 8.133 | reboot | switch1 command returned: accepted |
| 8.315 | host1-via-switch1-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.224 s, request absent at destination; lost requests seen at access-switch:eth1 30 of 30, access-switch:eth2 0 of 30, host2:eth1 0 of 30, host2:eth2 0 of 30 |
| 8.315 | host2-to-host1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 28, access-switch:eth2 0 of 28, host2:eth1 28 of 28, host2:eth2 0 of 28 |
| 8.316 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.807 to 3.017 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 28, access-switch:eth2 28 of 28, host2:eth1 0 of 28, host2:eth2 28 of 28; lost replies seen at access-switch:eth1 0 of 28, access-switch:eth2 0 of 28, host2:eth1 28 of 28, host2:eth2 0 of 28 |
| 8.871 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 11.873 | host2 eth1 | eligible yes → no; between 10.873 and 11.928 s |
| 14.874 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:47:e2:03 → 00:00:00:00:00:00; between 13.873 and 14.920 s |
| 14.879 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 16.562 | switch2 log | bridge,warning "bridge" peer disconnected |
| 16.562 | switch2 log | bridge,warning "bridge" peer link down |
| 16.874 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:47:e2:03; between 15.873 and 16.928 s |
| 17.792 | recovery | full lab state after reboot of switch1: fail |
| 19.131 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 19.874 | host2 eth1 | eligible no → yes; between 18.874 and 19.928 s |
| 23.300 | recovery | full lab state after reboot of switch1: pass |
| 39.300 | step | Reboot recovery |
| 42.301 | state | MLAG-state sampling stopped |
| 42.301 | state | host-bond sampling stopped |
| 42.301 | steps | last step ended |
| 43.426 | state | check after the steps: pass |
| 43.426 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 43.426 | state | All three switches run with spanning tree off. pass |
| 43.426 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 43.426 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 43.426 | streams | measurement ended; captures wait for final replies |
| 43.942 | stopped | captures and streams stopped |
| 43.963 | access-switch log | script,info networka primary-reboot end |
| 43.987 | switch1 log | script,info networka primary-reboot end |
| 44.029 | switch2 log | script,info networka primary-reboot end |
| 44.032 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
