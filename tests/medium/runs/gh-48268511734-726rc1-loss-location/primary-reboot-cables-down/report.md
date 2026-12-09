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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.311282 to 0.515962 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 4 at one ping every 100 ms | 0.312059 to 0.519013 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.311836 to 0.516744 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 4 at one ping every 100 ms | 0.311774 to 0.51668 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +12.2116 s.
- The switch stopped answering at +0.056029 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.100193 s. It answered again at +7.12256 s, and the cables were up by +7.1668 s.
- The connection that got the greeting was opened at +7.11243 s, made at +7.11286 s and got it at +7.1221 s, 0.00924191 s after it was made.
- Full lab state was pass at +18.7039 s, against a 60 s limit.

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

- switch1 · 42 samples, 2 unreachable, longest interval 5.0045 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00027 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00106 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.813 s; first unreachable sample: switch1 at 8.813 s; traffic back: host1-to-host2 at 8.619 s, host2-to-host1 at 8.626 s, host1-via-switch1-to-host2 at 8.619 s, host1-via-switch2-to-host2 at 8.619 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.188 | 3.812 | 69 | 56 |
| switch1 | ether2 | -0.188 | 3.812 | 27 | 27 |
| switch1 | ether3 | -0.188 | 3.812 | 126 | 50 |
| switch1 | ether4 | -0.188 | 3.812 | 54 | 119 |
| switch1 | access-switch | -0.188 | 3.812 | 126 | 50 |
| switch1 | host2 | -0.188 | 3.812 | 54 | 119 |
| switch1 | lo | -0.188 | 3.812 | 1 | 1 |
| switch1 | mgmt | -0.188 | 3.812 | 71 | 58 |
| switch2 | ether1 | -0.188 | 3.813 | 71 | 65 |
| switch2 | ether2 | -0.188 | 3.813 | 29 | 29 |
| switch2 | ether3 | -0.188 | 3.813 | 51 | 125 |
| switch2 | ether4 | -0.188 | 3.813 | 129 | 47 |
| switch2 | access-switch | -0.188 | 3.813 | 51 | 125 |
| switch2 | host2 | -0.188 | 3.813 | 129 | 47 |
| switch2 | lo | -0.188 | 3.813 | 1 | 1 |
| switch2 | mgmt | -0.188 | 3.813 | 73 | 67 |
| access-switch | ether1 | -0.188 | 3.813 | 66 | 58 |
| access-switch | ether2 | -0.188 | 3.813 | 51 | 127 |
| access-switch | ether3 | -0.188 | 3.813 | 126 | 51 |
| access-switch | ether4 | -0.188 | 3.813 | 165 | 155 |
| access-switch | lo | -0.188 | 3.813 | 1 | 1 |
| access-switch | mgmt | -0.188 | 3.813 | 68 | 59 |
| access-switch | uplink | -0.188 | 3.813 | 177 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.812 | 7.813 | 31 | 26 |
| switch1 | ether2 | 3.812 | 7.813 | 12 | 12 |
| switch1 | ether3 | 3.812 | 7.813 | 123 | 45 |
| switch1 | ether4 | 3.812 | 7.813 | 45 | 123 |
| switch1 | access-switch | 3.812 | 7.813 | 123 | 45 |
| switch1 | host2 | 3.812 | 7.813 | 45 | 123 |
| switch1 | mgmt | 3.812 | 7.813 | 31 | 26 |
| switch2 | ether1 | 3.813 | 7.813 | 30 | 25 |
| switch2 | ether2 | 3.813 | 7.813 | 12 | 12 |
| switch2 | ether3 | 3.813 | 7.813 | 43 | 124 |
| switch2 | ether4 | 3.813 | 7.813 | 124 | 44 |
| switch2 | access-switch | 3.813 | 7.813 | 43 | 124 |
| switch2 | host2 | 3.813 | 7.813 | 124 | 44 |
| switch2 | mgmt | 3.813 | 7.813 | 30 | 25 |
| access-switch | ether1 | 3.813 | 7.813 | 30 | 28 |
| access-switch | ether2 | 3.813 | 7.813 | 45 | 123 |
| access-switch | ether3 | 3.813 | 7.813 | 124 | 43 |
| access-switch | ether4 | 3.813 | 7.813 | 159 | 161 |
| access-switch | mgmt | 3.813 | 7.813 | 30 | 28 |
| access-switch | uplink | 3.813 | 7.813 | 169 | 166 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.813 | 42.028 | 369 | 312 |
| switch1 | ether2 | 7.813 | 42.028 | 66 | 68 |
| switch1 | ether3 | 7.813 | 42.028 | 475 | 182 |
| switch1 | ether4 | 7.813 | 42.028 | 177 | 472 |
| switch1 | access-switch | 7.813 | 42.028 | 475 | 182 |
| switch1 | bridge | 7.813 | 42.028 | 10 | 0 |
| switch1 | host2 | 7.813 | 42.028 | 177 | 472 |
| switch1 | lo | 7.813 | 42.028 | 1 | 1 |
| switch1 | mgmt | 7.813 | 42.028 | 339 | 287 |
| switch2 | ether1 | 7.813 | 42.816 | 325 | 291 |
| switch2 | ether2 | 7.813 | 42.816 | 75 | 76 |
| switch2 | ether3 | 7.813 | 42.816 | 863 | 1210 |
| switch2 | ether4 | 7.813 | 42.816 | 1205 | 862 |
| switch2 | access-switch | 7.813 | 42.816 | 863 | 1210 |
| switch2 | bridge | 7.813 | 42.816 | 4 | 0 |
| switch2 | host2 | 7.813 | 42.816 | 1205 | 862 |
| switch2 | lo | 7.813 | 42.816 | 1 | 1 |
| switch2 | mgmt | 7.813 | 42.816 | 327 | 289 |
| access-switch | ether1 | 7.813 | 42.817 | 299 | 274 |
| access-switch | ether2 | 7.813 | 42.817 | 204 | 544 |
| access-switch | ether3 | 7.813 | 42.817 | 1210 | 863 |
| access-switch | ether4 | 7.813 | 42.817 | 1345 | 1348 |
| access-switch | lo | 7.813 | 42.817 | 1 | 1 |
| access-switch | mgmt | 7.813 | 42.817 | 301 | 273 |
| access-switch | uplink | 7.813 | 42.817 | 1414 | 1407 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.028 | 45.028 | 24 | 22 |
| switch1 | ether2 | 42.028 | 45.028 | 13 | 8 |
| switch1 | ether3 | 42.028 | 45.028 | 95 | 32 |
| switch1 | ether4 | 42.028 | 45.028 | 37 | 91 |
| switch1 | access-switch | 42.028 | 45.028 | 95 | 32 |
| switch1 | host2 | 42.028 | 45.028 | 37 | 91 |
| switch1 | lo | 42.028 | 45.028 | 1 | 1 |
| switch1 | mgmt | 42.028 | 45.028 | 26 | 24 |
| switch2 | ether1 | 42.816 | 45.817 | 23 | 22 |
| switch2 | ether2 | 42.816 | 45.817 | 8 | 13 |
| switch2 | ether3 | 42.816 | 45.817 | 32 | 89 |
| switch2 | ether4 | 42.816 | 45.817 | 89 | 32 |
| switch2 | access-switch | 42.816 | 45.817 | 32 | 89 |
| switch2 | host2 | 42.816 | 45.817 | 89 | 32 |
| switch2 | mgmt | 42.816 | 45.817 | 23 | 22 |
| access-switch | ether1 | 42.817 | 45.818 | 27 | 20 |
| access-switch | ether2 | 42.817 | 45.818 | 32 | 95 |
| access-switch | ether3 | 42.817 | 45.818 | 89 | 32 |
| access-switch | ether4 | 42.817 | 45.818 | 120 | 116 |
| access-switch | mgmt | 42.817 | 45.818 | 27 | 20 |
| access-switch | uplink | 42.817 | 45.818 | 121 | 127 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 460 samples, 0 unreachable, longest interval 0.126482 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.087 | 4.017 | 125 | 54 |
| host2 | eth2 | -0.087 | 4.017 | 47 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.017 | 8.021 | 119 | 43 |
| host2 | eth2 | 4.017 | 8.021 | 42 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.021 | 42.828 | 532 | 203 |
| host2 | eth2 | 8.021 | 42.828 | 861 | 1202 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.828 | 45.831 | 90 | 37 |
| host2 | eth2 | 42.828 | 45.831 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.558 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.062 | state | lab state before the test, try 1: fail |
| -0.832 | state | lab state before the test, try 2: pass |
| -0.800 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.763 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.736 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.730 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.189 | state | check before the steps: pass |
| -0.189 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.189 | state | All three switches run with spanning tree off. pass |
| -0.189 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.189 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.188 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.188 | state | watching host bonds on host2 |
| -0.188 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.188 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.188 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.187 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1d:d1:03 |
| -0.187 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1d:d1:03 |
| -0.078 | capture | started at access-switch:eth1 |
| -0.078 | capture | started at access-switch:eth2 |
| -0.077 | capture | started at host1:eth1 |
| -0.077 | capture | started at host1:via-switch1 |
| -0.077 | capture | started at host1:via-switch2 |
| -0.077 | capture | started at host2:bond0 |
| -0.077 | capture | started at host2:eth1 |
| -0.077 | capture | started at host2:eth2 |
| -0.024 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.021 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.018 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.015 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.068 | quiet window | clean |
| 4.068 | step | Baseline |
| 8.069 | step | Reboot switch1 with its cables down |
| 8.155 | reboot | dispatching the reboot to switch1 |
| 8.194 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.196 | switch2 log | bridge,warning "bridge" peer link down |
| 8.197 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.197 | switch1 log | bridge,warning "bridge" peer link down |
| 8.198 | reboot | switch1 command returned: accepted |
| 8.211 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.221 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.120 and 8.285 s |
| 8.221 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:1d:d1:03 → 52:54:00:ad:de:03; between 8.120 and 8.285 s |
| 8.240 | cable | switch1:eth3 set down |
| 8.244 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.253 | cable | switch1:eth2 set down |
| 8.253 | cable | switch1:eth2 down at both ends |
| 8.255 | cable | switch1:eth1 set down |
| 8.255 | cable | switch1:eth1 down at both ends |
| 8.308 | host1-via-switch1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.517 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 3 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 8.308 | host1-via-switch2-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.517 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 3 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 8.308 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.516 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 3 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 8.314 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.519 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 3 of 4 |
| 8.321 | host2 eth2 | eligible no → yes; between 8.220 and 8.367 s |
| 8.420 | access-switch log | interface,info ether2 link down |
| 8.813 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.813 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.957 | switch2 log | interface,info ether2 link down |
| 14.817 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 15.277 | reboot | switch1 answers again, greeting 0.00924191 s after its connection was made; setting its cables up |
| 15.314 | cable | switch1:eth3 set up |
| 15.316 | cable | switch1:eth1 set up |
| 15.316 | cable | switch1:eth1 up at both ends |
| 15.319 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 15.322 | cable | switch1:eth2 set up |
| 15.322 | cable | switch1:eth2 up at both ends |
| 15.328 | host2 eth1 | carrier no → yes; between 15.227 and 15.374 s |
| 15.420 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.428 | host2 eth1 | partner system 52:54:00:1d:d1:03 → 00:00:00:00:00:00; between 15.327 and 15.474 s |
| 15.958 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.058 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.026 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 21.060 | switch1 log | bridge,warning "bridge" peer link down |
| 21.109 | recovery | full lab state after reboot of switch1: fail |
| 23.164 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:1d:d1:03; between 23.064 and 23.211 s |
| 23.203 | switch1 log | interface,info access-switch link up |
| 23.209 | switch1 log | interface,info host2 link up |
| 23.464 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:ad:de:03 → 52:54:00:1d:d1:03; between 23.364 and 23.514 s |
| 23.814 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.026 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.059 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.059 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.562 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 25.867 | host2 eth1 | eligible no → yes; between 25.766 and 25.917 s |
| 26.859 | recovery | full lab state after reboot of switch1: pass |
| 42.859 | step | Reboot recovery |
| 45.860 | state | MLAG-state sampling stopped |
| 45.896 | state | host-bond sampling stopped |
| 45.896 | steps | last step ended |
| 47.032 | state | check after the steps: pass |
| 47.032 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.032 | state | All three switches run with spanning tree off. pass |
| 47.032 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.032 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.032 | streams | measurement ended; captures wait for final replies |
| 47.546 | stopped | captures and streams stopped |
| 47.585 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.630 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.660 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.665 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
