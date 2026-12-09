# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses only switch2 and one that goes around it, with their paths proven first.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 31 at one ping every 100 ms | 2.80703 to 3.01601 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 31 at one ping every 100 ms | 2.80702 to 3.01601 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 30 at one ping every 100 ms | 2.809 to 3.01596 s | pass |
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

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 117 s. The switch reported 6 s at +9.174 s.
- Full lab state was pass at +20.8254 s, against a 60 s limit.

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
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 0 unreachable, longest interval 1.00015 s.
- switch2 · 44 samples, 2 unreachable, longest interval 5.00813 s.
- access-switch · 50 samples, 0 unreachable, longest interval 1.00075 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 9.849 s; first unreachable sample: switch2 at 9.850 s; traffic back: host1-to-host2 at 12.023 s, host2-to-host1 at 12.039 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 12.056 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.152 | 4.849 | 38 | 36 |
| switch1 | ether2 | -0.152 | 4.849 | 106 | 17 |
| switch1 | ether3 | -0.152 | 4.849 | 235 | 54 |
| switch1 | ether4 | -0.152 | 4.849 | 54 | 235 |
| switch1 | access-switch | -0.152 | 4.849 | 235 | 54 |
| switch1 | host2 | -0.152 | 4.849 | 54 | 235 |
| switch1 | mgmt | -0.152 | 4.849 | 38 | 36 |
| switch2 | ether1 | -0.151 | 4.849 | 42 | 40 |
| switch2 | ether2 | -0.151 | 4.849 | 19 | 101 |
| switch2 | ether3 | -0.151 | 4.849 | 51 | 138 |
| switch2 | ether4 | -0.151 | 4.849 | 142 | 47 |
| switch2 | access-switch | -0.151 | 4.849 | 51 | 138 |
| switch2 | host2 | -0.151 | 4.849 | 142 | 47 |
| switch2 | lo | -0.151 | 4.849 | 1 | 1 |
| switch2 | mgmt | -0.151 | 4.849 | 44 | 42 |
| access-switch | ether1 | -0.151 | 4.850 | 52 | 44 |
| access-switch | ether2 | -0.151 | 4.850 | 51 | 221 |
| access-switch | ether3 | -0.151 | 4.850 | 138 | 51 |
| access-switch | ether4 | -0.151 | 4.850 | 267 | 173 |
| access-switch | lo | -0.151 | 4.850 | 1 | 1 |
| access-switch | mgmt | -0.151 | 4.850 | 54 | 46 |
| access-switch | uplink | -0.151 | 4.850 | 189 | 272 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 4.849 | 8.849 | 32 | 29 |
| switch1 | ether2 | 4.849 | 8.849 | 87 | 12 |
| switch1 | ether3 | 4.849 | 8.849 | 198 | 45 |
| switch1 | ether4 | 4.849 | 8.849 | 44 | 199 |
| switch1 | access-switch | 4.849 | 8.849 | 198 | 45 |
| switch1 | host2 | 4.849 | 8.849 | 44 | 199 |
| switch1 | mgmt | 4.849 | 8.849 | 32 | 28 |
| switch2 | ether1 | 4.849 | 8.849 | 32 | 30 |
| switch2 | ether2 | 4.849 | 8.849 | 10 | 88 |
| switch2 | ether3 | 4.849 | 8.849 | 44 | 121 |
| switch2 | ether4 | 4.849 | 8.849 | 121 | 44 |
| switch2 | access-switch | 4.849 | 8.849 | 44 | 121 |
| switch2 | host2 | 4.849 | 8.849 | 121 | 44 |
| switch2 | mgmt | 4.849 | 8.849 | 32 | 30 |
| access-switch | ether1 | 4.850 | 8.851 | 32 | 30 |
| access-switch | ether2 | 4.850 | 8.851 | 45 | 199 |
| access-switch | ether3 | 4.850 | 8.851 | 121 | 44 |
| access-switch | ether4 | 4.850 | 8.851 | 236 | 158 |
| access-switch | mgmt | 4.850 | 8.851 | 32 | 30 |
| access-switch | uplink | 4.850 | 8.851 | 166 | 243 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 8.849 | 45.853 | 354 | 314 |
| switch1 | ether2 | 8.849 | 45.853 | 780 | 78 |
| switch1 | ether3 | 8.849 | 45.853 | 1911 | 752 |
| switch1 | ether4 | 8.849 | 45.853 | 758 | 1905 |
| switch1 | access-switch | 8.849 | 45.853 | 1911 | 752 |
| switch1 | bridge | 8.849 | 45.853 | 4 | 0 |
| switch1 | host2 | 8.849 | 45.853 | 758 | 1905 |
| switch1 | lo | 8.849 | 45.853 | 1 | 1 |
| switch1 | mgmt | 8.849 | 45.853 | 356 | 313 |
| switch2 | ether1 | 8.849 | 45.124 | 398 | 326 |
| switch2 | ether2 | 8.849 | 45.124 | 70 | 587 |
| switch2 | ether3 | 8.849 | 45.124 | 257 | 605 |
| switch2 | ether4 | 8.849 | 45.124 | 634 | 218 |
| switch2 | access-switch | 8.849 | 45.124 | 257 | 605 |
| switch2 | bridge | 8.849 | 45.124 | 11 | 0 |
| switch2 | host2 | 8.849 | 45.124 | 634 | 218 |
| switch2 | lo | 8.849 | 45.124 | 1 | 1 |
| switch2 | mgmt | 8.849 | 45.124 | 371 | 305 |
| access-switch | ether1 | 8.851 | 45.856 | 336 | 316 |
| access-switch | ether2 | 8.851 | 45.856 | 753 | 1911 |
| access-switch | ether3 | 8.851 | 45.856 | 755 | 286 |
| access-switch | ether4 | 8.851 | 45.856 | 2095 | 1432 |
| access-switch | lo | 8.851 | 45.856 | 1 | 1 |
| access-switch | mgmt | 8.851 | 45.856 | 338 | 314 |
| access-switch | uplink | 8.851 | 45.856 | 1508 | 2197 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 45.853 | 48.853 | 24 | 22 |
| switch1 | ether2 | 45.853 | 48.853 | 69 | 13 |
| switch1 | ether3 | 45.853 | 48.853 | 152 | 32 |
| switch1 | ether4 | 45.853 | 48.853 | 37 | 147 |
| switch1 | access-switch | 45.853 | 48.853 | 152 | 32 |
| switch1 | host2 | 45.853 | 48.853 | 37 | 147 |
| switch1 | lo | 45.853 | 48.853 | 1 | 1 |
| switch1 | mgmt | 45.853 | 48.853 | 26 | 24 |
| switch2 | ether1 | 45.124 | 48.125 | 24 | 24 |
| switch2 | ether2 | 45.124 | 48.125 | 12 | 69 |
| switch2 | ether3 | 45.124 | 48.125 | 38 | 89 |
| switch2 | ether4 | 45.124 | 48.125 | 95 | 33 |
| switch2 | access-switch | 45.124 | 48.125 | 38 | 89 |
| switch2 | host2 | 45.124 | 48.125 | 95 | 33 |
| switch2 | lo | 45.124 | 48.125 | 1 | 1 |
| switch2 | mgmt | 45.124 | 48.125 | 26 | 26 |
| access-switch | ether1 | 45.856 | 48.856 | 24 | 24 |
| access-switch | ether2 | 45.856 | 48.856 | 31 | 153 |
| access-switch | ether3 | 45.856 | 48.856 | 89 | 36 |
| access-switch | ether4 | 45.856 | 48.856 | 181 | 115 |
| access-switch | mgmt | 45.856 | 48.856 | 24 | 24 |
| access-switch | uplink | 45.856 | 48.856 | 120 | 189 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 50 samples, 0 unreachable, longest interval 1.0007 s.
- host2 · 50 samples, 0 unreachable, longest interval 1.00172 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.146 | 4.856 | 245 | 56 |
| host2 | eth2 | -0.146 | 4.856 | 53 | 157 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 4.856 | 8.857 | 197 | 44 |
| host2 | eth2 | 4.856 | 8.857 | 43 | 120 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 8.857 | 45.861 | 1906 | 758 |
| host2 | eth2 | 8.857 | 45.861 | 248 | 700 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 45.861 | 48.861 | 148 | 37 |
| host2 | eth2 | 45.861 | 48.861 | 32 | 95 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 482 frames at one every 100 ms, 17 returned to the sender, 48 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 482 frames at one every 100 ms, 17 returned to the sender, 48 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.352 | test | secondary-reboot started in lab medium-mlag |
| -0.800 | state | lab state before the test, try 1: pass |
| -0.769 | access-switch log | script,info networka secondary-reboot start |
| -0.737 | switch1 log | script,info networka secondary-reboot start |
| -0.704 | switch2 log | script,info networka secondary-reboot start |
| -0.701 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.169 | state | check before the steps: pass |
| -0.169 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.169 | state | All three switches run with spanning tree off. pass |
| -0.169 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.169 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.152 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.152 | state | watching host bonds on host1, host2 |
| -0.152 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.151 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.151 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.150 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.146 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:58:00:03 |
| -0.146 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:58:00:03 |
| -0.121 | capture | started at access-switch:eth1 |
| -0.121 | capture | started at access-switch:eth2 |
| -0.071 | capture | started at host1:eth1 |
| -0.070 | capture | started at host1:via-switch1 |
| -0.070 | capture | started at host1:via-switch2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at host2:eth1 |
| -0.070 | capture | started at host2:eth2 |
| -0.014 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 4.929 | quiet window | clean |
| 4.929 | step | Baseline |
| 8.929 | step | Reboot switch2 |
| 9.038 | reboot | dispatching the reboot to switch2 |
| 9.074 | switch1 log | bridge,warning "bridge" peer rebooted |
| 9.075 | switch1 log | bridge,warning "bridge" peer link down |
| 9.076 | switch2 log | bridge,warning "bridge" peer disconnected |
| 9.078 | switch2 log | bridge,warning "bridge" peer link down |
| 9.082 | reboot | switch2 command returned: accepted |
| 9.216 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.807 to 3.016 s, request absent at destination |
| 9.232 | host2-to-host1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.807 to 3.016 s, reply absent at source |
| 9.247 | host1-via-switch2-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.809 to 3.016 s, request absent at destination |
| 9.849 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.850 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 12.857 | host2 eth2 | eligible yes → no |
| 15.858 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.858 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:58:00:03 → 00:00:00:00:00:00 |
| 16.858 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:9e:7e:03 |
| 17.215 | switch2 log | interface,info lo link up |
| 17.215 | switch2 log | interface,info mgmt link up |
| 17.215 | switch2 log | interface,info access-switch link up |
| 17.215 | switch2 log | interface,info host2 link up |
| 18.762 | recovery | full lab state after reboot of switch2: fail |
| 21.938 | switch2 log | bridge,warning "bridge" peer link down |
| 24.087 | switch2 log | interface,info access-switch link down |
| 24.087 | switch2 log | interface,info access-switch link up |
| 24.092 | switch2 log | interface,info host2 link down |
| 24.092 | switch2 log | interface,info host2 link up |
| 24.122 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.313 | recovery | full lab state after reboot of switch2: fail |
| 24.399 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 24.415 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 24.431 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 24.851 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.859 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:9e:7e:03 → 52:54:00:58:00:03 |
| 29.863 | recovery | full lab state after reboot of switch2: pass |
| 45.864 | step | Reboot recovery |
| 48.864 | state | MLAG-state sampling stopped |
| 48.916 | state | host-bond sampling stopped |
| 48.916 | steps | last step ended |
| 50.056 | state | check after the steps: pass |
| 50.056 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 50.056 | state | All three switches run with spanning tree off. pass |
| 50.056 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 50.056 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 50.056 | streams | measurement ended; captures wait for final replies |
| 50.571 | stopped | captures and streams stopped |
| 50.598 | access-switch log | script,info networka secondary-reboot end |
| 50.637 | switch1 log | script,info networka secondary-reboot end |
| 50.666 | switch2 log | script,info networka secondary-reboot end |
| 50.670 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
