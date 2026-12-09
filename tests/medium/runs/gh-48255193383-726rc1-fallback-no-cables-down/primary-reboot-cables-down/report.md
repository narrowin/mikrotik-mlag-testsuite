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

- Uptime before dispatch was 56 s. The switch reported 8 s at +10.887 s.
- The switch stopped answering at +0.0517426 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0854628 s. It answered again at +5.81997 s, and the cables were up by +5.85904 s.
- The connection that got the greeting was opened at +1.6877 s, made at +5.81206 s and got it at +5.81899 s, 0.0069339 s after it was made.
- Full lab state was pass at +22.5073 s, against a 60 s limit.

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

- switch1 · 47 samples, 1 unreachable, longest interval 4.30443 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00016 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00023 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.720 s; first unreachable sample: switch1 at 8.720 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.281 | 3.720 | 72 | 63 |
| switch1 | ether2 | -0.281 | 3.720 | 36 | 36 |
| switch1 | ether3 | -0.281 | 3.720 | 122 | 52 |
| switch1 | ether4 | -0.281 | 3.720 | 56 | 119 |
| switch1 | access-switch | -0.281 | 3.720 | 122 | 52 |
| switch1 | host2 | -0.281 | 3.720 | 56 | 119 |
| switch1 | lo | -0.281 | 3.720 | 1 | 1 |
| switch1 | mgmt | -0.281 | 3.720 | 74 | 64 |
| switch2 | ether1 | -0.280 | 3.720 | 72 | 67 |
| switch2 | ether2 | -0.280 | 3.720 | 41 | 36 |
| switch2 | ether3 | -0.280 | 3.720 | 51 | 131 |
| switch2 | ether4 | -0.280 | 3.720 | 134 | 49 |
| switch2 | access-switch | -0.280 | 3.720 | 51 | 131 |
| switch2 | host2 | -0.280 | 3.720 | 134 | 49 |
| switch2 | lo | -0.280 | 3.720 | 1 | 1 |
| switch2 | mgmt | -0.280 | 3.720 | 74 | 66 |
| access-switch | ether1 | -0.280 | 3.720 | 68 | 65 |
| access-switch | ether2 | -0.280 | 3.720 | 52 | 122 |
| access-switch | ether3 | -0.280 | 3.720 | 124 | 50 |
| access-switch | ether4 | -0.280 | 3.720 | 160 | 152 |
| access-switch | lo | -0.280 | 3.720 | 1 | 1 |
| access-switch | mgmt | -0.280 | 3.720 | 70 | 66 |
| access-switch | uplink | -0.280 | 3.720 | 176 | 172 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.720 | 7.720 | 33 | 27 |
| switch1 | ether2 | 3.720 | 7.720 | 12 | 11 |
| switch1 | ether3 | 3.720 | 7.720 | 123 | 45 |
| switch1 | ether4 | 3.720 | 7.720 | 45 | 123 |
| switch1 | access-switch | 3.720 | 7.720 | 123 | 45 |
| switch1 | host2 | 3.720 | 7.720 | 45 | 123 |
| switch1 | mgmt | 3.720 | 7.720 | 33 | 27 |
| switch2 | ether1 | 3.720 | 7.720 | 34 | 29 |
| switch2 | ether2 | 3.720 | 7.720 | 11 | 12 |
| switch2 | ether3 | 3.720 | 7.720 | 44 | 123 |
| switch2 | ether4 | 3.720 | 7.720 | 123 | 44 |
| switch2 | access-switch | 3.720 | 7.720 | 44 | 123 |
| switch2 | host2 | 3.720 | 7.720 | 123 | 44 |
| switch2 | mgmt | 3.720 | 7.720 | 34 | 28 |
| access-switch | ether1 | 3.720 | 7.721 | 28 | 26 |
| access-switch | ether2 | 3.720 | 7.721 | 45 | 123 |
| access-switch | ether3 | 3.720 | 7.721 | 123 | 44 |
| access-switch | ether4 | 3.720 | 7.721 | 159 | 160 |
| access-switch | mgmt | 3.720 | 7.721 | 28 | 25 |
| access-switch | uplink | 3.720 | 7.721 | 168 | 167 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.720 | 46.027 | 432 | 366 |
| switch1 | ether2 | 7.720 | 46.027 | 83 | 79 |
| switch1 | ether3 | 7.720 | 46.027 | 619 | 231 |
| switch1 | ether4 | 7.720 | 46.027 | 232 | 612 |
| switch1 | access-switch | 7.720 | 46.027 | 619 | 231 |
| switch1 | bridge | 7.720 | 46.027 | 9 | 0 |
| switch1 | host2 | 7.720 | 46.027 | 232 | 612 |
| switch1 | lo | 7.720 | 46.027 | 2 | 2 |
| switch1 | mgmt | 7.720 | 46.027 | 405 | 341 |
| switch2 | ether1 | 7.720 | 45.723 | 358 | 315 |
| switch2 | ether2 | 7.720 | 45.723 | 82 | 89 |
| switch2 | ether3 | 7.720 | 45.723 | 912 | 1308 |
| switch2 | ether4 | 7.720 | 45.723 | 1313 | 910 |
| switch2 | access-switch | 7.720 | 45.723 | 912 | 1308 |
| switch2 | bridge | 7.720 | 45.723 | 4 | 0 |
| switch2 | host2 | 7.720 | 45.723 | 1313 | 910 |
| switch2 | lo | 7.720 | 45.723 | 1 | 1 |
| switch2 | mgmt | 7.720 | 45.723 | 360 | 314 |
| access-switch | ether1 | 7.721 | 45.724 | 347 | 306 |
| access-switch | ether2 | 7.721 | 45.724 | 234 | 632 |
| access-switch | ether3 | 7.721 | 45.724 | 1308 | 912 |
| access-switch | ether4 | 7.721 | 45.724 | 1481 | 1469 |
| access-switch | lo | 7.721 | 45.724 | 1 | 1 |
| access-switch | mgmt | 7.721 | 45.724 | 349 | 305 |
| access-switch | uplink | 7.721 | 45.724 | 1542 | 1544 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.027 | 49.027 | 24 | 24 |
| switch1 | ether2 | 46.027 | 49.027 | 8 | 8 |
| switch1 | ether3 | 46.027 | 49.027 | 90 | 31 |
| switch1 | ether4 | 46.027 | 49.027 | 32 | 90 |
| switch1 | access-switch | 46.027 | 49.027 | 90 | 31 |
| switch1 | host2 | 46.027 | 49.027 | 32 | 90 |
| switch1 | mgmt | 46.027 | 49.027 | 24 | 24 |
| switch2 | ether1 | 45.723 | 48.723 | 22 | 20 |
| switch2 | ether2 | 45.723 | 48.723 | 8 | 8 |
| switch2 | ether3 | 45.723 | 48.723 | 32 | 90 |
| switch2 | ether4 | 45.723 | 48.723 | 90 | 31 |
| switch2 | access-switch | 45.723 | 48.723 | 32 | 90 |
| switch2 | host2 | 45.723 | 48.723 | 90 | 31 |
| switch2 | mgmt | 45.723 | 48.723 | 22 | 20 |
| access-switch | ether1 | 45.724 | 48.724 | 22 | 22 |
| access-switch | ether2 | 45.724 | 48.724 | 31 | 90 |
| access-switch | ether3 | 45.724 | 48.724 | 90 | 32 |
| access-switch | ether4 | 45.724 | 48.724 | 116 | 116 |
| access-switch | mgmt | 45.724 | 48.724 | 22 | 22 |
| access-switch | uplink | 45.724 | 48.724 | 121 | 122 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.00086 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00064 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.280 | 3.721 | 116 | 50 |
| host2 | eth2 | -0.280 | 3.721 | 44 | 124 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.721 | 7.722 | 120 | 44 |
| host2 | eth2 | 3.721 | 7.722 | 43 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.722 | 45.724 | 624 | 241 |
| host2 | eth2 | 7.722 | 45.724 | 911 | 1317 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.724 | 48.725 | 90 | 32 |
| host2 | eth2 | 45.724 | 48.725 | 31 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.624 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.121 | state | lab state before the test, try 1: fail |
| -0.884 | state | lab state before the test, try 2: pass |
| -0.855 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.825 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.795 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.792 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.281 | state | check before the steps: pass |
| -0.281 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.281 | state | All three switches run with spanning tree off. pass |
| -0.281 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.281 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.281 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.281 | state | watching host bonds on host1, host2 |
| -0.281 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.280 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.280 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.280 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:37:7a:03 |
| -0.280 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:37:7a:03 |
| -0.279 | host1 bond0 | unreadable: the bond0 report lists no member |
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
| -0.009 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.969 | quiet window | clean |
| 3.969 | step | Baseline |
| 7.969 | step | Reboot switch1 with its cables down |
| 8.033 | reboot | dispatching the reboot to switch1 |
| 8.072 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.072 | switch2 log | bridge,warning "bridge" peer link down |
| 8.073 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.073 | switch1 log | bridge,warning "bridge" peer link down |
| 8.076 | reboot | switch1 command returned: accepted |
| 8.085 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.113 | cable | switch1:eth3 set down |
| 8.115 | cable | switch1:eth1 set down |
| 8.115 | cable | switch1:eth1 down at both ends |
| 8.117 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.119 | cable | switch1:eth2 set down |
| 8.119 | cable | switch1:eth2 down at both ends |
| 8.667 | switch2 log | interface,info ether2 link down |
| 8.710 | access-switch log | interface,info ether2 link down |
| 8.720 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.720 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.722 | host2 eth1 | carrier yes → no, eligible yes → no |
| 9.720 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 13.853 | reboot | switch1 answers again, greeting 0.0069339 s after its connection was made; setting its cables up |
| 13.885 | cable | switch1:eth3 set up |
| 13.887 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 13.892 | cable | switch1:eth2 set up |
| 13.892 | cable | switch1:eth2 up at both ends |
| 13.892 | cable | switch1:eth1 set up |
| 13.892 | cable | switch1:eth1 up at both ends |
| 14.683 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.711 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.722 | host2 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:37:7a:03 → 00:00:00:00:00:00 |
| 14.771 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.025 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.448 | recovery | full lab state after reboot of switch1: fail |
| 19.768 | switch1 log | bridge,warning "bridge" peer link down |
| 23.078 | switch1 log | interface,info access-switch link up |
| 23.081 | switch1 log | interface,info host2 link up |
| 23.722 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.723 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:37:7a:03 |
| 23.769 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.769 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 24.025 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.021 | recovery | full lab state after reboot of switch1: fail |
| 25.723 | host2 eth1 | eligible no → yes |
| 30.541 | recovery | full lab state after reboot of switch1: pass |
| 46.541 | step | Reboot recovery |
| 49.541 | state | MLAG-state sampling stopped |
| 49.541 | state | host-bond sampling stopped |
| 49.542 | steps | last step ended |
| 50.669 | state | check after the steps: pass |
| 50.669 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.669 | state | All three switches run with spanning tree off. pass |
| 50.669 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.669 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.669 | streams | measurement ended; captures wait for final replies |
| 51.180 | stopped | captures and streams stopped |
| 51.202 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.234 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.259 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.263 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
