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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.207995 to 0.417007 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 3 at one ping every 100 ms | 0.200316 to 0.408048 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.20701 to 0.416012 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.208031 to 0.41602 s | fail |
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

- Uptime before dispatch was 85 s. The switch reported 18 s at +21.6476 s.
- The switch stopped answering at +0.0539887 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.105783 s. It answered again at +16.5489 s, and the cables were up by +16.6031 s.
- The connection that got the greeting was opened at +16.5361 s, made at +16.5366 s and got it at +16.5486 s, 0.0120272 s after it was made.
- Full lab state was pass at +22.4074 s, against a 60 s limit.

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

- switch1 · 38 samples, 4 unreachable, longest interval 5.0054 s.
- switch2 · 50 samples, 0 unreachable, longest interval 1.00015 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00046 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.813 s; first unreachable sample: switch1 at 8.813 s; traffic back: host1-to-host2 at 8.508 s, host2-to-host1 at 8.509 s, host1-via-switch1-to-host2 at 8.524 s, host1-via-switch2-to-host2 at 8.524 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.188 | 3.812 | 141 | 97 |
| switch1 | ether2 | -0.188 | 3.812 | 27 | 27 |
| switch1 | ether3 | -0.188 | 3.812 | 122 | 49 |
| switch1 | ether4 | -0.188 | 3.812 | 54 | 119 |
| switch1 | access-switch | -0.188 | 3.812 | 122 | 49 |
| switch1 | host2 | -0.188 | 3.812 | 54 | 119 |
| switch1 | lo | -0.188 | 3.812 | 1 | 1 |
| switch1 | mgmt | -0.188 | 3.812 | 143 | 99 |
| switch2 | ether1 | -0.188 | 3.813 | 48 | 43 |
| switch2 | ether2 | -0.188 | 3.813 | 27 | 27 |
| switch2 | ether3 | -0.188 | 3.813 | 52 | 124 |
| switch2 | ether4 | -0.188 | 3.813 | 128 | 47 |
| switch2 | access-switch | -0.188 | 3.813 | 52 | 124 |
| switch2 | host2 | -0.188 | 3.813 | 128 | 47 |
| switch2 | lo | -0.188 | 3.813 | 1 | 1 |
| switch2 | mgmt | -0.188 | 3.813 | 50 | 45 |
| access-switch | ether1 | -0.187 | 3.814 | 42 | 41 |
| access-switch | ether2 | -0.187 | 3.814 | 51 | 124 |
| access-switch | ether3 | -0.187 | 3.814 | 125 | 53 |
| access-switch | ether4 | -0.187 | 3.814 | 164 | 152 |
| access-switch | lo | -0.187 | 3.814 | 1 | 1 |
| access-switch | mgmt | -0.187 | 3.814 | 44 | 43 |
| access-switch | uplink | -0.187 | 3.814 | 176 | 177 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.812 | 7.813 | 30 | 28 |
| switch1 | ether2 | 3.812 | 7.813 | 10 | 10 |
| switch1 | ether3 | 3.812 | 7.813 | 122 | 44 |
| switch1 | ether4 | 3.812 | 7.813 | 43 | 122 |
| switch1 | access-switch | 3.812 | 7.813 | 122 | 44 |
| switch1 | host2 | 3.812 | 7.813 | 43 | 122 |
| switch1 | mgmt | 3.812 | 7.813 | 29 | 27 |
| switch2 | ether1 | 3.813 | 7.813 | 32 | 25 |
| switch2 | ether2 | 3.813 | 7.813 | 10 | 10 |
| switch2 | ether3 | 3.813 | 7.813 | 44 | 122 |
| switch2 | ether4 | 3.813 | 7.813 | 121 | 44 |
| switch2 | access-switch | 3.813 | 7.813 | 44 | 122 |
| switch2 | host2 | 3.813 | 7.813 | 121 | 44 |
| switch2 | mgmt | 3.813 | 7.813 | 31 | 24 |
| access-switch | ether1 | 3.814 | 7.814 | 33 | 29 |
| access-switch | ether2 | 3.814 | 7.814 | 44 | 122 |
| access-switch | ether3 | 3.814 | 7.814 | 122 | 44 |
| access-switch | ether4 | 3.814 | 7.814 | 158 | 158 |
| access-switch | mgmt | 3.814 | 7.814 | 32 | 28 |
| access-switch | uplink | 3.814 | 7.814 | 166 | 166 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.813 | 45.829 | 296 | 483 |
| switch1 | ether2 | 7.813 | 45.829 | 78 | 78 |
| switch1 | ether3 | 7.813 | 45.829 | 551 | 204 |
| switch1 | ether4 | 7.813 | 45.829 | 208 | 540 |
| switch1 | access-switch | 7.813 | 45.829 | 551 | 204 |
| switch1 | bridge | 7.813 | 45.829 | 2 | 0 |
| switch1 | host2 | 7.813 | 45.829 | 208 | 540 |
| switch1 | lo | 7.813 | 45.829 | 2 | 2 |
| switch1 | mgmt | 7.813 | 45.829 | 269 | 230 |
| switch2 | ether1 | 7.813 | 45.817 | 334 | 287 |
| switch2 | ether2 | 7.813 | 45.817 | 81 | 84 |
| switch2 | ether3 | 7.813 | 45.817 | 961 | 1323 |
| switch2 | ether4 | 7.813 | 45.817 | 1325 | 960 |
| switch2 | access-switch | 7.813 | 45.817 | 961 | 1323 |
| switch2 | bridge | 7.813 | 45.817 | 4 | 0 |
| switch2 | host2 | 7.813 | 45.817 | 1325 | 960 |
| switch2 | lo | 7.813 | 45.817 | 1 | 1 |
| switch2 | mgmt | 7.813 | 45.817 | 336 | 286 |
| access-switch | ether1 | 7.814 | 45.818 | 328 | 294 |
| access-switch | ether2 | 7.814 | 45.818 | 210 | 572 |
| access-switch | ether3 | 7.814 | 45.818 | 1324 | 961 |
| access-switch | ether4 | 7.814 | 45.818 | 1471 | 1467 |
| access-switch | lo | 7.814 | 45.818 | 1 | 1 |
| access-switch | mgmt | 7.814 | 45.818 | 330 | 292 |
| access-switch | uplink | 7.814 | 45.818 | 1534 | 1533 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.829 | 48.829 | 24 | 24 |
| switch1 | ether2 | 45.829 | 48.829 | 6 | 6 |
| switch1 | ether3 | 45.829 | 48.829 | 91 | 33 |
| switch1 | ether4 | 45.829 | 48.829 | 33 | 91 |
| switch1 | access-switch | 45.829 | 48.829 | 91 | 33 |
| switch1 | host2 | 45.829 | 48.829 | 33 | 91 |
| switch1 | mgmt | 45.829 | 48.829 | 24 | 24 |
| switch2 | ether1 | 45.817 | 48.817 | 24 | 22 |
| switch2 | ether2 | 45.817 | 48.817 | 6 | 6 |
| switch2 | ether3 | 45.817 | 48.817 | 32 | 90 |
| switch2 | ether4 | 45.817 | 48.817 | 89 | 31 |
| switch2 | access-switch | 45.817 | 48.817 | 32 | 90 |
| switch2 | host2 | 45.817 | 48.817 | 89 | 31 |
| switch2 | mgmt | 45.817 | 48.817 | 24 | 22 |
| access-switch | ether1 | 45.818 | 48.818 | 26 | 22 |
| access-switch | ether2 | 45.818 | 48.818 | 32 | 89 |
| access-switch | ether3 | 45.818 | 48.818 | 89 | 32 |
| access-switch | ether4 | 45.818 | 48.818 | 115 | 115 |
| access-switch | mgmt | 45.818 | 48.818 | 26 | 22 |
| access-switch | uplink | 45.818 | 48.818 | 121 | 121 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 498 samples, 0 unreachable, longest interval 0.109362 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.087 | 4.017 | 125 | 54 |
| host2 | eth2 | -0.087 | 4.017 | 47 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.017 | 8.021 | 119 | 43 |
| host2 | eth2 | 4.017 | 8.021 | 43 | 119 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.021 | 46.577 | 575 | 226 |
| host2 | eth2 | 8.021 | 46.577 | 966 | 1343 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 46.577 | 49.580 | 90 | 32 |
| host2 | eth2 | 46.577 | 49.580 | 32 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -36.300 | test | primary-reboot-cables-down started in lab medium-mlag |
| -0.768 | state | lab state before the test, try 1: pass |
| -0.749 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.723 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.703 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.700 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.189 | state | check before the steps: pass |
| -0.189 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.189 | state | All three switches run with spanning tree off. pass |
| -0.189 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.189 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.189 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.189 | state | watching host bonds on host2 |
| -0.188 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.188 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.187 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4b:08:03 |
| -0.187 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4b:08:03 |
| -0.187 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.074 | capture | started at access-switch:eth1 |
| -0.074 | capture | started at access-switch:eth2 |
| -0.074 | capture | started at host1:eth1 |
| -0.074 | capture | started at host1:via-switch1 |
| -0.074 | capture | started at host1:via-switch2 |
| -0.074 | capture | started at host2:bond0 |
| -0.074 | capture | started at host2:eth1 |
| -0.074 | capture | started at host2:eth2 |
| -0.074 | capture | started at switch1:eth1 |
| -0.074 | capture | started at switch2:eth1 |
| -0.020 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.018 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.015 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.111 | quiet window | clean |
| 4.111 | step | Baseline |
| 8.111 | step | Reboot switch1 with its cables down |
| 8.199 | reboot | dispatching the reboot to switch1 |
| 8.222 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:4b:08:03 → 52:54:00:61:91:03; between 8.121 and 8.287 s |
| 8.237 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.238 | switch2 log | bridge,warning "bridge" peer link down |
| 8.239 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.240 | switch1 log | bridge,warning "bridge" peer link down |
| 8.243 | reboot | switch1 command returned: accepted |
| 8.253 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.299 | cable | switch1:eth3 set down |
| 8.300 | cable | switch1:eth2 set down |
| 8.300 | cable | switch1:eth2 down at both ends |
| 8.300 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 1 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.303 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.305 | cable | switch1:eth1 set down |
| 8.305 | cable | switch1:eth1 down at both ends |
| 8.308 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.2 to 0.408 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 1 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.316 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 1 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.317 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 1 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.322 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.221 and 8.376 s |
| 8.422 | host2 eth2 | eligible no → yes; between 8.321 and 8.476 s |
| 8.702 | access-switch log | interface,info ether2 link down |
| 8.813 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.813 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.159 | switch2 log | interface,info ether2 link down |
| 23.814 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.748 | reboot | switch1 answers again, greeting 0.0120272 s after its connection was made; setting its cables up |
| 24.791 | cable | switch1:eth3 set up |
| 24.795 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 24.802 | cable | switch1:eth1 set up |
| 24.802 | cable | switch1:eth1 up at both ends |
| 24.802 | cable | switch1:eth2 set up |
| 24.803 | cable | switch1:eth2 up at both ends |
| 24.827 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 24.837 | host2 eth1 | carrier no → yes; between 24.737 and 24.885 s |
| 24.880 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 24.937 | host2 eth1 | partner system 52:54:00:4b:08:03 → 00:00:00:00:00:00; between 24.837 and 25.002 s |
| 25.160 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.168 | switch1 log | interface,info access-switch link up |
| 25.177 | switch1 log | interface,info host2 link up |
| 25.438 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:4b:08:03; between 25.337 and 25.485 s |
| 25.438 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:61:91:03 → 52:54:00:4b:08:03; between 25.337 and 25.485 s |
| 25.703 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.815 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.828 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.882 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 25.882 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 27.764 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 27.840 | host2 eth1 | eligible no → yes; between 27.740 and 27.887 s |
| 30.607 | recovery | full lab state after reboot of switch1: pass |
| 46.607 | step | Reboot recovery |
| 49.608 | state | MLAG-state sampling stopped |
| 49.634 | state | host-bond sampling stopped |
| 49.634 | steps | last step ended |
| 50.776 | state | check after the steps: pass |
| 50.776 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.776 | state | All three switches run with spanning tree off. pass |
| 50.776 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.776 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.776 | streams | measurement ended; captures wait for final replies |
| 51.290 | stopped | captures and streams stopped |
| 51.314 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.342 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.369 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.375 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
