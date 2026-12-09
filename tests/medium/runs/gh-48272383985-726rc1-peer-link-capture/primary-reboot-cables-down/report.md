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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.31204 to 0.52004 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 5 at one ping every 100 ms | 0.205194 to 0.415977 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.20801 to 0.415966 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 5 at one ping every 100 ms | 0.208009 to 0.416008 s | fail |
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

- Uptime before dispatch was 55 s. The switch reported 19 s at +22.8838 s.
- The switch stopped answering at +0.0517789 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0926004 s. It answered again at +17.8106 s, and the cables were up by +17.8499 s.
- The connection that got the greeting was opened at +15.7217 s, made at +17.8009 s and got it at +17.8102 s, 0.00927973 s after it was made.
- Full lab state was pass at +23.6412 s, against a 60 s limit.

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
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 4 unreachable, longest interval 5.00549 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00037 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00032 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.828 s; first unreachable sample: switch1 at 8.827 s; traffic back: host1-to-host2 at 8.509 s, host2-to-host1 at 8.418 s, host1-via-switch1-to-host2 at 8.421 s, host1-via-switch2-to-host2 at 8.421 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.174 | 3.827 | 72 | 62 |
| switch1 | ether2 | -0.174 | 3.827 | 23 | 22 |
| switch1 | ether3 | -0.174 | 3.827 | 121 | 48 |
| switch1 | ether4 | -0.174 | 3.827 | 53 | 117 |
| switch1 | access-switch | -0.174 | 3.827 | 121 | 48 |
| switch1 | host2 | -0.174 | 3.827 | 53 | 117 |
| switch1 | lo | -0.174 | 3.827 | 1 | 1 |
| switch1 | mgmt | -0.174 | 3.827 | 74 | 64 |
| switch2 | ether1 | -0.173 | 3.827 | 70 | 59 |
| switch2 | ether2 | -0.173 | 3.827 | 22 | 25 |
| switch2 | ether3 | -0.173 | 3.827 | 50 | 121 |
| switch2 | ether4 | -0.173 | 3.827 | 125 | 44 |
| switch2 | access-switch | -0.173 | 3.827 | 50 | 121 |
| switch2 | host2 | -0.173 | 3.827 | 125 | 44 |
| switch2 | lo | -0.173 | 3.827 | 1 | 1 |
| switch2 | mgmt | -0.173 | 3.827 | 72 | 61 |
| access-switch | ether1 | -0.173 | 3.828 | 69 | 64 |
| access-switch | ether2 | -0.173 | 3.828 | 48 | 121 |
| access-switch | ether3 | -0.173 | 3.828 | 121 | 50 |
| access-switch | ether4 | -0.173 | 3.828 | 163 | 151 |
| access-switch | lo | -0.173 | 3.828 | 1 | 1 |
| access-switch | mgmt | -0.173 | 3.828 | 71 | 65 |
| access-switch | uplink | -0.173 | 3.828 | 169 | 171 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.827 | 7.827 | 32 | 27 |
| switch1 | ether2 | 3.827 | 7.827 | 12 | 12 |
| switch1 | ether3 | 3.827 | 7.827 | 123 | 45 |
| switch1 | ether4 | 3.827 | 7.827 | 44 | 123 |
| switch1 | access-switch | 3.827 | 7.827 | 123 | 45 |
| switch1 | host2 | 3.827 | 7.827 | 44 | 123 |
| switch1 | mgmt | 3.827 | 7.827 | 32 | 27 |
| switch2 | ether1 | 3.827 | 7.828 | 32 | 28 |
| switch2 | ether2 | 3.827 | 7.828 | 12 | 12 |
| switch2 | ether3 | 3.827 | 7.828 | 48 | 125 |
| switch2 | ether4 | 3.827 | 7.828 | 125 | 45 |
| switch2 | access-switch | 3.827 | 7.828 | 48 | 125 |
| switch2 | host2 | 3.827 | 7.828 | 125 | 45 |
| switch2 | mgmt | 3.827 | 7.828 | 32 | 27 |
| access-switch | ether1 | 3.828 | 7.828 | 31 | 27 |
| access-switch | ether2 | 3.828 | 7.828 | 45 | 123 |
| access-switch | ether3 | 3.828 | 7.828 | 125 | 48 |
| access-switch | ether4 | 3.828 | 7.828 | 160 | 162 |
| access-switch | mgmt | 3.828 | 7.828 | 31 | 27 |
| access-switch | uplink | 3.828 | 7.828 | 170 | 171 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.827 | 47.047 | 300 | 486 |
| switch1 | ether2 | 7.827 | 47.047 | 76 | 78 |
| switch1 | ether3 | 7.827 | 47.047 | 545 | 200 |
| switch1 | ether4 | 7.827 | 47.047 | 205 | 535 |
| switch1 | access-switch | 7.827 | 47.047 | 545 | 200 |
| switch1 | bridge | 7.827 | 47.047 | 2 | 0 |
| switch1 | host2 | 7.827 | 47.047 | 205 | 535 |
| switch1 | lo | 7.827 | 47.047 | 2 | 2 |
| switch1 | mgmt | 7.827 | 47.047 | 271 | 231 |
| switch2 | ether1 | 7.828 | 46.832 | 323 | 294 |
| switch2 | ether2 | 7.828 | 46.832 | 81 | 82 |
| switch2 | ether3 | 7.828 | 46.832 | 1007 | 1365 |
| switch2 | ether4 | 7.828 | 46.832 | 1359 | 1009 |
| switch2 | access-switch | 7.828 | 46.832 | 1007 | 1365 |
| switch2 | bridge | 7.828 | 46.832 | 4 | 0 |
| switch2 | host2 | 7.828 | 46.832 | 1359 | 1009 |
| switch2 | lo | 7.828 | 46.832 | 1 | 1 |
| switch2 | mgmt | 7.828 | 46.832 | 324 | 292 |
| access-switch | ether1 | 7.828 | 46.832 | 332 | 299 |
| access-switch | ether2 | 7.828 | 46.832 | 203 | 558 |
| access-switch | ether3 | 7.828 | 46.832 | 1365 | 1007 |
| access-switch | ether4 | 7.828 | 46.832 | 1502 | 1504 |
| access-switch | lo | 7.828 | 46.832 | 1 | 1 |
| access-switch | mgmt | 7.828 | 46.832 | 333 | 297 |
| access-switch | uplink | 7.828 | 46.832 | 1568 | 1565 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.047 | 50.048 | 22 | 22 |
| switch1 | ether2 | 47.047 | 50.048 | 6 | 7 |
| switch1 | ether3 | 47.047 | 50.048 | 89 | 32 |
| switch1 | ether4 | 47.047 | 50.048 | 31 | 89 |
| switch1 | access-switch | 47.047 | 50.048 | 89 | 32 |
| switch1 | host2 | 47.047 | 50.048 | 31 | 89 |
| switch1 | mgmt | 47.047 | 50.048 | 22 | 22 |
| switch2 | ether1 | 46.832 | 49.832 | 24 | 24 |
| switch2 | ether2 | 46.832 | 49.832 | 7 | 6 |
| switch2 | ether3 | 46.832 | 49.832 | 34 | 93 |
| switch2 | ether4 | 46.832 | 49.832 | 92 | 34 |
| switch2 | access-switch | 46.832 | 49.832 | 34 | 93 |
| switch2 | host2 | 46.832 | 49.832 | 92 | 34 |
| switch2 | mgmt | 46.832 | 49.832 | 24 | 24 |
| access-switch | ether1 | 46.832 | 49.833 | 24 | 23 |
| access-switch | ether2 | 46.832 | 49.833 | 32 | 89 |
| access-switch | ether3 | 46.832 | 49.833 | 93 | 34 |
| access-switch | ether4 | 46.832 | 49.833 | 118 | 119 |
| access-switch | mgmt | 46.832 | 49.833 | 24 | 23 |
| access-switch | uplink | 46.832 | 49.833 | 125 | 123 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 509 samples, 0 unreachable, longest interval 0.129392 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.072 | 4.032 | 125 | 54 |
| host2 | eth2 | -0.072 | 4.032 | 46 | 133 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.032 | 8.037 | 119 | 43 |
| host2 | eth2 | 4.032 | 8.037 | 43 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.037 | 47.740 | 566 | 221 |
| host2 | eth2 | 8.037 | 47.740 | 1017 | 1380 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 47.740 | 50.743 | 91 | 31 |
| host2 | eth2 | 47.740 | 50.743 | 33 | 93 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.553 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.045 | state | lab state before the test, try 1: fail |
| -0.805 | state | lab state before the test, try 2: pass |
| -0.783 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.751 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.714 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.706 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.174 | state | check before the steps: pass |
| -0.174 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.174 | state | All three switches run with spanning tree off. pass |
| -0.174 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.174 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.174 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.174 | state | watching host bonds on host2 |
| -0.174 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.173 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.173 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.172 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:7e:41:03 |
| -0.172 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:7e:41:03 |
| -0.063 | capture | started at access-switch:eth1 |
| -0.063 | capture | started at access-switch:eth2 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:via-switch1 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.053 | quiet window | clean |
| 4.053 | step | Baseline |
| 8.053 | step | Reboot switch1 with its cables down |
| 8.116 | reboot | dispatching the reboot to switch1 |
| 8.154 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.155 | switch2 log | bridge,warning "bridge" peer link down |
| 8.156 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.156 | switch1 log | bridge,warning "bridge" peer link down |
| 8.159 | reboot | switch1 command returned: accepted |
| 8.168 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.197 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 3 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, switch1:eth1 0 of 4, switch2:eth1 0 of 4 |
| 8.200 | cable | switch1:eth3 set down |
| 8.203 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.207 | cable | switch1:eth1 set down |
| 8.207 | cable | switch1:eth1 down at both ends |
| 8.209 | cable | switch1:eth2 set down |
| 8.209 | cable | switch1:eth2 down at both ends |
| 8.213 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 2 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.213 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.205 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 2 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.213 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 2 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.237 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.137 and 8.292 s |
| 8.237 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:7e:41:03 → 52:54:00:5a:cb:03; between 8.137 and 8.292 s |
| 8.538 | host2 eth2 | eligible no → yes; between 8.437 and 8.587 s |
| 8.661 | switch2 log | interface,info ether2 link down |
| 8.733 | access-switch log | interface,info ether2 link down |
| 8.827 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.828 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 23.830 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.843 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.927 | reboot | switch1 answers again, greeting 0.00927973 s after its connection was made; setting its cables up |
| 25.957 | host2 eth1 | carrier no → yes; between 25.856 and 26.003 s |
| 25.959 | cable | switch1:eth3 set up |
| 25.962 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 25.965 | cable | switch1:eth1 set up |
| 25.965 | cable | switch1:eth1 up at both ends |
| 25.966 | cable | switch1:eth2 set up |
| 25.966 | cable | switch1:eth2 up at both ends |
| 26.013 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.057 | host2 eth1 | partner system 52:54:00:7e:41:03 → 00:00:00:00:00:00; between 25.956 and 26.111 s |
| 26.704 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.711 | switch1 log | interface,info access-switch link up |
| 26.718 | switch1 log | interface,info host2 link up |
| 26.774 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.830 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 26.858 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:7e:41:03; between 26.757 and 26.907 s |
| 26.958 | host2 eth2 | eligible yes → no, partner system 52:54:00:5a:cb:03 → 52:54:00:7e:41:03; between 26.857 and 27.012 s |
| 27.015 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 27.019 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 27.022 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 27.037 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 27.037 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 27.037 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 27.058 | host2 eth2 | aggregator 2 → 1; between 26.957 and 27.123 s |
| 27.358 | host2 eth2 | eligible no → yes; between 27.258 and 27.408 s |
| 29.160 | host2 eth1 | eligible no → yes; between 29.060 and 29.225 s |
| 31.757 | recovery | full lab state after reboot of switch1: pass |
| 47.758 | step | Reboot recovery |
| 50.758 | state | MLAG-state sampling stopped |
| 50.802 | state | host-bond sampling stopped |
| 50.802 | steps | last step ended |
| 51.940 | state | check after the steps: pass |
| 51.940 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.940 | state | All three switches run with spanning tree off. pass |
| 51.940 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.940 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.940 | streams | measurement ended; captures wait for final replies |
| 52.457 | stopped | captures and streams stopped |
| 52.495 | access-switch log | script,info networka primary-reboot-cables-down end |
| 52.534 | switch1 log | script,info networka primary-reboot-cables-down end |
| 52.575 | switch2 log | script,info networka primary-reboot-cables-down end |
| 52.576 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
