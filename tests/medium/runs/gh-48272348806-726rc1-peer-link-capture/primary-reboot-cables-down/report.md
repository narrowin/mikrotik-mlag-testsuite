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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.20802 to 0.414992 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.20802 to 0.415015 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208007 to 0.41503 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.208009 to 0.415086 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 10 s at +14.0709 s.
- The switch stopped answering at +0.0517869 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0903836 s. It answered again at +8.99677 s, and the cables were up by +9.03675 s.
- The connection that got the greeting was opened at +5.90019 s, made at +8.9873 s and got it at +8.99644 s, 0.00914313 s after it was made.
- Full lab state was pass at +20.596 s, against a 60 s limit.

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

- switch1 · 42 samples, 2 unreachable, longest interval 5.00449 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00032 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.777 s; first unreachable sample: switch1 at 8.777 s; traffic back: host1-to-host2 at 8.518 s, host2-to-host1 at 8.518 s, host1-via-switch1-to-host2 at 8.526 s, host1-via-switch2-to-host2 at 8.526 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.224 | 3.776 | 66 | 53 |
| switch1 | ether2 | -0.224 | 3.776 | 25 | 25 |
| switch1 | ether3 | -0.224 | 3.776 | 93 | 40 |
| switch1 | ether4 | -0.224 | 3.776 | 43 | 88 |
| switch1 | access-switch | -0.224 | 3.776 | 93 | 40 |
| switch1 | host2 | -0.224 | 3.776 | 54 | 119 |
| switch1 | lo | -0.224 | 3.776 | 1 | 1 |
| switch1 | mgmt | -0.224 | 3.776 | 74 | 62 |
| switch2 | ether1 | -0.224 | 3.777 | 71 | 59 |
| switch2 | ether2 | -0.224 | 3.777 | 27 | 27 |
| switch2 | ether3 | -0.224 | 3.777 | 54 | 126 |
| switch2 | ether4 | -0.224 | 3.777 | 129 | 46 |
| switch2 | access-switch | -0.224 | 3.777 | 54 | 126 |
| switch2 | host2 | -0.224 | 3.777 | 129 | 46 |
| switch2 | lo | -0.224 | 3.777 | 1 | 1 |
| switch2 | mgmt | -0.224 | 3.777 | 73 | 61 |
| access-switch | ether1 | -0.223 | 3.777 | 68 | 62 |
| access-switch | ether2 | -0.223 | 3.777 | 52 | 125 |
| access-switch | ether3 | -0.223 | 3.777 | 127 | 55 |
| access-switch | ether4 | -0.223 | 3.777 | 165 | 155 |
| access-switch | lo | -0.223 | 3.777 | 1 | 1 |
| access-switch | mgmt | -0.223 | 3.777 | 70 | 64 |
| access-switch | uplink | -0.223 | 3.777 | 179 | 180 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.776 | 7.777 | 31 | 30 |
| switch1 | ether2 | 3.776 | 7.777 | 11 | 11 |
| switch1 | ether3 | 3.776 | 7.777 | 121 | 44 |
| switch1 | ether4 | 3.776 | 7.777 | 45 | 122 |
| switch1 | access-switch | 3.776 | 7.777 | 121 | 44 |
| switch1 | host2 | 3.776 | 7.777 | 34 | 91 |
| switch1 | mgmt | 3.776 | 7.777 | 25 | 23 |
| switch2 | ether1 | 3.777 | 7.777 | 32 | 25 |
| switch2 | ether2 | 3.777 | 7.777 | 12 | 12 |
| switch2 | ether3 | 3.777 | 7.777 | 43 | 120 |
| switch2 | ether4 | 3.777 | 7.777 | 121 | 43 |
| switch2 | access-switch | 3.777 | 7.777 | 43 | 120 |
| switch2 | host2 | 3.777 | 7.777 | 121 | 43 |
| switch2 | mgmt | 3.777 | 7.777 | 32 | 25 |
| access-switch | ether1 | 3.777 | 7.777 | 29 | 28 |
| access-switch | ether2 | 3.777 | 7.777 | 43 | 119 |
| access-switch | ether3 | 3.777 | 7.777 | 120 | 43 |
| access-switch | ether4 | 3.777 | 7.777 | 155 | 157 |
| access-switch | mgmt | 3.777 | 7.777 | 29 | 27 |
| access-switch | uplink | 3.777 | 7.777 | 163 | 162 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.777 | 44.018 | 358 | 347 |
| switch1 | ether2 | 7.777 | 44.018 | 69 | 72 |
| switch1 | ether3 | 7.777 | 44.018 | 533 | 201 |
| switch1 | ether4 | 7.777 | 44.018 | 198 | 531 |
| switch1 | access-switch | 7.777 | 44.018 | 533 | 201 |
| switch1 | bridge | 7.777 | 44.018 | 8 | 0 |
| switch1 | host2 | 7.777 | 44.018 | 198 | 531 |
| switch1 | lo | 7.777 | 44.018 | 1 | 1 |
| switch1 | mgmt | 7.777 | 44.018 | 329 | 281 |
| switch2 | ether1 | 7.777 | 43.780 | 316 | 296 |
| switch2 | ether2 | 7.777 | 43.780 | 75 | 75 |
| switch2 | ether3 | 7.777 | 43.780 | 904 | 1257 |
| switch2 | ether4 | 7.777 | 43.780 | 1252 | 902 |
| switch2 | access-switch | 7.777 | 43.780 | 904 | 1257 |
| switch2 | bridge | 7.777 | 43.780 | 4 | 0 |
| switch2 | host2 | 7.777 | 43.780 | 1252 | 902 |
| switch2 | lo | 7.777 | 43.780 | 1 | 1 |
| switch2 | mgmt | 7.777 | 43.780 | 317 | 293 |
| access-switch | ether1 | 7.777 | 43.780 | 306 | 280 |
| access-switch | ether2 | 7.777 | 43.780 | 205 | 548 |
| access-switch | ether3 | 7.777 | 43.780 | 1257 | 904 |
| access-switch | ether4 | 7.777 | 43.780 | 1392 | 1393 |
| access-switch | lo | 7.777 | 43.780 | 1 | 1 |
| access-switch | mgmt | 7.777 | 43.780 | 308 | 279 |
| access-switch | uplink | 7.777 | 43.780 | 1462 | 1452 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.018 | 47.018 | 23 | 22 |
| switch1 | ether2 | 44.018 | 47.018 | 13 | 8 |
| switch1 | ether3 | 44.018 | 47.018 | 95 | 33 |
| switch1 | ether4 | 44.018 | 47.018 | 37 | 90 |
| switch1 | access-switch | 44.018 | 47.018 | 95 | 33 |
| switch1 | host2 | 44.018 | 47.018 | 37 | 90 |
| switch1 | lo | 44.018 | 47.018 | 1 | 1 |
| switch1 | mgmt | 44.018 | 47.018 | 25 | 24 |
| switch2 | ether1 | 43.780 | 46.780 | 22 | 22 |
| switch2 | ether2 | 43.780 | 46.780 | 8 | 13 |
| switch2 | ether3 | 43.780 | 46.780 | 31 | 88 |
| switch2 | ether4 | 43.780 | 46.780 | 87 | 31 |
| switch2 | access-switch | 43.780 | 46.780 | 31 | 88 |
| switch2 | host2 | 43.780 | 46.780 | 87 | 31 |
| switch2 | mgmt | 43.780 | 46.780 | 22 | 22 |
| access-switch | ether1 | 43.780 | 46.781 | 24 | 20 |
| access-switch | ether2 | 43.780 | 46.781 | 32 | 94 |
| access-switch | ether3 | 43.780 | 46.781 | 88 | 31 |
| access-switch | ether4 | 43.780 | 46.781 | 119 | 114 |
| access-switch | mgmt | 43.780 | 46.781 | 24 | 20 |
| access-switch | uplink | 43.780 | 46.781 | 120 | 125 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 478 samples, 0 unreachable, longest interval 0.128249 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.023 | 3.982 | 118 | 50 |
| host2 | eth2 | -0.023 | 3.982 | 42 | 126 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.982 | 7.986 | 122 | 44 |
| host2 | eth2 | 3.982 | 7.986 | 43 | 123 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.986 | 44.657 | 560 | 212 |
| host2 | eth2 | 7.986 | 44.657 | 908 | 1269 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 44.657 | 47.660 | 91 | 38 |
| host2 | eth2 | 44.657 | 47.660 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.635 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.120 | state | lab state before the test, try 1: fail |
| -0.875 | state | lab state before the test, try 2: pass |
| -0.837 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.809 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.772 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.764 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.225 | state | check before the steps: pass |
| -0.225 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.225 | state | All three switches run with spanning tree off. pass |
| -0.225 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.225 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.224 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.224 | state | watching host bonds on host2 |
| -0.224 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.224 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.223 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.223 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:63:27:03 |
| -0.223 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:63:27:03 |
| -0.114 | capture | started at access-switch:eth1 |
| -0.114 | capture | started at host1:via-switch1 |
| -0.114 | capture | started at host2:bond0 |
| -0.063 | capture | started at access-switch:eth2 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.025 | quiet window | clean |
| 4.025 | step | Baseline |
| 8.025 | step | Reboot switch1 with its cables down |
| 8.091 | reboot | dispatching the reboot to switch1 |
| 8.127 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.128 | switch2 log | bridge,warning "bridge" peer link down |
| 8.129 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.130 | switch1 log | bridge,warning "bridge" peer link down |
| 8.135 | reboot | switch1 command returned: accepted |
| 8.143 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.172 | cable | switch1:eth3 set down |
| 8.174 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 2 ms |
| 8.179 | access-switch log | interface,info ether2 link down |
| 8.180 | cable | switch1:eth2 set down |
| 8.180 | cable | switch1:eth2 down at both ends |
| 8.182 | cable | switch1:eth1 set down |
| 8.182 | cable | switch1:eth1 down at both ends |
| 8.186 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.085 and 8.240 s |
| 8.186 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:63:27:03 → 52:54:00:61:7a:03; between 8.085 and 8.240 s |
| 8.310 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.310 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.318 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.318 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.407 | switch2 log | interface,info ether2 link down |
| 8.777 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.777 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 14.781 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 17.088 | reboot | switch1 answers again, greeting 0.00914313 s after its connection was made; setting its cables up |
| 17.094 | host2 eth1 | carrier no → yes, partner system 52:54:00:63:27:03 → 00:00:00:00:00:00; between 16.994 and 17.149 s |
| 17.120 | cable | switch1:eth3 set up |
| 17.123 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 17.126 | cable | switch1:eth1 set up |
| 17.127 | cable | switch1:eth1 up at both ends |
| 17.128 | cable | switch1:eth2 set up |
| 17.128 | cable | switch1:eth2 up at both ends |
| 17.186 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.416 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.844 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 22.854 | switch1 log | bridge,warning "bridge" peer link down |
| 22.904 | recovery | full lab state after reboot of switch1: fail |
| 23.866 | switch1 log | interface,info access-switch link up |
| 23.872 | switch1 log | interface,info host2 link up |
| 23.969 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:63:27:03; between 23.868 and 24.023 s |
| 24.016 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.069 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:61:7a:03 → 52:54:00:63:27:03; between 23.968 and 24.124 s |
| 24.779 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.843 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.843 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.310 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 26.372 | host2 eth1 | eligible no → yes; between 26.271 and 26.417 s |
| 28.687 | recovery | full lab state after reboot of switch1: pass |
| 44.687 | step | Reboot recovery |
| 47.688 | state | MLAG-state sampling stopped |
| 47.706 | state | host-bond sampling stopped |
| 47.706 | steps | last step ended |
| 48.832 | state | check after the steps: pass |
| 48.832 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.832 | state | All three switches run with spanning tree off. pass |
| 48.832 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.832 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.832 | streams | measurement ended; captures wait for final replies |
| 49.352 | stopped | captures and streams stopped |
| 49.388 | access-switch log | script,info networka primary-reboot-cables-down end |
| 49.435 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.463 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.478 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
