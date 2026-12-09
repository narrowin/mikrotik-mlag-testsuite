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
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 28 at one ping every 100 ms | 2.49984 to 2.70509 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 28 at one ping every 100 ms | 2.49604 to 2.70405 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 28 at one ping every 100 ms | 2.49991 to 2.70499 s | pass |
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

- Uptime before dispatch was 42 s. The switch reported 4 s at +7.31254 s.
- Full lab state was pass at +18.9557 s, against a 60 s limit.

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
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 47 samples, 0 unreachable, longest interval 1.00014 s.
- switch2 · 43 samples, 2 unreachable, longest interval 5.00759 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00201 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.862 s; first unreachable sample: switch2 at 8.862 s; traffic back: host1-to-host2 at 11.433 s, host2-to-host1 at 11.433 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.433 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.139 | 3.861 | 151 | 107 |
| switch1 | ether2 | -0.139 | 3.861 | 108 | 39 |
| switch1 | ether3 | -0.139 | 3.861 | 287 | 84 |
| switch1 | ether4 | -0.139 | 3.861 | 83 | 287 |
| switch1 | access-switch | -0.139 | 3.861 | 287 | 84 |
| switch1 | host2 | -0.139 | 3.861 | 83 | 287 |
| switch1 | mgmt | -0.139 | 3.861 | 150 | 106 |
| switch2 | ether1 | -0.139 | 3.861 | 151 | 113 |
| switch2 | ether2 | -0.139 | 3.861 | 37 | 108 |
| switch2 | ether3 | -0.139 | 3.861 | 78 | 197 |
| switch2 | ether4 | -0.139 | 3.861 | 196 | 71 |
| switch2 | access-switch | -0.139 | 3.861 | 78 | 197 |
| switch2 | host2 | -0.139 | 3.861 | 196 | 71 |
| switch2 | lo | -0.139 | 3.861 | 1 | 1 |
| switch2 | mgmt | -0.139 | 3.861 | 153 | 114 |
| access-switch | ether1 | -0.139 | 3.862 | 113 | 85 |
| access-switch | ether2 | -0.139 | 3.862 | 46 | 198 |
| access-switch | ether3 | -0.139 | 3.862 | 125 | 53 |
| access-switch | ether4 | -0.139 | 3.862 | 232 | 152 |
| access-switch | mgmt | -0.139 | 3.862 | 113 | 85 |
| access-switch | uplink | -0.139 | 3.862 | 171 | 251 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.861 | 7.862 | 29 | 27 |
| switch1 | ether2 | 3.861 | 7.862 | 88 | 10 |
| switch1 | ether3 | 3.861 | 7.862 | 201 | 44 |
| switch1 | ether4 | 3.861 | 7.862 | 45 | 201 |
| switch1 | access-switch | 3.861 | 7.862 | 201 | 44 |
| switch1 | host2 | 3.861 | 7.862 | 45 | 201 |
| switch1 | mgmt | 3.861 | 7.862 | 29 | 27 |
| switch2 | ether1 | 3.861 | 7.862 | 31 | 30 |
| switch2 | ether2 | 3.861 | 7.862 | 10 | 86 |
| switch2 | ether3 | 3.861 | 7.862 | 44 | 120 |
| switch2 | ether4 | 3.861 | 7.862 | 120 | 44 |
| switch2 | access-switch | 3.861 | 7.862 | 44 | 120 |
| switch2 | host2 | 3.861 | 7.862 | 120 | 44 |
| switch2 | mgmt | 3.861 | 7.862 | 32 | 30 |
| access-switch | ether1 | 3.862 | 7.862 | 31 | 29 |
| access-switch | ether2 | 3.862 | 7.862 | 44 | 196 |
| access-switch | ether3 | 3.862 | 7.862 | 120 | 44 |
| access-switch | ether4 | 3.862 | 7.862 | 232 | 156 |
| access-switch | mgmt | 3.862 | 7.862 | 30 | 28 |
| access-switch | uplink | 3.862 | 7.862 | 164 | 240 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.862 | 42.865 | 332 | 298 |
| switch1 | ether2 | 7.862 | 42.865 | 738 | 73 |
| switch1 | ether3 | 7.862 | 42.865 | 1811 | 730 |
| switch1 | ether4 | 7.862 | 42.865 | 735 | 1807 |
| switch1 | access-switch | 7.862 | 42.865 | 1811 | 730 |
| switch1 | bridge | 7.862 | 42.865 | 4 | 0 |
| switch1 | host2 | 7.862 | 42.865 | 735 | 1807 |
| switch1 | lo | 7.862 | 42.865 | 1 | 1 |
| switch1 | mgmt | 7.862 | 42.865 | 334 | 296 |
| switch2 | ether1 | 7.862 | 43.022 | 380 | 312 |
| switch2 | ether2 | 7.862 | 43.022 | 62 | 580 |
| switch2 | ether3 | 7.862 | 43.022 | 238 | 562 |
| switch2 | ether4 | 7.862 | 43.022 | 588 | 205 |
| switch2 | access-switch | 7.862 | 43.022 | 238 | 562 |
| switch2 | bridge | 7.862 | 43.022 | 11 | 0 |
| switch2 | host2 | 7.862 | 43.022 | 588 | 205 |
| switch2 | lo | 7.862 | 43.022 | 1 | 1 |
| switch2 | mgmt | 7.862 | 43.022 | 353 | 292 |
| access-switch | ether1 | 7.862 | 42.868 | 306 | 289 |
| access-switch | ether2 | 7.862 | 42.868 | 731 | 1816 |
| access-switch | ether3 | 7.862 | 42.868 | 697 | 262 |
| access-switch | ether4 | 7.862 | 42.868 | 1986 | 1357 |
| access-switch | lo | 7.862 | 42.868 | 1 | 1 |
| access-switch | mgmt | 7.862 | 42.868 | 308 | 288 |
| access-switch | uplink | 7.862 | 42.868 | 1428 | 2078 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.865 | 45.865 | 24 | 23 |
| switch1 | ether2 | 42.865 | 45.865 | 71 | 13 |
| switch1 | ether3 | 42.865 | 45.865 | 153 | 32 |
| switch1 | ether4 | 42.865 | 45.865 | 37 | 148 |
| switch1 | access-switch | 42.865 | 45.865 | 153 | 32 |
| switch1 | host2 | 42.865 | 45.865 | 37 | 148 |
| switch1 | lo | 42.865 | 45.865 | 1 | 1 |
| switch1 | mgmt | 42.865 | 45.865 | 26 | 25 |
| switch2 | ether1 | 43.022 | 46.023 | 22 | 20 |
| switch2 | ether2 | 43.022 | 46.023 | 13 | 71 |
| switch2 | ether3 | 43.022 | 46.023 | 37 | 90 |
| switch2 | ether4 | 43.022 | 46.023 | 95 | 32 |
| switch2 | access-switch | 43.022 | 46.023 | 37 | 90 |
| switch2 | host2 | 43.022 | 46.023 | 95 | 32 |
| switch2 | lo | 43.022 | 46.023 | 1 | 1 |
| switch2 | mgmt | 43.022 | 46.023 | 24 | 22 |
| access-switch | ether1 | 42.868 | 45.868 | 27 | 20 |
| access-switch | ether2 | 42.868 | 45.868 | 30 | 150 |
| access-switch | ether3 | 42.868 | 45.868 | 89 | 37 |
| access-switch | ether4 | 42.868 | 45.868 | 179 | 115 |
| access-switch | mgmt | 42.868 | 45.868 | 27 | 20 |
| access-switch | uplink | 42.868 | 45.868 | 119 | 187 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00124 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00214 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.137 | 3.863 | 193 | 41 |
| host2 | eth2 | -0.137 | 3.863 | 42 | 117 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.863 | 7.866 | 201 | 45 |
| host2 | eth2 | 3.863 | 7.866 | 45 | 123 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.866 | 42.871 | 1807 | 735 |
| host2 | eth2 | 7.866 | 42.871 | 228 | 642 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 42.871 | 45.871 | 148 | 37 |
| host2 | eth2 | 42.871 | 45.871 | 32 | 94 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 459 frames at one every 100 ms, 15 returned to the sender, 44 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 460 frames at one every 100 ms, 15 returned to the sender, 45 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.312 | test | secondary-reboot started in lab medium-mlag |
| -0.800 | state | lab state before the test, try 1: pass |
| -0.765 | access-switch log | script,info networka secondary-reboot start |
| -0.735 | switch1 log | script,info networka secondary-reboot start |
| -0.701 | switch2 log | script,info networka secondary-reboot start |
| -0.697 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.153 | state | check before the steps: pass |
| -0.153 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.153 | state | All three switches run with spanning tree off. pass |
| -0.153 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.153 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.140 | state | watching host bonds on host1, host2 |
| -0.139 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.139 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.138 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.137 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fa:8f:03 |
| -0.137 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fa:8f:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.626 | quiet window | clean |
| 4.627 | step | Baseline |
| 8.627 | step | Reboot switch2 |
| 8.701 | reboot | dispatching the reboot to switch2 |
| 8.740 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.741 | switch1 log | bridge,warning "bridge" peer link down |
| 8.742 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.743 | switch2 log | bridge,warning "bridge" peer link down |
| 8.744 | reboot | switch2 command returned: accepted |
| 8.862 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.862 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.933 | host1-via-switch2-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.5 to 2.705 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 8.933 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.5 to 2.705 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 8.937 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source; lost requests seen at access-switch:eth1 25 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25; lost replies seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 11.866 | host2 eth2 | eligible yes → no; between 10.865 and 11.915 s |
| 14.867 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:fa:8f:03 → 52:54:00:92:c7:03; between 13.866 and 14.913 s |
| 14.870 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.561 | recovery | full lab state after reboot of switch2: fail |
| 20.114 | switch2 log | bridge,warning "bridge" peer link down |
| 22.141 | recovery | full lab state after reboot of switch2: fail |
| 23.743 | switch2 log | interface,info access-switch link down |
| 23.743 | switch2 log | interface,info access-switch link up |
| 23.748 | switch2 log | interface,info host2 link down |
| 23.749 | switch2 log | interface,info host2 link up |
| 23.809 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.809 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.417 s, reply absent at source; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3; lost replies seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.809 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.863 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.868 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:92:c7:03 → 52:54:00:fa:8f:03; between 22.867 and 23.922 s |
| 24.020 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.868 | host2 eth2 | eligible no → yes; between 23.867 and 24.922 s |
| 27.657 | recovery | full lab state after reboot of switch2: pass |
| 43.657 | step | Reboot recovery |
| 46.658 | state | MLAG-state sampling stopped |
| 46.658 | state | host-bond sampling stopped |
| 46.658 | steps | last step ended |
| 47.767 | state | check after the steps: pass |
| 47.767 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.767 | state | All three switches run with spanning tree off. pass |
| 47.767 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.767 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.767 | streams | measurement ended; captures wait for final replies |
| 48.281 | stopped | captures and streams stopped |
| 48.302 | access-switch log | script,info networka secondary-reboot end |
| 48.334 | switch1 log | script,info networka secondary-reboot end |
| 48.365 | switch2 log | script,info networka secondary-reboot end |
| 48.369 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
