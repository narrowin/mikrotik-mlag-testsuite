# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 24 at one ping every 100 ms | 2.28901 to 2.497 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 24 at one ping every 100 ms | 2.28901 to 2.49602 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 24 at one ping every 100 ms | 2.28802 to 2.49699 s | pass |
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

- Uptime before dispatch was 170 s. The switch reported 5 s at +8.26149 s.
- Full lab state was pass at +19.8786 s, against a 60 s limit.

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

- switch1 · 48 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 44 samples, 2 unreachable, longest interval 5.00741 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00137 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch2 connecting at 8.855 s; first unreachable sample: switch2 at 9.855 s; traffic back: host1-to-host2 at 11.324 s, host2-to-host1 at 11.324 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.331 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.146 | 3.854 | 31 | 29 |
| switch1 | ether2 | -0.146 | 3.854 | 76 | 10 |
| switch1 | ether3 | -0.146 | 3.854 | 168 | 36 |
| switch1 | ether4 | -0.146 | 3.854 | 36 | 169 |
| switch1 | access-switch | -0.146 | 3.854 | 168 | 36 |
| switch1 | host2 | -0.146 | 3.854 | 36 | 169 |
| switch1 | mgmt | -0.146 | 3.854 | 31 | 29 |
| switch2 | ether1 | -0.146 | 3.855 | 31 | 29 |
| switch2 | ether2 | -0.146 | 3.855 | 11 | 78 |
| switch2 | ether3 | -0.146 | 3.855 | 37 | 105 |
| switch2 | ether4 | -0.146 | 3.855 | 105 | 38 |
| switch2 | access-switch | -0.146 | 3.855 | 37 | 105 |
| switch2 | host2 | -0.146 | 3.855 | 105 | 38 |
| switch2 | mgmt | -0.146 | 3.855 | 31 | 29 |
| access-switch | ether1 | -0.145 | 3.855 | 41 | 34 |
| access-switch | ether2 | -0.145 | 3.855 | 37 | 174 |
| access-switch | ether3 | -0.145 | 3.855 | 105 | 37 |
| access-switch | ether4 | -0.145 | 3.855 | 204 | 136 |
| access-switch | mgmt | -0.145 | 3.855 | 41 | 34 |
| access-switch | uplink | -0.145 | 3.855 | 142 | 211 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.854 | 7.855 | 31 | 25 |
| switch1 | ether2 | 3.854 | 7.855 | 90 | 13 |
| switch1 | ether3 | 3.854 | 7.855 | 200 | 49 |
| switch1 | ether4 | 3.854 | 7.855 | 48 | 199 |
| switch1 | access-switch | 3.854 | 7.855 | 200 | 49 |
| switch1 | host2 | 3.854 | 7.855 | 48 | 199 |
| switch1 | mgmt | 3.854 | 7.855 | 31 | 25 |
| switch2 | ether1 | 3.855 | 7.855 | 32 | 30 |
| switch2 | ether2 | 3.855 | 7.855 | 15 | 92 |
| switch2 | ether3 | 3.855 | 7.855 | 44 | 128 |
| switch2 | ether4 | 3.855 | 7.855 | 127 | 44 |
| switch2 | access-switch | 3.855 | 7.855 | 44 | 128 |
| switch2 | host2 | 3.855 | 7.855 | 127 | 44 |
| switch2 | mgmt | 3.855 | 7.855 | 32 | 30 |
| access-switch | ether1 | 3.855 | 7.855 | 31 | 30 |
| access-switch | ether2 | 3.855 | 7.855 | 49 | 199 |
| access-switch | ether3 | 3.855 | 7.855 | 128 | 44 |
| access-switch | ether4 | 3.855 | 7.855 | 241 | 159 |
| access-switch | lo | 3.855 | 7.855 | 1 | 1 |
| access-switch | mgmt | 3.855 | 7.855 | 33 | 32 |
| access-switch | uplink | 3.855 | 7.855 | 177 | 243 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.855 | 43.858 | 347 | 302 |
| switch1 | ether2 | 7.855 | 43.858 | 764 | 87 |
| switch1 | ether3 | 7.855 | 43.858 | 1873 | 756 |
| switch1 | ether4 | 7.855 | 43.858 | 762 | 1868 |
| switch1 | access-switch | 7.855 | 43.858 | 1873 | 756 |
| switch1 | bridge | 7.855 | 43.858 | 4 | 0 |
| switch1 | host2 | 7.855 | 43.858 | 762 | 1868 |
| switch1 | lo | 7.855 | 43.858 | 1 | 1 |
| switch1 | mgmt | 7.855 | 43.858 | 349 | 301 |
| switch2 | ether1 | 7.855 | 44.075 | 398 | 319 |
| switch2 | ether2 | 7.855 | 44.075 | 83 | 617 |
| switch2 | ether3 | 7.855 | 44.075 | 262 | 623 |
| switch2 | ether4 | 7.855 | 44.075 | 654 | 224 |
| switch2 | access-switch | 7.855 | 44.075 | 276 | 633 |
| switch2 | bridge | 7.855 | 44.075 | 11 | 0 |
| switch2 | host2 | 7.855 | 44.075 | 674 | 228 |
| switch2 | lo | 7.855 | 44.075 | 1 | 1 |
| switch2 | mgmt | 7.855 | 44.075 | 371 | 302 |
| access-switch | ether1 | 7.855 | 43.860 | 323 | 300 |
| access-switch | ether2 | 7.855 | 43.860 | 756 | 1873 |
| access-switch | ether3 | 7.855 | 43.860 | 708 | 278 |
| access-switch | ether4 | 7.855 | 43.860 | 2051 | 1387 |
| access-switch | lo | 7.855 | 43.860 | 1 | 1 |
| access-switch | mgmt | 7.855 | 43.860 | 325 | 299 |
| access-switch | uplink | 7.855 | 43.860 | 1464 | 2151 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.858 | 46.858 | 24 | 22 |
| switch1 | ether2 | 43.858 | 46.858 | 66 | 13 |
| switch1 | ether3 | 43.858 | 46.858 | 148 | 31 |
| switch1 | ether4 | 43.858 | 46.858 | 31 | 148 |
| switch1 | access-switch | 43.858 | 46.858 | 148 | 31 |
| switch1 | host2 | 43.858 | 46.858 | 31 | 148 |
| switch1 | mgmt | 43.858 | 46.858 | 24 | 22 |
| switch2 | ether1 | 44.075 | 47.075 | 24 | 24 |
| switch2 | ether2 | 44.075 | 47.075 | 13 | 66 |
| switch2 | ether3 | 44.075 | 47.075 | 37 | 89 |
| switch2 | ether4 | 44.075 | 47.075 | 95 | 32 |
| switch2 | access-switch | 44.075 | 47.075 | 37 | 89 |
| switch2 | host2 | 44.075 | 47.075 | 95 | 32 |
| switch2 | lo | 44.075 | 47.075 | 1 | 1 |
| switch2 | mgmt | 44.075 | 47.075 | 26 | 26 |
| access-switch | ether1 | 43.860 | 46.860 | 23 | 21 |
| access-switch | ether2 | 43.860 | 46.860 | 31 | 148 |
| access-switch | ether3 | 43.860 | 46.860 | 90 | 36 |
| access-switch | ether4 | 43.860 | 46.860 | 178 | 116 |
| access-switch | mgmt | 43.860 | 46.860 | 23 | 21 |
| access-switch | uplink | 43.860 | 46.860 | 121 | 184 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.0008 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00066 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.144 | 3.857 | 194 | 42 |
| host2 | eth2 | -0.144 | 3.857 | 42 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.857 | 7.857 | 200 | 48 |
| host2 | eth2 | 3.857 | 7.857 | 43 | 126 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.857 | 43.862 | 1867 | 761 |
| host2 | eth2 | 7.857 | 43.862 | 235 | 676 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.862 | 46.862 | 148 | 32 |
| host2 | eth2 | 43.862 | 46.862 | 32 | 95 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 469 frames at one every 100 ms, 16 returned to the sender, 45 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 469 frames at one every 100 ms, 16 returned to the sender, 45 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.341 | test | secondary-reboot started in lab medium-mlag |
| -0.809 | state | lab state before the test, try 1: pass |
| -0.786 | access-switch log | script,info networka secondary-reboot start |
| -0.761 | switch1 log | script,info networka secondary-reboot start |
| -0.719 | switch2 log | script,info networka secondary-reboot start |
| -0.717 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.161 | state | check before the steps: pass |
| -0.161 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.161 | state | All three switches run with spanning tree off. pass |
| -0.161 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.161 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.147 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.147 | state | watching host bonds on host1, host2 |
| -0.146 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.146 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.145 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.144 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.144 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e3:2f:03 |
| -0.144 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:e3:2f:03 |
| -0.120 | capture | started at access-switch:eth1 |
| -0.119 | capture | started at access-switch:eth2 |
| -0.119 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.011 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.007 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.769 | quiet window | clean |
| 4.769 | step | Baseline |
| 8.769 | step | Reboot switch2 |
| 8.854 | reboot | dispatching the reboot to switch2 |
| 8.855 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.894 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.895 | switch1 log | bridge,warning "bridge" peer link down |
| 8.896 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.897 | reboot | switch2 command returned: accepted |
| 8.897 | switch2 log | bridge,warning "bridge" peer link down |
| 9.035 | host1-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.497 s, request absent at destination |
| 9.035 | host2-to-host1 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.289 to 2.496 s, reply absent at source |
| 9.043 | host1-via-switch2-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.497 s, request absent at destination |
| 9.855 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.855 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 11.858 | host2 eth2 | eligible yes → no |
| 14.859 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:e3:2f:03 → 00:00:00:00:00:00 |
| 15.859 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:59:23:03 |
| 15.863 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.680 | switch2 log | interface,info lo link up |
| 16.680 | switch2 log | interface,info mgmt link up |
| 16.680 | switch2 log | interface,info access-switch link up |
| 16.680 | switch2 log | interface,info host2 link up |
| 17.648 | recovery | full lab state after reboot of switch2: fail |
| 21.367 | switch2 log | bridge,warning "bridge" peer link down |
| 23.201 | recovery | full lab state after reboot of switch2: fail |
| 23.897 | switch2 log | interface,info access-switch link down |
| 23.900 | switch2 log | interface,info access-switch link up |
| 23.906 | switch2 log | interface,info host2 link down |
| 23.907 | switch2 log | interface,info host2 link up |
| 24.073 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.211 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 24.211 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 24.224 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 24.856 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.860 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:59:23:03 → 52:54:00:e3:2f:03 |
| 28.732 | recovery | full lab state after reboot of switch2: pass |
| 44.732 | step | Reboot recovery |
| 47.733 | state | MLAG-state sampling stopped |
| 47.733 | state | host-bond sampling stopped |
| 47.734 | steps | last step ended |
| 48.832 | state | check after the steps: pass |
| 48.832 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.832 | state | All three switches run with spanning tree off. pass |
| 48.832 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.832 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.832 | streams | measurement ended; captures wait for final replies |
| 49.348 | stopped | captures and streams stopped |
| 49.385 | access-switch log | script,info networka secondary-reboot end |
| 49.427 | switch1 log | script,info networka secondary-reboot end |
| 49.465 | switch2 log | script,info networka secondary-reboot end |
| 49.467 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
