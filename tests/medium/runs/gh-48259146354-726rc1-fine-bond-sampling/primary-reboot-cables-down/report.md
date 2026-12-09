# PASS — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables down from its first missed SSH greeting, right after the reboot command returns, until the greeting returns. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208995 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208008 s | pass |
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

- Uptime before dispatch was 56 s. The switch reported 9 s at +11.7953 s.
- The switch stopped answering at +0.0554087 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0990547 s. It answered again at +6.71888 s, and the cables were up by +6.76144 s.
- The connection that got the greeting was opened at +6.70999 s, made at +6.71042 s and got it at +6.7186 s, 0.00818078 s after it was made.
- Full lab state was pass at +18.2278 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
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

- switch1 · 42 samples, 2 unreachable, longest interval 5.00534 s.
- switch2 · 46 samples, 0 unreachable, longest interval 1.00027 s.
- access-switch · 46 samples, 0 unreachable, longest interval 1.00035 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.718 s; first unreachable sample: switch1 at 8.717 s; traffic back: host1-to-host2 at 25.578 s, host2-to-host1 no outage, host1-via-switch1-to-host2 at 25.570 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.284 | 3.717 | 73 | 61 |
| switch1 | ether2 | -0.284 | 3.717 | 32 | 33 |
| switch1 | ether3 | -0.284 | 3.717 | 121 | 49 |
| switch1 | ether4 | -0.284 | 3.717 | 53 | 117 |
| switch1 | access-switch | -0.284 | 3.717 | 121 | 49 |
| switch1 | host2 | -0.284 | 3.717 | 53 | 117 |
| switch1 | lo | -0.284 | 3.717 | 1 | 1 |
| switch1 | mgmt | -0.284 | 3.717 | 75 | 61 |
| switch2 | ether1 | -0.283 | 3.717 | 71 | 63 |
| switch2 | ether2 | -0.283 | 3.717 | 33 | 32 |
| switch2 | ether3 | -0.283 | 3.717 | 49 | 123 |
| switch2 | ether4 | -0.283 | 3.717 | 127 | 45 |
| switch2 | access-switch | -0.283 | 3.717 | 49 | 123 |
| switch2 | host2 | -0.283 | 3.717 | 127 | 45 |
| switch2 | lo | -0.283 | 3.717 | 1 | 1 |
| switch2 | mgmt | -0.283 | 3.717 | 73 | 64 |
| access-switch | ether1 | -0.283 | 3.718 | 66 | 61 |
| access-switch | ether2 | -0.283 | 3.718 | 50 | 121 |
| access-switch | ether3 | -0.283 | 3.718 | 124 | 49 |
| access-switch | ether4 | -0.283 | 3.718 | 159 | 150 |
| access-switch | lo | -0.283 | 3.718 | 1 | 1 |
| access-switch | mgmt | -0.283 | 3.718 | 68 | 62 |
| access-switch | uplink | -0.283 | 3.718 | 174 | 170 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.717 | 7.717 | 33 | 26 |
| switch1 | ether2 | 3.717 | 7.717 | 10 | 10 |
| switch1 | ether3 | 3.717 | 7.717 | 123 | 45 |
| switch1 | ether4 | 3.717 | 7.717 | 45 | 123 |
| switch1 | access-switch | 3.717 | 7.717 | 123 | 45 |
| switch1 | host2 | 3.717 | 7.717 | 45 | 123 |
| switch1 | mgmt | 3.717 | 7.717 | 33 | 26 |
| switch2 | ether1 | 3.717 | 7.717 | 33 | 26 |
| switch2 | ether2 | 3.717 | 7.717 | 10 | 10 |
| switch2 | ether3 | 3.717 | 7.717 | 45 | 125 |
| switch2 | ether4 | 3.717 | 7.717 | 125 | 45 |
| switch2 | access-switch | 3.717 | 7.717 | 45 | 125 |
| switch2 | host2 | 3.717 | 7.717 | 125 | 45 |
| switch2 | mgmt | 3.717 | 7.717 | 33 | 26 |
| access-switch | ether1 | 3.718 | 7.718 | 29 | 29 |
| access-switch | ether2 | 3.718 | 7.718 | 45 | 123 |
| access-switch | ether3 | 3.718 | 7.718 | 125 | 45 |
| access-switch | ether4 | 3.718 | 7.718 | 160 | 162 |
| access-switch | mgmt | 3.718 | 7.718 | 29 | 28 |
| access-switch | uplink | 3.718 | 7.718 | 170 | 168 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.717 | 41.928 | 361 | 303 |
| switch1 | ether2 | 7.717 | 41.928 | 68 | 70 |
| switch1 | ether3 | 7.717 | 41.928 | 492 | 186 |
| switch1 | ether4 | 7.717 | 41.928 | 183 | 490 |
| switch1 | access-switch | 7.717 | 41.928 | 492 | 186 |
| switch1 | bridge | 7.717 | 41.928 | 9 | 0 |
| switch1 | host2 | 7.717 | 41.928 | 183 | 490 |
| switch1 | lo | 7.717 | 41.928 | 1 | 1 |
| switch1 | mgmt | 7.717 | 41.928 | 332 | 281 |
| switch2 | ether1 | 7.717 | 41.720 | 313 | 274 |
| switch2 | ether2 | 7.717 | 41.720 | 75 | 76 |
| switch2 | ether3 | 7.717 | 41.720 | 866 | 1187 |
| switch2 | ether4 | 7.717 | 41.720 | 1193 | 862 |
| switch2 | access-switch | 7.717 | 41.720 | 866 | 1187 |
| switch2 | bridge | 7.717 | 41.720 | 4 | 0 |
| switch2 | host2 | 7.717 | 41.720 | 1193 | 862 |
| switch2 | lo | 7.717 | 41.720 | 1 | 1 |
| switch2 | mgmt | 7.717 | 41.720 | 315 | 272 |
| access-switch | ether1 | 7.718 | 41.721 | 304 | 275 |
| access-switch | ether2 | 7.718 | 41.721 | 191 | 513 |
| access-switch | ether3 | 7.718 | 41.721 | 1187 | 866 |
| access-switch | ether4 | 7.718 | 41.721 | 1321 | 1314 |
| access-switch | lo | 7.718 | 41.721 | 1 | 1 |
| access-switch | mgmt | 7.718 | 41.721 | 306 | 274 |
| access-switch | uplink | 7.718 | 41.721 | 1378 | 1379 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.928 | 44.928 | 23 | 20 |
| switch1 | ether2 | 41.928 | 44.928 | 13 | 8 |
| switch1 | ether3 | 41.928 | 44.928 | 93 | 31 |
| switch1 | ether4 | 41.928 | 44.928 | 36 | 88 |
| switch1 | access-switch | 41.928 | 44.928 | 93 | 31 |
| switch1 | host2 | 41.928 | 44.928 | 36 | 88 |
| switch1 | lo | 41.928 | 44.928 | 1 | 1 |
| switch1 | mgmt | 41.928 | 44.928 | 25 | 22 |
| switch2 | ether1 | 41.720 | 44.720 | 24 | 24 |
| switch2 | ether2 | 41.720 | 44.720 | 8 | 13 |
| switch2 | ether3 | 41.720 | 44.720 | 33 | 90 |
| switch2 | ether4 | 41.720 | 44.720 | 91 | 33 |
| switch2 | access-switch | 41.720 | 44.720 | 33 | 90 |
| switch2 | host2 | 41.720 | 44.720 | 91 | 33 |
| switch2 | mgmt | 41.720 | 44.720 | 24 | 24 |
| access-switch | ether1 | 41.721 | 44.721 | 29 | 23 |
| access-switch | ether2 | 41.721 | 44.721 | 32 | 95 |
| access-switch | ether3 | 41.721 | 44.721 | 90 | 33 |
| access-switch | ether4 | 41.721 | 44.721 | 121 | 117 |
| access-switch | mgmt | 41.721 | 44.721 | 29 | 23 |
| access-switch | uplink | 41.721 | 44.721 | 122 | 128 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 455 samples, 0 unreachable, longest interval 0.271611 s.
- host2 · 456 samples, 0 unreachable, longest interval 0.118254 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.082 | 4.021 | 125 | 53 |
| host2 | eth2 | -0.082 | 4.021 | 46 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 4.021 | 8.025 | 120 | 43 |
| host2 | eth2 | 4.021 | 8.025 | 44 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 8.025 | 42.324 | 516 | 198 |
| host2 | eth2 | 8.025 | 42.324 | 865 | 1202 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 42.324 | 45.327 | 90 | 37 |
| host2 | eth2 | 42.324 | 45.327 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.652 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.142 | state | lab state before the test, try 1: fail |
| -0.913 | state | lab state before the test, try 2: pass |
| -0.876 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.838 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.810 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.805 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.284 | state | check before the steps: pass |
| -0.284 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.284 | state | All three switches run with spanning tree off. pass |
| -0.284 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.284 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.284 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.284 | state | watching host bonds on host1, host2 |
| -0.284 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.283 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.283 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.283 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.282 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:5c:03 |
| -0.282 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d4:5c:03 |
| -0.066 | capture | started at access-switch:eth1 |
| -0.066 | capture | started at access-switch:eth2 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.052 | quiet window | clean |
| 4.052 | step | Baseline |
| 8.052 | step | Reboot switch1 with its cables down |
| 8.131 | reboot | dispatching the reboot to switch1 |
| 8.168 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.169 | switch2 log | bridge,warning "bridge" peer link down |
| 8.170 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.170 | switch1 log | bridge,warning "bridge" peer link down |
| 8.174 | reboot | switch1 command returned: accepted |
| 8.187 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.221 | cable | switch1:eth3 set down |
| 8.224 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.227 | host2 eth1 | carrier yes → no; between 8.125 and 8.281 s |
| 8.228 | cable | switch1:eth2 set down |
| 8.229 | cable | switch1:eth2 down at both ends |
| 8.230 | cable | switch1:eth1 set down |
| 8.230 | cable | switch1:eth1 down at both ends |
| 8.327 | host2 eth1 | eligible yes → no; between 8.227 and 8.376 s |
| 8.388 | access-switch log | interface,info ether2 link down |
| 8.427 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:d4:5c:03 → 52:54:00:af:18:03; between 8.327 and 8.491 s |
| 8.717 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.718 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 9.093 | switch2 log | interface,info ether2 link down |
| 14.723 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.850 | reboot | switch1 answers again, greeting 0.00818078 s after its connection was made; setting its cables up |
| 14.884 | cable | switch1:eth3 set up |
| 14.888 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 14.892 | cable | switch1:eth1 set up |
| 14.892 | cable | switch1:eth1 up at both ends |
| 14.893 | cable | switch1:eth2 set up |
| 14.893 | cable | switch1:eth2 up at both ends |
| 14.932 | host2 eth1 | carrier no → yes, partner system 52:54:00:d4:5c:03 → 00:00:00:00:00:00; between 14.832 and 14.996 s |
| 15.098 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.399 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.653 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 20.623 | recovery | full lab state after reboot of switch1: fail |
| 20.650 | switch1 log | bridge,warning "bridge" peer link down |
| 23.168 | switch1 log | interface,info access-switch link up |
| 23.172 | switch1 log | interface,info host2 link up |
| 23.189 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:d4:5c:03; between 23.088 and 23.253 s |
| 23.189 | host2 eth2 | partner system 52:54:00:af:18:03 → 52:54:00:d4:5c:03; between 23.088 and 23.253 s |
| 23.289 | host2 eth2 | aggregator 2 → 1; between 23.189 and 23.353 s |
| 23.646 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.646 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.719 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.927 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.570 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 25.578 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 25.791 | host2 eth1 | eligible no → yes; between 25.691 and 25.839 s |
| 26.359 | recovery | full lab state after reboot of switch1: pass |
| 42.359 | step | Reboot recovery |
| 45.360 | state | MLAG-state sampling stopped |
| 45.391 | state | host-bond sampling stopped |
| 45.391 | steps | last step ended |
| 46.509 | state | check after the steps: pass |
| 46.509 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.509 | state | All three switches run with spanning tree off. pass |
| 46.509 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.509 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.509 | streams | measurement ended; captures wait for final replies |
| 47.022 | stopped | captures and streams stopped |
| 47.047 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.083 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.118 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.119 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
