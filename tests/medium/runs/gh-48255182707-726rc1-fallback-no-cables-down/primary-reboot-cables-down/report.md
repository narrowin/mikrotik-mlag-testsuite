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
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207028 s | pass |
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

- Uptime before dispatch was 57 s. The switch reported 9 s at +11.9827 s.
- The switch stopped answering at +0.0520508 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.0953079 s. It answered again at +6.91597 s, and the cables were up by +6.95855 s.
- The connection that got the greeting was opened at +6.90694 s, made at +6.90739 s and got it at +6.91559 s, 0.0082005 s after it was made.
- Full lab state was pass at +18.0592 s, against a 60 s limit.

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

- switch1 · 42 samples, 2 unreachable, longest interval 5.00531 s.
- switch2 · 46 samples, 0 unreachable, longest interval 1.00028 s.
- access-switch · 46 samples, 0 unreachable, longest interval 1.00082 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.813 s; first unreachable sample: switch1 at 8.812 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-switch1-to-host2 at 8.208 s, host1-via-switch2-to-host2 no outage; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.188 | 3.812 | 69 | 56 |
| switch1 | ether2 | -0.188 | 3.812 | 26 | 26 |
| switch1 | ether3 | -0.188 | 3.812 | 96 | 41 |
| switch1 | ether4 | -0.188 | 3.812 | 45 | 93 |
| switch1 | access-switch | -0.188 | 3.812 | 96 | 41 |
| switch1 | host2 | -0.188 | 3.812 | 45 | 93 |
| switch1 | lo | -0.188 | 3.812 | 1 | 1 |
| switch1 | mgmt | -0.188 | 3.812 | 71 | 57 |
| switch2 | ether1 | -0.188 | 3.812 | 68 | 58 |
| switch2 | ether2 | -0.188 | 3.812 | 30 | 30 |
| switch2 | ether3 | -0.188 | 3.812 | 52 | 126 |
| switch2 | ether4 | -0.188 | 3.812 | 131 | 48 |
| switch2 | access-switch | -0.188 | 3.812 | 52 | 126 |
| switch2 | host2 | -0.188 | 3.812 | 131 | 48 |
| switch2 | lo | -0.188 | 3.812 | 1 | 1 |
| switch2 | mgmt | -0.188 | 3.812 | 71 | 59 |
| access-switch | ether1 | -0.188 | 3.813 | 65 | 55 |
| access-switch | ether2 | -0.188 | 3.813 | 52 | 125 |
| access-switch | ether3 | -0.188 | 3.813 | 127 | 52 |
| access-switch | ether4 | -0.188 | 3.813 | 164 | 155 |
| access-switch | lo | -0.188 | 3.813 | 1 | 1 |
| access-switch | mgmt | -0.188 | 3.813 | 67 | 56 |
| access-switch | uplink | -0.188 | 3.813 | 179 | 177 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.812 | 7.812 | 28 | 26 |
| switch1 | ether2 | 3.812 | 7.812 | 11 | 12 |
| switch1 | ether3 | 3.812 | 7.812 | 119 | 44 |
| switch1 | ether4 | 3.812 | 7.812 | 44 | 119 |
| switch1 | access-switch | 3.812 | 7.812 | 119 | 44 |
| switch1 | host2 | 3.812 | 7.812 | 44 | 119 |
| switch1 | mgmt | 3.812 | 7.812 | 28 | 26 |
| switch2 | ether1 | 3.812 | 7.813 | 33 | 26 |
| switch2 | ether2 | 3.812 | 7.813 | 12 | 12 |
| switch2 | ether3 | 3.812 | 7.813 | 43 | 124 |
| switch2 | ether4 | 3.812 | 7.813 | 123 | 43 |
| switch2 | access-switch | 3.812 | 7.813 | 43 | 124 |
| switch2 | host2 | 3.812 | 7.813 | 123 | 43 |
| switch2 | mgmt | 3.812 | 7.813 | 32 | 26 |
| access-switch | ether1 | 3.813 | 7.813 | 32 | 31 |
| access-switch | ether2 | 3.813 | 7.813 | 45 | 122 |
| access-switch | ether3 | 3.813 | 7.813 | 124 | 43 |
| access-switch | ether4 | 3.813 | 7.813 | 159 | 161 |
| access-switch | mgmt | 3.813 | 7.813 | 32 | 31 |
| access-switch | uplink | 3.813 | 7.813 | 169 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.812 | 42.156 | 361 | 297 |
| switch1 | ether2 | 7.812 | 42.156 | 68 | 70 |
| switch1 | ether3 | 7.812 | 42.156 | 491 | 187 |
| switch1 | ether4 | 7.812 | 42.156 | 178 | 490 |
| switch1 | access-switch | 7.812 | 42.156 | 491 | 187 |
| switch1 | bridge | 7.812 | 42.156 | 9 | 0 |
| switch1 | host2 | 7.812 | 42.156 | 178 | 490 |
| switch1 | lo | 7.812 | 42.156 | 1 | 1 |
| switch1 | mgmt | 7.812 | 42.156 | 332 | 277 |
| switch2 | ether1 | 7.813 | 41.816 | 319 | 274 |
| switch2 | ether2 | 7.813 | 41.816 | 73 | 74 |
| switch2 | ether3 | 7.813 | 41.816 | 871 | 1190 |
| switch2 | ether4 | 7.813 | 41.816 | 1195 | 868 |
| switch2 | access-switch | 7.813 | 41.816 | 871 | 1190 |
| switch2 | bridge | 7.813 | 41.816 | 4 | 0 |
| switch2 | host2 | 7.813 | 41.816 | 1195 | 868 |
| switch2 | lo | 7.813 | 41.816 | 1 | 1 |
| switch2 | mgmt | 7.813 | 41.816 | 320 | 271 |
| access-switch | ether1 | 7.813 | 41.817 | 300 | 266 |
| access-switch | ether2 | 7.813 | 41.817 | 192 | 508 |
| access-switch | ether3 | 7.813 | 41.817 | 1190 | 871 |
| access-switch | ether4 | 7.813 | 41.817 | 1324 | 1316 |
| access-switch | lo | 7.813 | 41.817 | 1 | 1 |
| access-switch | mgmt | 7.813 | 41.817 | 301 | 263 |
| access-switch | uplink | 7.813 | 41.817 | 1382 | 1379 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.156 | 45.157 | 25 | 23 |
| switch1 | ether2 | 42.156 | 45.157 | 13 | 8 |
| switch1 | ether3 | 42.156 | 45.157 | 95 | 32 |
| switch1 | ether4 | 42.156 | 45.157 | 37 | 90 |
| switch1 | access-switch | 42.156 | 45.157 | 95 | 32 |
| switch1 | host2 | 42.156 | 45.157 | 37 | 90 |
| switch1 | lo | 42.156 | 45.157 | 1 | 1 |
| switch1 | mgmt | 42.156 | 45.157 | 27 | 25 |
| switch2 | ether1 | 41.816 | 44.816 | 21 | 18 |
| switch2 | ether2 | 41.816 | 44.816 | 8 | 13 |
| switch2 | ether3 | 41.816 | 44.816 | 31 | 86 |
| switch2 | ether4 | 41.816 | 44.816 | 87 | 31 |
| switch2 | access-switch | 41.816 | 44.816 | 31 | 86 |
| switch2 | host2 | 41.816 | 44.816 | 87 | 31 |
| switch2 | mgmt | 41.816 | 44.816 | 21 | 18 |
| access-switch | ether1 | 41.817 | 44.818 | 27 | 22 |
| access-switch | ether2 | 41.817 | 44.818 | 31 | 92 |
| access-switch | ether3 | 41.817 | 44.818 | 86 | 31 |
| access-switch | ether4 | 41.817 | 44.818 | 116 | 112 |
| access-switch | mgmt | 41.817 | 44.818 | 27 | 22 |
| access-switch | uplink | 41.817 | 44.818 | 117 | 123 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.0003 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00029 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.187 | 3.814 | 119 | 52 |
| host2 | eth2 | -0.187 | 3.814 | 45 | 128 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.814 | 7.814 | 120 | 43 |
| host2 | eth2 | 3.814 | 7.814 | 43 | 120 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.814 | 41.817 | 502 | 188 |
| host2 | eth2 | 7.814 | 41.817 | 867 | 1195 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 41.817 | 44.818 | 90 | 37 |
| host2 | eth2 | 41.817 | 44.818 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.627 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.070 | state | lab state before the test, try 1: fail |
| -0.831 | state | lab state before the test, try 2: pass |
| -0.790 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.752 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.722 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.722 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.189 | state | check before the steps: pass |
| -0.189 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.189 | state | All three switches run with spanning tree off. pass |
| -0.189 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.189 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.189 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.189 | state | watching host bonds on host1, host2 |
| -0.188 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.188 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.188 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.187 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.187 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d4:c1:03 |
| -0.187 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d4:c1:03 |
| -0.069 | capture | started at access-switch:eth1 |
| -0.069 | capture | started at access-switch:eth2 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.068 | capture | started at host2:bond0 |
| -0.068 | capture | started at host2:eth1 |
| -0.068 | capture | started at host2:eth2 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.009 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.053 | quiet window | clean |
| 4.053 | step | Baseline |
| 8.054 | step | Reboot switch1 with its cables down |
| 8.125 | reboot | dispatching the reboot to switch1 |
| 8.163 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.163 | switch2 log | bridge,warning "bridge" peer link down |
| 8.164 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.164 | switch1 log | bridge,warning "bridge" peer link down |
| 8.168 | reboot | switch1 command returned: accepted |
| 8.177 | reboot | switch1 stopped answering; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.208 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.210 | cable | switch1:eth3 set down |
| 8.212 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.218 | cable | switch1:eth1 set down |
| 8.218 | cable | switch1:eth1 down at both ends |
| 8.220 | cable | switch1:eth2 set down |
| 8.220 | cable | switch1:eth2 down at both ends |
| 8.730 | access-switch log | interface,info ether2 link down |
| 8.812 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.813 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.814 | host2 eth1 | carrier yes → no, eligible yes → no |
| 9.098 | switch2 log | interface,info ether2 link down |
| 14.818 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.041 | reboot | switch1 answers again, greeting 0.0082005 s after its connection was made; setting its cables up |
| 15.072 | cable | switch1:eth3 set up |
| 15.078 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 15.081 | cable | switch1:eth1 set up |
| 15.082 | cable | switch1:eth1 up at both ends |
| 15.083 | cable | switch1:eth2 set up |
| 15.083 | cable | switch1:eth2 up at both ends |
| 15.091 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.744 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.772 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.815 | host2 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:d4:c1:03 → 00:00:00:00:00:00 |
| 20.652 | recovery | full lab state after reboot of switch1: fail |
| 20.781 | switch1 log | bridge,warning "bridge" peer link down |
| 23.173 | switch1 log | interface,info access-switch link up |
| 23.178 | switch1 log | interface,info host2 link up |
| 23.772 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.772 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.814 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.816 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:d4:c1:03 |
| 24.155 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.816 | host2 eth1 | eligible no → yes |
| 26.184 | recovery | full lab state after reboot of switch1: pass |
| 42.184 | step | Reboot recovery |
| 45.185 | state | MLAG-state sampling stopped |
| 45.185 | state | host-bond sampling stopped |
| 45.185 | steps | last step ended |
| 46.317 | state | check after the steps: pass |
| 46.317 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 46.317 | state | All three switches run with spanning tree off. pass |
| 46.317 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 46.317 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 46.317 | streams | measurement ended; captures wait for final replies |
| 46.831 | stopped | captures and streams stopped |
| 46.865 | access-switch log | script,info networka primary-reboot-cables-down end |
| 46.914 | switch1 log | script,info networka primary-reboot-cables-down end |
| 46.939 | switch2 log | script,info networka primary-reboot-cables-down end |
| 46.942 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
