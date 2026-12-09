# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses only switch1 and one that goes around it, with their paths proven first.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 65 at one ping every 100 ms | 6.65602 to 6.864 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 68 at one ping every 100 ms | 6.74501 to 6.95301 s | fail |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | 66 at one ping every 100 ms | 6.76001 to 6.96901 s | fail |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 5 s | 66 at one ping every 100 ms | 6.76002 to 6.97175 s | fail |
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

Reboot switch1 · pass

- Uptime before dispatch was 57 s. The switch reported 14 s at +17.3353 s.
- Full lab state was pass at +23.4199 s, against a 60 s limit.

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

- switch1 · 39 samples, 4 unreachable, longest interval 5.02021 s.
- switch2 · 52 samples, 0 unreachable, longest interval 1.00429 s.
- access-switch · 52 samples, 0 unreachable, longest interval 1.00272 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1**: first state other than connected: switch2 connecting at 8.734 s; first unreachable sample: switch1 at 8.734 s; traffic back: host1-to-host2 at 15.181 s, host2-to-host1 at 15.254 s, host1-via-switch1-to-host2 at 15.277 s, host1-via-switch2-to-host2 at 15.261 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.267 | 3.733 | 67 | 63 |
| switch1 | ether2 | -0.267 | 3.733 | 32 | 32 |
| switch1 | ether3 | -0.267 | 3.733 | 128 | 52 |
| switch1 | ether4 | -0.267 | 3.733 | 56 | 120 |
| switch1 | access-switch | -0.267 | 3.733 | 128 | 52 |
| switch1 | host2 | -0.267 | 3.733 | 56 | 120 |
| switch1 | lo | -0.267 | 3.733 | 1 | 1 |
| switch1 | mgmt | -0.267 | 3.733 | 69 | 63 |
| switch2 | ether1 | -0.267 | 3.734 | 69 | 64 |
| switch2 | ether2 | -0.267 | 3.734 | 32 | 32 |
| switch2 | ether3 | -0.267 | 3.734 | 52 | 126 |
| switch2 | ether4 | -0.267 | 3.734 | 130 | 49 |
| switch2 | access-switch | -0.267 | 3.734 | 52 | 126 |
| switch2 | host2 | -0.267 | 3.734 | 130 | 49 |
| switch2 | lo | -0.267 | 3.734 | 1 | 1 |
| switch2 | mgmt | -0.267 | 3.734 | 71 | 65 |
| access-switch | ether1 | -0.267 | 3.736 | 69 | 62 |
| access-switch | ether2 | -0.267 | 3.736 | 52 | 128 |
| access-switch | ether3 | -0.267 | 3.736 | 126 | 52 |
| access-switch | ether4 | -0.267 | 3.736 | 164 | 154 |
| access-switch | lo | -0.267 | 3.736 | 1 | 1 |
| access-switch | mgmt | -0.267 | 3.736 | 71 | 63 |
| access-switch | uplink | -0.267 | 3.736 | 178 | 180 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.733 | 7.733 | 33 | 28 |
| switch1 | ether2 | 3.733 | 7.733 | 12 | 12 |
| switch1 | ether3 | 3.733 | 7.733 | 121 | 43 |
| switch1 | ether4 | 3.733 | 7.733 | 43 | 121 |
| switch1 | access-switch | 3.733 | 7.733 | 121 | 43 |
| switch1 | host2 | 3.733 | 7.733 | 43 | 121 |
| switch1 | mgmt | 3.733 | 7.733 | 33 | 28 |
| switch2 | ether1 | 3.734 | 7.734 | 33 | 27 |
| switch2 | ether2 | 3.734 | 7.734 | 12 | 12 |
| switch2 | ether3 | 3.734 | 7.734 | 42 | 121 |
| switch2 | ether4 | 3.734 | 7.734 | 121 | 43 |
| switch2 | access-switch | 3.734 | 7.734 | 42 | 121 |
| switch2 | host2 | 3.734 | 7.734 | 121 | 43 |
| switch2 | mgmt | 3.734 | 7.734 | 33 | 27 |
| access-switch | ether1 | 3.736 | 7.737 | 32 | 32 |
| access-switch | ether2 | 3.736 | 7.737 | 43 | 121 |
| access-switch | ether3 | 3.736 | 7.737 | 121 | 42 |
| access-switch | ether4 | 3.736 | 7.737 | 156 | 158 |
| access-switch | mgmt | 3.736 | 7.737 | 32 | 31 |
| access-switch | uplink | 3.736 | 7.737 | 164 | 163 |

