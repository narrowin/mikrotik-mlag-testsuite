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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104013 to 0.312995 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 2 at one ping every 100 ms | 0.105058 to 0.312996 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.104013 to 0.31102 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 2 at one ping every 100 ms | 0.105016 to 0.311015 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 17 s at +20.1343 s.
- The switch stopped answering at +0.0513007 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0895893 s. It answered again at +15.052 s, and the cables were up by +15.0902 s.
- The connection that got the greeting was opened at +10.9097 s, made at +15.0441 s and got it at +15.0515 s, 0.00747085 s after it was made.
- Full lab state was pass at +20.8673 s, against a 60 s limit.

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

- switch1 · 37 samples, 3 unreachable, longest interval 5.00522 s.
- switch2 · 49 samples, 0 unreachable, longest interval 1.00034 s.
- access-switch · 49 samples, 0 unreachable, longest interval 1.00036 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.846 s; first unreachable sample: switch1 at 8.845 s; traffic back: host1-to-host2 at 8.527 s, host2-to-host1 at 8.527 s, host1-via-switch1-to-host2 at 8.527 s, host1-via-switch2-to-host2 at 8.527 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.156 | 3.845 | 73 | 63 |
| switch1 | ether2 | -0.156 | 3.845 | 30 | 30 |
| switch1 | ether3 | -0.156 | 3.845 | 131 | 52 |
| switch1 | ether4 | -0.156 | 3.845 | 56 | 123 |
| switch1 | access-switch | -0.156 | 3.845 | 131 | 52 |
| switch1 | host2 | -0.156 | 3.845 | 56 | 123 |
| switch1 | lo | -0.156 | 3.845 | 1 | 1 |
| switch1 | mgmt | -0.156 | 3.845 | 75 | 64 |
| switch2 | ether1 | -0.156 | 3.845 | 70 | 65 |
| switch2 | ether2 | -0.156 | 3.845 | 32 | 32 |
| switch2 | ether3 | -0.156 | 3.845 | 52 | 129 |
| switch2 | ether4 | -0.156 | 3.845 | 132 | 49 |
| switch2 | access-switch | -0.156 | 3.845 | 52 | 129 |
| switch2 | host2 | -0.156 | 3.845 | 132 | 49 |
| switch2 | lo | -0.156 | 3.845 | 1 | 1 |
| switch2 | mgmt | -0.156 | 3.845 | 73 | 65 |
| access-switch | ether1 | -0.155 | 3.845 | 68 | 58 |
| access-switch | ether2 | -0.155 | 3.845 | 54 | 131 |
| access-switch | ether3 | -0.155 | 3.845 | 130 | 52 |
| access-switch | ether4 | -0.155 | 3.845 | 166 | 161 |
| access-switch | lo | -0.155 | 3.845 | 1 | 1 |
| access-switch | mgmt | -0.155 | 3.845 | 70 | 58 |
| access-switch | uplink | -0.155 | 3.845 | 184 | 183 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.845 | 7.845 | 30 | 22 |
| switch1 | ether2 | 3.845 | 7.845 | 12 | 12 |
| switch1 | ether3 | 3.845 | 7.845 | 119 | 44 |
| switch1 | ether4 | 3.845 | 7.845 | 44 | 120 |
| switch1 | access-switch | 3.845 | 7.845 | 119 | 44 |
| switch1 | host2 | 3.845 | 7.845 | 44 | 120 |
| switch1 | mgmt | 3.845 | 7.845 | 30 | 22 |
| switch2 | ether1 | 3.845 | 7.845 | 33 | 27 |
| switch2 | ether2 | 3.845 | 7.845 | 12 | 12 |
| switch2 | ether3 | 3.845 | 7.845 | 43 | 121 |
| switch2 | ether4 | 3.845 | 7.845 | 122 | 43 |
| switch2 | access-switch | 3.845 | 7.845 | 43 | 121 |
| switch2 | host2 | 3.845 | 7.845 | 122 | 43 |
| switch2 | mgmt | 3.845 | 7.845 | 32 | 27 |
| access-switch | ether1 | 3.845 | 7.846 | 28 | 25 |
| access-switch | ether2 | 3.845 | 7.846 | 44 | 120 |
| access-switch | ether3 | 3.845 | 7.846 | 122 | 43 |
| access-switch | ether4 | 3.845 | 7.846 | 158 | 157 |
| access-switch | mgmt | 3.845 | 7.846 | 28 | 25 |
| access-switch | uplink | 3.845 | 7.846 | 166 | 163 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.845 | 44.144 | 301 | 477 |
| switch1 | ether2 | 7.845 | 44.144 | 74 | 75 |
| switch1 | ether3 | 7.845 | 44.144 | 536 | 197 |
| switch1 | ether4 | 7.845 | 44.144 | 202 | 527 |
| switch1 | access-switch | 7.845 | 44.144 | 536 | 197 |
| switch1 | bridge | 7.845 | 44.144 | 2 | 0 |
| switch1 | host2 | 7.845 | 44.144 | 202 | 527 |
| switch1 | lo | 7.845 | 44.144 | 2 | 2 |
| switch1 | mgmt | 7.845 | 44.144 | 273 | 221 |
| switch2 | ether1 | 7.845 | 44.848 | 315 | 276 |
| switch2 | ether2 | 7.845 | 44.848 | 83 | 84 |
| switch2 | ether3 | 7.845 | 44.848 | 929 | 1290 |
| switch2 | ether4 | 7.845 | 44.848 | 1291 | 928 |
| switch2 | access-switch | 7.845 | 44.848 | 929 | 1290 |
| switch2 | bridge | 7.845 | 44.848 | 4 | 0 |
| switch2 | host2 | 7.845 | 44.848 | 1291 | 928 |
| switch2 | lo | 7.845 | 44.848 | 1 | 1 |
| switch2 | mgmt | 7.845 | 44.848 | 316 | 274 |
| access-switch | ether1 | 7.846 | 44.849 | 303 | 274 |
| access-switch | ether2 | 7.846 | 44.849 | 208 | 572 |
| access-switch | ether3 | 7.846 | 44.849 | 1290 | 929 |
| access-switch | ether4 | 7.846 | 44.849 | 1440 | 1432 |
| access-switch | lo | 7.846 | 44.849 | 1 | 1 |
| access-switch | mgmt | 7.846 | 44.849 | 305 | 273 |
| access-switch | uplink | 7.846 | 44.849 | 1498 | 1501 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.144 | 47.144 | 23 | 23 |
| switch1 | ether2 | 44.144 | 47.144 | 8 | 8 |
| switch1 | ether3 | 44.144 | 47.144 | 89 | 32 |
| switch1 | ether4 | 44.144 | 47.144 | 31 | 90 |
| switch1 | access-switch | 44.144 | 47.144 | 89 | 32 |
| switch1 | host2 | 44.144 | 47.144 | 31 | 90 |
| switch1 | mgmt | 44.144 | 47.144 | 23 | 23 |
| switch2 | ether1 | 44.848 | 47.849 | 23 | 22 |
| switch2 | ether2 | 44.848 | 47.849 | 6 | 6 |
| switch2 | ether3 | 44.848 | 47.849 | 33 | 91 |
| switch2 | ether4 | 44.848 | 47.849 | 90 | 33 |
| switch2 | access-switch | 44.848 | 47.849 | 33 | 91 |
| switch2 | host2 | 44.848 | 47.849 | 90 | 33 |
| switch2 | mgmt | 44.848 | 47.849 | 23 | 22 |
| access-switch | ether1 | 44.849 | 47.849 | 28 | 21 |
| access-switch | ether2 | 44.849 | 47.849 | 32 | 90 |
| access-switch | ether3 | 44.849 | 47.849 | 91 | 33 |
| access-switch | ether4 | 44.849 | 47.849 | 117 | 117 |
| access-switch | mgmt | 44.849 | 47.849 | 28 | 21 |
| access-switch | uplink | 44.849 | 47.849 | 123 | 123 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 480 samples, 0 unreachable, longest interval 0.261045 s.
- host2 · 481 samples, 0 unreachable, longest interval 0.118349 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.054 | 3.950 | 121 | 53 |
| host2 | eth2 | -0.054 | 3.950 | 45 | 130 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.950 | 7.953 | 123 | 44 |
| host2 | eth2 | 3.950 | 7.953 | 44 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.953 | 44.932 | 555 | 216 |
| host2 | eth2 | 7.953 | 44.932 | 927 | 1288 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 44.932 | 47.935 | 90 | 32 |
| host2 | eth2 | 44.932 | 47.935 | 33 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.512 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.030 | state | lab state before the test, try 1: fail |
| -0.801 | state | lab state before the test, try 2: pass |
| -0.759 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.733 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.703 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.698 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.156 | state | check before the steps: pass |
| -0.156 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.156 | state | All three switches run with spanning tree off. pass |
| -0.156 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.156 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.156 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.156 | state | watching host bonds on host1, host2 |
| -0.156 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.156 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.155 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.155 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.154 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:14:d3:03 |
| -0.154 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:14:d3:03 |
| -0.091 | capture | started at access-switch:eth1 |
| -0.091 | capture | started at access-switch:eth2 |
| -0.091 | capture | started at host1:eth1 |
| -0.091 | capture | started at host1:via-switch1 |
| -0.091 | capture | started at host1:via-switch2 |
| -0.091 | capture | started at host2:bond0 |
| -0.091 | capture | started at host2:eth1 |
| -0.091 | capture | started at host2:eth2 |
| -0.037 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.035 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.032 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.029 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.028 | quiet window | clean |
| 4.028 | step | Baseline |
| 8.028 | step | Reboot switch1 with its cables down |
| 8.098 | reboot | dispatching the reboot to switch1 |
| 8.138 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.139 | switch2 log | bridge,warning "bridge" peer link down |
| 8.140 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.140 | switch1 log | bridge,warning "bridge" peer link down |
| 8.141 | reboot | switch1 command returned: accepted |
| 8.149 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.154 | host2 eth1 | carrier yes → no; between 8.054 and 8.208 s |
| 8.179 | cable | switch1:eth3 set down |
| 8.182 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.185 | cable | switch1:eth2 set down |
| 8.185 | cable | switch1:eth2 down at both ends |
| 8.187 | cable | switch1:eth1 set down |
| 8.187 | cable | switch1:eth1 down at both ends |
| 8.354 | host2 eth1 | eligible yes → no; between 8.254 and 8.408 s |
| 8.354 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:14:d3:03 → 52:54:00:89:5f:03; between 8.254 and 8.408 s |
| 8.422 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.313 s, request absent at destination |
| 8.422 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.311 s, request absent at destination |
| 8.423 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination |
| 8.423 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination |
| 8.572 | access-switch log | interface,info ether2 link down |
| 8.654 | host2 eth2 | eligible no → yes; between 8.554 and 8.708 s |
| 8.845 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.846 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.130 | switch2 log | interface,info ether2 link down |
| 19.855 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 23.150 | reboot | switch1 answers again, greeting 0.00747085 s after its connection was made; setting its cables up |
| 23.160 | switch1 log | interface,info lo link up |
| 23.160 | switch1 log | interface,info mgmt link up |
| 23.168 | host2 eth1 | carrier no → yes; between 23.068 and 23.212 s |
| 23.177 | cable | switch1:eth3 set up |
| 23.179 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 23.187 | cable | switch1:eth2 set up |
| 23.187 | cable | switch1:eth2 up at both ends |
| 23.188 | cable | switch1:eth1 set up |
| 23.188 | cable | switch1:eth1 up at both ends |
| 23.368 | host2 eth1 | partner system 52:54:00:14:d3:03 → 00:00:00:00:00:00; between 23.268 and 23.414 s |
| 23.572 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 23.847 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.104 | switch1 log | script,error collector logging could not find the active management route |
| 24.130 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.169 | host2 eth2 | partner system 52:54:00:89:5f:03 → 52:54:00:14:d3:03; between 24.069 and 24.233 s |
| 24.185 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.192 | switch1 log | interface,info access-switch link up |
| 24.200 | switch1 log | interface,info host2 link up |
| 24.269 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:14:d3:03; between 24.169 and 24.333 s |
| 24.369 | host2 eth1 | aggregator 1 → 2; between 24.269 and 24.433 s |
| 24.847 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.142 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.185 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 25.186 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.671 | host2 eth1 | eligible no → yes; between 26.571 and 26.735 s |
| 28.965 | recovery | full lab state after reboot of switch1: pass |
| 44.965 | step | Reboot recovery |
| 47.966 | state | MLAG-state sampling stopped |
| 48.010 | state | host-bond sampling stopped |
| 48.010 | steps | last step ended |
| 49.130 | state | check after the steps: pass |
| 49.130 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.130 | state | All three switches run with spanning tree off. pass |
| 49.130 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.130 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.130 | streams | measurement ended; captures wait for final replies |
| 49.641 | stopped | captures and streams stopped |
| 49.664 | access-switch log | script,info networka primary-reboot-cables-down end |
| 49.699 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.744 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.751 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
