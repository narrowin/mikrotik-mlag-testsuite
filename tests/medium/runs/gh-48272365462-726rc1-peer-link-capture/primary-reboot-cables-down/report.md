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

- Uptime before dispatch was 57 s. The switch reported 10 s at +13.663 s.
- The switch stopped answering at +0.0628841 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.134222 s. It answered again at +8.55964 s, and the cables were up by +8.61849 s.
- The connection that got the greeting was opened at +7.54615 s, made at +8.54818 s and got it at +8.55922 s, 0.0110367 s after it was made.
- Full lab state was pass at +20.1889 s, against a 60 s limit.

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
- switch2 · 48 samples, 0 unreachable, longest interval 1.00109 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00037 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: access-switch None at 8.664 s; first unreachable sample: switch1 at 8.663 s; no stream had an outage; a state other than connected in the step: yes; every switch connected in the last sample of the step: no (switch1 connected, access-switch None, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.338 | 3.663 | 73 | 64 |
| switch1 | ether2 | -0.338 | 3.663 | 31 | 31 |
| switch1 | ether3 | -0.338 | 3.663 | 121 | 51 |
| switch1 | ether4 | -0.338 | 3.663 | 55 | 118 |
| switch1 | access-switch | -0.338 | 3.663 | 121 | 51 |
| switch1 | host2 | -0.338 | 3.663 | 55 | 118 |
| switch1 | lo | -0.338 | 3.663 | 1 | 1 |
| switch1 | mgmt | -0.338 | 3.663 | 75 | 66 |
| switch2 | ether1 | -0.337 | 3.663 | 68 | 58 |
| switch2 | ether2 | -0.337 | 3.663 | 29 | 29 |
| switch2 | ether3 | -0.337 | 3.663 | 40 | 93 |
| switch2 | ether4 | -0.337 | 3.663 | 97 | 36 |
| switch2 | access-switch | -0.337 | 3.663 | 40 | 93 |
| switch2 | host2 | -0.337 | 3.663 | 97 | 36 |
| switch2 | lo | -0.337 | 3.663 | 1 | 1 |
| switch2 | mgmt | -0.337 | 3.663 | 70 | 59 |
| access-switch | ether1 | -0.337 | 3.663 | 66 | 58 |
| access-switch | ether2 | -0.337 | 3.663 | 51 | 121 |
| access-switch | ether3 | -0.337 | 3.663 | 124 | 50 |
| access-switch | ether4 | -0.337 | 3.663 | 160 | 151 |
| access-switch | lo | -0.337 | 3.663 | 1 | 1 |
| access-switch | mgmt | -0.337 | 3.663 | 68 | 60 |
| access-switch | uplink | -0.337 | 3.663 | 175 | 171 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.663 | 7.663 | 33 | 28 |
| switch1 | ether2 | 3.663 | 7.663 | 12 | 11 |
| switch1 | ether3 | 3.663 | 7.663 | 120 | 43 |
| switch1 | ether4 | 3.663 | 7.663 | 43 | 120 |
| switch1 | access-switch | 3.663 | 7.663 | 120 | 43 |
| switch1 | host2 | 3.663 | 7.663 | 43 | 120 |
| switch1 | mgmt | 3.663 | 7.663 | 33 | 27 |
| switch2 | ether1 | 3.663 | 7.663 | 32 | 27 |
| switch2 | ether2 | 3.663 | 7.663 | 11 | 11 |
| switch2 | ether3 | 3.663 | 7.663 | 43 | 122 |
| switch2 | ether4 | 3.663 | 7.663 | 122 | 44 |
| switch2 | access-switch | 3.663 | 7.663 | 43 | 122 |
| switch2 | host2 | 3.663 | 7.663 | 122 | 44 |
| switch2 | mgmt | 3.663 | 7.663 | 32 | 27 |
| access-switch | ether1 | 3.663 | 7.663 | 31 | 31 |
| access-switch | ether2 | 3.663 | 7.663 | 43 | 120 |
| access-switch | ether3 | 3.663 | 7.663 | 119 | 43 |
| access-switch | ether4 | 3.663 | 7.663 | 155 | 156 |
| access-switch | mgmt | 3.663 | 7.663 | 31 | 31 |
| access-switch | uplink | 3.663 | 7.663 | 162 | 163 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.663 | 43.938 | 357 | 308 |
| switch1 | ether2 | 7.663 | 43.938 | 73 | 76 |
| switch1 | ether3 | 7.663 | 43.938 | 532 | 200 |
| switch1 | ether4 | 7.663 | 43.938 | 198 | 532 |
| switch1 | access-switch | 7.663 | 43.938 | 532 | 200 |
| switch1 | bridge | 7.663 | 43.938 | 9 | 0 |
| switch1 | host2 | 7.663 | 43.938 | 198 | 532 |
| switch1 | lo | 7.663 | 43.938 | 1 | 1 |
| switch1 | mgmt | 7.663 | 43.938 | 328 | 282 |
| switch2 | ether1 | 7.663 | 43.668 | 337 | 310 |
| switch2 | ether2 | 7.663 | 43.668 | 84 | 84 |
| switch2 | ether3 | 7.663 | 43.668 | 916 | 1285 |
| switch2 | ether4 | 7.663 | 43.668 | 1291 | 911 |
| switch2 | access-switch | 7.663 | 43.668 | 916 | 1285 |
| switch2 | bridge | 7.663 | 43.668 | 4 | 0 |
| switch2 | host2 | 7.663 | 43.668 | 1291 | 911 |
| switch2 | lo | 7.663 | 43.668 | 1 | 1 |
| switch2 | mgmt | 7.663 | 43.668 | 339 | 309 |
| access-switch | ether1 | 7.663 | 43.667 | 321 | 288 |
| access-switch | ether2 | 7.663 | 43.667 | 208 | 558 |
| access-switch | ether3 | 7.663 | 43.667 | 1257 | 906 |
| access-switch | ether4 | 7.663 | 43.667 | 1404 | 1396 |
| access-switch | lo | 7.663 | 43.667 | 1 | 1 |
| access-switch | mgmt | 7.663 | 43.667 | 323 | 286 |
| access-switch | uplink | 7.663 | 43.667 | 1465 | 1464 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.938 | 46.939 | 24 | 23 |
| switch1 | ether2 | 43.938 | 46.939 | 11 | 6 |
| switch1 | ether3 | 43.938 | 46.939 | 95 | 33 |
| switch1 | ether4 | 43.938 | 46.939 | 37 | 90 |
| switch1 | access-switch | 43.938 | 46.939 | 95 | 33 |
| switch1 | host2 | 43.938 | 46.939 | 37 | 90 |
| switch1 | lo | 43.938 | 46.939 | 1 | 1 |
| switch1 | mgmt | 43.938 | 46.939 | 26 | 25 |
| switch2 | ether1 | 43.668 | 46.668 | 24 | 24 |
| switch2 | ether2 | 43.668 | 46.668 | 6 | 11 |
| switch2 | ether3 | 43.668 | 46.668 | 32 | 90 |
| switch2 | ether4 | 43.668 | 46.668 | 90 | 32 |
| switch2 | access-switch | 43.668 | 46.668 | 32 | 90 |
| switch2 | host2 | 43.668 | 46.668 | 90 | 32 |
| switch2 | mgmt | 43.668 | 46.668 | 24 | 24 |
| access-switch | ether1 | 43.667 | 46.667 | 27 | 22 |
| access-switch | ether2 | 43.667 | 46.667 | 32 | 95 |
| access-switch | ether3 | 43.667 | 46.667 | 90 | 32 |
| access-switch | ether4 | 43.667 | 46.667 | 120 | 116 |
| access-switch | mgmt | 43.667 | 46.667 | 27 | 22 |
| access-switch | uplink | 43.667 | 46.667 | 122 | 127 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 477 samples, 0 unreachable, longest interval 0.129233 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.037 | 4.067 | 121 | 51 |
| host2 | eth2 | -0.037 | 4.067 | 43 | 129 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.067 | 8.071 | 123 | 45 |
| host2 | eth2 | 4.067 | 8.071 | 44 | 124 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.071 | 44.408 | 559 | 212 |
| host2 | eth2 | 8.071 | 44.408 | 904 | 1268 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 44.408 | 47.410 | 91 | 38 |
| host2 | eth2 | 44.408 | 47.410 | 34 | 92 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.806 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.264 | state | lab state before the test, try 1: fail |
| -1.022 | state | lab state before the test, try 2: pass |
| -0.994 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.953 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.906 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.904 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.339 | state | check before the steps: pass |
| -0.339 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.339 | state | All three switches run with spanning tree off. pass |
| -0.339 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.339 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.338 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.338 | state | watching host bonds on host2 |
| -0.338 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.337 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.337 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.337 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:14:b8:03 |
| -0.337 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:14:b8:03 |
| -0.119 | capture | started at access-switch:eth2 |
| -0.119 | capture | started at host1:eth1 |
| -0.119 | capture | started at host1:via-switch2 |
| -0.119 | capture | started at host2:bond0 |
| -0.119 | capture | started at host2:eth1 |
| -0.119 | capture | started at host2:eth2 |
| -0.119 | capture | started at switch1:eth1 |
| -0.119 | capture | started at switch2:eth1 |
| -0.068 | capture | started at access-switch:eth1 |
| -0.068 | capture | started at host1:via-switch1 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.141 | quiet window | clean |
| 4.142 | step | Baseline |
| 8.142 | step | Reboot switch1 with its cables down |
| 8.242 | reboot | dispatching the reboot to switch1 |
| 8.285 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.286 | reboot | switch1 command returned: accepted |
| 8.289 | switch2 log | bridge,warning "bridge" peer link down |
| 8.291 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.292 | switch1 log | bridge,warning "bridge" peer link down |
| 8.305 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.361 | cable | switch1:eth3 set down |
| 8.367 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.372 | host2 eth1 | carrier yes → no; between 8.271 and 8.419 s |
| 8.372 | host2 eth2 | partner system 52:54:00:14:b8:03 → 52:54:00:d0:6b:03; between 8.271 and 8.419 s |
| 8.373 | cable | switch1:eth1 set down |
| 8.373 | cable | switch1:eth1 down at both ends |
| 8.376 | cable | switch1:eth2 set down |
| 8.377 | cable | switch1:eth2 down at both ends |
| 8.472 | host2 eth1 | eligible yes → no; between 8.371 and 8.518 s |
| 8.472 | host2 eth2 | aggregator 1 → 2; between 8.371 and 8.518 s |
| 8.663 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.664 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.800 | switch2 log | interface,info ether2 link down |
| 8.849 | access-switch log | interface,info ether2 link down |
| 14.668 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 16.802 | reboot | switch1 answers again, greeting 0.0110367 s after its connection was made; setting its cables up |
| 16.851 | cable | switch1:eth3 set up |
| 16.854 | cable | switch1:eth1 set up |
| 16.855 | cable | switch1:eth1 up at both ends |
| 16.856 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 16.861 | cable | switch1:eth2 set up |
| 16.861 | cable | switch1:eth2 up at both ends |
| 16.879 | host2 eth1 | carrier no → yes, partner system 52:54:00:14:b8:03 → 00:00:00:00:00:00; between 16.779 and 16.944 s |
| 17.661 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.791 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.849 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 22.658 | switch1 log | bridge,warning "bridge" peer link down |
| 22.688 | recovery | full lab state after reboot of switch1: fail |
| 23.666 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.669 | switch1 log | interface,info access-switch link up |
| 23.676 | switch1 log | interface,info host2 link up |
| 23.842 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:14:b8:03; between 23.742 and 23.907 s |
| 23.842 | host2 eth2 | partner system 52:54:00:d0:6b:03 → 52:54:00:14:b8:03; between 23.742 and 23.907 s |
| 23.937 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.942 | host2 eth2 | aggregator 2 → 1; between 23.842 and 24.007 s |
| 24.661 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.661 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.244 | host2 eth1 | eligible no → yes; between 26.144 and 26.309 s |
| 28.431 | recovery | full lab state after reboot of switch1: pass |
| 44.432 | step | Reboot recovery |
| 47.432 | state | MLAG-state sampling stopped |
| 47.456 | state | host-bond sampling stopped |
| 47.456 | steps | last step ended |
| 48.608 | state | check after the steps: pass |
| 48.608 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.608 | state | All three switches run with spanning tree off. pass |
| 48.608 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.608 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.608 | streams | measurement ended; captures wait for final replies |
| 49.120 | stopped | captures and streams stopped |
| 49.151 | access-switch log | script,info networka primary-reboot-cables-down end |
| 49.192 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.219 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.234 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
