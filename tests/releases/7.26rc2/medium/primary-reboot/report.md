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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 141 at one ping every 100 ms | 14.248 to 14.456 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 66 at one ping every 100 ms | at least 6.4237 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 136 at one ping every 100 ms | 14.041 to 14.249 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | 138 at one ping every 100 ms | 13.936 to 14.144 s | fail |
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

- Uptime before dispatch was 55 s. The switch reported 4 s at +7.12976 s.
- Full lab state was pass at +18.6988 s, against a 60 s limit.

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
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 43 samples, 2 unreachable, longest interval 5.00741 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00016 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.0008 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.860 s; first unreachable sample: switch1 at 8.859 s; traffic back: host1-to-host2 at 22.667 s, host2-to-host1 at 14.843 s, host1-via-switch1-to-host2 at 22.460 s, host1-via-switch2-to-host2 at 22.467 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.141 | 3.859 | 50 | 47 |
| switch1 | ether2 | -0.141 | 3.859 | 10 | 10 |
| switch1 | ether3 | -0.141 | 3.859 | 100 | 36 |
| switch1 | ether4 | -0.141 | 3.859 | 36 | 100 |
| switch1 | access-switch | -0.141 | 3.859 | 100 | 36 |
| switch1 | host2 | -0.141 | 3.859 | 36 | 100 |
| switch1 | mgmt | -0.141 | 3.859 | 50 | 46 |
| switch2 | ether1 | -0.141 | 3.859 | 55 | 51 |
| switch2 | ether2 | -0.141 | 3.859 | 10 | 10 |
| switch2 | ether3 | -0.141 | 3.859 | 34 | 97 |
| switch2 | ether4 | -0.141 | 3.859 | 97 | 35 |
| switch2 | access-switch | -0.141 | 3.859 | 34 | 97 |
| switch2 | host2 | -0.141 | 3.859 | 97 | 35 |
| switch2 | mgmt | -0.141 | 3.859 | 54 | 49 |
| access-switch | ether1 | -0.140 | 3.860 | 53 | 47 |
| access-switch | ether2 | -0.140 | 3.860 | 35 | 97 |
| access-switch | ether3 | -0.140 | 3.860 | 97 | 34 |
| access-switch | ether4 | -0.140 | 3.860 | 124 | 124 |
| access-switch | mgmt | -0.140 | 3.860 | 52 | 45 |
| access-switch | uplink | -0.140 | 3.860 | 132 | 131 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.859 | 7.859 | 32 | 27 |
| switch1 | ether2 | 3.859 | 7.859 | 10 | 10 |
| switch1 | ether3 | 3.859 | 7.859 | 117 | 41 |
| switch1 | ether4 | 3.859 | 7.859 | 41 | 117 |
| switch1 | access-switch | 3.859 | 7.859 | 117 | 41 |
| switch1 | host2 | 3.859 | 7.859 | 41 | 117 |
| switch1 | mgmt | 3.859 | 7.859 | 31 | 26 |
| switch2 | ether1 | 3.859 | 7.860 | 31 | 28 |
| switch2 | ether2 | 3.859 | 7.860 | 10 | 10 |
| switch2 | ether3 | 3.859 | 7.860 | 43 | 120 |
| switch2 | ether4 | 3.859 | 7.860 | 120 | 43 |
| switch2 | access-switch | 3.859 | 7.860 | 43 | 120 |
| switch2 | host2 | 3.859 | 7.860 | 120 | 43 |
| switch2 | mgmt | 3.859 | 7.860 | 31 | 28 |
| access-switch | ether1 | 3.860 | 7.861 | 29 | 26 |
| access-switch | ether2 | 3.860 | 7.861 | 42 | 120 |
| access-switch | ether3 | 3.860 | 7.861 | 120 | 43 |
| access-switch | ether4 | 3.860 | 7.861 | 156 | 156 |
| access-switch | mgmt | 3.860 | 7.861 | 29 | 26 |
| access-switch | uplink | 3.860 | 7.861 | 162 | 163 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.859 | 42.869 | 390 | 312 |
| switch1 | ether2 | 7.859 | 42.869 | 70 | 59 |
| switch1 | ether3 | 7.859 | 42.869 | 631 | 433 |
| switch1 | ether4 | 7.859 | 42.869 | 256 | 630 |
| switch1 | access-switch | 7.859 | 42.869 | 631 | 433 |
| switch1 | bridge | 7.859 | 42.869 | 11 | 0 |
| switch1 | host2 | 7.859 | 42.869 | 256 | 630 |
| switch1 | lo | 7.859 | 42.869 | 1 | 1 |
| switch1 | mgmt | 7.859 | 42.869 | 363 | 293 |
| switch2 | ether1 | 7.860 | 42.863 | 330 | 300 |
| switch2 | ether2 | 7.860 | 42.863 | 62 | 77 |
| switch2 | ether3 | 7.860 | 42.863 | 226 | 615 |
| switch2 | ether4 | 7.860 | 42.863 | 608 | 228 |
| switch2 | access-switch | 7.860 | 42.863 | 226 | 615 |
| switch2 | bridge | 7.860 | 42.863 | 4 | 0 |
| switch2 | host2 | 7.860 | 42.863 | 608 | 228 |
| switch2 | lo | 7.860 | 42.863 | 1 | 1 |
| switch2 | mgmt | 7.860 | 42.863 | 332 | 299 |
| access-switch | ether1 | 7.861 | 42.864 | 312 | 295 |
| access-switch | ether2 | 7.861 | 42.864 | 532 | 652 |
| access-switch | ether3 | 7.861 | 42.864 | 615 | 226 |
| access-switch | ether4 | 7.861 | 42.864 | 810 | 1216 |
| access-switch | lo | 7.861 | 42.864 | 1 | 1 |
| access-switch | mgmt | 7.861 | 42.864 | 314 | 294 |
| access-switch | uplink | 7.861 | 42.864 | 1147 | 878 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.869 | 45.870 | 23 | 22 |
| switch1 | ether2 | 42.869 | 45.870 | 13 | 8 |
| switch1 | ether3 | 42.869 | 45.870 | 95 | 31 |
| switch1 | ether4 | 42.869 | 45.870 | 37 | 89 |
| switch1 | access-switch | 42.869 | 45.870 | 95 | 31 |
| switch1 | host2 | 42.869 | 45.870 | 37 | 89 |
| switch1 | lo | 42.869 | 45.870 | 1 | 1 |
| switch1 | mgmt | 42.869 | 45.870 | 25 | 24 |
| switch2 | ether1 | 42.863 | 45.863 | 24 | 21 |
| switch2 | ether2 | 42.863 | 45.863 | 8 | 13 |
| switch2 | ether3 | 42.863 | 45.863 | 32 | 90 |
| switch2 | ether4 | 42.863 | 45.863 | 90 | 31 |
| switch2 | access-switch | 42.863 | 45.863 | 32 | 90 |
| switch2 | host2 | 42.863 | 45.863 | 90 | 31 |
| switch2 | mgmt | 42.863 | 45.863 | 24 | 21 |
| access-switch | ether1 | 42.864 | 45.864 | 24 | 23 |
| access-switch | ether2 | 42.864 | 45.864 | 32 | 95 |
| access-switch | ether3 | 42.864 | 45.864 | 90 | 32 |
| access-switch | ether4 | 42.864 | 45.864 | 120 | 116 |
| access-switch | mgmt | 42.864 | 45.864 | 24 | 23 |
| access-switch | uplink | 42.864 | 45.864 | 122 | 127 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00147 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.0004 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.139 | 3.861 | 118 | 41 |
| host2 | eth2 | -0.139 | 3.861 | 42 | 117 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.861 | 7.862 | 121 | 43 |
| host2 | eth2 | 3.861 | 7.862 | 42 | 120 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.862 | 42.865 | 682 | 267 |
| host2 | eth2 | 7.862 | 42.865 | 228 | 609 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 42.865 | 45.866 | 90 | 37 |
| host2 | eth2 | 42.865 | 45.866 | 32 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.306 | test | primary-reboot started in lab medium-mlag |
| -0.795 | state | lab state before the test, try 1: pass |
| -0.762 | access-switch log | script,info networka primary-reboot start |
| -0.717 | switch1 log | script,info networka primary-reboot start |
| -0.681 | switch2 log | script,info networka primary-reboot start |
| -0.671 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.142 | state | check before the steps: pass |
| -0.142 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.142 | state | All three switches run with spanning tree off. pass |
| -0.142 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.142 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.142 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.142 | state | watching host bonds on host1, host2 |
| -0.141 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.141 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.141 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.140 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.139 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fa:8f:03 |
| -0.139 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fa:8f:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.115 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.112 | quiet window | clean |
| 4.113 | step | Baseline |
| 8.113 | step | Reboot switch1 |
| 8.204 | reboot | dispatching the reboot to switch1 |
| 8.238 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.238 | switch2 log | bridge,warning "bridge" peer link down |
| 8.239 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.240 | switch1 log | bridge,warning "bridge" peer link down |
| 8.247 | reboot | switch1 command returned: accepted |
| 8.419 | host1-to-host2 | 138 pings lost at one ping every 100 ms, traffic stopped for 14.248 to 14.456 s, late reply, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 90 of 138, access-switch:eth2 1 of 138, host2:eth1 2 of 138, host2:eth2 1 of 138; lost replies seen at access-switch:eth1 2 of 138, access-switch:eth2 0 of 138, host2:eth1 3 of 138, host2:eth2 0 of 138 |
| 8.419 | host2-to-host1 | 64 pings lost at one ping every 100 ms, traffic stopped for 6.424 to 14.865 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 64, access-switch:eth2 0 of 64, host2:eth1 29 of 64, host2:eth2 0 of 64 |
| 8.419 | host1-via-switch1-to-host2 | 136 pings lost at one ping every 100 ms, traffic stopped for 14.041 to 14.249 s, request absent at destination; lost requests seen at access-switch:eth1 89 of 136, access-switch:eth2 0 of 136, host2:eth1 0 of 136, host2:eth2 0 of 136 |
| 8.531 | host1-via-switch2-to-host2 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.936 to 14.144 s, request absent at destination; lost requests seen at access-switch:eth1 88 of 135, access-switch:eth2 0 of 135, host2:eth1 0 of 135, host2:eth2 0 of 135 |
| 8.859 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.860 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.862 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:fa:8f:03 → 52:54:00:92:c7:03; between 7.861 and 8.916 s |
| 11.862 | host2 eth1 | eligible yes → no; between 10.862 and 11.917 s |
| 14.867 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.878 | switch1 log | interface,info lo link up |
| 14.878 | switch1 log | interface,info mgmt link up |
| 14.878 | switch1 log | interface,info access-switch link up |
| 14.878 | switch1 log | interface,info host2 link up |
| 15.858 | recovery | full lab state after reboot of switch1: fail |
| 19.652 | switch1 log | bridge,warning "bridge" peer link down |
| 21.377 | recovery | full lab state after reboot of switch1: fail |
| 22.864 | host2 eth1 | eligible no → yes; between 21.863 and 22.918 s |
| 23.239 | switch1 log | interface,info access-switch link down |
| 23.239 | switch1 log | interface,info access-switch link up |
| 23.244 | switch1 log | interface,info host2 link down |
| 23.245 | switch1 log | interface,info host2 link up |
| 23.395 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.403 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.407 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2 |
| 23.861 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.864 | host2 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:92:c7:03 → 52:54:00:fa:8f:03; between 22.863 and 23.918 s |
| 23.868 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 26.903 | recovery | full lab state after reboot of switch1: pass |
| 42.903 | step | Reboot recovery |
| 45.903 | state | MLAG-state sampling stopped |
| 45.930 | state | host-bond sampling stopped |
| 45.931 | steps | last step ended |
| 47.067 | state | check after the steps: pass |
| 47.067 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.067 | state | All three switches run with spanning tree off. pass |
| 47.067 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.067 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.067 | streams | measurement ended; captures wait for final replies |
| 47.578 | stopped | captures and streams stopped |
| 47.607 | access-switch log | script,info networka primary-reboot end |
| 47.641 | switch1 log | script,info networka primary-reboot end |
| 47.686 | switch2 log | script,info networka primary-reboot end |
| 47.687 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
