# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 56 s. The switch reported 10 s at +14.1917 s.
- The switch stopped answering at +0.0534735 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0918148 s. It answered again at +9.11844 s, and the cables were up by +9.15674 s.
- The connection that got the greeting was opened at +9.10843 s, made at +9.10898 s and got it at +9.11804 s, 0.00906287 s after it was made.
- Full lab state was pass at +20.3458 s, against a 60 s limit.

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

- switch1 · 42 samples, 2 unreachable, longest interval 5.00468 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00022 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.0003 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.775 s; first unreachable sample: switch1 at 8.775 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.226 | 3.774 | 72 | 61 |
| switch1 | ether2 | -0.226 | 3.774 | 30 | 30 |
| switch1 | ether3 | -0.226 | 3.774 | 124 | 50 |
| switch1 | ether4 | -0.226 | 3.774 | 55 | 119 |
| switch1 | access-switch | -0.226 | 3.774 | 124 | 50 |
| switch1 | host2 | -0.226 | 3.774 | 55 | 119 |
| switch1 | lo | -0.226 | 3.774 | 1 | 1 |
| switch1 | mgmt | -0.226 | 3.774 | 74 | 61 |
| switch2 | ether1 | -0.226 | 3.774 | 69 | 59 |
| switch2 | ether2 | -0.226 | 3.774 | 28 | 28 |
| switch2 | ether3 | -0.226 | 3.774 | 53 | 125 |
| switch2 | ether4 | -0.226 | 3.774 | 129 | 46 |
| switch2 | access-switch | -0.226 | 3.774 | 53 | 125 |
| switch2 | host2 | -0.226 | 3.774 | 129 | 46 |
| switch2 | lo | -0.226 | 3.774 | 1 | 1 |
| switch2 | mgmt | -0.226 | 3.774 | 71 | 60 |
| access-switch | ether1 | -0.226 | 3.775 | 68 | 58 |
| access-switch | ether2 | -0.226 | 3.775 | 50 | 123 |
| access-switch | ether3 | -0.226 | 3.775 | 125 | 53 |
| access-switch | ether4 | -0.226 | 3.775 | 165 | 155 |
| access-switch | lo | -0.226 | 3.775 | 1 | 1 |
| access-switch | mgmt | -0.226 | 3.775 | 70 | 59 |
| access-switch | uplink | -0.226 | 3.775 | 175 | 176 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.774 | 7.775 | 32 | 23 |
| switch1 | ether2 | 3.774 | 7.775 | 10 | 10 |
| switch1 | ether3 | 3.774 | 7.775 | 119 | 44 |
| switch1 | ether4 | 3.774 | 7.775 | 43 | 120 |
| switch1 | access-switch | 3.774 | 7.775 | 119 | 44 |
| switch1 | host2 | 3.774 | 7.775 | 43 | 120 |
| switch1 | mgmt | 3.774 | 7.775 | 32 | 23 |
| switch2 | ether1 | 3.774 | 7.775 | 31 | 29 |
| switch2 | ether2 | 3.774 | 7.775 | 10 | 10 |
| switch2 | ether3 | 3.774 | 7.775 | 44 | 121 |
| switch2 | ether4 | 3.774 | 7.775 | 120 | 43 |
| switch2 | access-switch | 3.774 | 7.775 | 44 | 121 |
| switch2 | host2 | 3.774 | 7.775 | 120 | 43 |
| switch2 | mgmt | 3.774 | 7.775 | 31 | 28 |
| access-switch | ether1 | 3.775 | 7.775 | 29 | 26 |
| access-switch | ether2 | 3.775 | 7.775 | 44 | 119 |
| access-switch | ether3 | 3.775 | 7.775 | 121 | 44 |
| access-switch | ether4 | 3.775 | 7.775 | 155 | 157 |
| access-switch | mgmt | 3.775 | 7.775 | 29 | 26 |
| access-switch | uplink | 3.775 | 7.775 | 165 | 163 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.775 | 44.069 | 356 | 301 |
| switch1 | ether2 | 7.775 | 44.069 | 69 | 72 |
| switch1 | ether3 | 7.775 | 44.069 | 504 | 193 |
| switch1 | ether4 | 7.775 | 44.069 | 188 | 501 |
| switch1 | access-switch | 7.775 | 44.069 | 504 | 193 |
| switch1 | bridge | 7.775 | 44.069 | 9 | 0 |
| switch1 | host2 | 7.775 | 44.069 | 188 | 501 |
| switch1 | lo | 7.775 | 44.069 | 1 | 1 |
| switch1 | mgmt | 7.775 | 44.069 | 327 | 273 |
| switch2 | ether1 | 7.775 | 43.779 | 325 | 296 |
| switch2 | ether2 | 7.775 | 43.779 | 75 | 75 |
| switch2 | ether3 | 7.775 | 43.779 | 924 | 1262 |
| switch2 | ether4 | 7.775 | 43.779 | 1267 | 920 |
| switch2 | access-switch | 7.775 | 43.779 | 924 | 1262 |
| switch2 | bridge | 7.775 | 43.779 | 4 | 0 |
| switch2 | host2 | 7.775 | 43.779 | 1267 | 920 |
| switch2 | lo | 7.775 | 43.779 | 1 | 1 |
| switch2 | mgmt | 7.775 | 43.779 | 326 | 294 |
| access-switch | ether1 | 7.775 | 43.779 | 311 | 289 |
| access-switch | ether2 | 7.775 | 43.779 | 203 | 540 |
| access-switch | ether3 | 7.775 | 43.779 | 1262 | 924 |
| access-switch | ether4 | 7.775 | 43.779 | 1405 | 1395 |
| access-switch | lo | 7.775 | 43.779 | 1 | 1 |
| access-switch | mgmt | 7.775 | 43.779 | 313 | 287 |
| access-switch | uplink | 7.775 | 43.779 | 1465 | 1464 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.069 | 47.069 | 24 | 22 |
| switch1 | ether2 | 44.069 | 47.069 | 13 | 8 |
| switch1 | ether3 | 44.069 | 47.069 | 95 | 31 |
| switch1 | ether4 | 44.069 | 47.069 | 37 | 89 |
| switch1 | access-switch | 44.069 | 47.069 | 95 | 31 |
| switch1 | host2 | 44.069 | 47.069 | 37 | 89 |
| switch1 | lo | 44.069 | 47.069 | 1 | 1 |
| switch1 | mgmt | 44.069 | 47.069 | 26 | 24 |
| switch2 | ether1 | 43.779 | 46.779 | 23 | 23 |
| switch2 | ether2 | 43.779 | 46.779 | 8 | 13 |
| switch2 | ether3 | 43.779 | 46.779 | 32 | 87 |
| switch2 | ether4 | 43.779 | 46.779 | 88 | 32 |
| switch2 | access-switch | 43.779 | 46.779 | 32 | 87 |
| switch2 | host2 | 43.779 | 46.779 | 88 | 32 |
| switch2 | mgmt | 43.779 | 46.779 | 23 | 23 |
| access-switch | ether1 | 43.779 | 46.780 | 27 | 21 |
| access-switch | ether2 | 43.779 | 46.780 | 32 | 93 |
| access-switch | ether3 | 43.779 | 46.780 | 87 | 32 |
| access-switch | ether4 | 43.779 | 46.780 | 118 | 114 |
| access-switch | mgmt | 43.779 | 46.780 | 27 | 21 |
| access-switch | uplink | 43.779 | 46.780 | 119 | 125 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00036 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00057 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.225 | 3.776 | 115 | 51 |
| host2 | eth2 | -0.225 | 3.776 | 43 | 125 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.776 | 7.776 | 123 | 44 |
| host2 | eth2 | 3.776 | 7.776 | 44 | 123 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.776 | 43.780 | 532 | 203 |
| host2 | eth2 | 7.776 | 43.780 | 920 | 1265 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.780 | 46.781 | 90 | 37 |
| host2 | eth2 | 43.780 | 46.781 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.609 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.096 | state | lab state before the test, try 1: fail |
| -0.854 | state | lab state before the test, try 2: pass |
| -0.828 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.798 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.765 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.764 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.227 | state | check before the steps: pass |
| -0.227 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.227 | state | All three switches run with spanning tree off. pass |
| -0.227 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.227 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.227 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.227 | state | watching host bonds on host1, host2 |
| -0.226 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.226 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.226 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.225 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.225 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:28:ac:03 |
| -0.225 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:28:ac:03 |
| -0.063 | capture | started at access-switch:eth1 |
| -0.062 | capture | started at access-switch:eth2 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:via-switch1 |
| -0.062 | capture | started at host1:via-switch2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.009 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.040 | quiet window | clean |
| 4.040 | step | Baseline |
| 8.040 | step | Reboot switch1 with its cables down |
| 8.121 | reboot | dispatching the reboot to switch1 |
| 8.155 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.155 | switch2 log | bridge,warning "bridge" peer link down |
| 8.157 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.157 | switch1 log | bridge,warning "bridge" peer link down |
| 8.164 | reboot | switch1 command returned: accepted |
| 8.174 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.204 | cable | switch1:eth3 set down |
| 8.207 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.211 | cable | switch1:eth2 set down |
| 8.211 | cable | switch1:eth2 down at both ends |
| 8.213 | cable | switch1:eth1 set down |
| 8.213 | cable | switch1:eth1 down at both ends |
| 8.617 | access-switch log | interface,info ether2 link down |
| 8.775 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.775 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.777 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.777 | switch2 log | interface,info ether2 link down |
| 14.779 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 17.239 | reboot | switch1 answers again, greeting 0.00906287 s after its connection was made; setting its cables up |
| 17.270 | cable | switch1:eth3 set up |
| 17.274 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 17.277 | cable | switch1:eth1 set up |
| 17.277 | cable | switch1:eth1 up at both ends |
| 17.278 | cable | switch1:eth2 set up |
| 17.278 | cable | switch1:eth2 up at both ends |
| 17.669 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.778 | host2 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:28:ac:03 → 00:00:00:00:00:00 |
| 17.778 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.099 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 19.066 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.934 | recovery | full lab state after reboot of switch1: fail |
| 23.100 | switch1 log | bridge,warning "bridge" peer link down |
| 24.105 | switch1 log | interface,info access-switch link up |
| 24.111 | switch1 log | interface,info host2 link up |
| 24.777 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.778 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:28:ac:03 |
| 25.067 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.090 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 25.090 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.779 | host2 eth1 | eligible no → yes |
| 28.467 | recovery | full lab state after reboot of switch1: pass |
| 44.467 | step | Reboot recovery |
| 47.468 | state | MLAG-state sampling stopped |
| 47.468 | state | host-bond sampling stopped |
| 47.468 | steps | last step ended |
| 48.616 | state | check after the steps: pass |
| 48.616 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.616 | state | All three switches run with spanning tree off. pass |
| 48.616 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.616 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.616 | streams | measurement ended; captures wait for final replies |
| 49.135 | stopped | captures and streams stopped |
| 49.173 | access-switch log | script,info networka primary-reboot-cables-down end |
| 49.200 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.231 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.237 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
