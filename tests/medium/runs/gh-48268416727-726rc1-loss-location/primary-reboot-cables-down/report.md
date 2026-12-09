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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.208006 to 0.415999 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 8 at one ping every 100 ms | 0.312018 to 0.520041 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.208006 to 0.415992 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 6 at one ping every 100 ms | 0.208026 to 0.416016 s | fail |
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

- Uptime before dispatch was 56 s. The switch reported 10 s at +13.4424 s.
- The switch stopped answering at +0.0479857 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.113278 s. It answered again at +8.34005 s, and the cables were up by +8.39766 s.
- The connection that got the greeting was opened at +8.32789 s, made at +8.32845 s and got it at +8.33958 s, 0.0111281 s after it was made.
- Full lab state was pass at +19.9164 s, against a 60 s limit.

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

- switch1 · 43 samples, 2 unreachable, longest interval 5.0045 s.
- switch2 · 48 samples, 0 unreachable, longest interval 1.00028 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00043 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.816 s; first unreachable sample: switch1 at 8.816 s; traffic back: host1-to-host2 at 23.804 s, host2-to-host1 at 8.708 s, host1-via-switch1-to-host2 at 23.804 s, host1-via-switch2-to-host2 at 23.860 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.185 | 3.815 | 70 | 60 |
| switch1 | ether2 | -0.185 | 3.815 | 30 | 31 |
| switch1 | ether3 | -0.185 | 3.815 | 124 | 50 |
| switch1 | ether4 | -0.185 | 3.815 | 54 | 120 |
| switch1 | access-switch | -0.185 | 3.815 | 124 | 50 |
| switch1 | host2 | -0.185 | 3.815 | 54 | 120 |
| switch1 | lo | -0.185 | 3.815 | 1 | 1 |
| switch1 | mgmt | -0.185 | 3.815 | 72 | 62 |
| switch2 | ether1 | -0.185 | 3.815 | 71 | 63 |
| switch2 | ether2 | -0.185 | 3.815 | 31 | 30 |
| switch2 | ether3 | -0.185 | 3.815 | 51 | 127 |
| switch2 | ether4 | -0.185 | 3.815 | 131 | 47 |
| switch2 | access-switch | -0.185 | 3.815 | 51 | 127 |
| switch2 | host2 | -0.185 | 3.815 | 131 | 47 |
| switch2 | lo | -0.185 | 3.815 | 1 | 1 |
| switch2 | mgmt | -0.185 | 3.815 | 73 | 65 |
| access-switch | ether1 | -0.184 | 3.816 | 68 | 60 |
| access-switch | ether2 | -0.184 | 3.816 | 51 | 125 |
| access-switch | ether3 | -0.184 | 3.816 | 128 | 52 |
| access-switch | ether4 | -0.184 | 3.816 | 164 | 155 |
| access-switch | lo | -0.184 | 3.816 | 1 | 1 |
| access-switch | mgmt | -0.184 | 3.816 | 70 | 62 |
| access-switch | uplink | -0.184 | 3.816 | 179 | 177 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.815 | 7.815 | 33 | 26 |
| switch1 | ether2 | 3.815 | 7.815 | 11 | 12 |
| switch1 | ether3 | 3.815 | 7.815 | 121 | 44 |
| switch1 | ether4 | 3.815 | 7.815 | 44 | 121 |
| switch1 | access-switch | 3.815 | 7.815 | 121 | 44 |
| switch1 | host2 | 3.815 | 7.815 | 44 | 121 |
| switch1 | mgmt | 3.815 | 7.815 | 33 | 26 |
| switch2 | ether1 | 3.815 | 7.816 | 30 | 24 |
| switch2 | ether2 | 3.815 | 7.816 | 12 | 11 |
| switch2 | ether3 | 3.815 | 7.816 | 43 | 123 |
| switch2 | ether4 | 3.815 | 7.816 | 123 | 43 |
| switch2 | access-switch | 3.815 | 7.816 | 43 | 123 |
| switch2 | host2 | 3.815 | 7.816 | 123 | 43 |
| switch2 | mgmt | 3.815 | 7.816 | 30 | 24 |
| access-switch | ether1 | 3.816 | 7.817 | 32 | 30 |
| access-switch | ether2 | 3.816 | 7.817 | 44 | 121 |
| access-switch | ether3 | 3.816 | 7.817 | 123 | 43 |
| access-switch | ether4 | 3.816 | 7.817 | 158 | 161 |
| access-switch | mgmt | 3.816 | 7.817 | 32 | 29 |
| access-switch | uplink | 3.816 | 7.817 | 167 | 164 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.815 | 44.065 | 368 | 317 |
| switch1 | ether2 | 7.815 | 44.065 | 73 | 76 |
| switch1 | ether3 | 7.815 | 44.065 | 533 | 203 |
| switch1 | ether4 | 7.815 | 44.065 | 200 | 532 |
| switch1 | access-switch | 7.815 | 44.065 | 533 | 203 |
| switch1 | bridge | 7.815 | 44.065 | 8 | 0 |
| switch1 | host2 | 7.815 | 44.065 | 200 | 532 |
| switch1 | lo | 7.815 | 44.065 | 1 | 1 |
| switch1 | mgmt | 7.815 | 44.065 | 338 | 286 |
| switch2 | ether1 | 7.816 | 43.819 | 328 | 297 |
| switch2 | ether2 | 7.816 | 43.819 | 79 | 80 |
| switch2 | ether3 | 7.816 | 43.819 | 873 | 1244 |
| switch2 | ether4 | 7.816 | 43.819 | 1230 | 875 |
| switch2 | access-switch | 7.816 | 43.819 | 873 | 1244 |
| switch2 | bridge | 7.816 | 43.819 | 4 | 0 |
| switch2 | host2 | 7.816 | 43.819 | 1230 | 875 |
| switch2 | lo | 7.816 | 43.819 | 1 | 1 |
| switch2 | mgmt | 7.816 | 43.819 | 330 | 295 |
| access-switch | ether1 | 7.817 | 43.820 | 314 | 284 |
| access-switch | ether2 | 7.817 | 43.820 | 214 | 565 |
| access-switch | ether3 | 7.817 | 43.820 | 1244 | 873 |
| access-switch | ether4 | 7.817 | 43.820 | 1377 | 1385 |
| access-switch | lo | 7.817 | 43.820 | 1 | 1 |
| access-switch | mgmt | 7.817 | 43.820 | 315 | 282 |
| access-switch | uplink | 7.817 | 43.820 | 1458 | 1438 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 44.065 | 47.065 | 24 | 24 |
| switch1 | ether2 | 44.065 | 47.065 | 12 | 6 |
| switch1 | ether3 | 44.065 | 47.065 | 94 | 33 |
| switch1 | ether4 | 44.065 | 47.065 | 37 | 89 |
| switch1 | access-switch | 44.065 | 47.065 | 94 | 33 |
| switch1 | host2 | 44.065 | 47.065 | 37 | 89 |
| switch1 | lo | 44.065 | 47.065 | 1 | 1 |
| switch1 | mgmt | 44.065 | 47.065 | 26 | 26 |
| switch2 | ether1 | 43.819 | 46.819 | 23 | 22 |
| switch2 | ether2 | 43.819 | 46.819 | 6 | 12 |
| switch2 | ether3 | 43.819 | 46.819 | 32 | 90 |
| switch2 | ether4 | 43.819 | 46.819 | 90 | 32 |
| switch2 | access-switch | 43.819 | 46.819 | 32 | 90 |
| switch2 | host2 | 43.819 | 46.819 | 90 | 32 |
| switch2 | mgmt | 43.819 | 46.819 | 23 | 22 |
| access-switch | ether1 | 43.820 | 46.821 | 26 | 22 |
| access-switch | ether2 | 43.820 | 46.821 | 32 | 95 |
| access-switch | ether3 | 43.820 | 46.821 | 90 | 32 |
| access-switch | ether4 | 43.820 | 46.821 | 120 | 117 |
| access-switch | mgmt | 43.820 | 46.821 | 26 | 22 |
| access-switch | uplink | 43.820 | 46.821 | 122 | 127 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 474 samples, 0 unreachable, longest interval 0.119542 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.084 | 4.227 | 131 | 55 |
| host2 | eth2 | -0.084 | 4.227 | 48 | 140 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.227 | 8.130 | 117 | 43 |
| host2 | eth2 | 4.227 | 8.130 | 43 | 119 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.130 | 44.219 | 561 | 215 |
| host2 | eth2 | 8.130 | 44.219 | 877 | 1234 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 44.219 | 47.222 | 90 | 38 |
| host2 | eth2 | 44.219 | 47.222 | 31 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.604 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.040 | state | lab state before the test, try 1: fail |
| -0.808 | state | lab state before the test, try 2: pass |
| -0.774 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.726 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.695 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.689 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.186 | state | check before the steps: pass |
| -0.186 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.186 | state | All three switches run with spanning tree off. pass |
| -0.186 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.186 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.186 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.186 | state | watching host bonds on host2 |
| -0.185 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.185 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.184 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.184 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:7e:03 |
| -0.184 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e8:7e:03 |
| -0.072 | capture | started at access-switch:eth1 |
| -0.072 | capture | started at access-switch:eth2 |
| -0.072 | capture | started at host1:eth1 |
| -0.072 | capture | started at host1:via-switch1 |
| -0.072 | capture | started at host1:via-switch2 |
| -0.072 | capture | started at host2:bond0 |
| -0.072 | capture | started at host2:eth1 |
| -0.072 | capture | started at host2:eth2 |
| -0.017 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.013 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.010 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.228 | quiet window | clean |
| 4.228 | step | Baseline |
| 8.228 | step | Reboot switch1 with its cables down |
| 8.334 | reboot | dispatching the reboot to switch1 |
| 8.365 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.366 | switch2 log | bridge,warning "bridge" peer link down |
| 8.367 | reboot | switch1 command returned: accepted |
| 8.368 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.369 | switch1 log | bridge,warning "bridge" peer link down |
| 8.382 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.396 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 1 of 4, access-switch:eth2 0 of 4, host2:eth1 1 of 4, host2:eth2 3 of 4; lost replies seen at access-switch:eth1 0 of 4, access-switch:eth2 1 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 8.413 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.431 | host2 eth1 | carrier yes → no; between 8.330 and 8.489 s |
| 8.434 | cable | switch1:eth3 set down |
| 8.441 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.444 | cable | switch1:eth2 set down |
| 8.444 | cable | switch1:eth2 down at both ends |
| 8.447 | cable | switch1:eth1 set down |
| 8.447 | cable | switch1:eth1 down at both ends |
| 8.492 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.514 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2 |
| 8.531 | host2 eth1 | eligible yes → no; between 8.430 and 8.596 s |
| 8.531 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:e8:7e:03 → 52:54:00:da:5f:03; between 8.430 and 8.596 s |
| 8.816 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.816 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.883 | switch2 log | interface,info ether2 link down |
| 8.913 | access-switch log | interface,info ether2 link down |
| 14.820 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 16.674 | reboot | switch1 answers again, greeting 0.0111281 s after its connection was made; setting its cables up |
| 16.720 | cable | switch1:eth3 set up |
| 16.724 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 16.730 | cable | switch1:eth1 set up |
| 16.730 | cable | switch1:eth1 up at both ends |
| 16.731 | cable | switch1:eth2 set up |
| 16.731 | cable | switch1:eth2 up at both ends |
| 16.739 | host2 eth1 | carrier no → yes; between 16.639 and 16.794 s |
| 16.839 | host2 eth1 | partner system 52:54:00:e8:7e:03 → 00:00:00:00:00:00; between 16.739 and 16.890 s |
| 16.892 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.914 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 17.461 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.062 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.457 | switch1 log | bridge,warning "bridge" peer link down |
| 22.523 | recovery | full lab state after reboot of switch1: fail |
| 23.464 | switch1 log | interface,info access-switch link up |
| 23.471 | switch1 log | interface,info host2 link up |
| 23.580 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.519 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 4 of 4 |
| 23.596 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.596 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.652 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.671 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:e8:7e:03; between 23.570 and 23.718 s |
| 23.671 | host2 eth2 | partner system 52:54:00:da:5f:03 → 52:54:00:e8:7e:03; between 23.570 and 23.718 s |
| 23.771 | host2 eth2 | aggregator 2 → 1; between 23.671 and 23.836 s |
| 23.817 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.063 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.457 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.457 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 25.973 | host2 eth1 | eligible no → yes; between 25.873 and 26.038 s |
| 25.988 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 28.250 | recovery | full lab state after reboot of switch1: pass |
| 44.250 | step | Reboot recovery |
| 47.251 | state | MLAG-state sampling stopped |
| 47.286 | state | host-bond sampling stopped |
| 47.287 | steps | last step ended |
| 48.415 | state | check after the steps: pass |
| 48.415 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.415 | state | All three switches run with spanning tree off. pass |
| 48.415 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.415 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.415 | streams | measurement ended; captures wait for final replies |
| 48.930 | stopped | captures and streams stopped |
| 48.951 | access-switch log | script,info networka primary-reboot-cables-down end |
| 48.986 | switch1 log | script,info networka primary-reboot-cables-down end |
| 49.036 | switch2 log | script,info networka primary-reboot-cables-down end |
| 49.039 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
