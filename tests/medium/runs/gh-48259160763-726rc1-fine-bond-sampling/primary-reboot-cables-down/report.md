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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208011 to 0.415036 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.207998 to 0.415035 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208011 to 0.415036 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.20701 to 0.416025 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 18 s at +20.4746 s.
- The switch stopped answering at +0.0451172 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0880722 s. It answered again at +15.3992 s, and the cables were up by +15.4411 s.
- The connection that got the greeting was opened at +13.3099 s, made at +15.3903 s and got it at +15.3989 s, 0.00859874 s after it was made.
- Full lab state was pass at +21.1832 s, against a 60 s limit.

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

- switch1 · 38 samples, 3 unreachable, longest interval 5.00517 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.00012 s.
- access-switch · 49 samples, 0 unreachable, longest interval 1.00028 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.701 s; first unreachable sample: switch1 at 8.701 s; traffic back: host1-to-host2 at 24.854 s, host2-to-host1 at 24.855 s, host1-via-switch1-to-host2 at 24.854 s, host1-via-switch2-to-host2 at 24.854 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.300 | 3.701 | 72 | 63 |
| switch1 | ether2 | -0.300 | 3.701 | 28 | 28 |
| switch1 | ether3 | -0.300 | 3.701 | 124 | 50 |
| switch1 | ether4 | -0.300 | 3.701 | 54 | 117 |
| switch1 | access-switch | -0.300 | 3.701 | 124 | 50 |
| switch1 | host2 | -0.300 | 3.701 | 54 | 117 |
| switch1 | lo | -0.300 | 3.701 | 1 | 1 |
| switch1 | mgmt | -0.300 | 3.701 | 74 | 64 |
| switch2 | ether1 | -0.300 | 3.701 | 74 | 70 |
| switch2 | ether2 | -0.300 | 3.701 | 29 | 29 |
| switch2 | ether3 | -0.300 | 3.701 | 50 | 123 |
| switch2 | ether4 | -0.300 | 3.701 | 128 | 46 |
| switch2 | access-switch | -0.300 | 3.701 | 50 | 123 |
| switch2 | host2 | -0.300 | 3.701 | 128 | 46 |
| switch2 | lo | -0.300 | 3.701 | 1 | 1 |
| switch2 | mgmt | -0.300 | 3.701 | 76 | 70 |
| access-switch | ether1 | -0.299 | 3.702 | 68 | 62 |
| access-switch | ether2 | -0.299 | 3.702 | 51 | 125 |
| access-switch | ether3 | -0.299 | 3.702 | 124 | 50 |
| access-switch | ether4 | -0.299 | 3.702 | 161 | 151 |
| access-switch | lo | -0.299 | 3.702 | 1 | 1 |
| access-switch | mgmt | -0.299 | 3.702 | 70 | 63 |
| access-switch | uplink | -0.299 | 3.702 | 175 | 175 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.701 | 7.701 | 35 | 31 |
| switch1 | ether2 | 3.701 | 7.701 | 10 | 9 |
| switch1 | ether3 | 3.701 | 7.701 | 124 | 44 |
| switch1 | ether4 | 3.701 | 7.701 | 44 | 123 |
| switch1 | access-switch | 3.701 | 7.701 | 124 | 44 |
| switch1 | host2 | 3.701 | 7.701 | 44 | 123 |
| switch1 | mgmt | 3.701 | 7.701 | 35 | 30 |
| switch2 | ether1 | 3.701 | 7.701 | 33 | 27 |
| switch2 | ether2 | 3.701 | 7.701 | 10 | 11 |
| switch2 | ether3 | 3.701 | 7.701 | 44 | 122 |
| switch2 | ether4 | 3.701 | 7.701 | 122 | 44 |
| switch2 | access-switch | 3.701 | 7.701 | 44 | 122 |
| switch2 | host2 | 3.701 | 7.701 | 122 | 44 |
| switch2 | mgmt | 3.701 | 7.701 | 33 | 27 |
| access-switch | ether1 | 3.702 | 7.702 | 30 | 25 |
| access-switch | ether2 | 3.702 | 7.702 | 44 | 124 |
| access-switch | ether3 | 3.702 | 7.702 | 122 | 44 |
| access-switch | ether4 | 3.702 | 7.702 | 159 | 160 |
| access-switch | mgmt | 3.702 | 7.702 | 30 | 25 |
| access-switch | uplink | 3.702 | 7.702 | 166 | 168 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.701 | 44.971 | 317 | 495 |
| switch1 | ether2 | 7.701 | 44.971 | 74 | 75 |
| switch1 | ether3 | 7.701 | 44.971 | 532 | 197 |
| switch1 | ether4 | 7.701 | 44.971 | 200 | 524 |
| switch1 | access-switch | 7.701 | 44.971 | 532 | 197 |
| switch1 | bridge | 7.701 | 44.971 | 2 | 0 |
| switch1 | host2 | 7.701 | 44.971 | 200 | 524 |
| switch1 | lo | 7.701 | 44.971 | 2 | 2 |
| switch1 | mgmt | 7.701 | 44.971 | 290 | 247 |
| switch2 | ether1 | 7.701 | 44.704 | 322 | 285 |
| switch2 | ether2 | 7.701 | 44.704 | 86 | 86 |
| switch2 | ether3 | 7.701 | 44.704 | 928 | 1288 |
| switch2 | ether4 | 7.701 | 44.704 | 1285 | 930 |
| switch2 | access-switch | 7.701 | 44.704 | 928 | 1288 |
| switch2 | bridge | 7.701 | 44.704 | 4 | 0 |
| switch2 | host2 | 7.701 | 44.704 | 1285 | 930 |
| switch2 | lo | 7.701 | 44.704 | 1 | 1 |
| switch2 | mgmt | 7.701 | 44.704 | 323 | 283 |
| access-switch | ether1 | 7.702 | 44.705 | 310 | 284 |
| access-switch | ether2 | 7.702 | 44.705 | 205 | 559 |
| access-switch | ether3 | 7.702 | 44.705 | 1288 | 928 |
| access-switch | ether4 | 7.702 | 44.705 | 1429 | 1425 |
| access-switch | lo | 7.702 | 44.705 | 1 | 1 |
| access-switch | mgmt | 7.702 | 44.705 | 311 | 281 |
| access-switch | uplink | 7.702 | 44.705 | 1493 | 1487 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.971 | 47.971 | 24 | 24 |
| switch1 | ether2 | 44.971 | 47.971 | 8 | 8 |
| switch1 | ether3 | 44.971 | 47.971 | 91 | 33 |
| switch1 | ether4 | 44.971 | 47.971 | 33 | 91 |
| switch1 | access-switch | 44.971 | 47.971 | 91 | 33 |
| switch1 | host2 | 44.971 | 47.971 | 33 | 91 |
| switch1 | mgmt | 44.971 | 47.971 | 24 | 24 |
| switch2 | ether1 | 44.704 | 47.704 | 24 | 23 |
| switch2 | ether2 | 44.704 | 47.704 | 6 | 6 |
| switch2 | ether3 | 44.704 | 47.704 | 33 | 92 |
| switch2 | ether4 | 44.704 | 47.704 | 92 | 34 |
| switch2 | access-switch | 44.704 | 47.704 | 33 | 92 |
| switch2 | host2 | 44.704 | 47.704 | 92 | 34 |
| switch2 | mgmt | 44.704 | 47.704 | 24 | 23 |
| access-switch | ether1 | 44.705 | 47.705 | 25 | 21 |
| access-switch | ether2 | 44.705 | 47.705 | 33 | 90 |
| access-switch | ether3 | 44.705 | 47.705 | 92 | 33 |
| access-switch | ether4 | 44.705 | 47.705 | 119 | 119 |
| access-switch | mgmt | 44.705 | 47.705 | 25 | 21 |
| access-switch | uplink | 44.705 | 47.705 | 125 | 123 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 485 samples, 0 unreachable, longest interval 0.269319 s.
- host2 · 486 samples, 0 unreachable, longest interval 0.11874 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.098 | 4.006 | 125 | 54 |
| host2 | eth2 | -0.098 | 4.006 | 47 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 4.006 | 8.009 | 120 | 44 |
| host2 | eth2 | 4.006 | 8.009 | 43 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 8.009 | 45.303 | 559 | 218 |
| host2 | eth2 | 8.009 | 45.303 | 935 | 1297 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.303 | 48.305 | 87 | 31 |
| host2 | eth2 | 45.303 | 48.305 | 31 | 87 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.690 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.169 | state | lab state before the test, try 1: fail |
| -0.940 | state | lab state before the test, try 2: pass |
| -0.905 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.858 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.827 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.827 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.300 | state | check before the steps: pass |
| -0.300 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.300 | state | All three switches run with spanning tree off. pass |
| -0.300 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.300 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.300 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.300 | state | watching host bonds on host1, host2 |
| -0.300 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.300 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.299 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.299 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.298 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4c:8e:03 |
| -0.298 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4c:8e:03 |
| -0.134 | capture | started at access-switch:eth1 |
| -0.134 | capture | started at access-switch:eth2 |
| -0.134 | capture | started at host1:via-switch1 |
| -0.133 | capture | started at host1:via-switch2 |
| -0.133 | capture | started at host2:bond0 |
| -0.133 | capture | started at host2:eth2 |
| -0.083 | capture | started at host1:eth1 |
| -0.083 | capture | started at host2:eth1 |
| -0.030 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.027 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.024 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.022 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.061 | quiet window | clean |
| 4.062 | step | Baseline |
| 8.062 | step | Reboot switch1 with its cables down |
| 8.153 | reboot | dispatching the reboot to switch1 |
| 8.183 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.184 | switch2 log | bridge,warning "bridge" peer link down |
| 8.184 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.185 | switch1 log | bridge,warning "bridge" peer link down |
| 8.186 | reboot | switch1 command returned: accepted |
| 8.198 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.210 | host2 eth1 | carrier yes → no; between 8.109 and 8.258 s |
| 8.233 | cable | switch1:eth3 set down |
| 8.236 | cable | switch1:eth1 set down |
| 8.236 | cable | switch1:eth1 down at both ends |
| 8.237 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.241 | cable | switch1:eth2 set down |
| 8.241 | cable | switch1:eth2 down at both ends |
| 8.310 | host2 eth1 | eligible yes → no; between 8.210 and 8.374 s |
| 8.310 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:4c:8e:03 → 52:54:00:e5:99:03; between 8.210 and 8.374 s |
| 8.374 | switch2 log | interface,info ether2 link down |
| 8.701 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.701 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.087 | access-switch log | interface,info ether2 link down |
| 19.711 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 23.550 | switch1 log | interface,info lo link up |
| 23.550 | switch1 log | interface,info mgmt link up |
| 23.552 | reboot | switch1 answers again, greeting 0.00859874 s after its connection was made; setting its cables up |
| 23.590 | cable | switch1:eth3 set up |
| 23.593 | cable | switch1:eth1 set up |
| 23.593 | cable | switch1:eth1 up at both ends |
| 23.594 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 23.594 | cable | switch1:eth2 set up |
| 23.594 | cable | switch1:eth2 up at both ends |
| 23.622 | host2 eth1 | carrier no → yes; between 23.522 and 23.675 s |
| 23.702 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 23.722 | host2 eth1 | partner system 52:54:00:4c:8e:03 → 00:00:00:00:00:00; between 23.622 and 23.775 s |
| 24.087 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.376 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.423 | switch1 log | script,error collector logging could not find the active management route |
| 24.584 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.590 | switch1 log | interface,info access-switch link up |
| 24.596 | switch1 log | interface,info host2 link up |
| 24.646 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination |
| 24.646 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination |
| 24.647 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination |
| 24.647 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination |
| 24.702 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.722 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:4c:8e:03; between 24.622 and 24.768 s |
| 24.823 | host2 eth2 | eligible yes → no, partner system 52:54:00:e5:99:03 → 52:54:00:4c:8e:03; between 24.722 and 24.868 s |
| 24.923 | host2 eth2 | aggregator 2 → 1; between 24.823 and 24.967 s |
| 24.970 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.123 | host2 eth2 | eligible no → yes; between 25.023 and 25.171 s |
| 25.583 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 25.584 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 27.124 | host2 eth1 | eligible no → yes; between 27.024 and 27.178 s |
| 29.336 | recovery | full lab state after reboot of switch1: pass |
| 45.337 | step | Reboot recovery |
| 48.338 | state | MLAG-state sampling stopped |
| 48.373 | state | host-bond sampling stopped |
| 48.375 | steps | last step ended |
| 49.518 | state | check after the steps: pass |
| 49.518 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.518 | state | All three switches run with spanning tree off. pass |
| 49.518 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.518 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.519 | streams | measurement ended; captures wait for final replies |
| 50.034 | stopped | captures and streams stopped |
| 50.057 | access-switch log | script,info networka primary-reboot-cables-down end |
| 50.084 | switch1 log | script,info networka primary-reboot-cables-down end |
| 50.124 | switch2 log | script,info networka primary-reboot-cables-down end |
| 50.129 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
