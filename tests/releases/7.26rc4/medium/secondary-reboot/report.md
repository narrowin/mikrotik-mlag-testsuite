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
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 28 at one ping every 100 ms | 2.70403 to 2.91303 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 28 at one ping every 100 ms | 2.70394 to 2.913 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 28 at one ping every 100 ms | 2.70403 to 2.912 s | pass |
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

- Uptime before dispatch was 47 s. The switch reported 5 s at +8.35697 s.
- Full lab state was pass at +19.9982 s, against a 60 s limit.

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
- switch2 · 43 samples, 2 unreachable, longest interval 5.00731 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.00131 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.861 s; first unreachable sample: switch2 at 8.862 s; traffic back: host1-to-host2 at 11.637 s, host2-to-host1 at 11.645 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.645 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.139 | 3.861 | 125 | 94 |
| switch1 | ether2 | -0.139 | 3.861 | 98 | 22 |
| switch1 | ether3 | -0.139 | 3.861 | 197 | 50 |
| switch1 | ether4 | -0.139 | 3.861 | 49 | 198 |
| switch1 | access-switch | -0.139 | 3.861 | 197 | 50 |
| switch1 | host2 | -0.139 | 3.861 | 49 | 198 |
| switch1 | mgmt | -0.139 | 3.861 | 124 | 93 |
| switch2 | ether1 | -0.139 | 3.861 | 112 | 80 |
| switch2 | ether2 | -0.139 | 3.861 | 22 | 98 |
| switch2 | ether3 | -0.139 | 3.861 | 47 | 128 |
| switch2 | ether4 | -0.139 | 3.861 | 127 | 47 |
| switch2 | access-switch | -0.139 | 3.861 | 47 | 128 |
| switch2 | host2 | -0.139 | 3.861 | 127 | 47 |
| switch2 | mgmt | -0.139 | 3.861 | 112 | 80 |
| access-switch | ether1 | -0.138 | 3.862 | 118 | 83 |
| access-switch | ether2 | -0.138 | 3.862 | 48 | 194 |
| access-switch | ether3 | -0.138 | 3.862 | 123 | 43 |
| access-switch | ether4 | -0.138 | 3.862 | 233 | 152 |
| access-switch | lo | -0.138 | 3.862 | 1 | 1 |
| access-switch | mgmt | -0.138 | 3.862 | 119 | 84 |
| access-switch | uplink | -0.138 | 3.862 | 171 | 237 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.861 | 7.861 | 29 | 29 |
| switch1 | ether2 | 3.861 | 7.861 | 86 | 10 |
| switch1 | ether3 | 3.861 | 7.861 | 195 | 42 |
| switch1 | ether4 | 3.861 | 7.861 | 43 | 195 |
| switch1 | access-switch | 3.861 | 7.861 | 195 | 42 |
| switch1 | host2 | 3.861 | 7.861 | 43 | 195 |
| switch1 | mgmt | 3.861 | 7.861 | 29 | 29 |
| switch2 | ether1 | 3.861 | 7.862 | 31 | 29 |
| switch2 | ether2 | 3.861 | 7.862 | 10 | 86 |
| switch2 | ether3 | 3.861 | 7.862 | 42 | 119 |
| switch2 | ether4 | 3.861 | 7.862 | 118 | 43 |
| switch2 | access-switch | 3.861 | 7.862 | 42 | 119 |
| switch2 | host2 | 3.861 | 7.862 | 118 | 43 |
| switch2 | mgmt | 3.861 | 7.862 | 31 | 29 |
| access-switch | ether1 | 3.862 | 7.863 | 31 | 28 |
| access-switch | ether2 | 3.862 | 7.863 | 42 | 195 |
| access-switch | ether3 | 3.862 | 7.863 | 119 | 42 |
| access-switch | ether4 | 3.862 | 7.863 | 230 | 154 |
| access-switch | mgmt | 3.862 | 7.863 | 31 | 28 |
| access-switch | uplink | 3.862 | 7.863 | 161 | 237 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.861 | 43.865 | 339 | 295 |
| switch1 | ether2 | 7.861 | 43.865 | 768 | 86 |
| switch1 | ether3 | 7.861 | 43.865 | 1864 | 737 |
| switch1 | ether4 | 7.861 | 43.865 | 746 | 1855 |
| switch1 | access-switch | 7.861 | 43.865 | 1864 | 737 |
| switch1 | bridge | 7.861 | 43.865 | 4 | 0 |
| switch1 | host2 | 7.861 | 43.865 | 746 | 1855 |
| switch1 | lo | 7.861 | 43.865 | 2 | 2 |
| switch1 | mgmt | 7.861 | 43.865 | 343 | 297 |
| switch2 | ether1 | 7.862 | 44.106 | 382 | 315 |
| switch2 | ether2 | 7.862 | 44.106 | 74 | 606 |
| switch2 | ether3 | 7.862 | 44.106 | 275 | 608 |
| switch2 | ether4 | 7.862 | 44.106 | 655 | 222 |
| switch2 | access-switch | 7.862 | 44.106 | 275 | 608 |
| switch2 | bridge | 7.862 | 44.106 | 8 | 0 |
| switch2 | host2 | 7.862 | 44.106 | 655 | 222 |
| switch2 | lo | 7.862 | 44.106 | 1 | 1 |
| switch2 | mgmt | 7.862 | 44.106 | 354 | 293 |
| access-switch | ether1 | 7.863 | 43.867 | 324 | 305 |
| access-switch | ether2 | 7.863 | 43.867 | 737 | 1864 |
| access-switch | ether3 | 7.863 | 43.867 | 729 | 294 |
| access-switch | ether4 | 7.863 | 43.867 | 2045 | 1390 |
| access-switch | lo | 7.863 | 43.867 | 1 | 1 |
| access-switch | mgmt | 7.863 | 43.867 | 326 | 305 |
| access-switch | uplink | 7.863 | 43.867 | 1466 | 2158 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.865 | 46.865 | 24 | 24 |
| switch1 | ether2 | 43.865 | 46.865 | 64 | 12 |
| switch1 | ether3 | 43.865 | 46.865 | 148 | 32 |
| switch1 | ether4 | 43.865 | 46.865 | 32 | 148 |
| switch1 | access-switch | 43.865 | 46.865 | 148 | 32 |
| switch1 | host2 | 43.865 | 46.865 | 32 | 148 |
| switch1 | mgmt | 43.865 | 46.865 | 24 | 24 |
| switch2 | ether1 | 44.106 | 47.107 | 24 | 24 |
| switch2 | ether2 | 44.106 | 47.107 | 13 | 65 |
| switch2 | ether3 | 44.106 | 47.107 | 37 | 89 |
| switch2 | ether4 | 44.106 | 47.107 | 95 | 32 |
| switch2 | access-switch | 44.106 | 47.107 | 37 | 89 |
| switch2 | host2 | 44.106 | 47.107 | 95 | 32 |
| switch2 | lo | 44.106 | 47.107 | 1 | 1 |
| switch2 | mgmt | 44.106 | 47.107 | 26 | 26 |
| access-switch | ether1 | 43.867 | 46.867 | 25 | 24 |
| access-switch | ether2 | 43.867 | 46.867 | 32 | 148 |
| access-switch | ether3 | 43.867 | 46.867 | 89 | 37 |
| access-switch | ether4 | 43.867 | 46.867 | 178 | 116 |
| access-switch | mgmt | 43.867 | 46.867 | 25 | 24 |
| access-switch | uplink | 43.867 | 46.867 | 121 | 185 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00158 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00067 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.138 | 3.863 | 194 | 46 |
| host2 | eth2 | -0.138 | 3.863 | 41 | 122 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.863 | 7.864 | 200 | 44 |
| host2 | eth2 | 3.863 | 7.864 | 44 | 121 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.864 | 43.868 | 1855 | 746 |
| host2 | eth2 | 7.864 | 43.868 | 241 | 696 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.868 | 46.868 | 148 | 32 |
| host2 | eth2 | 43.868 | 46.868 | 32 | 95 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 468 frames at one every 100 ms, 23 returned to the sender, 45 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 468 frames at one every 100 ms, 23 returned to the sender, 45 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.033 | test | secondary-reboot started in lab medium-mlag |
| -0.501 | state | lab state before the test, try 1: pass |
| -0.470 | access-switch log | script,info networka secondary-reboot start |
| -0.437 | switch1 log | script,info networka secondary-reboot start |
| -0.408 | switch2 log | script,info networka secondary-reboot start |
| -0.403 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.153 | state | check before the steps: pass |
| -0.153 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.153 | state | All three switches run with spanning tree off. pass |
| -0.153 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.153 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.140 | state | watching host bonds on host1, host2 |
| -0.139 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.139 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.138 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.138 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:61:03 |
| -0.138 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f7:61:03 |
| -0.116 | capture | started at access-switch:eth1 |
| -0.116 | capture | started at access-switch:eth2 |
| -0.066 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.000 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.646 | quiet window | clean |
| 4.646 | step | Baseline |
| 8.646 | step | Reboot switch2 |
| 8.737 | reboot | dispatching the reboot to switch2 |
| 8.770 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.770 | switch1 log | bridge,warning "bridge" peer link down |
| 8.770 | reboot | switch2 command returned: accepted |
| 8.771 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.771 | switch2 log | bridge,warning "bridge" peer link down |
| 8.861 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.862 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 8.933 | host1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.913 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.941 | host1-via-switch2-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.941 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.913 s, reply absent at source; lost requests seen at access-switch:eth1 27 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27; lost replies seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 11.865 | host2 eth2 | eligible yes → no; between 10.864 and 11.919 s |
| 14.865 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:f7:61:03 → 00:00:00:00:00:00; between 13.864 and 14.930 s |
| 14.869 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.865 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:a7:d7:03; between 15.865 and 16.915 s |
| 17.649 | recovery | full lab state after reboot of switch2: fail |
| 20.739 | switch2 log | bridge,warning "bridge" peer link down |
| 23.192 | recovery | full lab state after reboot of switch2: fail |
| 23.782 | switch2 log | interface,info access-switch link down |
| 23.782 | switch2 log | interface,info access-switch link up |
| 23.786 | switch2 log | interface,info host2 link down |
| 23.787 | switch2 log | interface,info host2 link up |
| 23.863 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.866 | host2 eth2 | partner system 52:54:00:a7:d7:03 → 52:54:00:f7:61:03; between 22.865 and 23.912 s |
| 23.909 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 23.909 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 23.918 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 24.104 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.866 | host2 eth2 | aggregator 2 → 1, eligible no → yes; between 23.865 and 24.930 s |
| 28.736 | recovery | full lab state after reboot of switch2: pass |
| 44.736 | step | Reboot recovery |
| 47.737 | state | MLAG-state sampling stopped |
| 47.737 | state | host-bond sampling stopped |
| 47.737 | steps | last step ended |
| 48.587 | state | check after the steps: pass |
| 48.587 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.587 | state | All three switches run with spanning tree off. pass |
| 48.587 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.587 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.587 | streams | measurement ended; captures wait for final replies |
| 49.099 | stopped | captures and streams stopped |
| 49.131 | access-switch log | script,info networka secondary-reboot end |
| 49.168 | switch1 log | script,info networka secondary-reboot end |
| 49.214 | switch2 log | script,info networka secondary-reboot end |
| 49.218 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
