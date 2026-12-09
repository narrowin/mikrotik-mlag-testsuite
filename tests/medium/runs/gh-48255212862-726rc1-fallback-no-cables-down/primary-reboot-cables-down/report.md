# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208005 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 19 s at +22.0703 s.
- The switch stopped answering at +0.0553814 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.11727 s. It answered again at +16.9612 s, and the cables were up by +17.0256 s.
- The connection that got the greeting was opened at +16.9494 s, made at +16.9499 s and got it at +16.9608 s, 0.0109137 s after it was made.
- Full lab state was pass at +22.6115 s, against a 60 s limit.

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

- switch1 · 38 samples, 4 unreachable, longest interval 5.00517 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00042 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.0003 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.840 s; first unreachable sample: switch1 at 8.839 s; traffic back: host1-to-host2 at 28.242 s, host2-to-host1 no outage, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.162 | 3.839 | 70 | 64 |
| switch1 | ether2 | -0.162 | 3.839 | 33 | 33 |
| switch1 | ether3 | -0.162 | 3.839 | 127 | 52 |
| switch1 | ether4 | -0.162 | 3.839 | 56 | 124 |
| switch1 | access-switch | -0.162 | 3.839 | 127 | 52 |
| switch1 | host2 | -0.162 | 3.839 | 56 | 124 |
| switch1 | lo | -0.162 | 3.839 | 1 | 1 |
| switch1 | mgmt | -0.162 | 3.839 | 72 | 65 |
| switch2 | ether1 | -0.162 | 3.839 | 71 | 62 |
| switch2 | ether2 | -0.162 | 3.839 | 33 | 33 |
| switch2 | ether3 | -0.162 | 3.839 | 53 | 130 |
| switch2 | ether4 | -0.162 | 3.839 | 134 | 50 |
| switch2 | access-switch | -0.162 | 3.839 | 53 | 130 |
| switch2 | host2 | -0.162 | 3.839 | 134 | 50 |
| switch2 | lo | -0.162 | 3.839 | 1 | 1 |
| switch2 | mgmt | -0.162 | 3.839 | 73 | 63 |
| access-switch | ether1 | -0.161 | 3.839 | 67 | 59 |
| access-switch | ether2 | -0.161 | 3.839 | 52 | 127 |
| access-switch | ether3 | -0.161 | 3.839 | 130 | 53 |
| access-switch | ether4 | -0.161 | 3.839 | 167 | 158 |
| access-switch | lo | -0.161 | 3.839 | 1 | 1 |
| access-switch | mgmt | -0.161 | 3.839 | 69 | 60 |
| access-switch | uplink | -0.161 | 3.839 | 182 | 180 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.839 | 7.839 | 34 | 28 |
| switch1 | ether2 | 3.839 | 7.839 | 12 | 12 |
| switch1 | ether3 | 3.839 | 7.839 | 120 | 45 |
| switch1 | ether4 | 3.839 | 7.839 | 44 | 121 |
| switch1 | access-switch | 3.839 | 7.839 | 120 | 45 |
| switch1 | host2 | 3.839 | 7.839 | 44 | 121 |
| switch1 | mgmt | 3.839 | 7.839 | 34 | 28 |
| switch2 | ether1 | 3.839 | 7.839 | 33 | 29 |
| switch2 | ether2 | 3.839 | 7.839 | 12 | 12 |
| switch2 | ether3 | 3.839 | 7.839 | 43 | 121 |
| switch2 | ether4 | 3.839 | 7.839 | 121 | 43 |
| switch2 | access-switch | 3.839 | 7.839 | 43 | 121 |
| switch2 | host2 | 3.839 | 7.839 | 121 | 43 |
| switch2 | mgmt | 3.839 | 7.839 | 33 | 28 |
| access-switch | ether1 | 3.839 | 7.840 | 30 | 27 |
| access-switch | ether2 | 3.839 | 7.840 | 45 | 120 |
| access-switch | ether3 | 3.839 | 7.840 | 121 | 43 |
| access-switch | ether4 | 3.839 | 7.840 | 156 | 158 |
| access-switch | mgmt | 3.839 | 7.840 | 30 | 26 |
| access-switch | uplink | 3.839 | 7.840 | 166 | 163 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.839 | 46.106 | 270 | 469 |
| switch1 | ether2 | 7.839 | 46.106 | 68 | 73 |
| switch1 | ether3 | 7.839 | 46.106 | 518 | 194 |
| switch1 | ether4 | 7.839 | 46.106 | 189 | 513 |
| switch1 | access-switch | 7.839 | 46.106 | 518 | 194 |
| switch1 | bridge | 7.839 | 46.106 | 2 | 0 |
| switch1 | host2 | 7.839 | 46.106 | 189 | 513 |
| switch1 | lo | 7.839 | 46.106 | 1 | 1 |
| switch1 | mgmt | 7.839 | 46.106 | 242 | 213 |
| switch2 | ether1 | 7.839 | 46.843 | 337 | 302 |
| switch2 | ether2 | 7.839 | 46.843 | 82 | 85 |
| switch2 | ether3 | 7.839 | 46.843 | 992 | 1361 |
| switch2 | ether4 | 7.839 | 46.843 | 1366 | 989 |
| switch2 | access-switch | 7.839 | 46.843 | 992 | 1361 |
| switch2 | bridge | 7.839 | 46.843 | 4 | 0 |
| switch2 | host2 | 7.839 | 46.843 | 1366 | 989 |
| switch2 | lo | 7.839 | 46.843 | 1 | 1 |
| switch2 | mgmt | 7.839 | 46.843 | 338 | 300 |
| access-switch | ether1 | 7.840 | 46.844 | 333 | 297 |
| access-switch | ether2 | 7.840 | 46.844 | 217 | 592 |
| access-switch | ether3 | 7.840 | 46.844 | 1361 | 992 |
| access-switch | ether4 | 7.840 | 46.844 | 1520 | 1508 |
| access-switch | lo | 7.840 | 46.844 | 1 | 1 |
| access-switch | mgmt | 7.840 | 46.844 | 335 | 296 |
| access-switch | uplink | 7.840 | 46.844 | 1578 | 1584 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.106 | 49.106 | 24 | 24 |
| switch1 | ether2 | 46.106 | 49.106 | 13 | 8 |
| switch1 | ether3 | 46.106 | 49.106 | 95 | 32 |
| switch1 | ether4 | 46.106 | 49.106 | 37 | 90 |
| switch1 | access-switch | 46.106 | 49.106 | 95 | 32 |
| switch1 | host2 | 46.106 | 49.106 | 37 | 90 |
| switch1 | lo | 46.106 | 49.106 | 1 | 1 |
| switch1 | mgmt | 46.106 | 49.106 | 26 | 26 |
| switch2 | ether1 | 46.843 | 49.844 | 24 | 22 |
| switch2 | ether2 | 46.843 | 49.844 | 6 | 6 |
| switch2 | ether3 | 46.843 | 49.844 | 32 | 90 |
| switch2 | ether4 | 46.843 | 49.844 | 90 | 32 |
| switch2 | access-switch | 46.843 | 49.844 | 32 | 90 |
| switch2 | host2 | 46.843 | 49.844 | 90 | 32 |
| switch2 | mgmt | 46.843 | 49.844 | 24 | 22 |
| access-switch | ether1 | 46.844 | 49.844 | 25 | 21 |
| access-switch | ether2 | 46.844 | 49.844 | 32 | 90 |
| access-switch | ether3 | 46.844 | 49.844 | 90 | 32 |
| access-switch | ether4 | 46.844 | 49.844 | 116 | 116 |
| access-switch | mgmt | 46.844 | 49.844 | 25 | 21 |
| access-switch | uplink | 46.844 | 49.844 | 122 | 122 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00136 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.00212 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.160 | 3.841 | 119 | 52 |
| host2 | eth2 | -0.160 | 3.841 | 45 | 128 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.841 | 7.842 | 122 | 43 |
| host2 | eth2 | 3.841 | 7.842 | 43 | 123 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.842 | 46.849 | 579 | 223 |
| host2 | eth2 | 7.842 | 46.849 | 990 | 1367 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 46.849 | 49.849 | 89 | 31 |
| host2 | eth2 | 46.849 | 49.849 | 31 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.580 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.028 | state | lab state before the test, try 1: fail |
| -0.785 | state | lab state before the test, try 2: pass |
| -0.762 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.733 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.689 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.684 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.163 | state | check before the steps: pass |
| -0.163 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.163 | state | All three switches run with spanning tree off. pass |
| -0.163 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.163 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.162 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.162 | state | watching host bonds on host1, host2 |
| -0.162 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.162 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.161 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.161 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.160 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4f:c2:03 |
| -0.160 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4f:c2:03 |
| -0.089 | capture | started at access-switch:eth1 |
| -0.089 | capture | started at access-switch:eth2 |
| -0.089 | capture | started at host1:eth1 |
| -0.089 | capture | started at host1:via-switch1 |
| -0.089 | capture | started at host1:via-switch2 |
| -0.089 | capture | started at host2:bond0 |
| -0.089 | capture | started at host2:eth1 |
| -0.089 | capture | started at host2:eth2 |
| -0.035 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.031 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.028 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.025 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.177 | quiet window | clean |
| 4.177 | step | Baseline |
| 8.177 | step | Reboot switch1 with its cables down |
| 8.268 | reboot | dispatching the reboot to switch1 |
| 8.305 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.305 | switch2 log | bridge,warning "bridge" peer link down |
| 8.306 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.307 | switch1 log | bridge,warning "bridge" peer link down |
| 8.312 | reboot | switch1 command returned: accepted |
| 8.324 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.370 | cable | switch1:eth3 set down |
| 8.374 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.383 | cable | switch1:eth1 set down |
| 8.383 | cable | switch1:eth1 down at both ends |
| 8.386 | cable | switch1:eth2 set down |
| 8.386 | cable | switch1:eth2 down at both ends |
| 8.776 | switch2 log | interface,info ether2 link down |
| 8.839 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.840 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.842 | host2 eth1 | carrier yes → no, eligible yes → no |
| 9.247 | access-switch log | interface,info ether2 link down |
| 23.841 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.853 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.230 | reboot | switch1 answers again, greeting 0.0109137 s after its connection was made; setting its cables up |
| 25.275 | cable | switch1:eth3 set up |
| 25.280 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 25.292 | cable | switch1:eth2 set up |
| 25.292 | cable | switch1:eth2 up at both ends |
| 25.294 | cable | switch1:eth1 set up |
| 25.294 | cable | switch1:eth1 up at both ends |
| 25.380 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.815 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.824 | switch1 log | interface,info access-switch link up |
| 25.832 | switch1 log | interface,info host2 link up |
| 25.841 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.846 | host2 eth1 | carrier no → yes |
| 26.248 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 26.378 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.378 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 28.242 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 28.847 | host2 eth1 | eligible no → yes |
| 30.880 | recovery | full lab state after reboot of switch1: pass |
| 46.880 | step | Reboot recovery |
| 49.881 | state | MLAG-state sampling stopped |
| 49.914 | state | host-bond sampling stopped |
| 49.915 | steps | last step ended |
| 51.053 | state | check after the steps: pass |
| 51.053 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.053 | state | All three switches run with spanning tree off. pass |
| 51.053 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.053 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.053 | streams | measurement ended; captures wait for final replies |
| 51.566 | stopped | captures and streams stopped |
| 51.604 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.648 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.681 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.685 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
