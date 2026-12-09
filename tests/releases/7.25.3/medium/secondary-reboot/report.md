# PASS — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 24 at one ping every 100 ms | 2.39289 to 2.6 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 24 at one ping every 100 ms | 2.39188 to 2.59999 s | pass |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | 23 at one ping every 100 ms | 2.288 to 2.49601 s | pass |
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

- Uptime before dispatch was 46 s. The switch reported 5 s at +9.37717 s.
- Full lab state was pass at +15.5086 s, against a 60 s limit.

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

- switch1 · 44 samples, 0 unreachable, longest interval 1.00028 s.
- switch2 · 38 samples, 2 unreachable, longest interval 5.00704 s.
- access-switch · 44 samples, 0 unreachable, longest interval 1.00082 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch2**: first state other than connected: access-switch None at 8.866 s; first unreachable sample: switch2 at 8.865 s; traffic back: host1-to-host2 at 11.215 s, host2-to-host1 at 11.222 s, host1-via-switch1-to-host2 no outage, host1-via-switch2-to-host2 at 11.126 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.136 | 3.864 | 140 | 102 |
| switch1 | ether2 | -0.136 | 3.864 | 90 | 14 |
| switch1 | ether3 | -0.136 | 3.864 | 196 | 47 |
| switch1 | ether4 | -0.136 | 3.864 | 46 | 197 |
| switch1 | access-switch | -0.136 | 3.864 | 196 | 47 |
| switch1 | host2 | -0.136 | 3.864 | 46 | 197 |
| switch1 | mgmt | -0.136 | 3.864 | 139 | 101 |
| switch2 | ether1 | -0.136 | 3.865 | 131 | 94 |
| switch2 | ether2 | -0.136 | 3.865 | 12 | 88 |
| switch2 | ether3 | -0.136 | 3.865 | 44 | 123 |
| switch2 | ether4 | -0.136 | 3.865 | 122 | 44 |
| switch2 | access-switch | -0.136 | 3.865 | 44 | 123 |
| switch2 | host2 | -0.136 | 3.865 | 122 | 44 |
| switch2 | mgmt | -0.136 | 3.865 | 130 | 92 |
| access-switch | ether1 | -0.135 | 3.866 | 52 | 48 |
| access-switch | ether2 | -0.135 | 3.866 | 34 | 143 |
| access-switch | ether3 | -0.135 | 3.866 | 91 | 32 |
| access-switch | ether4 | -0.135 | 3.866 | 171 | 112 |
| access-switch | mgmt | -0.135 | 3.866 | 52 | 49 |
| access-switch | uplink | -0.135 | 3.866 | 125 | 175 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.864 | 7.865 | 31 | 28 |
| switch1 | ether2 | 3.864 | 7.865 | 86 | 10 |
| switch1 | ether3 | 3.864 | 7.865 | 195 | 43 |
| switch1 | ether4 | 3.864 | 7.865 | 43 | 195 |
| switch1 | access-switch | 3.864 | 7.865 | 195 | 43 |
| switch1 | host2 | 3.864 | 7.865 | 43 | 195 |
| switch1 | mgmt | 3.864 | 7.865 | 31 | 28 |
| switch2 | ether1 | 3.865 | 7.865 | 28 | 23 |
| switch2 | ether2 | 3.865 | 7.865 | 10 | 86 |
| switch2 | ether3 | 3.865 | 7.865 | 41 | 118 |
| switch2 | ether4 | 3.865 | 7.865 | 117 | 42 |
| switch2 | access-switch | 3.865 | 7.865 | 41 | 118 |
| switch2 | host2 | 3.865 | 7.865 | 117 | 42 |
| switch2 | mgmt | 3.865 | 7.865 | 28 | 23 |
| access-switch | ether1 | 3.866 | 7.866 | 30 | 28 |
| access-switch | ether2 | 3.866 | 7.866 | 44 | 200 |
| access-switch | ether3 | 3.866 | 7.866 | 120 | 42 |
| access-switch | ether4 | 3.866 | 7.866 | 235 | 157 |
| access-switch | mgmt | 3.866 | 7.866 | 30 | 28 |
| access-switch | uplink | 3.866 | 7.866 | 164 | 242 |

