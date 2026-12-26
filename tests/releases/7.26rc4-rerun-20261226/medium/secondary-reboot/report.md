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
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 26 at one ping every 100 ms | 2.49703 to 2.70405 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 26 at one ping every 100 ms | 2.49603 to 2.70501 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.49701 to 2.70501 s | pass |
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

- Uptime before dispatch was 48 s. The switch reported 5 s at +8.39206 s.
- Full lab state was pass at +19.9754 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 202 frames (104 from 52:54:00:56:ee:01, 98 from 52:54:00:a0:f0:01), most in 10 s: 72, from 23.9173 s (Reboot switch2), most in 1 s: 34 · pass.
- switch2:eth1 · 202 frames (104 from 52:54:00:56:ee:01, 98 from 52:54:00:a0:f0:01), most in 10 s: 72, from 23.9173 s (Reboot switch2), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 48 samples, 0 unreachable, longest interval 1.00013 s.
- switch2 · 43 samples, 2 unreachable, longest interval 5.00719 s.
- access-switch · 48 samples, 0 unreachable, longest interval 1.0004 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.851 s; first unreachable sample: switch2 at 9.851 s; traffic back: host1-to-host2 at 11.532 s, host2-to-host1 at 11.539 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.548 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.151 | 3.850 | 113 | 84 |
| switch1 | ether2 | -0.151 | 3.850 | 94 | 18 |
| switch1 | ether3 | -0.151 | 3.850 | 198 | 45 |
| switch1 | ether4 | -0.151 | 3.850 | 46 | 197 |
| switch1 | access-switch | -0.151 | 3.850 | 198 | 45 |
| switch1 | host2 | -0.151 | 3.850 | 46 | 197 |
| switch1 | mgmt | -0.151 | 3.850 | 112 | 83 |
| switch2 | ether1 | -0.150 | 3.850 | 115 | 83 |
| switch2 | ether2 | -0.150 | 3.850 | 16 | 90 |
| switch2 | ether3 | -0.150 | 3.850 | 44 | 121 |
| switch2 | ether4 | -0.150 | 3.850 | 120 | 45 |
| switch2 | access-switch | -0.150 | 3.850 | 44 | 121 |
| switch2 | host2 | -0.150 | 3.850 | 120 | 45 |
| switch2 | mgmt | -0.150 | 3.850 | 115 | 83 |
| access-switch | ether1 | -0.150 | 3.850 | 106 | 83 |
| access-switch | ether2 | -0.150 | 3.850 | 43 | 196 |
| access-switch | ether3 | -0.150 | 3.850 | 120 | 44 |
| access-switch | ether4 | -0.150 | 3.850 | 229 | 153 |
| access-switch | mgmt | -0.150 | 3.850 | 106 | 82 |
| access-switch | uplink | -0.150 | 3.850 | 163 | 240 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.850 | 7.850 | 29 | 26 |
| switch1 | ether2 | 3.850 | 7.850 | 93 | 12 |
| switch1 | ether3 | 3.850 | 7.850 | 198 | 47 |
| switch1 | ether4 | 3.850 | 7.850 | 50 | 194 |
| switch1 | access-switch | 3.850 | 7.850 | 198 | 47 |
| switch1 | host2 | 3.850 | 7.850 | 50 | 194 |
| switch1 | lo | 3.850 | 7.850 | 1 | 1 |
| switch1 | mgmt | 3.850 | 7.850 | 31 | 28 |
| switch2 | ether1 | 3.850 | 7.850 | 31 | 29 |
| switch2 | ether2 | 3.850 | 7.850 | 12 | 95 |
| switch2 | ether3 | 3.850 | 7.850 | 43 | 124 |
| switch2 | ether4 | 3.850 | 7.850 | 123 | 43 |
| switch2 | access-switch | 3.850 | 7.850 | 43 | 124 |
| switch2 | host2 | 3.850 | 7.850 | 123 | 43 |
| switch2 | mgmt | 3.850 | 7.850 | 31 | 29 |
| access-switch | ether1 | 3.850 | 7.851 | 31 | 29 |
| access-switch | ether2 | 3.850 | 7.851 | 47 | 198 |
| access-switch | ether3 | 3.850 | 7.851 | 123 | 42 |
| access-switch | ether4 | 3.850 | 7.851 | 237 | 152 |
| access-switch | lo | 3.850 | 7.851 | 1 | 1 |
| access-switch | mgmt | 3.850 | 7.851 | 32 | 31 |
| access-switch | uplink | 3.850 | 7.851 | 170 | 240 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.850 | 43.854 | 348 | 302 |
| switch1 | ether2 | 7.850 | 43.854 | 765 | 83 |
| switch1 | ether3 | 7.850 | 43.854 | 1867 | 755 |
| switch1 | ether4 | 7.850 | 43.854 | 760 | 1863 |
| switch1 | access-switch | 7.850 | 43.854 | 1867 | 755 |
| switch1 | bridge | 7.850 | 43.854 | 4 | 0 |
| switch1 | host2 | 7.850 | 43.854 | 760 | 1863 |
| switch1 | lo | 7.850 | 43.854 | 1 | 1 |
| switch1 | mgmt | 7.850 | 43.854 | 350 | 302 |
| switch2 | ether1 | 7.850 | 43.931 | 385 | 321 |
| switch2 | ether2 | 7.850 | 43.931 | 76 | 610 |
| switch2 | ether3 | 7.850 | 43.931 | 279 | 624 |
| switch2 | ether4 | 7.850 | 43.931 | 670 | 228 |
| switch2 | access-switch | 7.850 | 43.931 | 279 | 624 |
| switch2 | bridge | 7.850 | 43.931 | 8 | 0 |
| switch2 | host2 | 7.850 | 43.931 | 670 | 228 |
| switch2 | lo | 7.850 | 43.931 | 1 | 1 |
| switch2 | mgmt | 7.850 | 43.931 | 355 | 297 |
| access-switch | ether1 | 7.851 | 43.855 | 325 | 299 |
| access-switch | ether2 | 7.851 | 43.855 | 755 | 1867 |
| access-switch | ether3 | 7.851 | 43.855 | 711 | 288 |
| access-switch | ether4 | 7.851 | 43.855 | 2042 | 1390 |
| access-switch | lo | 7.851 | 43.855 | 1 | 1 |
| access-switch | mgmt | 7.851 | 43.855 | 327 | 299 |
| access-switch | uplink | 7.851 | 43.855 | 1466 | 2155 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 43.854 | 46.854 | 24 | 23 |
| switch1 | ether2 | 43.854 | 46.854 | 66 | 13 |
| switch1 | ether3 | 43.854 | 46.854 | 149 | 32 |
| switch1 | ether4 | 43.854 | 46.854 | 33 | 149 |
| switch1 | access-switch | 43.854 | 46.854 | 149 | 32 |
| switch1 | host2 | 43.854 | 46.854 | 33 | 149 |
| switch1 | mgmt | 43.854 | 46.854 | 24 | 23 |
| switch2 | ether1 | 43.931 | 46.931 | 24 | 23 |
| switch2 | ether2 | 43.931 | 46.931 | 13 | 66 |
| switch2 | ether3 | 43.931 | 46.931 | 39 | 91 |
| switch2 | ether4 | 43.931 | 46.931 | 97 | 34 |
| switch2 | access-switch | 43.931 | 46.931 | 39 | 91 |
| switch2 | host2 | 43.931 | 46.931 | 97 | 34 |
| switch2 | lo | 43.931 | 46.931 | 1 | 1 |
| switch2 | mgmt | 43.931 | 46.931 | 26 | 25 |
| access-switch | ether1 | 43.855 | 46.855 | 22 | 18 |
| access-switch | ether2 | 43.855 | 46.855 | 32 | 149 |
| access-switch | ether3 | 43.855 | 46.855 | 92 | 39 |
| access-switch | ether4 | 43.855 | 46.855 | 181 | 119 |
| access-switch | mgmt | 43.855 | 46.855 | 22 | 18 |
| access-switch | uplink | 43.855 | 46.855 | 124 | 188 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 48 samples, 0 unreachable, longest interval 1.00125 s.
- host2 · 48 samples, 0 unreachable, longest interval 1.00056 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.149 | 3.852 | 193 | 42 |
| host2 | eth2 | -0.149 | 3.852 | 42 | 117 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.852 | 7.853 | 197 | 51 |
| host2 | eth2 | 3.852 | 7.853 | 42 | 124 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.853 | 43.857 | 1865 | 760 |
| host2 | eth2 | 7.853 | 43.857 | 238 | 684 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 43.857 | 46.857 | 149 | 33 |
| host2 | eth2 | 43.857 | 46.857 | 34 | 97 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 469 frames at one every 100 ms, 23 returned to the sender, 46 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 469 frames at one every 100 ms, 23 returned to the sender, 46 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.48133 to 49.235 s, switch1 -0.440377 to 49.2679 s, switch2 -0.402445 to 49.3015 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.061 | test | secondary-reboot started in lab medium-mlag |
| -0.510 | state | lab state before the test, try 1: pass |
| -0.481 | access-switch log | script,info networka secondary-reboot start |
| -0.440 | switch1 log | script,info networka secondary-reboot start |
| -0.402 | switch2 log | script,info networka secondary-reboot start |
| -0.402 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.166 | state | check before the steps: pass |
| -0.166 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.166 | state | All three switches run with spanning tree off. pass |
| -0.166 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.166 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.151 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.151 | state | watching host bonds on host1, host2 |
| -0.151 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.150 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.150 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.150 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.149 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a0:f0:03 |
| -0.149 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a0:f0:03 |
| -0.119 | capture | started at access-switch:eth1 |
| -0.118 | capture | started at access-switch:eth2 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host1:via-switch1 |
| -0.068 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.000 | flood check | started from host2:bond0 to 10.110.0.99 |
| 4.774 | quiet window | clean |
| 4.774 | step | Baseline |
| 8.774 | step | Reboot switch2 |
| 8.869 | reboot | dispatching the reboot to switch2 |
| 8.911 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.911 | switch1 log | bridge,warning "bridge" peer link down |
| 8.913 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.913 | switch2 log | bridge,warning "bridge" peer link down |
| 8.918 | reboot | switch2 command returned: accepted |
| 9.035 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.704 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 9.043 | host2-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, reply absent at source; lost requests seen at access-switch:eth1 25 of 25, access-switch:eth2 0 of 25, host2:eth1 25 of 25, host2:eth2 0 of 25; lost replies seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 9.051 | host1-via-switch2-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.705 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 25, access-switch:eth2 25 of 25, host2:eth1 0 of 25, host2:eth2 0 of 25 |
| 9.850 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 9.851 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 11.854 | host2 eth2 | eligible yes → no; between 10.853 and 11.909 s |
| 14.854 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:a0:f0:03 → 00:00:00:00:00:00; between 13.853 and 14.903 s |
| 15.858 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 17.776 | recovery | full lab state after reboot of switch2: fail |
| 17.855 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:56:ee:03; between 16.854 and 17.919 s |
| 21.734 | switch2 log | bridge,warning "bridge" peer link down |
| 23.302 | recovery | full lab state after reboot of switch2: fail |
| 23.922 | switch2 log | interface,info access-switch link down |
| 23.922 | switch2 log | interface,info access-switch link up |
| 23.927 | switch2 log | interface,info host2 link down |
| 23.929 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.929 | switch2 log | interface,info host2 link up |
| 24.028 | host1-via-switch2-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.519 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 3 of 4, access-switch:eth2 1 of 4, host2:eth1 3 of 4, host2:eth2 0 of 4; lost replies seen at access-switch:eth1 0 of 4, access-switch:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 3 of 4 |
| 24.323 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 24.331 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1 |
| 24.852 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.855 | host2 eth2 | aggregator 2 → 1, eligible no → yes, partner system 52:54:00:56:ee:03 → 52:54:00:a0:f0:03; between 23.855 and 24.921 s |
| 28.844 | recovery | full lab state after reboot of switch2: pass |
| 44.845 | step | Reboot recovery |
| 47.846 | state | MLAG-state sampling stopped |
| 47.846 | state | host-bond sampling stopped |
| 47.846 | steps | last step ended |
| 48.693 | state | check after the steps: pass |
| 48.693 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.693 | state | All three switches run with spanning tree off. pass |
| 48.693 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.693 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.693 | streams | measurement ended; captures wait for final replies |
| 49.206 | stopped | captures and streams stopped |
| 49.235 | access-switch log | script,info networka secondary-reboot end |
| 49.268 | switch1 log | script,info networka secondary-reboot end |
| 49.302 | switch2 log | script,info networka secondary-reboot end |
| 49.304 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