**Reboot switch1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.733 | 46.824 | 306 | 258 |
| switch1 | ether2 | 7.733 | 46.824 | 75 | 65 |
| switch1 | ether3 | 7.733 | 46.824 | 566 | 202 |
| switch1 | ether4 | 7.733 | 46.824 | 211 | 555 |
| switch1 | access-switch | 7.733 | 46.824 | 566 | 202 |
| switch1 | bridge | 7.733 | 46.824 | 2 | 0 |
| switch1 | host2 | 7.733 | 46.824 | 211 | 555 |
| switch1 | lo | 7.733 | 46.824 | 2 | 2 |
| switch1 | mgmt | 7.733 | 46.824 | 283 | 243 |
| switch2 | ether1 | 7.734 | 47.744 | 356 | 332 |
| switch2 | ether2 | 7.734 | 47.744 | 78 | 85 |
| switch2 | ether3 | 7.734 | 47.744 | 721 | 1133 |
| switch2 | ether4 | 7.734 | 47.744 | 1129 | 726 |
| switch2 | access-switch | 7.734 | 47.744 | 721 | 1133 |
| switch2 | bridge | 7.734 | 47.744 | 4 | 0 |
| switch2 | host2 | 7.734 | 47.744 | 1129 | 726 |
| switch2 | lo | 7.734 | 47.744 | 1 | 1 |
| switch2 | mgmt | 7.734 | 47.744 | 357 | 330 |
| access-switch | ether1 | 7.737 | 47.742 | 357 | 329 |
| access-switch | ether2 | 7.737 | 47.742 | 329 | 647 |
| access-switch | ether3 | 7.737 | 47.742 | 1133 | 721 |
| access-switch | ether4 | 7.737 | 47.742 | 1299 | 1482 |
| access-switch | lo | 7.737 | 47.742 | 1 | 1 |
| access-switch | mgmt | 7.737 | 47.742 | 359 | 329 |
| access-switch | uplink | 7.737 | 47.742 | 1462 | 1368 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.824 | 49.824 | 25 | 24 |
| switch1 | ether2 | 46.824 | 49.824 | 8 | 7 |
| switch1 | ether3 | 46.824 | 49.824 | 90 | 32 |
| switch1 | ether4 | 46.824 | 49.824 | 32 | 90 |
| switch1 | access-switch | 46.824 | 49.824 | 90 | 32 |
| switch1 | host2 | 46.824 | 49.824 | 32 | 90 |
| switch1 | mgmt | 46.824 | 49.824 | 25 | 24 |
| switch2 | ether1 | 47.744 | 50.744 | 24 | 23 |
| switch2 | ether2 | 47.744 | 50.744 | 9 | 9 |
| switch2 | ether3 | 47.744 | 50.744 | 32 | 89 |
| switch2 | ether4 | 47.744 | 50.744 | 90 | 32 |
| switch2 | access-switch | 47.744 | 50.744 | 32 | 89 |
| switch2 | host2 | 47.744 | 50.744 | 90 | 32 |
| switch2 | mgmt | 47.744 | 50.744 | 24 | 23 |
| access-switch | ether1 | 47.742 | 50.742 | 24 | 24 |
| access-switch | ether2 | 47.742 | 50.742 | 31 | 88 |
| access-switch | ether3 | 47.742 | 50.742 | 89 | 32 |
| access-switch | ether4 | 47.742 | 50.742 | 114 | 116 |
| access-switch | mgmt | 47.742 | 50.742 | 24 | 24 |
| access-switch | uplink | 47.742 | 50.742 | 120 | 120 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 52 samples, 0 unreachable, longest interval 1.00246 s.
- host2 · 52 samples, 0 unreachable, longest interval 1.00483 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.259 | 3.742 | 116 | 46 |
| host2 | eth2 | -0.259 | 3.742 | 44 | 125 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.742 | 7.743 | 122 | 45 |
| host2 | eth2 | 3.742 | 7.743 | 44 | 122 |