**Reboot switch2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.865 | 39.869 | 288 | 245 |
| switch1 | ether2 | 7.865 | 39.869 | 704 | 74 |
| switch1 | ether3 | 7.865 | 39.869 | 1638 | 599 |
| switch1 | ether4 | 7.865 | 39.869 | 602 | 1635 |
| switch1 | access-switch | 7.865 | 39.869 | 1638 | 599 |
| switch1 | bridge | 7.865 | 39.869 | 2 | 0 |
| switch1 | host2 | 7.865 | 39.869 | 602 | 1635 |
| switch1 | mgmt | 7.865 | 39.869 | 289 | 245 |
| switch2 | ether1 | 7.865 | 40.026 | 313 | 261 |
| switch2 | ether2 | 7.865 | 40.026 | 67 | 489 |
| switch2 | ether3 | 7.865 | 40.026 | 218 | 589 |
| switch2 | ether4 | 7.865 | 40.026 | 590 | 213 |
| switch2 | access-switch | 7.865 | 40.026 | 218 | 589 |
| switch2 | bridge | 7.865 | 40.026 | 6 | 0 |
| switch2 | host2 | 7.865 | 40.026 | 590 | 213 |
| switch2 | mgmt | 7.865 | 40.026 | 283 | 240 |
| access-switch | ether1 | 7.866 | 39.870 | 286 | 269 |
| access-switch | ether2 | 7.866 | 39.870 | 609 | 1684 |
| access-switch | ether3 | 7.866 | 39.870 | 732 | 245 |
| access-switch | ether4 | 7.866 | 39.870 | 1869 | 1275 |
| access-switch | mgmt | 7.866 | 39.870 | 287 | 269 |
| access-switch | uplink | 7.866 | 39.870 | 1341 | 1929 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 39.869 | 42.869 | 23 | 22 |
| switch1 | ether2 | 39.869 | 42.869 | 66 | 8 |
| switch1 | ether3 | 39.869 | 42.869 | 148 | 32 |
| switch1 | ether4 | 39.869 | 42.869 | 32 | 148 |
| switch1 | access-switch | 39.869 | 42.869 | 148 | 32 |
| switch1 | host2 | 39.869 | 42.869 | 32 | 148 |
| switch1 | mgmt | 39.869 | 42.869 | 23 | 22 |
| switch2 | ether1 | 40.026 | 43.026 | 25 | 21 |
| switch2 | ether2 | 40.026 | 43.026 | 6 | 62 |
| switch2 | ether3 | 40.026 | 43.026 | 32 | 90 |
| switch2 | ether4 | 40.026 | 43.026 | 90 | 32 |
| switch2 | access-switch | 40.026 | 43.026 | 32 | 90 |
| switch2 | host2 | 40.026 | 43.026 | 90 | 32 |
| switch2 | mgmt | 40.026 | 43.026 | 25 | 21 |
| access-switch | ether1 | 39.870 | 42.870 | 20 | 22 |
| access-switch | ether2 | 39.870 | 42.870 | 32 | 148 |
| access-switch | ether3 | 39.870 | 42.870 | 90 | 33 |
| access-switch | ether4 | 39.870 | 42.870 | 175 | 117 |
| access-switch | mgmt | 39.870 | 42.870 | 20 | 22 |
| access-switch | uplink | 39.870 | 42.870 | 122 | 181 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 44 samples, 0 unreachable, longest interval 1.00129 s.
- host2 · 44 samples, 0 unreachable, longest interval 1.00077 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | -0.133 | 3.868 | 194 | 41 |
| host2 | eth2 | -0.133 | 3.868 | 41 | 118 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 3.868 | 7.869 | 200 | 44 |
| host2 | eth2 | 3.868 | 7.869 | 43 | 120 |

**Reboot switch2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 7.869 | 39.873 | 1631 | 601 |
| host2 | eth2 | 7.869 | 39.873 | 232 | 629 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | no sample in this window | — | — | — | — |
| host2 | eth1 | 39.873 | 42.873 | 148 | 32 |
| host2 | eth2 | 39.873 | 42.873 | 33 | 91 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 425 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 425 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.306 | test | secondary-reboot started in lab medium-mlag |
| -0.803 | state | lab state before the test, try 1: pass |
| -0.763 | access-switch log | script,info networka secondary-reboot start |
| -0.722 | switch1 log | script,info networka secondary-reboot start |
| -0.688 | switch2 log | script,info networka secondary-reboot start |
| -0.683 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.146 | state | check before the steps: pass |
| -0.146 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.146 | state | All three switches run with spanning tree off. pass |
| -0.146 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.146 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.137 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.136 | state | watching host bonds on host1, host2 |
| -0.136 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.136 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.135 | host1 bond0 | unreadable: the bond0 report lists no member |
| -0.135 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.133 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:47:e2:03 |
| -0.133 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:47:e2:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:via-switch1 |
| -0.064 | capture | started at host1:via-switch2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.558 | quiet window | clean |
| 4.558 | step | Baseline |
| 8.558 | step | Reboot switch2 |
| 8.641 | reboot | dispatching the reboot to switch2 |
| 8.684 | reboot | switch2 command returned: accepted |
| 8.823 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.393 to 2.6 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 24, access-switch:eth2 24 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24 |
| 8.831 | host2-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, reply absent at source; lost requests seen at access-switch:eth1 24 of 24, access-switch:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24; lost replies seen at access-switch:eth1 0 of 24, access-switch:eth2 24 of 24, host2:eth1 0 of 24, host2:eth2 0 of 24 |
| 8.838 | host1-via-switch2-to-host2 | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 23, access-switch:eth2 23 of 23, host2:eth1 0 of 23, host2:eth2 0 of 23 |
| 8.865 | switch2 MLAG | unreachable: Device did not acknowledge the command |
| 11.869 | host2 eth2 | eligible yes → no; between 10.868 and 11.923 s |
| 14.869 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:47:e2:03 → 00:00:00:00:00:00; between 13.869 and 14.935 s |
| 14.872 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 17.541 | switch1 log | bridge,warning "bridge" peer disconnected |
| 17.542 | switch1 log | bridge,warning "bridge" peer link down |
| 17.870 | host2 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:47:e2:03; between 16.869 and 17.919 s |
| 18.567 | recovery | full lab state after reboot of switch2: fail |
| 20.870 | host2 eth2 | eligible no → yes; between 19.869 and 20.919 s |
| 24.149 | recovery | full lab state after reboot of switch2: pass |
| 40.149 | step | Reboot recovery |
| 43.150 | state | MLAG-state sampling stopped |
| 43.150 | state | host-bond sampling stopped |
| 43.151 | steps | last step ended |
| 44.295 | state | check after the steps: pass |
| 44.295 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 44.295 | state | All three switches run with spanning tree off. pass |
| 44.295 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 44.295 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 44.295 | streams | measurement ended; captures wait for final replies |
| 44.811 | stopped | captures and streams stopped |
| 44.848 | access-switch log | script,info networka secondary-reboot end |
| 44.884 | switch1 log | script,info networka secondary-reboot end |
| 44.922 | switch2 log | script,info networka secondary-reboot end |
| 44.930 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
