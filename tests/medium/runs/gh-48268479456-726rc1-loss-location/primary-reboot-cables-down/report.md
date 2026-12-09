# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208039 to 0.416 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.207006 to 0.416001 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.207015 to 0.41605 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.207006 to 0.416029 s | fail |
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

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 55 s. The switch reported 8 s at +11.0299 s.
- The switch stopped answering at +0.0500444 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0835614 s. It answered again at +5.97103 s, and the cables were up by +6.00406 s.
- The connection that got the greeting was opened at +3.88829 s, made at +5.96352 s and got it at +5.97079 s, 0.00726396 s after it was made.
- Full lab state was pass at +23.2984 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 47 samples, 2 unreachable, longest interval 5.00461 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.0002 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00024 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.751 s; first unreachable sample: switch1 at 8.750 s; traffic back: host1-to-host2 at 8.521 s, host2-to-host1 at 8.521 s, host1-via-switch1-to-host2 at 8.521 s, host1-via-switch2-to-host2 at 8.521 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.250 | 3.750 | 72 | 63 |
| switch1 | ether2 | -0.250 | 3.750 | 31 | 30 |
| switch1 | ether3 | -0.250 | 3.750 | 124 | 51 |
| switch1 | ether4 | -0.250 | 3.750 | 55 | 120 |
| switch1 | access-switch | -0.250 | 3.750 | 124 | 51 |
| switch1 | host2 | -0.250 | 3.750 | 55 | 120 |
| switch1 | lo | -0.250 | 3.750 | 1 | 1 |
| switch1 | mgmt | -0.250 | 3.750 | 74 | 65 |
| switch2 | ether1 | -0.250 | 3.750 | 74 | 64 |
| switch2 | ether2 | -0.250 | 3.750 | 30 | 31 |
| switch2 | ether3 | -0.250 | 3.750 | 50 | 125 |
| switch2 | ether4 | -0.250 | 3.750 | 129 | 46 |
| switch2 | access-switch | -0.250 | 3.750 | 50 | 125 |
| switch2 | host2 | -0.250 | 3.750 | 129 | 46 |
| switch2 | lo | -0.250 | 3.750 | 1 | 1 |
| switch2 | mgmt | -0.250 | 3.750 | 76 | 66 |
| access-switch | ether1 | -0.250 | 3.751 | 68 | 62 |
| access-switch | ether2 | -0.250 | 3.751 | 51 | 124 |
| access-switch | ether3 | -0.250 | 3.751 | 125 | 50 |
| access-switch | ether4 | -0.250 | 3.751 | 163 | 154 |
| access-switch | lo | -0.250 | 3.751 | 1 | 1 |
| access-switch | mgmt | -0.250 | 3.751 | 70 | 64 |
| access-switch | uplink | -0.250 | 3.751 | 176 | 174 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.750 | 7.750 | 33 | 27 |
| switch1 | ether2 | 3.750 | 7.750 | 12 | 12 |
| switch1 | ether3 | 3.750 | 7.750 | 120 | 44 |
| switch1 | ether4 | 3.750 | 7.750 | 44 | 120 |
| switch1 | access-switch | 3.750 | 7.750 | 120 | 44 |
| switch1 | host2 | 3.750 | 7.750 | 44 | 120 |
| switch1 | mgmt | 3.750 | 7.750 | 33 | 27 |
| switch2 | ether1 | 3.750 | 7.750 | 31 | 26 |
| switch2 | ether2 | 3.750 | 7.750 | 12 | 12 |
| switch2 | ether3 | 3.750 | 7.750 | 44 | 122 |
| switch2 | ether4 | 3.750 | 7.750 | 122 | 44 |
| switch2 | access-switch | 3.750 | 7.750 | 44 | 122 |
| switch2 | host2 | 3.750 | 7.750 | 122 | 44 |
| switch2 | mgmt | 3.750 | 7.750 | 31 | 25 |
| access-switch | ether1 | 3.751 | 7.751 | 32 | 29 |
| access-switch | ether2 | 3.751 | 7.751 | 44 | 120 |
| access-switch | ether3 | 3.751 | 7.751 | 122 | 44 |
| access-switch | ether4 | 3.751 | 7.751 | 156 | 158 |
| access-switch | mgmt | 3.751 | 7.751 | 32 | 29 |
| access-switch | uplink | 3.751 | 7.751 | 166 | 164 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.750 | 46.759 | 422 | 379 |
| switch1 | ether2 | 7.750 | 46.759 | 84 | 80 |
| switch1 | ether3 | 7.750 | 46.759 | 620 | 231 |
| switch1 | ether4 | 7.750 | 46.759 | 232 | 612 |
| switch1 | access-switch | 7.750 | 46.759 | 620 | 231 |
| switch1 | bridge | 7.750 | 46.759 | 9 | 0 |
| switch1 | host2 | 7.750 | 46.759 | 232 | 612 |
| switch1 | lo | 7.750 | 46.759 | 2 | 2 |
| switch1 | mgmt | 7.750 | 46.759 | 395 | 354 |
| switch2 | ether1 | 7.750 | 46.753 | 373 | 326 |
| switch2 | ether2 | 7.750 | 46.753 | 85 | 92 |
| switch2 | ether3 | 7.750 | 46.753 | 915 | 1336 |
| switch2 | ether4 | 7.750 | 46.753 | 1333 | 916 |
| switch2 | access-switch | 7.750 | 46.753 | 915 | 1336 |
| switch2 | bridge | 7.750 | 46.753 | 4 | 0 |
| switch2 | host2 | 7.750 | 46.753 | 1333 | 916 |
| switch2 | lo | 7.750 | 46.753 | 1 | 1 |
| switch2 | mgmt | 7.750 | 46.753 | 374 | 324 |
| access-switch | ether1 | 7.751 | 46.754 | 355 | 319 |
| access-switch | ether2 | 7.751 | 46.754 | 244 | 661 |
| access-switch | ether3 | 7.751 | 46.754 | 1336 | 915 |
| access-switch | ether4 | 7.751 | 46.754 | 1509 | 1506 |
| access-switch | lo | 7.751 | 46.754 | 1 | 1 |
| access-switch | mgmt | 7.751 | 46.754 | 356 | 316 |
| access-switch | uplink | 7.751 | 46.754 | 1580 | 1576 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.759 | 49.759 | 23 | 23 |
| switch1 | ether2 | 46.759 | 49.759 | 8 | 9 |
| switch1 | ether3 | 46.759 | 49.759 | 90 | 32 |
| switch1 | ether4 | 46.759 | 49.759 | 32 | 90 |
| switch1 | access-switch | 46.759 | 49.759 | 90 | 32 |
| switch1 | host2 | 46.759 | 49.759 | 32 | 90 |
| switch1 | mgmt | 46.759 | 49.759 | 23 | 23 |
| switch2 | ether1 | 46.753 | 49.753 | 26 | 22 |
| switch2 | ether2 | 46.753 | 49.753 | 9 | 8 |
| switch2 | ether3 | 46.753 | 49.753 | 32 | 91 |
| switch2 | ether4 | 46.753 | 49.753 | 91 | 31 |
| switch2 | access-switch | 46.753 | 49.753 | 32 | 91 |
| switch2 | host2 | 46.753 | 49.753 | 91 | 31 |
| switch2 | mgmt | 46.753 | 49.753 | 26 | 22 |
| access-switch | ether1 | 46.754 | 49.754 | 22 | 21 |
| access-switch | ether2 | 46.754 | 49.754 | 31 | 90 |
| access-switch | ether3 | 46.754 | 49.754 | 91 | 32 |
| access-switch | ether4 | 46.754 | 49.754 | 116 | 117 |
| access-switch | mgmt | 46.754 | 49.754 | 22 | 21 |
| access-switch | uplink | 46.754 | 49.754 | 122 | 122 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 505 samples, 0 unreachable, longest interval 0.127942 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.050 | 3.953 | 121 | 53 |
| host2 | eth2 | -0.050 | 3.953 | 44 | 130 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.953 | 7.956 | 123 | 44 |
| host2 | eth2 | 3.953 | 7.956 | 45 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.956 | 47.326 | 659 | 253 |
| host2 | eth2 | 7.956 | 47.326 | 919 | 1343 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 47.326 | 50.328 | 89 | 32 |
| host2 | eth2 | 47.326 | 50.328 | 32 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.647 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.143 | state | lab state before the test, try 1: fail |
| -0.905 | state | lab state before the test, try 2: pass |
| -0.869 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.829 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.786 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.778 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.251 | state | check before the steps: pass |
| -0.251 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.251 | state | All three switches run with spanning tree off. pass |
| -0.251 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.251 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.251 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.251 | state | watching host bonds on host2 |
| -0.250 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.250 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.250 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a0:ee:03 |
| -0.250 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a0:ee:03 |
| -0.250 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.093 | capture | started at access-switch:eth1 |
| -0.093 | capture | started at access-switch:eth2 |
| -0.093 | capture | started at host1:eth1 |
| -0.093 | capture | started at host1:via-switch1 |
| -0.093 | capture | started at host1:via-switch2 |
| -0.093 | capture | started at host2:bond0 |
| -0.093 | capture | started at host2:eth1 |
| -0.093 | capture | started at host2:eth2 |
| -0.040 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.037 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.035 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.033 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.975 | quiet window | clean |
| 3.975 | step | Baseline |
| 7.975 | step | Reboot switch1 with its cables down |
| 8.053 | reboot | dispatching the reboot to switch1 |
| 8.090 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.091 | switch2 log | bridge,warning "bridge" peer link down |
| 8.092 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.092 | switch1 log | bridge,warning "bridge" peer link down |
| 8.096 | reboot | switch1 command returned: accepted |
| 8.104 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.129 | cable | switch1:eth3 set down |
| 8.134 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.135 | cable | switch1:eth1 set down |
| 8.135 | cable | switch1:eth1 down at both ends |
| 8.137 | cable | switch1:eth2 set down |
| 8.137 | cable | switch1:eth2 down at both ends |
| 8.156 | host2 eth1 | carrier yes → no; between 8.056 and 8.220 s |
| 8.256 | host2 eth1 | eligible yes → no; between 8.156 and 8.320 s |
| 8.256 | host2 eth2 | eligible yes → no, partner system 52:54:00:a0:ee:03 → 52:54:00:d3:fc:03; between 8.156 and 8.320 s |
| 8.313 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.314 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.314 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3 |
| 8.314 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.356 | host2 eth2 | aggregator 1 → 2; between 8.256 and 8.405 s |
| 8.604 | access-switch log | interface,info ether2 link down |
| 8.656 | host2 eth2 | eligible no → yes; between 8.556 and 8.710 s |
| 8.706 | switch2 log | interface,info ether2 link down |
| 8.750 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.751 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.025 | reboot | switch1 answers again, greeting 0.00726396 s after its connection was made; setting its cables up |
| 14.052 | cable | switch1:eth3 set up |
| 14.055 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 14.055 | cable | switch1:eth1 set up |
| 14.055 | cable | switch1:eth1 up at both ends |
| 14.058 | cable | switch1:eth2 set up |
| 14.058 | cable | switch1:eth2 up at both ends |
| 14.060 | host2 eth1 | carrier no → yes; between 13.960 and 14.125 s |
| 14.160 | host2 eth1 | partner system 52:54:00:a0:ee:03 → 00:00:00:00:00:00; between 14.060 and 14.209 s |
| 14.604 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.705 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.755 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.858 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 19.854 | recovery | full lab state after reboot of switch1: fail |
| 19.858 | switch1 log | bridge,warning "bridge" peer link down |
| 23.088 | switch1 log | interface,info access-switch link up |
| 23.092 | switch1 log | interface,info host2 link up |
| 23.120 | host2 eth2 | partner system 52:54:00:d3:fc:03 → 52:54:00:a0:ee:03; between 23.019 and 23.184 s |
| 23.320 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a0:ee:03; between 23.219 and 23.384 s |
| 23.420 | host2 eth1 | aggregator 1 → 2; between 23.319 and 23.467 s |
| 23.752 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.756 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.858 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.858 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.611 | recovery | full lab state after reboot of switch1: fail |
| 25.674 | host2 eth1 | eligible no → yes; between 25.546 and 25.728 s |
| 25.681 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 31.352 | recovery | full lab state after reboot of switch1: pass |
| 47.352 | step | Reboot recovery |
| 50.352 | state | MLAG-state sampling stopped |
| 50.376 | state | host-bond sampling stopped |
| 50.377 | steps | last step ended |
| 51.511 | state | check after the steps: pass |
| 51.511 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.511 | state | All three switches run with spanning tree off. pass |
| 51.511 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.511 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.511 | streams | measurement ended; captures wait for final replies |
| 52.022 | stopped | captures and streams stopped |
| 52.060 | access-switch log | script,info networka primary-reboot-cables-down end |
| 52.100 | switch1 log | script,info networka primary-reboot-cables-down end |
| 52.128 | switch2 log | script,info networka primary-reboot-cables-down end |
| 52.129 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
