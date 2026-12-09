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

- Uptime before dispatch was 57 s. The switch reported 19 s at +22.0895 s.
- The switch stopped answering at +0.0553726 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.116266 s. It answered again at +16.9863 s, and the cables were up by +17.045 s.
- The connection that got the greeting was opened at +14.9431 s, made at +16.9746 s and got it at +16.9859 s, 0.0112329 s after it was made.
- Full lab state was pass at +22.6758 s, against a 60 s limit.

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
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 38 samples, 4 unreachable, longest interval 5.00579 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00058 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.808 s; first unreachable sample: switch1 at 8.808 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.193 | 3.807 | 71 | 66 |
| switch1 | ether2 | -0.193 | 3.807 | 30 | 30 |
| switch1 | ether3 | -0.193 | 3.807 | 124 | 52 |
| switch1 | ether4 | -0.193 | 3.807 | 56 | 121 |
| switch1 | access-switch | -0.193 | 3.807 | 124 | 52 |
| switch1 | host2 | -0.193 | 3.807 | 56 | 121 |
| switch1 | lo | -0.193 | 3.807 | 1 | 1 |
| switch1 | mgmt | -0.193 | 3.807 | 73 | 67 |
| switch2 | ether1 | -0.193 | 3.808 | 67 | 58 |
| switch2 | ether2 | -0.193 | 3.808 | 26 | 26 |
| switch2 | ether3 | -0.193 | 3.808 | 44 | 98 |
| switch2 | ether4 | -0.193 | 3.808 | 102 | 38 |
| switch2 | access-switch | -0.193 | 3.808 | 44 | 98 |
| switch2 | host2 | -0.193 | 3.808 | 102 | 38 |
| switch2 | lo | -0.193 | 3.808 | 1 | 1 |
| switch2 | mgmt | -0.193 | 3.808 | 69 | 59 |
| access-switch | ether1 | -0.192 | 3.808 | 68 | 58 |
| access-switch | ether2 | -0.192 | 3.808 | 52 | 124 |
| access-switch | ether3 | -0.192 | 3.808 | 127 | 55 |
| access-switch | ether4 | -0.192 | 3.808 | 165 | 155 |
| access-switch | lo | -0.192 | 3.808 | 1 | 1 |
| access-switch | mgmt | -0.192 | 3.808 | 70 | 59 |
| access-switch | uplink | -0.192 | 3.808 | 179 | 179 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.807 | 7.808 | 28 | 25 |
| switch1 | ether2 | 3.807 | 7.808 | 9 | 10 |
| switch1 | ether3 | 3.807 | 7.808 | 122 | 44 |
| switch1 | ether4 | 3.807 | 7.808 | 44 | 121 |
| switch1 | access-switch | 3.807 | 7.808 | 122 | 44 |
| switch1 | host2 | 3.807 | 7.808 | 44 | 121 |
| switch1 | mgmt | 3.807 | 7.808 | 28 | 25 |
| switch2 | ether1 | 3.808 | 7.808 | 31 | 27 |
| switch2 | ether2 | 3.808 | 7.808 | 10 | 8 |
| switch2 | ether3 | 3.808 | 7.808 | 45 | 121 |
| switch2 | ether4 | 3.808 | 7.808 | 120 | 43 |
| switch2 | access-switch | 3.808 | 7.808 | 45 | 121 |
| switch2 | host2 | 3.808 | 7.808 | 120 | 43 |
| switch2 | mgmt | 3.808 | 7.808 | 31 | 27 |
| access-switch | ether1 | 3.808 | 7.808 | 32 | 30 |
| access-switch | ether2 | 3.808 | 7.808 | 44 | 122 |
| access-switch | ether3 | 3.808 | 7.808 | 123 | 45 |
| access-switch | ether4 | 3.808 | 7.808 | 158 | 161 |
| access-switch | mgmt | 3.808 | 7.808 | 32 | 30 |
| access-switch | uplink | 3.808 | 7.808 | 167 | 167 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.808 | 46.024 | 303 | 488 |
| switch1 | ether2 | 7.808 | 46.024 | 67 | 74 |
| switch1 | ether3 | 7.808 | 46.024 | 519 | 193 |
| switch1 | ether4 | 7.808 | 46.024 | 188 | 515 |
| switch1 | access-switch | 7.808 | 46.024 | 519 | 193 |
| switch1 | bridge | 7.808 | 46.024 | 2 | 0 |
| switch1 | host2 | 7.808 | 46.024 | 188 | 515 |
| switch1 | lo | 7.808 | 46.024 | 1 | 1 |
| switch1 | mgmt | 7.808 | 46.024 | 275 | 231 |
| switch2 | ether1 | 7.808 | 46.812 | 335 | 304 |
| switch2 | ether2 | 7.808 | 46.812 | 85 | 88 |
| switch2 | ether3 | 7.808 | 46.812 | 995 | 1363 |
| switch2 | ether4 | 7.808 | 46.812 | 1369 | 991 |
| switch2 | access-switch | 7.808 | 46.812 | 995 | 1363 |
| switch2 | bridge | 7.808 | 46.812 | 4 | 0 |
| switch2 | host2 | 7.808 | 46.812 | 1369 | 991 |
| switch2 | lo | 7.808 | 46.812 | 1 | 1 |
| switch2 | mgmt | 7.808 | 46.812 | 336 | 301 |
| access-switch | ether1 | 7.808 | 46.812 | 331 | 300 |
| access-switch | ether2 | 7.808 | 46.812 | 216 | 593 |
| access-switch | ether3 | 7.808 | 46.812 | 1364 | 995 |
| access-switch | ether4 | 7.808 | 46.812 | 1524 | 1509 |
| access-switch | lo | 7.808 | 46.812 | 1 | 1 |
| access-switch | mgmt | 7.808 | 46.812 | 332 | 297 |
| access-switch | uplink | 7.808 | 46.812 | 1580 | 1588 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.024 | 49.025 | 24 | 23 |
| switch1 | ether2 | 46.024 | 49.025 | 13 | 8 |
| switch1 | ether3 | 46.024 | 49.025 | 94 | 32 |
| switch1 | ether4 | 46.024 | 49.025 | 37 | 89 |
| switch1 | access-switch | 46.024 | 49.025 | 94 | 32 |
| switch1 | host2 | 46.024 | 49.025 | 37 | 89 |
| switch1 | lo | 46.024 | 49.025 | 1 | 1 |
| switch1 | mgmt | 46.024 | 49.025 | 26 | 25 |
| switch2 | ether1 | 46.812 | 49.812 | 24 | 24 |
| switch2 | ether2 | 46.812 | 49.812 | 6 | 6 |
| switch2 | ether3 | 46.812 | 49.812 | 31 | 90 |
| switch2 | ether4 | 46.812 | 49.812 | 90 | 32 |
| switch2 | access-switch | 46.812 | 49.812 | 31 | 90 |
| switch2 | host2 | 46.812 | 49.812 | 90 | 32 |
| switch2 | mgmt | 46.812 | 49.812 | 24 | 24 |
| access-switch | ether1 | 46.812 | 49.812 | 23 | 22 |
| access-switch | ether2 | 46.812 | 49.812 | 32 | 89 |
| access-switch | ether3 | 46.812 | 49.812 | 89 | 30 |
| access-switch | ether4 | 46.812 | 49.812 | 115 | 115 |
| access-switch | mgmt | 46.812 | 49.812 | 23 | 22 |
| access-switch | uplink | 46.812 | 49.812 | 121 | 119 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00082 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00109 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.192 | 3.809 | 119 | 52 |
| host2 | eth2 | -0.192 | 3.809 | 45 | 128 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.809 | 7.810 | 119 | 43 |
| host2 | eth2 | 3.809 | 7.810 | 43 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.810 | 46.816 | 578 | 221 |
| host2 | eth2 | 7.810 | 46.816 | 991 | 1369 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 46.816 | 49.816 | 90 | 31 |
| host2 | eth2 | 46.816 | 49.816 | 32 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.616 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.068 | state | lab state before the test, try 1: fail |
| -0.837 | state | lab state before the test, try 2: pass |
| -0.808 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.774 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.729 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.728 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.194 | state | check before the steps: pass |
| -0.194 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.194 | state | All three switches run with spanning tree off. pass |
| -0.194 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.194 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.194 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.194 | state | watching host bonds on host1, host2 |
| -0.193 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.193 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.192 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.192 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:c0:03 |
| -0.192 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:0f:c0:03 |
| -0.191 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.069 | capture | started at access-switch:eth1 |
| -0.069 | capture | started at access-switch:eth2 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.190 | quiet window | clean |
| 4.190 | step | Baseline |
| 8.190 | step | Reboot switch1 with its cables down |
| 8.273 | reboot | dispatching the reboot to switch1 |
| 8.312 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.312 | switch2 log | bridge,warning "bridge" peer link down |
| 8.313 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.313 | switch1 log | bridge,warning "bridge" peer link down |
| 8.317 | reboot | switch1 command returned: accepted |
| 8.329 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.377 | cable | switch1:eth3 set down |
| 8.384 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.387 | cable | switch1:eth1 set down |
| 8.387 | cable | switch1:eth1 down at both ends |
| 8.389 | cable | switch1:eth2 set down |
| 8.390 | cable | switch1:eth2 down at both ends |
| 8.598 | access-switch log | interface,info ether2 link down |
| 8.792 | switch2 log | interface,info ether2 link down |
| 8.808 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.808 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.810 | host2 eth1 | carrier yes → no, eligible yes → no |
| 23.809 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.823 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.260 | reboot | switch1 answers again, greeting 0.0112329 s after its connection was made; setting its cables up |
| 25.303 | cable | switch1:eth3 set up |
| 25.307 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 25.316 | cable | switch1:eth1 set up |
| 25.316 | cable | switch1:eth1 up at both ends |
| 25.318 | cable | switch1:eth2 set up |
| 25.318 | cable | switch1:eth2 up at both ends |
| 25.384 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.598 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.794 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.805 | switch1 log | interface,info access-switch link up |
| 25.810 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.812 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:0f:c0:03 → 00:00:00:00:00:00 |
| 25.821 | switch1 log | interface,info host2 link up |
| 26.387 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.387 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.812 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:0f:c0:03 |
| 28.812 | host2 eth1 | eligible no → yes |
| 30.949 | recovery | full lab state after reboot of switch1: pass |
| 46.949 | step | Reboot recovery |
| 49.950 | state | MLAG-state sampling stopped |
| 49.950 | state | host-bond sampling stopped |
| 49.951 | steps | last step ended |
| 51.044 | state | check after the steps: pass |
| 51.044 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.044 | state | All three switches run with spanning tree off. pass |
| 51.044 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.044 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.044 | streams | measurement ended; captures wait for final replies |
| 51.557 | stopped | captures and streams stopped |
| 51.596 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.627 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.663 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.671 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
