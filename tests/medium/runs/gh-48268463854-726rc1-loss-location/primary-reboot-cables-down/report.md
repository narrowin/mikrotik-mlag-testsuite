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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.207007 to 0.416023 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 5 at one ping every 100 ms | 0.312005 to 0.52 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.311006 to 0.519997 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 4 at one ping every 100 ms | 0.312017 to 0.520999 s | fail |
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

- Uptime before dispatch was 57 s. The switch reported 10 s at +13.3645 s.
- The switch stopped answering at +0.056038 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.118041 s. It answered again at +8.27236 s, and the cables were up by +8.33033 s.
- The connection that got the greeting was opened at +4.12563 s, made at +8.26107 s and got it at +8.27197 s, 0.0109091 s after it was made.
- Full lab state was pass at +19.8992 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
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

- switch1 · 43 samples, 2 unreachable, longest interval 5.0052 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00043 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00038 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.754 s; first unreachable sample: switch1 at 8.754 s; traffic back: host1-to-host2 at 23.693 s, host2-to-host1 at 23.701 s, host1-via-switch1-to-host2 at 23.701 s, host1-via-switch2-to-host2 at 23.709 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.247 | 3.753 | 67 | 58 |
| switch1 | ether2 | -0.247 | 3.753 | 28 | 28 |
| switch1 | ether3 | -0.247 | 3.753 | 96 | 40 |
| switch1 | ether4 | -0.247 | 3.753 | 44 | 90 |
| switch1 | access-switch | -0.247 | 3.753 | 96 | 40 |
| switch1 | host2 | -0.247 | 3.753 | 44 | 90 |
| switch1 | lo | -0.247 | 3.753 | 1 | 1 |
| switch1 | mgmt | -0.247 | 3.753 | 69 | 60 |
| switch2 | ether1 | -0.247 | 3.754 | 69 | 61 |
| switch2 | ether2 | -0.247 | 3.754 | 32 | 32 |
| switch2 | ether3 | -0.247 | 3.754 | 52 | 127 |
| switch2 | ether4 | -0.247 | 3.754 | 131 | 49 |
| switch2 | access-switch | -0.247 | 3.754 | 52 | 127 |
| switch2 | host2 | -0.247 | 3.754 | 131 | 49 |
| switch2 | lo | -0.247 | 3.754 | 1 | 1 |
| switch2 | mgmt | -0.247 | 3.754 | 72 | 63 |
| access-switch | ether1 | -0.246 | 3.754 | 66 | 57 |
| access-switch | ether2 | -0.246 | 3.754 | 52 | 129 |
| access-switch | ether3 | -0.246 | 3.754 | 127 | 52 |
| access-switch | ether4 | -0.246 | 3.754 | 165 | 155 |
| access-switch | lo | -0.246 | 3.754 | 1 | 1 |
| access-switch | mgmt | -0.246 | 3.754 | 68 | 59 |
| access-switch | uplink | -0.246 | 3.754 | 179 | 181 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.753 | 7.754 | 30 | 28 |
| switch1 | ether2 | 3.753 | 7.754 | 12 | 11 |
| switch1 | ether3 | 3.753 | 7.754 | 124 | 45 |
| switch1 | ether4 | 3.753 | 7.754 | 44 | 123 |
| switch1 | access-switch | 3.753 | 7.754 | 124 | 45 |
| switch1 | host2 | 3.753 | 7.754 | 54 | 151 |
| switch1 | mgmt | 3.753 | 7.754 | 40 | 35 |
| switch2 | ether1 | 3.754 | 7.754 | 36 | 28 |
| switch2 | ether2 | 3.754 | 7.754 | 12 | 12 |
| switch2 | ether3 | 3.754 | 7.754 | 42 | 120 |
| switch2 | ether4 | 3.754 | 7.754 | 120 | 42 |
| switch2 | access-switch | 3.754 | 7.754 | 42 | 120 |
| switch2 | host2 | 3.754 | 7.754 | 120 | 42 |
| switch2 | mgmt | 3.754 | 7.754 | 35 | 28 |
| access-switch | ether1 | 3.754 | 7.754 | 31 | 30 |
| access-switch | ether2 | 3.754 | 7.754 | 43 | 120 |
| access-switch | ether3 | 3.754 | 7.754 | 120 | 42 |
| access-switch | ether4 | 3.754 | 7.754 | 155 | 157 |
| access-switch | mgmt | 3.754 | 7.754 | 31 | 30 |
| access-switch | uplink | 3.754 | 7.754 | 163 | 162 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.754 | 44.006 | 378 | 404 |
| switch1 | ether2 | 7.754 | 44.006 | 69 | 72 |
| switch1 | ether3 | 7.754 | 44.006 | 536 | 201 |
| switch1 | ether4 | 7.754 | 44.006 | 198 | 535 |
| switch1 | access-switch | 7.754 | 44.006 | 536 | 201 |
| switch1 | bridge | 7.754 | 44.006 | 9 | 0 |
| switch1 | host2 | 7.754 | 44.006 | 198 | 535 |
| switch1 | lo | 7.754 | 44.006 | 1 | 1 |
| switch1 | mgmt | 7.754 | 44.006 | 349 | 291 |
| switch2 | ether1 | 7.754 | 43.757 | 322 | 291 |
| switch2 | ether2 | 7.754 | 43.757 | 79 | 79 |
| switch2 | ether3 | 7.754 | 43.757 | 875 | 1246 |
| switch2 | ether4 | 7.754 | 43.757 | 1240 | 877 |
| switch2 | access-switch | 7.754 | 43.757 | 875 | 1246 |
| switch2 | bridge | 7.754 | 43.757 | 4 | 0 |
| switch2 | host2 | 7.754 | 43.757 | 1240 | 877 |
| switch2 | lo | 7.754 | 43.757 | 1 | 1 |
| switch2 | mgmt | 7.754 | 43.757 | 324 | 289 |
| access-switch | ether1 | 7.754 | 43.758 | 316 | 286 |
| access-switch | ether2 | 7.754 | 43.758 | 214 | 573 |
| access-switch | ether3 | 7.754 | 43.758 | 1245 | 875 |
| access-switch | ether4 | 7.754 | 43.758 | 1386 | 1389 |
| access-switch | lo | 7.754 | 43.758 | 1 | 1 |
| access-switch | mgmt | 7.754 | 43.758 | 317 | 283 |
| access-switch | uplink | 7.754 | 43.758 | 1459 | 1448 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.006 | 47.007 | 24 | 24 |
| switch1 | ether2 | 44.006 | 47.007 | 13 | 8 |
| switch1 | ether3 | 44.006 | 47.007 | 92 | 31 |
| switch1 | ether4 | 44.006 | 47.007 | 35 | 87 |
| switch1 | access-switch | 44.006 | 47.007 | 92 | 31 |
| switch1 | host2 | 44.006 | 47.007 | 35 | 87 |
| switch1 | lo | 44.006 | 47.007 | 1 | 1 |
| switch1 | mgmt | 44.006 | 47.007 | 26 | 26 |
| switch2 | ether1 | 43.757 | 46.758 | 23 | 20 |
| switch2 | ether2 | 43.757 | 46.758 | 6 | 11 |
| switch2 | ether3 | 43.757 | 46.758 | 32 | 89 |
| switch2 | ether4 | 43.757 | 46.758 | 89 | 32 |
| switch2 | access-switch | 43.757 | 46.758 | 32 | 89 |
| switch2 | host2 | 43.757 | 46.758 | 89 | 32 |
| switch2 | mgmt | 43.757 | 46.758 | 23 | 20 |
| access-switch | ether1 | 43.758 | 46.758 | 27 | 19 |
| access-switch | ether2 | 43.758 | 46.758 | 31 | 94 |
| access-switch | ether3 | 43.758 | 46.758 | 90 | 32 |
| access-switch | ether4 | 43.758 | 46.758 | 119 | 115 |
| access-switch | mgmt | 43.758 | 46.758 | 27 | 19 |
| access-switch | uplink | 43.758 | 46.758 | 121 | 126 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 473 samples, 0 unreachable, longest interval 0.12918 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.045 | 4.059 | 122 | 51 |
| host2 | eth2 | -0.045 | 4.059 | 44 | 130 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.059 | 8.063 | 123 | 45 |
| host2 | eth2 | 4.059 | 8.063 | 44 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.063 | 44.109 | 567 | 214 |
| host2 | eth2 | 8.063 | 44.109 | 877 | 1238 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 44.109 | 47.112 | 89 | 36 |
| host2 | eth2 | 44.109 | 47.112 | 31 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.682 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.135 | state | lab state before the test, try 1: fail |
| -0.903 | state | lab state before the test, try 2: pass |
| -0.875 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.841 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.800 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.794 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.248 | state | check before the steps: pass |
| -0.248 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.248 | state | All three switches run with spanning tree off. pass |
| -0.248 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.248 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.248 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.247 | state | watching host bonds on host2 |
| -0.247 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.247 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.246 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.245 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a4:36:03 |
| -0.245 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a4:36:03 |
| -0.085 | capture | started at access-switch:eth1 |
| -0.085 | capture | started at access-switch:eth2 |
| -0.085 | capture | started at host1:eth1 |
| -0.085 | capture | started at host1:via-switch1 |
| -0.085 | capture | started at host1:via-switch2 |
| -0.085 | capture | started at host2:bond0 |
| -0.084 | capture | started at host2:eth1 |
| -0.084 | capture | started at host2:eth2 |
| -0.030 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.027 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.024 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.021 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.145 | quiet window | clean |
| 4.145 | step | Baseline |
| 8.146 | step | Reboot switch1 with its cables down |
| 8.232 | reboot | dispatching the reboot to switch1 |
| 8.275 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.275 | reboot | switch1 command returned: accepted |
| 8.279 | switch2 log | bridge,warning "bridge" peer link down |
| 8.280 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.281 | switch1 log | bridge,warning "bridge" peer link down |
| 8.288 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.340 | cable | switch1:eth3 set down |
| 8.345 | cable | switch1:eth1 set down |
| 8.345 | cable | switch1:eth1 down at both ends |
| 8.346 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.350 | cable | switch1:eth2 set down |
| 8.350 | cable | switch1:eth2 down at both ends |
| 8.363 | host2 eth1 | carrier yes → no; between 8.262 and 8.428 s |
| 8.463 | host2 eth1 | eligible yes → no; between 8.362 and 8.528 s |
| 8.521 | access-switch log | interface,info ether2 link down |
| 8.563 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:a4:36:03 → 52:54:00:cd:44:03; between 8.463 and 8.628 s |
| 8.754 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.754 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.790 | switch2 log | interface,info ether2 link down |
| 14.759 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 16.505 | reboot | switch1 answers again, greeting 0.0109091 s after its connection was made; setting its cables up |
| 16.550 | cable | switch1:eth3 set up |
| 16.554 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 16.559 | cable | switch1:eth2 set up |
| 16.560 | cable | switch1:eth2 up at both ends |
| 16.563 | cable | switch1:eth1 set up |
| 16.563 | cable | switch1:eth1 up at both ends |
| 16.570 | host2 eth1 | carrier no → yes, partner system 52:54:00:a4:36:03 → 00:00:00:00:00:00; between 16.470 and 16.616 s |
| 16.790 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.254 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.531 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.004 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.259 | switch1 log | bridge,warning "bridge" peer link down |
| 22.379 | recovery | full lab state after reboot of switch1: fail |
| 23.287 | switch1 log | interface,info access-switch link up |
| 23.294 | switch1 log | interface,info host2 link up |
| 23.334 | host2 eth2 | eligible yes → no, partner system 52:54:00:cd:44:03 → 52:54:00:a4:36:03; between 23.233 and 23.398 s |
| 23.389 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 4 of 4 |
| 23.390 | host1-via-switch1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 23.397 | host1-via-switch2-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.521 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 23.434 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:a4:36:03; between 23.333 and 23.499 s |
| 23.434 | host2 eth2 | aggregator 1 → 2; between 23.333 and 23.499 s |
| 23.486 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.734 | host2 eth2 | eligible no → yes; between 23.633 and 23.788 s |
| 23.755 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.005 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.249 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.249 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.736 | host2 eth1 | eligible no → yes; between 25.635 and 25.801 s |
| 25.773 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 25.781 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 25.781 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 28.131 | recovery | full lab state after reboot of switch1: pass |
| 44.132 | step | Reboot recovery |
| 47.132 | state | MLAG-state sampling stopped |
| 47.176 | state | host-bond sampling stopped |
| 47.177 | steps | last step ended |
| 48.324 | state | check after the steps: pass |
| 48.324 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.324 | state | All three switches run with spanning tree off. pass |
| 48.324 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.324 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.324 | streams | measurement ended; captures wait for final replies |
| 48.838 | stopped | captures and streams stopped |
| 48.876 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.912 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.941 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.942 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
