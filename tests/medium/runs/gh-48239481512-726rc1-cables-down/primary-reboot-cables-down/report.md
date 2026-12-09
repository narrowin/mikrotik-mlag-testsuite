# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role as a switch on hardware does: its cables go down once it stops answering and come back when it answers again. Measure both directions between host1 and host2, plus one stream that crosses only switch1 and one that goes around it, with their paths proven first.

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
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.584 s.
- The switch stopped answering at +0.0510803 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0865198 s. It answered again at +6.50506 s, and the cables were up by +6.54027 s.
- Full lab state was pass at +23.2061 s, against a 60 s limit.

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

- switch1 · 47 samples, 2 unreachable, longest interval 5.00488 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00025 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: access-switch None at 8.820 s; first unreachable sample: switch1 at 8.819 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.181 | 3.819 | 74 | 61 |
| switch1 | ether2 | -0.181 | 3.819 | 29 | 30 |
| switch1 | ether3 | -0.181 | 3.819 | 125 | 50 |
| switch1 | ether4 | -0.181 | 3.819 | 54 | 121 |
| switch1 | access-switch | -0.181 | 3.819 | 125 | 50 |
| switch1 | host2 | -0.181 | 3.819 | 54 | 121 |
| switch1 | lo | -0.181 | 3.819 | 1 | 1 |
| switch1 | mgmt | -0.181 | 3.819 | 76 | 62 |
| switch2 | ether1 | -0.181 | 3.820 | 70 | 57 |
| switch2 | ether2 | -0.181 | 3.820 | 26 | 25 |
| switch2 | ether3 | -0.181 | 3.820 | 44 | 98 |
| switch2 | ether4 | -0.181 | 3.820 | 102 | 36 |
| switch2 | access-switch | -0.181 | 3.820 | 44 | 98 |
| switch2 | host2 | -0.181 | 3.820 | 102 | 36 |
| switch2 | lo | -0.181 | 3.820 | 1 | 1 |
| switch2 | mgmt | -0.181 | 3.820 | 72 | 57 |
| access-switch | ether1 | -0.181 | 3.819 | 67 | 54 |
| access-switch | ether2 | -0.181 | 3.819 | 51 | 125 |
| access-switch | ether3 | -0.181 | 3.819 | 127 | 56 |
| access-switch | ether4 | -0.181 | 3.819 | 164 | 154 |
| access-switch | lo | -0.181 | 3.819 | 1 | 1 |
| access-switch | mgmt | -0.181 | 3.819 | 69 | 55 |
| access-switch | uplink | -0.181 | 3.819 | 178 | 181 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.819 | 7.819 | 33 | 26 |
| switch1 | ether2 | 3.819 | 7.819 | 12 | 11 |
| switch1 | ether3 | 3.819 | 7.819 | 123 | 45 |
| switch1 | ether4 | 3.819 | 7.819 | 45 | 123 |
| switch1 | access-switch | 3.819 | 7.819 | 123 | 45 |
| switch1 | host2 | 3.819 | 7.819 | 45 | 123 |
| switch1 | mgmt | 3.819 | 7.819 | 33 | 25 |
| switch2 | ether1 | 3.820 | 7.820 | 30 | 29 |
| switch2 | ether2 | 3.820 | 7.820 | 11 | 11 |
| switch2 | ether3 | 3.820 | 7.820 | 45 | 121 |
| switch2 | ether4 | 3.820 | 7.820 | 121 | 44 |
| switch2 | access-switch | 3.820 | 7.820 | 45 | 121 |
| switch2 | host2 | 3.820 | 7.820 | 121 | 44 |
| switch2 | mgmt | 3.820 | 7.820 | 30 | 29 |
| access-switch | ether1 | 3.819 | 7.820 | 32 | 28 |
| access-switch | ether2 | 3.819 | 7.820 | 45 | 123 |
| access-switch | ether3 | 3.819 | 7.820 | 124 | 45 |
| access-switch | ether4 | 3.819 | 7.820 | 160 | 161 |
| access-switch | mgmt | 3.819 | 7.820 | 32 | 28 |
| access-switch | uplink | 3.819 | 7.820 | 169 | 168 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.819 | 46.828 | 409 | 351 |
| switch1 | ether2 | 7.819 | 46.828 | 85 | 82 |
| switch1 | ether3 | 7.819 | 46.828 | 626 | 233 |
| switch1 | ether4 | 7.819 | 46.828 | 234 | 618 |
| switch1 | access-switch | 7.819 | 46.828 | 626 | 233 |
| switch1 | bridge | 7.819 | 46.828 | 9 | 0 |
| switch1 | host2 | 7.819 | 46.828 | 234 | 618 |
| switch1 | lo | 7.819 | 46.828 | 2 | 2 |
| switch1 | mgmt | 7.819 | 46.828 | 383 | 331 |
| switch2 | ether1 | 7.820 | 46.823 | 364 | 312 |
| switch2 | ether2 | 7.820 | 46.823 | 85 | 92 |
| switch2 | ether3 | 7.820 | 46.823 | 927 | 1340 |
| switch2 | ether4 | 7.820 | 46.823 | 1347 | 924 |
| switch2 | access-switch | 7.820 | 46.823 | 927 | 1340 |
| switch2 | bridge | 7.820 | 46.823 | 4 | 0 |
| switch2 | host2 | 7.820 | 46.823 | 1347 | 924 |
| switch2 | lo | 7.820 | 46.823 | 1 | 1 |
| switch2 | mgmt | 7.820 | 46.823 | 365 | 310 |
| access-switch | ether1 | 7.820 | 46.823 | 352 | 311 |
| access-switch | ether2 | 7.820 | 46.823 | 244 | 661 |
| access-switch | ether3 | 7.820 | 46.823 | 1341 | 928 |
| access-switch | ether4 | 7.820 | 46.823 | 1523 | 1510 |
| access-switch | lo | 7.820 | 46.823 | 1 | 1 |
| access-switch | mgmt | 7.820 | 46.823 | 354 | 309 |
| access-switch | uplink | 7.820 | 46.823 | 1585 | 1589 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.828 | 49.828 | 24 | 24 |
| switch1 | ether2 | 46.828 | 49.828 | 8 | 8 |
| switch1 | ether3 | 46.828 | 49.828 | 90 | 32 |
| switch1 | ether4 | 46.828 | 49.828 | 32 | 90 |
| switch1 | access-switch | 46.828 | 49.828 | 90 | 32 |
| switch1 | host2 | 46.828 | 49.828 | 32 | 90 |
| switch1 | mgmt | 46.828 | 49.828 | 24 | 24 |
| switch2 | ether1 | 46.823 | 49.823 | 24 | 23 |
| switch2 | ether2 | 46.823 | 49.823 | 8 | 8 |
| switch2 | ether3 | 46.823 | 49.823 | 33 | 91 |
| switch2 | ether4 | 46.823 | 49.823 | 90 | 33 |
| switch2 | access-switch | 46.823 | 49.823 | 33 | 91 |
| switch2 | host2 | 46.823 | 49.823 | 90 | 33 |
| switch2 | mgmt | 46.823 | 49.823 | 24 | 23 |
| access-switch | ether1 | 46.823 | 49.823 | 23 | 21 |
| access-switch | ether2 | 46.823 | 49.823 | 32 | 90 |
| access-switch | ether3 | 46.823 | 49.823 | 91 | 33 |
| access-switch | ether4 | 46.823 | 49.823 | 117 | 117 |
| access-switch | mgmt | 46.823 | 49.823 | 23 | 21 |
| access-switch | uplink | 46.823 | 49.823 | 123 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00089 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00132 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.181 | 3.820 | 119 | 50 |
| host2 | eth2 | -0.181 | 3.820 | 44 | 127 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.820 | 7.820 | 120 | 44 |
| host2 | eth2 | 3.820 | 7.820 | 44 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.820 | 46.827 | 649 | 250 |
| host2 | eth2 | 7.820 | 46.827 | 925 | 1347 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 46.827 | 49.827 | 90 | 32 |
| host2 | eth2 | 46.827 | 49.827 | 33 | 91 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.547 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.047 | state | lab state before the test, try 1: fail |
| -0.809 | state | lab state before the test, try 2: pass |
| -0.778 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.748 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.716 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.712 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.182 | state | check before the steps: pass |
| -0.182 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.182 | state | All three switches run with spanning tree off. pass |
| -0.182 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.182 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.182 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.182 | state | watching host bonds on host1, host2 |
| -0.181 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.181 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.181 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.181 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:30:30:03 |
| -0.181 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:30:30:03 |
| -0.180 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.067 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.009 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.986 | quiet window | clean |
| 3.986 | step | Baseline |
| 7.986 | step | Reboot switch1 with its cables down |
| 8.046 | reboot | dispatching the reboot to switch1 |
| 8.087 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.088 | switch2 log | bridge,warning "bridge" peer link down |
| 8.088 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.088 | reboot | switch1 command returned: accepted |
| 8.089 | switch1 log | bridge,warning "bridge" peer link down |
| 8.097 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.124 | cable | switch1:eth3 set down |
| 8.127 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.130 | cable | switch1:eth1 set down |
| 8.130 | cable | switch1:eth1 down at both ends |
| 8.132 | cable | switch1:eth2 set down |
| 8.132 | cable | switch1:eth2 down at both ends |
| 8.523 | switch2 log | interface,info ether2 link down |
| 8.667 | access-switch log | interface,info ether2 link down |
| 8.819 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.820 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.820 | host2 eth1 | carrier yes → no, eligible yes → no |
| 8.820 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:30:30:03 → 52:54:00:12:17:03 |
| 14.551 | reboot | switch1 answers again; setting its cables up |
| 14.580 | cable | switch1:eth3 set up |
| 14.583 | cable | switch1:eth2 set up |
| 14.583 | cable | switch1:eth2 up at both ends |
| 14.584 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 14.586 | cable | switch1:eth1 set up |
| 14.586 | cable | switch1:eth1 up at both ends |
| 14.667 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.821 | host2 eth1 | carrier no → yes, partner system 52:54:00:30:30:03 → 00:00:00:00:00:00 |
| 14.824 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 15.129 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.526 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.825 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.128 | switch1 log | bridge,warning "bridge" peer link down |
| 20.171 | recovery | full lab state after reboot of switch1: fail |
| 23.098 | switch1 log | interface,info access-switch link up |
| 23.103 | switch1 log | interface,info host2 link up |
| 23.137 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.137 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.821 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.822 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:30:30:03 |
| 23.822 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:12:17:03 → 52:54:00:30:30:03 |
| 23.826 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.710 | recovery | full lab state after reboot of switch1: fail |
| 25.822 | host2 eth1 | eligible no → yes |
| 31.252 | recovery | full lab state after reboot of switch1: pass |
| 47.252 | step | Reboot recovery |
| 50.252 | state | MLAG-state sampling stopped |
| 50.252 | state | host-bond sampling stopped |
| 50.253 | steps | last step ended |
| 51.376 | state | check after the steps: pass |
| 51.376 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.376 | state | All three switches run with spanning tree off. pass |
| 51.376 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.376 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.376 | streams | measurement ended; captures wait for final replies |
| 51.892 | stopped | captures and streams stopped |
| 51.915 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.942 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.968 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.971 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
