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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 2 at one ping every 100 ms | 0.106805 to 0.311012 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 2 at one ping every 100 ms | 0.106909 to 0.311927 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.207364 to 0.416026 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 2 at one ping every 100 ms | 0.107614 to 0.311912 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 10 s at +12.5778 s.
- The switch stopped answering at +0.0515238 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0901936 s. It answered again at +7.51265 s, and the cables were up by +7.55294 s.
- The connection that got the greeting was opened at +7.50338 s, made at +7.50383 s and got it at +7.51229 s, 0.00846637 s after it was made.
- Full lab state was pass at +19.0747 s, against a 60 s limit.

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

- switch1 · 43 samples, 2 unreachable, longest interval 5.00075 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00027 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00053 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.820 s; first unreachable sample: switch1 at 8.820 s; traffic back: host1-to-host2 at 8.416 s, host2-to-host1 at 8.416 s, host1-via-switch1-to-host2 at 8.416 s, host1-via-switch2-to-host2 at 8.416 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.181 | 3.819 | 69 | 59 |
| switch1 | ether2 | -0.181 | 3.819 | 30 | 30 |
| switch1 | ether3 | -0.181 | 3.819 | 124 | 50 |
| switch1 | ether4 | -0.181 | 3.819 | 54 | 119 |
| switch1 | access-switch | -0.181 | 3.819 | 124 | 50 |
| switch1 | host2 | -0.181 | 3.819 | 54 | 119 |
| switch1 | lo | -0.181 | 3.819 | 1 | 1 |
| switch1 | mgmt | -0.181 | 3.819 | 71 | 60 |
| switch2 | ether1 | -0.181 | 3.820 | 72 | 63 |
| switch2 | ether2 | -0.181 | 3.820 | 30 | 30 |
| switch2 | ether3 | -0.181 | 3.820 | 52 | 126 |
| switch2 | ether4 | -0.181 | 3.820 | 130 | 47 |
| switch2 | access-switch | -0.181 | 3.820 | 52 | 126 |
| switch2 | host2 | -0.181 | 3.820 | 130 | 47 |
| switch2 | lo | -0.181 | 3.820 | 1 | 1 |
| switch2 | mgmt | -0.181 | 3.820 | 74 | 64 |
| access-switch | ether1 | -0.181 | 3.820 | 69 | 62 |
| access-switch | ether2 | -0.181 | 3.820 | 51 | 124 |
| access-switch | ether3 | -0.181 | 3.820 | 126 | 51 |
| access-switch | ether4 | -0.181 | 3.820 | 164 | 155 |
| access-switch | lo | -0.181 | 3.820 | 1 | 1 |
| access-switch | mgmt | -0.181 | 3.820 | 71 | 63 |
| access-switch | uplink | -0.181 | 3.820 | 177 | 175 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.819 | 7.820 | 27 | 21 |
| switch1 | ether2 | 3.819 | 7.820 | 10 | 10 |
| switch1 | ether3 | 3.819 | 7.820 | 122 | 45 |
| switch1 | ether4 | 3.819 | 7.820 | 45 | 123 |
| switch1 | access-switch | 3.819 | 7.820 | 122 | 45 |
| switch1 | host2 | 3.819 | 7.820 | 45 | 123 |
| switch1 | mgmt | 3.819 | 7.820 | 27 | 21 |
| switch2 | ether1 | 3.820 | 7.820 | 32 | 25 |
| switch2 | ether2 | 3.820 | 7.820 | 10 | 10 |
| switch2 | ether3 | 3.820 | 7.820 | 43 | 124 |
| switch2 | ether4 | 3.820 | 7.820 | 124 | 44 |
| switch2 | access-switch | 3.820 | 7.820 | 43 | 124 |
| switch2 | host2 | 3.820 | 7.820 | 124 | 44 |
| switch2 | mgmt | 3.820 | 7.820 | 32 | 25 |
| access-switch | ether1 | 3.820 | 7.820 | 28 | 24 |
| access-switch | ether2 | 3.820 | 7.820 | 45 | 122 |
| access-switch | ether3 | 3.820 | 7.820 | 124 | 43 |
| access-switch | ether4 | 3.820 | 7.820 | 159 | 161 |
| access-switch | mgmt | 3.820 | 7.820 | 28 | 24 |
| access-switch | uplink | 3.820 | 7.820 | 169 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.820 | 43.017 | 367 | 300 |
| switch1 | ether2 | 7.820 | 43.017 | 68 | 72 |
| switch1 | ether3 | 7.820 | 43.017 | 513 | 193 |
| switch1 | ether4 | 7.820 | 43.017 | 191 | 510 |
| switch1 | access-switch | 7.820 | 43.017 | 513 | 193 |
| switch1 | bridge | 7.820 | 43.017 | 9 | 0 |
| switch1 | host2 | 7.820 | 43.017 | 191 | 510 |
| switch1 | lo | 7.820 | 43.017 | 1 | 1 |
| switch1 | mgmt | 7.820 | 43.017 | 336 | 272 |
| switch2 | ether1 | 7.820 | 42.823 | 304 | 272 |
| switch2 | ether2 | 7.820 | 42.823 | 77 | 76 |
| switch2 | ether3 | 7.820 | 42.823 | 876 | 1215 |
| switch2 | ether4 | 7.820 | 42.823 | 1216 | 875 |
| switch2 | access-switch | 7.820 | 42.823 | 876 | 1215 |
| switch2 | bridge | 7.820 | 42.823 | 4 | 0 |
| switch2 | host2 | 7.820 | 42.823 | 1216 | 875 |
| switch2 | lo | 7.820 | 42.823 | 1 | 1 |
| switch2 | mgmt | 7.820 | 42.823 | 306 | 270 |
| access-switch | ether1 | 7.820 | 42.824 | 300 | 267 |
| access-switch | ether2 | 7.820 | 42.824 | 200 | 535 |
| access-switch | ether3 | 7.820 | 42.824 | 1215 | 876 |
| access-switch | ether4 | 7.820 | 42.824 | 1352 | 1350 |
| access-switch | lo | 7.820 | 42.824 | 1 | 1 |
| access-switch | mgmt | 7.820 | 42.824 | 302 | 265 |
| access-switch | uplink | 7.820 | 42.824 | 1415 | 1411 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.017 | 46.018 | 22 | 22 |
| switch1 | ether2 | 43.017 | 46.018 | 13 | 8 |
| switch1 | ether3 | 43.017 | 46.018 | 95 | 31 |
| switch1 | ether4 | 43.017 | 46.018 | 37 | 90 |
| switch1 | access-switch | 43.017 | 46.018 | 95 | 31 |
| switch1 | host2 | 43.017 | 46.018 | 37 | 90 |
| switch1 | lo | 43.017 | 46.018 | 1 | 1 |
| switch1 | mgmt | 43.017 | 46.018 | 24 | 24 |
| switch2 | ether1 | 42.823 | 45.823 | 23 | 20 |
| switch2 | ether2 | 42.823 | 45.823 | 8 | 13 |
| switch2 | ether3 | 42.823 | 45.823 | 33 | 91 |
| switch2 | ether4 | 42.823 | 45.823 | 91 | 33 |
| switch2 | access-switch | 42.823 | 45.823 | 33 | 91 |
| switch2 | host2 | 42.823 | 45.823 | 91 | 33 |
| switch2 | mgmt | 42.823 | 45.823 | 23 | 20 |
| access-switch | ether1 | 42.824 | 45.824 | 29 | 23 |
| access-switch | ether2 | 42.824 | 45.824 | 32 | 95 |
| access-switch | ether3 | 42.824 | 45.824 | 91 | 33 |
| access-switch | ether4 | 42.824 | 45.824 | 121 | 117 |
| access-switch | mgmt | 42.824 | 45.824 | 29 | 23 |
| access-switch | uplink | 42.824 | 45.824 | 123 | 128 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 462 samples, 0 unreachable, longest interval 0.269388 s.
- host2 · 463 samples, 0 unreachable, longest interval 0.129179 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.079 | 4.024 | 125 | 54 |
| host2 | eth2 | -0.079 | 4.024 | 47 | 133 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 4.024 | 8.028 | 119 | 43 |
| host2 | eth2 | 4.024 | 8.028 | 42 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 8.028 | 43.178 | 536 | 205 |
| host2 | eth2 | 8.028 | 43.178 | 877 | 1222 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.178 | 46.181 | 89 | 36 |
| host2 | eth2 | 43.178 | 46.181 | 33 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.559 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.062 | state | lab state before the test, try 1: fail |
| -0.821 | state | lab state before the test, try 2: pass |
| -0.783 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.748 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.723 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.721 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.182 | state | check before the steps: pass |
| -0.182 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.182 | state | All three switches run with spanning tree off. pass |
| -0.182 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.182 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.182 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.182 | state | watching host bonds on host1, host2 |
| -0.181 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.181 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.181 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.180 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.179 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:b4:ef:03 |
| -0.179 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:b4:ef:03 |
| -0.067 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.010 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.042 | quiet window | clean |
| 4.042 | step | Baseline |
| 8.042 | step | Reboot switch1 with its cables down |
| 8.126 | reboot | dispatching the reboot to switch1 |
| 8.160 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.161 | switch2 log | bridge,warning "bridge" peer link down |
| 8.161 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.162 | switch1 log | bridge,warning "bridge" peer link down |
| 8.169 | reboot | switch1 command returned: accepted |
| 8.177 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.207 | cable | switch1:eth3 set down |
| 8.209 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination |
| 8.210 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.215 | cable | switch1:eth2 set down |
| 8.215 | cable | switch1:eth2 down at both ends |
| 8.216 | cable | switch1:eth1 set down |
| 8.216 | cable | switch1:eth1 down at both ends |
| 8.228 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.128 and 8.282 s |
| 8.309 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.312 s, request absent at destination |
| 8.309 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.312 s, request absent at destination |
| 8.310 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.311 s, request absent at destination |
| 8.359 | switch2 log | interface,info ether2 link down |
| 8.428 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:b4:ef:03 → 52:54:00:b0:d9:03; between 8.328 and 8.493 s |
| 8.729 | host2 eth2 | eligible no → yes; between 8.629 and 8.777 s |
| 8.820 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.820 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.855 | access-switch log | interface,info ether2 link down |
| 14.821 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 15.634 | host2 eth1 | carrier no → yes; between 15.534 and 15.703 s |
| 15.638 | reboot | switch1 answers again, greeting 0.00846637 s after its connection was made; setting its cables up |
| 15.674 | cable | switch1:eth3 set up |
| 15.677 | cable | switch1:eth1 set up |
| 15.677 | cable | switch1:eth1 up at both ends |
| 15.677 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 15.679 | cable | switch1:eth2 set up |
| 15.679 | cable | switch1:eth2 up at both ends |
| 15.734 | host2 eth1 | partner system 52:54:00:b4:ef:03 → 00:00:00:00:00:00; between 15.634 and 15.781 s |
| 15.855 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.356 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.472 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.015 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 21.443 | recovery | full lab state after reboot of switch1: fail |
| 21.480 | switch1 log | bridge,warning "bridge" peer link down |
| 23.162 | switch1 log | interface,info access-switch link up |
| 23.167 | switch1 log | interface,info host2 link up |
| 23.208 | host2 eth2 | partner system 52:54:00:b0:d9:03 → 52:54:00:b4:ef:03; between 23.108 and 23.263 s |
| 23.409 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:b4:ef:03; between 23.309 and 23.473 s |
| 23.480 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.480 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.821 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.016 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.711 | host2 eth1 | eligible no → yes; between 25.611 and 25.759 s |
| 27.200 | recovery | full lab state after reboot of switch1: pass |
| 43.201 | step | Reboot recovery |
| 46.201 | state | MLAG-state sampling stopped |
| 46.235 | state | host-bond sampling stopped |
| 46.236 | steps | last step ended |
| 47.393 | state | check after the steps: pass |
| 47.393 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.393 | state | All three switches run with spanning tree off. pass |
| 47.393 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.393 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.393 | streams | measurement ended; captures wait for final replies |
| 47.904 | stopped | captures and streams stopped |
| 47.937 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.984 | switch1 log | script,info networka primary-reboot-cables-down end |
| 48.022 | switch2 log | script,info networka primary-reboot-cables-down end |
| 48.023 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
