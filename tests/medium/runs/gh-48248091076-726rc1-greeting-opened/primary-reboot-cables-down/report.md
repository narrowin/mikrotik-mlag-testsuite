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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 8 at one ping every 100 ms | 0.312011 to 0.520015 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 7 at one ping every 100 ms | 0.312011 to 0.520007 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.209025 to 0.416015 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 7 at one ping every 100 ms | 0.312008 to 0.520009 s | fail |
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

- Uptime before dispatch was 57 s. The switch reported 10 s at +13.148 s.
- The switch stopped answering at +0.0539741 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.11322 s. It answered again at +8.05521 s, and the cables were up by +8.11397 s.
- The connection that got the greeting was opened at +3.91895 s, made at +8.04435 s and got it at +8.05486 s, 0.0105142 s after it was made.
- Full lab state was pass at +19.2534 s, against a 60 s limit.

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

- switch1 · 42 samples, 2 unreachable, longest interval 5.00508 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00033 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00042 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.707 s; first unreachable sample: switch1 at 8.707 s; traffic back: host1-to-host2 at 8.629 s, host2-to-host1 at 23.701 s, host1-via-switch1-to-host2 at 8.614 s, host1-via-switch2-to-host2 at 23.701 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.294 | 3.706 | 70 | 59 |
| switch1 | ether2 | -0.294 | 3.706 | 30 | 31 |
| switch1 | ether3 | -0.294 | 3.706 | 125 | 49 |
| switch1 | ether4 | -0.294 | 3.706 | 54 | 118 |
| switch1 | access-switch | -0.294 | 3.706 | 125 | 49 |
| switch1 | host2 | -0.294 | 3.706 | 54 | 118 |
| switch1 | lo | -0.294 | 3.706 | 1 | 1 |
| switch1 | mgmt | -0.294 | 3.706 | 72 | 60 |
| switch2 | ether1 | -0.294 | 3.706 | 72 | 62 |
| switch2 | ether2 | -0.294 | 3.706 | 31 | 30 |
| switch2 | ether3 | -0.294 | 3.706 | 49 | 123 |
| switch2 | ether4 | -0.294 | 3.706 | 128 | 46 |
| switch2 | access-switch | -0.294 | 3.706 | 49 | 123 |
| switch2 | host2 | -0.294 | 3.706 | 128 | 46 |
| switch2 | lo | -0.294 | 3.706 | 1 | 1 |
| switch2 | mgmt | -0.294 | 3.706 | 74 | 63 |
| access-switch | ether1 | -0.294 | 3.707 | 67 | 63 |
| access-switch | ether2 | -0.294 | 3.707 | 50 | 126 |
| access-switch | ether3 | -0.294 | 3.707 | 125 | 50 |
| access-switch | ether4 | -0.294 | 3.707 | 160 | 151 |
| access-switch | lo | -0.294 | 3.707 | 1 | 1 |
| access-switch | mgmt | -0.294 | 3.707 | 69 | 64 |
| access-switch | uplink | -0.294 | 3.707 | 175 | 176 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.706 | 7.706 | 32 | 29 |
| switch1 | ether2 | 3.706 | 7.706 | 12 | 12 |
| switch1 | ether3 | 3.706 | 7.706 | 123 | 45 |
| switch1 | ether4 | 3.706 | 7.706 | 44 | 122 |
| switch1 | access-switch | 3.706 | 7.706 | 123 | 45 |
| switch1 | host2 | 3.706 | 7.706 | 44 | 122 |
| switch1 | mgmt | 3.706 | 7.706 | 32 | 28 |
| switch2 | ether1 | 3.706 | 7.707 | 31 | 24 |
| switch2 | ether2 | 3.706 | 7.707 | 12 | 12 |
| switch2 | ether3 | 3.706 | 7.707 | 45 | 125 |
| switch2 | ether4 | 3.706 | 7.707 | 124 | 44 |
| switch2 | access-switch | 3.706 | 7.707 | 45 | 125 |
| switch2 | host2 | 3.706 | 7.707 | 124 | 44 |
| switch2 | mgmt | 3.706 | 7.707 | 33 | 24 |
| access-switch | ether1 | 3.707 | 7.707 | 29 | 29 |
| access-switch | ether2 | 3.707 | 7.707 | 45 | 123 |
| access-switch | ether3 | 3.707 | 7.707 | 125 | 45 |
| access-switch | ether4 | 3.707 | 7.707 | 160 | 162 |
| access-switch | mgmt | 3.707 | 7.707 | 29 | 28 |
| access-switch | uplink | 3.707 | 7.707 | 170 | 168 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.706 | 42.957 | 361 | 312 |
| switch1 | ether2 | 7.706 | 42.957 | 67 | 70 |
| switch1 | ether3 | 7.706 | 42.957 | 503 | 191 |
| switch1 | ether4 | 7.706 | 42.957 | 187 | 501 |
| switch1 | access-switch | 7.706 | 42.957 | 503 | 191 |
| switch1 | bridge | 7.706 | 42.957 | 9 | 0 |
| switch1 | host2 | 7.706 | 42.957 | 187 | 501 |
| switch1 | lo | 7.706 | 42.957 | 1 | 1 |
| switch1 | mgmt | 7.706 | 42.957 | 332 | 285 |
| switch2 | ether1 | 7.707 | 42.710 | 318 | 289 |
| switch2 | ether2 | 7.707 | 42.710 | 77 | 77 |
| switch2 | ether3 | 7.707 | 42.710 | 854 | 1211 |
| switch2 | ether4 | 7.707 | 42.710 | 1195 | 857 |
| switch2 | access-switch | 7.707 | 42.710 | 854 | 1211 |
| switch2 | bridge | 7.707 | 42.710 | 4 | 0 |
| switch2 | host2 | 7.707 | 42.710 | 1195 | 857 |
| switch2 | lo | 7.707 | 42.710 | 1 | 1 |
| switch2 | mgmt | 7.707 | 42.710 | 317 | 286 |
| access-switch | ether1 | 7.707 | 42.711 | 307 | 283 |
| access-switch | ether2 | 7.707 | 42.711 | 204 | 540 |
| access-switch | ether3 | 7.707 | 42.711 | 1211 | 854 |
| access-switch | ether4 | 7.707 | 42.711 | 1334 | 1345 |
| access-switch | lo | 7.707 | 42.711 | 1 | 1 |
| access-switch | mgmt | 7.707 | 42.711 | 308 | 281 |
| access-switch | uplink | 7.707 | 42.711 | 1415 | 1394 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.957 | 45.957 | 25 | 24 |
| switch1 | ether2 | 42.957 | 45.957 | 13 | 8 |
| switch1 | ether3 | 42.957 | 45.957 | 94 | 32 |
| switch1 | ether4 | 42.957 | 45.957 | 36 | 89 |
| switch1 | access-switch | 42.957 | 45.957 | 94 | 32 |
| switch1 | host2 | 42.957 | 45.957 | 36 | 89 |
| switch1 | lo | 42.957 | 45.957 | 1 | 1 |
| switch1 | mgmt | 42.957 | 45.957 | 27 | 26 |
| switch2 | ether1 | 42.710 | 45.710 | 24 | 23 |
| switch2 | ether2 | 42.710 | 45.710 | 8 | 13 |
| switch2 | ether3 | 42.710 | 45.710 | 33 | 91 |
| switch2 | ether4 | 42.710 | 45.710 | 91 | 33 |
| switch2 | access-switch | 42.710 | 45.710 | 33 | 91 |
| switch2 | host2 | 42.710 | 45.710 | 91 | 33 |
| switch2 | mgmt | 42.710 | 45.710 | 24 | 23 |
| access-switch | ether1 | 42.711 | 45.711 | 29 | 22 |
| access-switch | ether2 | 42.711 | 45.711 | 32 | 95 |
| access-switch | ether3 | 42.711 | 45.711 | 91 | 33 |
| access-switch | ether4 | 42.711 | 45.711 | 121 | 117 |
| access-switch | mgmt | 42.711 | 45.711 | 29 | 22 |
| access-switch | uplink | 42.711 | 45.711 | 123 | 128 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.0008 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00052 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.288 | 3.712 | 116 | 50 |
| host2 | eth2 | -0.288 | 3.712 | 43 | 125 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.712 | 7.713 | 120 | 43 |
| host2 | eth2 | 3.712 | 7.713 | 44 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.713 | 42.716 | 535 | 205 |
| host2 | eth2 | 7.713 | 42.716 | 857 | 1198 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 42.716 | 45.717 | 90 | 38 |
| host2 | eth2 | 42.716 | 45.717 | 33 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.674 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.137 | state | lab state before the test, try 1: fail |
| -0.906 | state | lab state before the test, try 2: pass |
| -0.876 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.849 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.823 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.819 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.295 | state | check before the steps: pass |
| -0.295 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.295 | state | All three switches run with spanning tree off. pass |
| -0.295 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.295 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.295 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.295 | state | watching host bonds on host1, host2 |
| -0.294 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.294 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.294 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.293 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.288 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:79:0b:03 |
| -0.288 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:79:0b:03 |
| -0.073 | capture | started at access-switch:eth1 |
| -0.073 | capture | started at access-switch:eth2 |
| -0.073 | capture | started at host1:eth1 |
| -0.073 | capture | started at host1:via-switch1 |
| -0.073 | capture | started at host1:via-switch2 |
| -0.073 | capture | started at host2:bond0 |
| -0.072 | capture | started at host2:eth1 |
| -0.072 | capture | started at host2:eth2 |
| -0.019 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.015 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.012 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.125 | quiet window | clean |
| 4.125 | step | Baseline |
| 8.125 | step | Reboot switch1 with its cables down |
| 8.209 | reboot | dispatching the reboot to switch1 |
| 8.245 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.246 | switch2 log | bridge,warning "bridge" peer link down |
| 8.247 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.248 | switch1 log | bridge,warning "bridge" peer link down |
| 8.252 | reboot | switch1 command returned: accepted |
| 8.263 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.308 | cable | switch1:eth3 set down |
| 8.313 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.318 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, request absent at destination |
| 8.320 | cable | switch1:eth1 set down |
| 8.321 | cable | switch1:eth1 down at both ends |
| 8.322 | cable | switch1:eth2 set down |
| 8.322 | cable | switch1:eth2 down at both ends |
| 8.405 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination |
| 8.409 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.212 to 0.416 s, request absent at destination |
| 8.410 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.211 to 0.416 s, request absent at destination |
| 8.707 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.707 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.713 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.713 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:79:0b:03 → 52:54:00:df:8a:03 |
| 9.104 | access-switch log | interface,info ether2 link down |
| 9.113 | switch2 log | interface,info ether2 link down |
| 14.712 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 16.264 | reboot | switch1 answers again, greeting 0.0105142 s after its connection was made; setting its cables up |
| 16.303 | cable | switch1:eth3 set up |
| 16.307 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 16.321 | cable | switch1:eth1 set up |
| 16.321 | cable | switch1:eth1 up at both ends |
| 16.322 | cable | switch1:eth2 set up |
| 16.323 | cable | switch1:eth2 up at both ends |
| 16.713 | host2 eth1 | carrier no → yes, partner system 52:54:00:79:0b:03 → 00:00:00:00:00:00 |
| 17.103 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.114 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.153 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.955 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 21.945 | recovery | full lab state after reboot of switch1: fail |
| 22.159 | switch1 log | bridge,warning "bridge" peer link down |
| 23.249 | switch1 log | interface,info access-switch link up |
| 23.255 | switch1 log | interface,info host2 link up |
| 23.389 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 23.389 | host1-via-switch2-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 23.397 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 23.477 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 23.708 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.714 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:79:0b:03 |
| 23.714 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:df:8a:03 → 52:54:00:79:0b:03 |
| 23.955 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.149 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.149 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.714 | host2 eth1 | eligible no → yes |
| 27.462 | recovery | full lab state after reboot of switch1: pass |
| 43.462 | step | Reboot recovery |
| 46.463 | state | MLAG-state sampling stopped |
| 46.463 | state | host-bond sampling stopped |
| 46.463 | steps | last step ended |
| 47.554 | state | check after the steps: pass |
| 47.554 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.554 | state | All three switches run with spanning tree off. pass |
| 47.554 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.554 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.554 | streams | measurement ended; captures wait for final replies |
| 48.066 | stopped | captures and streams stopped |
| 48.105 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.150 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.186 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.195 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