**Reboot switch1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.743 | 47.752 | 664 | 242 |
| host2 | eth2 | 7.743 | 47.752 | 725 | 1128 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 47.752 | 50.752 | 89 | 33 |
| host2 | eth2 | 47.752 | 50.752 | 32 | 90 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.702 | test | primary-reboot started in lab medium-mlag |
| -6.145 | state | lab state before the test, try 1: fail |
| -0.912 | state | lab state before the test, try 2: pass |
| -0.876 | access-switch log | script,info networka primary-reboot start |
| -0.844 | switch1 log | script,info networka primary-reboot start |
| -0.805 | switch2 log | script,info networka primary-reboot start |
| -0.798 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.268 | state | check before the steps: pass |
| -0.268 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.268 | state | All three switches run with spanning tree off. pass |
| -0.268 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.268 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.268 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.268 | state | watching host bonds on host1, host2 |
| -0.267 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.267 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.267 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.265 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.259 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:58:00:03 |
| -0.259 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:58:00:03 |
| -0.094 | capture | started at access-switch:eth1 |
| -0.094 | capture | started at access-switch:eth2 |
| -0.094 | capture | started at host1:eth1 |
| -0.094 | capture | started at host1:via-switch1 |
| -0.093 | capture | started at host1:via-switch2 |
| -0.093 | capture | started at host2:bond0 |
| -0.093 | capture | started at host2:eth1 |
| -0.093 | capture | started at host2:eth2 |
| -0.038 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.034 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.030 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.027 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.245 | quiet window | clean |
| 4.245 | step | Baseline |
| 8.245 | step | Reboot switch1 |
| 8.337 | reboot | dispatching the reboot to switch1 |
| 8.375 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.376 | switch2 log | bridge,warning "bridge" peer link down |
| 8.378 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.379 | switch1 log | bridge,warning "bridge" peer link down |
| 8.381 | reboot | switch1 command returned: accepted |
| 8.501 | host1-via-switch2-to-host2 | 66 pings lost at one ping every 100 ms, traffic stopped for 6.76 to 6.972 s, request absent at destination |
| 8.509 | host2-to-host1 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.745 to 6.953 s, request absent at destination |
| 8.517 | host1-via-switch1-to-host2 | 66 pings lost at one ping every 100 ms, traffic stopped for 6.76 to 6.969 s, request absent at destination |
| 8.525 | host1-to-host2 | 65 pings lost at one ping every 100 ms, traffic stopped for 6.656 to 6.864 s, request absent at destination |
| 8.734 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.734 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.743 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:58:00:03 → 52:54:00:9e:7e:03 |
| 11.748 | host2 eth1 | eligible yes → no |
| 14.748 | host2 eth1 | partner system 52:54:00:58:00:03 → 00:00:00:00:00:00 |
| 14.748 | host2 eth2 | eligible no → yes |
| 24.764 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.741 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.750 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:58:00:03 |
| 25.750 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:9e:7e:03 → 52:54:00:58:00:03 |
| 26.207 | recovery | full lab state after reboot of switch1: fail |
| 27.629 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 27.750 | host2 eth1 | eligible no → yes |
| 31.757 | recovery | full lab state after reboot of switch1: pass |
| 47.757 | step | Reboot recovery |
| 50.758 | state | MLAG-state sampling stopped |
| 50.808 | state | host-bond sampling stopped |
| 50.809 | steps | last step ended |
| 51.931 | state | check after the steps: pass |
| 51.931 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.931 | state | All three switches run with spanning tree off. pass |
| 51.931 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.931 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.931 | streams | measurement ended; captures wait for final replies |
| 52.446 | stopped | captures and streams stopped |
| 52.470 | access-switch log | script,info networka primary-reboot end |
| 52.513 | switch1 log | script,info networka primary-reboot end |
| 52.548 | switch2 log | script,info networka primary-reboot end |
| 52.550 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
