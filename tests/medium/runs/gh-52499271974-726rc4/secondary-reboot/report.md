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
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 30 at one ping every 100 ms | 2.70402 to 2.91203 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 30 at one ping every 100 ms | 2.70402 to 2.91203 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 30 at one ping every 100 ms | 2.70461 to 2.91301 s | pass |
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

- Uptime before dispatch was 217 s. The switch reported 4 s at +7.29348 s.
- Full lab state was pass at +18.9679 s, against a 60 s limit.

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
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 199 frames (96 from 52:54:00:4a:60:01, 103 from 52:54:00:f8:cd:01), most in 10 s: 70, from 22.9488 s (Reboot switch2), most in 1 s: 34 · pass.
- switch2:eth1 · 199 frames (96 from 52:54:00:4a:60:01, 103 from 52:54:00:f8:cd:01), most in 10 s: 70, from 22.9488 s (Reboot switch2), most in 1 s: 34 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 47 samples, 0 unreachable, longest interval 1.00014 s.
- switch2 · 42 samples, 2 unreachable, longest interval 6.00001 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: switch1 connecting at 8.865 s; first unreachable sample: switch2 at 8.866 s; traffic back: host1-to-host2 at 11.537 s, host2-to-host1 at 11.537 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.546 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.135 | 3.865 | 32 | 30 |
| switch1 | ether2 | -0.135 | 3.865 | 88 | 14 |
| switch1 | ether3 | -0.135 | 3.865 | 188 | 46 |
| switch1 | ether4 | -0.135 | 3.865 | 44 | 189 |
| switch1 | access-switch | -0.135 | 3.865 | 188 | 46 |
| switch1 | host2 | -0.135 | 3.865 | 44 | 189 |
| switch1 | mgmt | -0.135 | 3.865 | 32 | 30 |
| switch2 | ether1 | -0.134 | 3.866 | 121 | 83 |
| switch2 | ether2 | -0.134 | 3.866 | 14 | 76 |
| switch2 | ether3 | -0.134 | 3.866 | 35 | 102 |
| switch2 | ether4 | -0.134 | 3.866 | 100 | 34 |
| switch2 | access-switch | -0.134 | 3.866 | 35 | 102 |
| switch2 | host2 | -0.134 | 3.866 | 100 | 34 |
| switch2 | mgmt | -0.134 | 3.866 | 120 | 82 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.865 | 7.865 | 31 | 30 |
| switch1 | ether2 | 3.865 | 7.865 | 86 | 10 |
| switch1 | ether3 | 3.865 | 7.865 | 195 | 42 |
| switch1 | ether4 | 3.865 | 7.865 | 43 | 195 |
| switch1 | access-switch | 3.865 | 7.865 | 195 | 42 |
| switch1 | host2 | 3.865 | 7.865 | 43 | 195 |
| switch1 | mgmt | 3.865 | 7.865 | 31 | 30 |
| switch2 | ether1 | 3.866 | 7.866 | 32 | 32 |
| switch2 | ether2 | 3.866 | 7.866 | 10 | 86 |
| switch2 | ether3 | 3.866 | 7.866 | 43 | 118 |
| switch2 | ether4 | 3.866 | 7.866 | 119 | 43 |
| switch2 | access-switch | 3.866 | 7.866 | 43 | 118 |
| switch2 | host2 | 3.866 | 7.866 | 119 | 43 |
| switch2 | mgmt | 3.866 | 7.866 | 32 | 32 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.865 | 42.865 | 330 | 289 |
| switch1 | ether2 | 7.865 | 42.865 | 742 | 80 |
| switch1 | ether3 | 7.865 | 42.865 | 1813 | 731 |
| switch1 | ether4 | 7.865 | 42.865 | 735 | 1810 |
| switch1 | access-switch | 7.865 | 42.865 | 1813 | 731 |
| switch1 | bridge | 7.865 | 42.865 | 4 | 0 |
| switch1 | host2 | 7.865 | 42.865 | 735 | 1810 |
| switch1 | lo | 7.865 | 42.865 | 1 | 1 |
| switch1 | mgmt | 7.865 | 42.865 | 331 | 288 |
| switch2 | ether1 | 7.866 | 42.866 | 374 | 296 |
| switch2 | ether2 | 7.866 | 42.866 | 69 | 583 |
| switch2 | ether3 | 7.866 | 42.866 | 240 | 559 |
| switch2 | ether4 | 7.866 | 42.866 | 584 | 202 |
| switch2 | access-switch | 7.866 | 42.866 | 240 | 559 |
| switch2 | bridge | 7.866 | 42.866 | 10 | 0 |
| switch2 | host2 | 7.866 | 42.866 | 584 | 202 |
| switch2 | lo | 7.866 | 42.866 | 1 | 1 |
| switch2 | mgmt | 7.866 | 42.866 | 348 | 279 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.865 | 45.865 | 24 | 23 |
| switch1 | ether2 | 42.865 | 45.865 | 66 | 13 |
| switch1 | ether3 | 42.865 | 45.865 | 148 | 32 |
| switch1 | ether4 | 42.865 | 45.865 | 32 | 148 |
| switch1 | access-switch | 42.865 | 45.865 | 148 | 32 |
| switch1 | host2 | 42.865 | 45.865 | 32 | 148 |
| switch1 | mgmt | 42.865 | 45.865 | 24 | 23 |
| switch2 | ether1 | 42.866 | 45.866 | 24 | 23 |
| switch2 | ether2 | 42.866 | 45.866 | 13 | 66 |
| switch2 | ether3 | 42.866 | 45.866 | 37 | 90 |
| switch2 | ether4 | 42.866 | 45.866 | 95 | 32 |
| switch2 | access-switch | 42.866 | 45.866 | 37 | 90 |
| switch2 | host2 | 42.866 | 45.866 | 95 | 32 |
| switch2 | lo | 42.866 | 45.866 | 1 | 1 |
| switch2 | mgmt | 42.866 | 45.866 | 26 | 25 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00251 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00329 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.135 | 3.866 | 193 | 45 |
| host2 | eth2 | -0.135 | 3.866 | 42 | 122 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.866 | 7.866 | 200 | 44 |
| host2 | eth2 | 3.866 | 7.866 | 44 | 121 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.866 | 42.871 | 1805 | 734 |
| host2 | eth2 | 7.866 | 42.871 | 226 | 641 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 42.871 | 45.874 | 148 | 32 |
| host2 | eth2 | 42.871 | 45.874 | 32 | 94 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 456 frames at one every 100 ms, 16 returned to the sender, 44 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 456 frames at one every 100 ms, 16 returned to the sender, 44 reached the witness host1:eth1 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.463706 to 47.9615 s, switch1 -0.422458 to 47.9991 s, switch2 -0.387744 to 48.034 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.012 | test | secondary-reboot started in lab medium-mlag |
| -0.499 | state | lab state before the test, try 1: pass |
| -0.464 | access-switch log | script,info networka secondary-reboot start |
| -0.422 | switch1 log | script,info networka secondary-reboot start |
| -0.388 | switch2 log | script,info networka secondary-reboot start |
| -0.381 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.147 | state | check before the steps: pass |
| -0.147 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.147 | state | All three switches run with spanning tree off. pass |
| -0.147 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.147 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.136 | state | watching MLAG state on switch1, switch2 |
| -0.136 | state | watching host bonds on host1, host2 |
| -0.135 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.135 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.135 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:60:03 |
| -0.135 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:60:03 |
| -0.134 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.000 | flood check | started from host2:bond0 to 10.110.0.99 |
| 4.526 | quiet window | clean |
| 4.526 | step | Baseline |
| 8.527 | step | Reboot switch2 |
| 8.615 | reboot | dispatching the reboot to switch2 |
| 8.646 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.646 | switch1 log | bridge,warning "bridge" peer link down |
| 8.648 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.648 | switch2 log | bridge,warning "bridge" peer link down |
| 8.648 | reboot | switch2 command returned: accepted |
| 8.833 | host1-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.833 | host2-to-host1 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, reply absent at source; lost requests seen at access-switch:eth1 27 of 27, access-switch:eth2 0 of 27, host2:eth1 27 of 27, host2:eth2 0 of 27; lost replies seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.841 | host1-via-switch2-to-host2 | 27 pings lost at one ping every 100 ms, traffic stopped for 2.705 to 2.913 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 27, access-switch:eth2 27 of 27, host2:eth1 0 of 27, host2:eth2 0 of 27 |
| 8.865 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.866 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 11.868 | host2 eth2 | eligible yes → no; between 10.867 and 11.932 s |
| 14.868 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:4a:60:03 → 52:54:00:f8:cd:03; between 13.867 and 14.922 s |
| 15.192 | switch2 log | interface,info lo link up |
| 15.192 | switch2 log | interface,info mgmt link up |
| 15.192 | switch2 log | interface,info access-switch link up |
| 15.192 | switch2 log | interface,info host2 link up |
| 15.866 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.450 | recovery | full lab state after reboot of switch2: fail |
| 19.939 | switch2 log | bridge,warning "bridge" peer link down |
| 22.048 | recovery | full lab state after reboot of switch2: fail |
| 23.653 | switch2 log | interface,info access-switch link down |
| 23.653 | switch2 log | interface,info access-switch link up |
| 23.657 | switch2 log | interface,info host2 link down |
| 23.658 | switch2 log | interface,info host2 link up |
| 23.865 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.866 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.869 | host2 eth2 | partner system 52:54:00:f8:cd:03 → 52:54:00:4a:60:03; between 22.868 and 23.923 s |
| 23.913 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.914 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, reply absent at source; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3; lost replies seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 23.921 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 24.869 | host2 eth2 | aggregator 2 → 1, eligible no → yes; between 23.868 and 24.923 s |
| 27.583 | recovery | full lab state after reboot of switch2: pass |
| 43.583 | step | Reboot recovery |
| 46.584 | state | MLAG-state sampling stopped |
| 46.584 | state | host-bond sampling stopped |
| 46.584 | steps | last step ended |
| 47.419 | state | check after the steps: pass |
| 47.419 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.419 | state | All three switches run with spanning tree off. pass |
| 47.419 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.419 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.419 | streams | measurement ended; captures wait for final replies |
| 47.931 | stopped | captures and streams stopped |
| 47.962 | access-switch log | script,info networka secondary-reboot end |
| 47.999 | switch1 log | script,info networka secondary-reboot end |
| 48.034 | switch2 log | script,info networka secondary-reboot end |
| 48.035 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
