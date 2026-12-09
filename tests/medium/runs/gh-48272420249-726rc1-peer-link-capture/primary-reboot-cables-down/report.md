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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208018 to 0.415055 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.208018 to 0.416107 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208019 to 0.416081 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.208114 to 0.419986 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.2791 s.
- The switch stopped answering at +0.0401687 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0774594 s. It answered again at +6.19907 s, and the cables were up by +6.23487 s.
- The connection that got the greeting was opened at +2.08116 s, made at +6.1916 s and got it at +6.19876 s, 0.00715612 s after it was made.
- Full lab state was pass at +23.5875 s, against a 60 s limit.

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

- switch1 · 47 samples, 2 unreachable, longest interval 5.00534 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00014 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00049 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.713 s; first unreachable sample: switch1 at 8.712 s; traffic back: host1-to-host2 at 8.525 s, host2-to-host1 at 8.525 s, host1-via-switch1-to-host2 at 8.525 s, host1-via-switch2-to-host2 at 8.525 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.288 | 3.712 | 73 | 59 |
| switch1 | ether2 | -0.288 | 3.712 | 33 | 34 |
| switch1 | ether3 | -0.288 | 3.712 | 121 | 51 |
| switch1 | ether4 | -0.288 | 3.712 | 54 | 118 |
| switch1 | access-switch | -0.288 | 3.712 | 121 | 51 |
| switch1 | host2 | -0.288 | 3.712 | 54 | 118 |
| switch1 | lo | -0.288 | 3.712 | 1 | 1 |
| switch1 | mgmt | -0.288 | 3.712 | 75 | 61 |
| switch2 | ether1 | -0.288 | 3.712 | 71 | 61 |
| switch2 | ether2 | -0.288 | 3.712 | 36 | 36 |
| switch2 | ether3 | -0.288 | 3.712 | 51 | 125 |
| switch2 | ether4 | -0.288 | 3.712 | 129 | 48 |
| switch2 | access-switch | -0.288 | 3.712 | 51 | 125 |
| switch2 | host2 | -0.288 | 3.712 | 129 | 48 |
| switch2 | lo | -0.288 | 3.712 | 1 | 1 |
| switch2 | mgmt | -0.288 | 3.712 | 73 | 63 |
| access-switch | ether1 | -0.288 | 3.713 | 66 | 60 |
| access-switch | ether2 | -0.288 | 3.713 | 52 | 123 |
| access-switch | ether3 | -0.288 | 3.713 | 129 | 51 |
| access-switch | ether4 | -0.288 | 3.713 | 161 | 155 |
| access-switch | lo | -0.288 | 3.713 | 1 | 1 |
| access-switch | mgmt | -0.288 | 3.713 | 69 | 60 |
| access-switch | uplink | -0.288 | 3.713 | 181 | 174 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.712 | 7.712 | 30 | 28 |
| switch1 | ether2 | 3.712 | 7.712 | 9 | 10 |
| switch1 | ether3 | 3.712 | 7.712 | 122 | 45 |
| switch1 | ether4 | 3.712 | 7.712 | 45 | 122 |
| switch1 | access-switch | 3.712 | 7.712 | 122 | 45 |
| switch1 | host2 | 3.712 | 7.712 | 45 | 122 |
| switch1 | mgmt | 3.712 | 7.712 | 30 | 27 |
| switch2 | ether1 | 3.712 | 7.713 | 32 | 25 |
| switch2 | ether2 | 3.712 | 7.713 | 10 | 9 |
| switch2 | ether3 | 3.712 | 7.713 | 44 | 124 |
| switch2 | ether4 | 3.712 | 7.713 | 124 | 44 |
| switch2 | access-switch | 3.712 | 7.713 | 44 | 124 |
| switch2 | host2 | 3.712 | 7.713 | 124 | 44 |
| switch2 | mgmt | 3.712 | 7.713 | 32 | 25 |
| access-switch | ether1 | 3.713 | 7.713 | 28 | 25 |
| access-switch | ether2 | 3.713 | 7.713 | 45 | 122 |
| access-switch | ether3 | 3.713 | 7.713 | 124 | 44 |
| access-switch | ether4 | 3.713 | 7.713 | 158 | 161 |
| access-switch | mgmt | 3.713 | 7.713 | 27 | 25 |
| access-switch | uplink | 3.713 | 7.713 | 169 | 166 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.712 | 46.721 | 407 | 362 |
| switch1 | ether2 | 7.712 | 46.721 | 85 | 79 |
| switch1 | ether3 | 7.712 | 46.721 | 628 | 231 |
| switch1 | ether4 | 7.712 | 46.721 | 233 | 622 |
| switch1 | access-switch | 7.712 | 46.721 | 628 | 231 |
| switch1 | bridge | 7.712 | 46.721 | 9 | 0 |
| switch1 | host2 | 7.712 | 46.721 | 233 | 622 |
| switch1 | lo | 7.712 | 46.721 | 2 | 2 |
| switch1 | mgmt | 7.712 | 46.721 | 380 | 339 |
| switch2 | ether1 | 7.713 | 46.716 | 362 | 321 |
| switch2 | ether2 | 7.713 | 46.716 | 86 | 96 |
| switch2 | ether3 | 7.713 | 46.716 | 907 | 1334 |
| switch2 | ether4 | 7.713 | 46.716 | 1331 | 909 |
| switch2 | access-switch | 7.713 | 46.716 | 907 | 1334 |
| switch2 | bridge | 7.713 | 46.716 | 4 | 0 |
| switch2 | host2 | 7.713 | 46.716 | 1331 | 909 |
| switch2 | lo | 7.713 | 46.716 | 1 | 1 |
| switch2 | mgmt | 7.713 | 46.716 | 364 | 319 |
| access-switch | ether1 | 7.713 | 46.717 | 355 | 313 |
| access-switch | ether2 | 7.713 | 46.717 | 243 | 667 |
| access-switch | ether3 | 7.713 | 46.717 | 1334 | 907 |
| access-switch | ether4 | 7.713 | 46.717 | 1509 | 1504 |
| access-switch | lo | 7.713 | 46.717 | 1 | 1 |
| access-switch | mgmt | 7.713 | 46.717 | 357 | 311 |
| access-switch | uplink | 7.713 | 46.717 | 1577 | 1574 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.721 | 49.721 | 22 | 22 |
| switch1 | ether2 | 46.721 | 49.721 | 8 | 8 |
| switch1 | ether3 | 46.721 | 49.721 | 91 | 33 |
| switch1 | ether4 | 46.721 | 49.721 | 33 | 91 |
| switch1 | access-switch | 46.721 | 49.721 | 91 | 33 |
| switch1 | host2 | 46.721 | 49.721 | 33 | 91 |
| switch1 | mgmt | 46.721 | 49.721 | 22 | 22 |
| switch2 | ether1 | 46.716 | 49.716 | 26 | 22 |
| switch2 | ether2 | 46.716 | 49.716 | 8 | 8 |
| switch2 | ether3 | 46.716 | 49.716 | 33 | 91 |
| switch2 | ether4 | 46.716 | 49.716 | 91 | 32 |
| switch2 | access-switch | 46.716 | 49.716 | 33 | 91 |
| switch2 | host2 | 46.716 | 49.716 | 91 | 32 |
| switch2 | mgmt | 46.716 | 49.716 | 26 | 22 |
| access-switch | ether1 | 46.717 | 49.717 | 24 | 22 |
| access-switch | ether2 | 46.717 | 49.717 | 32 | 91 |
| access-switch | ether3 | 46.717 | 49.717 | 91 | 33 |
| access-switch | ether4 | 46.717 | 49.717 | 118 | 118 |
| access-switch | mgmt | 46.717 | 49.717 | 24 | 22 |
| access-switch | uplink | 46.717 | 49.717 | 123 | 124 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 508 samples, 0 unreachable, longest interval 0.128566 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.087 | 3.916 | 121 | 53 |
| host2 | eth2 | -0.087 | 3.916 | 45 | 126 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.916 | 7.920 | 120 | 43 |
| host2 | eth2 | 3.916 | 7.920 | 43 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.920 | 47.619 | 678 | 258 |
| host2 | eth2 | 7.920 | 47.619 | 916 | 1353 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 47.619 | 50.623 | 91 | 33 |
| host2 | eth2 | 47.619 | 50.623 | 33 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.645 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.148 | state | lab state before the test, try 1: fail |
| -0.910 | state | lab state before the test, try 2: pass |
| -0.880 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.839 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.813 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.811 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.289 | state | check before the steps: pass |
| -0.289 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.289 | state | All three switches run with spanning tree off. pass |
| -0.289 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.289 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.289 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.289 | state | watching host bonds on host2 |
| -0.288 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.288 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.288 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.287 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3f:fa:03 |
| -0.287 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3f:fa:03 |
| -0.079 | capture | started at access-switch:eth1 |
| -0.079 | capture | started at access-switch:eth2 |
| -0.079 | capture | started at host1:eth1 |
| -0.079 | capture | started at host1:via-switch1 |
| -0.078 | capture | started at host1:via-switch2 |
| -0.078 | capture | started at host2:bond0 |
| -0.078 | capture | started at host2:eth1 |
| -0.078 | capture | started at host2:eth2 |
| -0.078 | capture | started at switch1:eth1 |
| -0.078 | capture | started at switch2:eth1 |
| -0.025 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.023 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.020 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.018 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.977 | quiet window | clean |
| 3.977 | step | Baseline |
| 7.977 | step | Reboot switch1 with its cables down |
| 8.053 | reboot | dispatching the reboot to switch1 |
| 8.082 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.083 | switch2 log | bridge,warning "bridge" peer link down |
| 8.084 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.084 | switch1 log | bridge,warning "bridge" peer link down |
| 8.086 | reboot | switch1 command returned: accepted |
| 8.094 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.120 | host2 eth1 | carrier yes → no; between 8.019 and 8.175 s |
| 8.121 | cable | switch1:eth3 set down |
| 8.126 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.130 | cable | switch1:eth2 set down |
| 8.130 | cable | switch1:eth2 down at both ends |
| 8.131 | cable | switch1:eth1 set down |
| 8.131 | cable | switch1:eth1 down at both ends |
| 8.220 | host2 eth2 | eligible yes → no, partner system 52:54:00:3f:fa:03 → 52:54:00:65:1d:03; between 8.119 and 8.285 s |
| 8.317 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.317 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.317 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.317 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.42 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.320 | host2 eth1 | eligible yes → no; between 8.219 and 8.385 s |
| 8.320 | host2 eth2 | aggregator 1 → 2; between 8.219 and 8.385 s |
| 8.520 | host2 eth2 | eligible no → yes; between 8.420 and 8.575 s |
| 8.569 | access-switch log | interface,info ether2 link down |
| 8.712 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.713 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.047 | switch2 log | interface,info ether2 link down |
| 14.226 | host2 eth1 | carrier no → yes; between 14.125 and 14.290 s |
| 14.252 | reboot | switch1 answers again, greeting 0.00715612 s after its connection was made; setting its cables up |
| 14.279 | cable | switch1:eth3 set up |
| 14.284 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 14.287 | cable | switch1:eth2 set up |
| 14.288 | cable | switch1:eth2 up at both ends |
| 14.288 | cable | switch1:eth1 set up |
| 14.288 | cable | switch1:eth1 up at both ends |
| 14.326 | host2 eth1 | partner system 52:54:00:3f:fa:03 → 00:00:00:00:00:00; between 14.226 and 14.391 s |
| 14.562 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.718 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 15.021 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.047 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.718 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.021 | switch1 log | bridge,warning "bridge" peer link down |
| 20.112 | recovery | full lab state after reboot of switch1: fail |
| 23.091 | switch1 log | interface,info access-switch link up |
| 23.096 | switch1 log | interface,info host2 link up |
| 23.178 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:3f:fa:03; between 23.077 and 23.232 s |
| 23.378 | host2 eth2 | partner system 52:54:00:65:1d:03 → 52:54:00:3f:fa:03; between 23.277 and 23.442 s |
| 23.478 | host2 eth2 | aggregator 2 → 1; between 23.378 and 23.542 s |
| 23.714 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.719 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.022 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.022 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.479 | host2 eth1 | eligible no → yes; between 25.379 and 25.571 s |
| 25.890 | recovery | full lab state after reboot of switch1: fail |
| 31.641 | recovery | full lab state after reboot of switch1: pass |
| 47.641 | step | Reboot recovery |
| 50.642 | state | MLAG-state sampling stopped |
| 50.687 | state | host-bond sampling stopped |
| 50.687 | steps | last step ended |
| 51.813 | state | check after the steps: pass |
| 51.813 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.813 | state | All three switches run with spanning tree off. pass |
| 51.813 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.813 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.813 | streams | measurement ended; captures wait for final replies |
| 52.325 | stopped | captures and streams stopped |
| 52.354 | access-switch log | script,info networka primary-reboot-cables-down end |
| 52.393 | switch1 log | script,info networka primary-reboot-cables-down end |
| 52.430 | switch2 log | script,info networka primary-reboot-cables-down end |
| 52.433 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
