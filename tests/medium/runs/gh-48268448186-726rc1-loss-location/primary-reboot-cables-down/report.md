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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208012 to 0.416111 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.208011 to 0.415031 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.20813 to 0.416011 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.208011 to 0.416009 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.3855 s.
- The switch stopped answering at +0.0521304 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0888599 s. It answered again at +6.3068 s, and the cables were up by +6.34116 s.
- The connection that got the greeting was opened at +6.29895 s, made at +6.29927 s and got it at +6.30646 s, 0.00718634 s after it was made.
- Full lab state was pass at +23.6521 s, against a 60 s limit.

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

- switch1 · 47 samples, 2 unreachable, longest interval 5.00495 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00054 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.827 s; first unreachable sample: switch1 at 8.826 s; traffic back: host1-to-host2 at 8.524 s, host2-to-host1 at 8.524 s, host1-via-switch1-to-host2 at 8.524 s, host1-via-switch2-to-host2 at 8.524 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.175 | 3.826 | 71 | 59 |
| switch1 | ether2 | -0.175 | 3.826 | 27 | 26 |
| switch1 | ether3 | -0.175 | 3.826 | 124 | 51 |
| switch1 | ether4 | -0.175 | 3.826 | 55 | 120 |
| switch1 | access-switch | -0.175 | 3.826 | 124 | 51 |
| switch1 | host2 | -0.175 | 3.826 | 55 | 120 |
| switch1 | lo | -0.175 | 3.826 | 1 | 1 |
| switch1 | mgmt | -0.175 | 3.826 | 73 | 61 |
| switch2 | ether1 | -0.174 | 3.826 | 72 | 62 |
| switch2 | ether2 | -0.174 | 3.826 | 26 | 27 |
| switch2 | ether3 | -0.174 | 3.826 | 49 | 125 |
| switch2 | ether4 | -0.174 | 3.826 | 128 | 46 |
| switch2 | access-switch | -0.174 | 3.826 | 49 | 125 |
| switch2 | host2 | -0.174 | 3.826 | 128 | 46 |
| switch2 | lo | -0.174 | 3.826 | 1 | 1 |
| switch2 | mgmt | -0.174 | 3.826 | 74 | 64 |
| access-switch | ether1 | -0.174 | 3.826 | 66 | 58 |
| access-switch | ether2 | -0.174 | 3.826 | 51 | 123 |
| access-switch | ether3 | -0.174 | 3.826 | 125 | 49 |
| access-switch | ether4 | -0.174 | 3.826 | 163 | 154 |
| access-switch | lo | -0.174 | 3.826 | 1 | 1 |
| access-switch | mgmt | -0.174 | 3.826 | 68 | 60 |
| access-switch | uplink | -0.174 | 3.826 | 176 | 172 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.826 | 7.826 | 33 | 28 |
| switch1 | ether2 | 3.826 | 7.826 | 11 | 11 |
| switch1 | ether3 | 3.826 | 7.826 | 122 | 45 |
| switch1 | ether4 | 3.826 | 7.826 | 45 | 122 |
| switch1 | access-switch | 3.826 | 7.826 | 122 | 45 |
| switch1 | host2 | 3.826 | 7.826 | 45 | 122 |
| switch1 | mgmt | 3.826 | 7.826 | 33 | 27 |
| switch2 | ether1 | 3.826 | 7.826 | 29 | 24 |
| switch2 | ether2 | 3.826 | 7.826 | 11 | 11 |
| switch2 | ether3 | 3.826 | 7.826 | 45 | 124 |
| switch2 | ether4 | 3.826 | 7.826 | 124 | 45 |
| switch2 | access-switch | 3.826 | 7.826 | 45 | 124 |
| switch2 | host2 | 3.826 | 7.826 | 124 | 45 |
| switch2 | mgmt | 3.826 | 7.826 | 29 | 23 |
| access-switch | ether1 | 3.826 | 7.827 | 31 | 29 |
| access-switch | ether2 | 3.826 | 7.827 | 45 | 122 |
| access-switch | ether3 | 3.826 | 7.827 | 124 | 45 |
| access-switch | ether4 | 3.826 | 7.827 | 159 | 161 |
| access-switch | mgmt | 3.826 | 7.827 | 32 | 29 |
| access-switch | uplink | 3.826 | 7.827 | 169 | 167 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.826 | 46.835 | 409 | 361 |
| switch1 | ether2 | 7.826 | 46.835 | 86 | 82 |
| switch1 | ether3 | 7.826 | 46.835 | 627 | 233 |
| switch1 | ether4 | 7.826 | 46.835 | 234 | 621 |
| switch1 | access-switch | 7.826 | 46.835 | 627 | 233 |
| switch1 | bridge | 7.826 | 46.835 | 9 | 0 |
| switch1 | host2 | 7.826 | 46.835 | 234 | 621 |
| switch1 | lo | 7.826 | 46.835 | 2 | 2 |
| switch1 | mgmt | 7.826 | 46.835 | 382 | 341 |
| switch2 | ether1 | 7.826 | 46.830 | 367 | 317 |
| switch2 | ether2 | 7.826 | 46.830 | 85 | 93 |
| switch2 | ether3 | 7.826 | 46.830 | 911 | 1336 |
| switch2 | ether4 | 7.826 | 46.830 | 1332 | 913 |
| switch2 | access-switch | 7.826 | 46.830 | 911 | 1336 |
| switch2 | bridge | 7.826 | 46.830 | 4 | 0 |
| switch2 | host2 | 7.826 | 46.830 | 1332 | 913 |
| switch2 | lo | 7.826 | 46.830 | 1 | 1 |
| switch2 | mgmt | 7.826 | 46.830 | 368 | 315 |
| access-switch | ether1 | 7.827 | 46.830 | 347 | 309 |
| access-switch | ether2 | 7.827 | 46.830 | 244 | 663 |
| access-switch | ether3 | 7.827 | 46.830 | 1336 | 911 |
| access-switch | ether4 | 7.827 | 46.830 | 1509 | 1506 |
| access-switch | lo | 7.827 | 46.830 | 1 | 1 |
| access-switch | mgmt | 7.827 | 46.830 | 347 | 306 |
| access-switch | uplink | 7.827 | 46.830 | 1580 | 1574 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.835 | 49.836 | 24 | 24 |
| switch1 | ether2 | 46.835 | 49.836 | 8 | 9 |
| switch1 | ether3 | 46.835 | 49.836 | 90 | 32 |
| switch1 | ether4 | 46.835 | 49.836 | 32 | 90 |
| switch1 | access-switch | 46.835 | 49.836 | 90 | 32 |
| switch1 | host2 | 46.835 | 49.836 | 32 | 90 |
| switch1 | mgmt | 46.835 | 49.836 | 24 | 24 |
| switch2 | ether1 | 46.830 | 49.830 | 21 | 19 |
| switch2 | ether2 | 46.830 | 49.830 | 9 | 8 |
| switch2 | ether3 | 46.830 | 49.830 | 33 | 92 |
| switch2 | ether4 | 46.830 | 49.830 | 92 | 33 |
| switch2 | access-switch | 46.830 | 49.830 | 33 | 92 |
| switch2 | host2 | 46.830 | 49.830 | 92 | 33 |
| switch2 | mgmt | 46.830 | 49.830 | 21 | 19 |
| access-switch | ether1 | 46.830 | 49.831 | 20 | 18 |
| access-switch | ether2 | 46.830 | 49.831 | 31 | 90 |
| access-switch | ether3 | 46.830 | 49.831 | 92 | 33 |
| access-switch | ether4 | 46.830 | 49.831 | 117 | 118 |
| access-switch | mgmt | 46.830 | 49.831 | 20 | 18 |
| access-switch | uplink | 46.830 | 49.831 | 123 | 123 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 508 samples, 0 unreachable, longest interval 0.128752 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.073 | 3.932 | 121 | 52 |
| host2 | eth2 | -0.073 | 3.932 | 44 | 129 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 3.932 | 7.935 | 120 | 44 |
| host2 | eth2 | 3.932 | 7.935 | 44 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 7.935 | 47.721 | 677 | 259 |
| host2 | eth2 | 7.935 | 47.721 | 923 | 1359 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 47.721 | 50.723 | 90 | 32 |
| host2 | eth2 | 47.721 | 50.723 | 31 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.537 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.032 | state | lab state before the test, try 1: fail |
| -0.792 | state | lab state before the test, try 2: pass |
| -0.753 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.726 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.695 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.693 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.175 | state | check before the steps: pass |
| -0.175 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.175 | state | All three switches run with spanning tree off. pass |
| -0.175 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.175 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.175 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.175 | state | watching host bonds on host2 |
| -0.175 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.174 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.174 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.173 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d3:68:03 |
| -0.173 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d3:68:03 |
| -0.066 | capture | started at access-switch:eth1 |
| -0.066 | capture | started at access-switch:eth2 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.024 | quiet window | clean |
| 4.024 | step | Baseline |
| 8.024 | step | Reboot switch1 with its cables down |
| 8.092 | reboot | dispatching the reboot to switch1 |
| 8.126 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.126 | switch2 log | bridge,warning "bridge" peer link down |
| 8.127 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.128 | switch1 log | bridge,warning "bridge" peer link down |
| 8.135 | reboot | switch1 command returned: accepted |
| 8.138 | host2 eth1 | carrier yes → no; between 8.036 and 8.202 s |
| 8.144 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.171 | cable | switch1:eth3 set down |
| 8.173 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.179 | cable | switch1:eth1 set down |
| 8.179 | cable | switch1:eth1 down at both ends |
| 8.180 | cable | switch1:eth2 set down |
| 8.180 | cable | switch1:eth2 down at both ends |
| 8.238 | host2 eth1 | eligible yes → no; between 8.137 and 8.302 s |
| 8.316 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.316 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3 |
| 8.316 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.316 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.360 | switch2 log | interface,info ether2 link down |
| 8.438 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:d3:68:03 → 52:54:00:48:c6:03; between 8.337 and 8.484 s |
| 8.738 | host2 eth2 | eligible no → yes; between 8.637 and 8.792 s |
| 8.826 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.827 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.881 | access-switch log | interface,info ether2 link down |
| 14.398 | reboot | switch1 answers again, greeting 0.00718634 s after its connection was made; setting its cables up |
| 14.424 | cable | switch1:eth3 set up |
| 14.427 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 14.432 | cable | switch1:eth2 set up |
| 14.432 | cable | switch1:eth2 up at both ends |
| 14.433 | cable | switch1:eth1 set up |
| 14.433 | cable | switch1:eth1 up at both ends |
| 14.443 | host2 eth1 | carrier no → yes, partner system 52:54:00:d3:68:03 → 00:00:00:00:00:00; between 14.342 and 14.507 s |
| 14.831 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 14.880 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.143 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.361 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.831 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.145 | switch1 log | bridge,warning "bridge" peer link down |
| 20.222 | recovery | full lab state after reboot of switch1: fail |
| 23.136 | switch1 log | interface,info access-switch link up |
| 23.141 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.143 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.143 | switch1 log | interface,info host2 link up |
| 23.289 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:d3:68:03; between 23.188 and 23.343 s |
| 23.289 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:48:c6:03 → 52:54:00:d3:68:03; between 23.188 and 23.343 s |
| 23.828 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.832 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.590 | host2 eth1 | eligible no → yes; between 25.490 and 25.683 s |
| 25.992 | recovery | full lab state after reboot of switch1: fail |
| 31.744 | recovery | full lab state after reboot of switch1: pass |
| 47.744 | step | Reboot recovery |
| 50.744 | state | MLAG-state sampling stopped |
| 50.777 | state | host-bond sampling stopped |
| 50.777 | steps | last step ended |
| 51.896 | state | check after the steps: pass |
| 51.896 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.896 | state | All three switches run with spanning tree off. pass |
| 51.896 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.896 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.897 | streams | measurement ended; captures wait for final replies |
| 52.410 | stopped | captures and streams stopped |
| 52.435 | access-switch log | script,info networka primary-reboot-cables-down end |
| 52.470 | switch1 log | script,info networka primary-reboot-cables-down end |
| 52.493 | switch2 log | script,info networka primary-reboot-cables-down end |
| 52.497 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
