# PASS — switch-reboot-cables-down

Reboot switch1, the MLAG primary, with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure two host streams through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.105254 to 0.313024 s | pass |
| Reboot switch1 with its cables down | host2:via-switch1 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.104029 to 0.313009 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 106 s. The switch reported 8 s at +10.1976 s.
- QEMU reported the switch's reset at +0.281899 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.379526 s.
- The switch started its port behind switch1:eth1 at +5.12032 s, and that cable was up at both ends by +5.17181 s.
- The switch started its port behind switch1:eth2 at +5.12073 s, and that cable was up at both ends by +5.16587 s.
- The switch started its port behind switch1:eth3 at +5.12158 s, and that cable was up at both ends by +5.16724 s.
- The switch started its port behind switch1:eth4 at +5.12875 s, and that cable was up at both ends by +5.16327 s.
- Full lab state was pass at +22.9624 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host2-to-host3 requests at host2:eth2 · 38 of 38 delivered pings.
- host2-to-host3 requests at host3:eth2 · 38 of 38 delivered pings.
- host2-to-host3 replies at host3:eth2 · 38 of 38 delivered pings.
- host2-to-host3 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host3 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host3 requests at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host3:eth1 · 38 of 38 delivered pings.
- host1-to-host3 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 requests at host3:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 replies at host3:eth1 · 38 of 38 delivered pings.
- host2-via-switch1-to-host3 replies at host2:eth1 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 141 frames (67 from 52:54:00:8d:fa:01, 74 from 52:54:00:d2:c2:01), most in 10 s: 73, from 23.2384 s (Reboot switch1 with its cables down), most in 1 s: 30 · pass.
- switch2:eth1 · 141 frames (67 from 52:54:00:8d:fa:01, 74 from 52:54:00:d2:c2:01), most in 10 s: 73, from 23.2384 s (Reboot switch1 with its cables down), most in 1 s: 30 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 32 samples, 2 unreachable, longest interval 5.99999 s.
- switch2 · 37 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.865 s; first unreachable sample: switch1 at 8.864 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 8.529 s, host2-via-switch1-to-host3 at 8.528 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.136 | 3.864 | 152 | 113 |
| switch1 | ether2 | -0.136 | 3.864 | 31 | 30 |
| switch1 | ether3 | -0.136 | 3.864 | 99 | 99 |
| switch1 | ether4 | -0.136 | 3.864 | 99 | 98 |
| switch1 | ether5 | -0.136 | 3.864 | 184 | 185 |
| switch1 | host1 | -0.136 | 3.864 | 99 | 99 |
| switch1 | host2 | -0.136 | 3.864 | 99 | 98 |
| switch1 | host3 | -0.136 | 3.864 | 184 | 185 |
| switch1 | mgmt | -0.136 | 3.864 | 151 | 112 |
| switch2 | ether1 | -0.136 | 3.865 | 169 | 116 |
| switch2 | ether2 | -0.136 | 3.865 | 28 | 29 |
| switch2 | ether3 | -0.136 | 3.865 | 87 | 88 |
| switch2 | ether4 | -0.136 | 3.865 | 164 | 165 |
| switch2 | ether5 | -0.136 | 3.865 | 88 | 89 |
| switch2 | host1 | -0.136 | 3.865 | 87 | 88 |
| switch2 | host2 | -0.136 | 3.865 | 164 | 165 |
| switch2 | host3 | -0.136 | 3.865 | 88 | 89 |
| switch2 | mgmt | -0.136 | 3.865 | 168 | 115 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.864 | 7.864 | 37 | 26 |
| switch1 | ether2 | 3.864 | 7.864 | 11 | 10 |
| switch1 | ether3 | 3.864 | 7.864 | 43 | 41 |
| switch1 | ether4 | 3.864 | 7.864 | 41 | 43 |
| switch1 | ether5 | 3.864 | 7.864 | 80 | 80 |
| switch1 | host1 | 3.864 | 7.864 | 43 | 41 |
| switch1 | host2 | 3.864 | 7.864 | 41 | 43 |
| switch1 | host3 | 3.864 | 7.864 | 80 | 80 |
| switch1 | mgmt | 3.864 | 7.864 | 37 | 26 |
| switch2 | ether1 | 3.865 | 7.865 | 39 | 27 |
| switch2 | ether2 | 3.865 | 7.865 | 10 | 11 |
| switch2 | ether3 | 3.865 | 7.865 | 42 | 42 |
| switch2 | ether4 | 3.865 | 7.865 | 80 | 80 |
| switch2 | ether5 | 3.865 | 7.865 | 42 | 42 |
| switch2 | host1 | 3.865 | 7.865 | 42 | 42 |
| switch2 | host2 | 3.865 | 7.865 | 80 | 80 |
| switch2 | host3 | 3.865 | 7.865 | 42 | 42 |
| switch2 | mgmt | 3.865 | 7.865 | 39 | 27 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.864 | 35.864 | 334 | 241 |
| switch1 | ether2 | 7.864 | 35.864 | 57 | 43 |
| switch1 | ether3 | 7.864 | 35.864 | 111 | 111 |
| switch1 | ether4 | 7.864 | 35.864 | 111 | 111 |
| switch1 | ether5 | 7.864 | 35.864 | 204 | 204 |
| switch1 | bridge | 7.864 | 35.864 | 8 | 2 |
| switch1 | host1 | 7.864 | 35.864 | 111 | 111 |
| switch1 | host2 | 7.864 | 35.864 | 111 | 111 |
| switch1 | host3 | 7.864 | 35.864 | 204 | 204 |
| switch1 | lo | 7.864 | 35.864 | 1 | 1 |
| switch1 | mgmt | 7.864 | 35.864 | 305 | 220 |
| switch2 | ether1 | 7.865 | 35.865 | 289 | 217 |
| switch2 | ether2 | 7.865 | 35.865 | 47 | 64 |
| switch2 | ether3 | 7.865 | 35.865 | 467 | 463 |
| switch2 | ether4 | 7.865 | 35.865 | 740 | 735 |
| switch2 | ether5 | 7.865 | 35.865 | 638 | 631 |
| switch2 | bridge | 7.865 | 35.865 | 4 | 12 |
| switch2 | host1 | 7.865 | 35.865 | 467 | 463 |
| switch2 | host2 | 7.865 | 35.865 | 740 | 735 |
| switch2 | host3 | 7.865 | 35.865 | 638 | 631 |
| switch2 | lo | 7.865 | 35.865 | 1 | 1 |
| switch2 | mgmt | 7.865 | 35.865 | 291 | 216 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 37 samples, 0 unreachable, longest interval 1.00035 s.
- host2 · 37 samples, 0 unreachable, longest interval 1.00026 s.
- host3 · 37 samples, 0 unreachable, longest interval 1.00096 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.135 | 3.865 | 41 | 43 |
| host1 | eth2 | -0.135 | 3.865 | 42 | 42 |
| host2 | eth1 | -0.135 | 3.865 | 42 | 43 |
| host2 | eth2 | -0.135 | 3.865 | 80 | 79 |
| host3 | eth1 | -0.134 | 3.866 | 81 | 80 |
| host3 | eth2 | -0.134 | 3.866 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.865 | 7.866 | 43 | 44 |
| host1 | eth2 | 3.865 | 7.866 | 43 | 43 |
| host2 | eth1 | 3.865 | 7.866 | 44 | 42 |
| host2 | eth2 | 3.865 | 7.866 | 82 | 82 |
| host3 | eth1 | 3.866 | 7.866 | 82 | 82 |
| host3 | eth2 | 3.866 | 7.866 | 43 | 43 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.866 | 35.868 | 123 | 125 |
| host1 | eth2 | 7.866 | 35.868 | 463 | 467 |
| host2 | eth1 | 7.866 | 35.869 | 123 | 126 |
| host2 | eth2 | 7.866 | 35.869 | 735 | 740 |
| host3 | eth1 | 7.866 | 35.870 | 223 | 228 |
| host3 | eth2 | 7.866 | 35.870 | 631 | 638 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.435296 to 37.553 s, switch2 -0.401826 to 37.5782 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.991 | test | switch-reboot-cables-down started in lab small-mlag |
| -0.472 | state | lab state before the test, try 1: pass |
| -0.435 | switch1 log | script,info networka switch-reboot-cables-down start |
| -0.402 | switch2 log | script,info networka switch-reboot-cables-down start |
| -0.396 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.136 | state | check before the steps: pass |
| -0.136 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.136 | state | Both switches run with spanning tree off. pass |
| -0.136 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.136 | state | watching MLAG state on switch1, switch2 |
| -0.136 | state | watching host bonds on host1, host2, host3 |
| -0.136 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.136 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.135 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:02 |
| -0.135 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:02 |
| -0.135 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:03 |
| -0.135 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:03 |
| -0.134 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:04 |
| -0.134 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:d2:c2:04 |
| -0.117 | capture | started at host1:bond0 |
| -0.117 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:eth2 |
| -0.116 | capture | started at host2:bond0 |
| -0.116 | capture | started at host2:eth2 |
| -0.115 | capture | started at host3:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:via-switch1 |
| -0.064 | capture | started at host3:eth1 |
| -0.064 | capture | started at host3:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.091 | quiet window | clean |
| 4.091 | step | Baseline |
| 8.091 | step | Reboot switch1 with its cables down |
| 8.196 | reboot | dispatching the reboot to switch1 |
| 8.231 | reboot | switch1 command returned: accepted |
| 8.232 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.232 | switch2 log | bridge,warning "bridge" peer link down |
| 8.234 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.234 | switch1 log | bridge,warning "bridge" peer link down |
| 8.424 | host2-via-switch1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2 |
| 8.424 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.313 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2 |
| 8.478 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.562 | cable | switch1:eth2 set down |
| 8.564 | cable | switch1:eth3 set down |
| 8.565 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 3 ms |
| 8.568 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.570 | cable | switch1:eth4 set down |
| 8.573 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 3 ms |
| 8.576 | cable | switch1:eth1 set down |
| 8.576 | cable | switch1:eth1 down at both ends |
| 8.716 | switch2 log | interface,info ether2 link down |
| 8.864 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.865 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.866 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.865 and 8.931 s |
| 8.866 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.865 and 8.931 s |
| 8.867 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.866 and 8.931 s |
| 13.317 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.317 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.318 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.325 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 13.355 | cable | switch1:eth4 set up |
| 13.359 | cable | switch1:eth2 set up |
| 13.360 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 4 ms |
| 13.361 | cable | switch1:eth3 set up |
| 13.362 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 3 ms |
| 13.364 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 13.368 | cable | switch1:eth1 set up |
| 13.368 | cable | switch1:eth1 up at both ends |
| 13.719 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.866 | host1 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:d2:c2:02 → 00:00:00:00:00:00; between 12.866 and 13.921 s |
| 13.867 | host2 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:d2:c2:03 → 00:00:00:00:00:00; between 12.866 and 13.931 s |
| 13.867 | host3 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:d2:c2:04 → 00:00:00:00:00:00; between 12.866 and 13.912 s |
| 15.864 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.319 | switch1 log | bridge,warning "bridge" peer link down |
| 19.354 | recovery | full lab state after reboot of switch1: fail |
| 23.243 | switch1 log | interface,info host1 link up |
| 23.247 | switch1 log | interface,info host2 link up |
| 23.251 | switch1 log | interface,info host3 link up |
| 23.317 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.317 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.317 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 23.864 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.865 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.867 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:d2:c2:02; between 22.866 and 23.921 s |
| 23.867 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:d2:c2:03; between 22.867 and 23.932 s |
| 23.869 | host3 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:d2:c2:04; between 22.868 and 23.933 s |
| 25.281 | recovery | full lab state after reboot of switch1: fail |
| 25.867 | host1 eth1 | eligible no → yes; between 24.867 and 25.915 s |
| 25.868 | host2 eth1 | eligible no → yes; between 24.867 and 25.924 s |
| 25.869 | host3 eth1 | eligible no → yes; between 24.869 and 25.925 s |
| 31.159 | recovery | full lab state after reboot of switch1: pass |
| 36.159 | state | MLAG-state sampling stopped |
| 36.159 | state | host-bond sampling stopped |
| 36.160 | steps | last step ended |
| 37.009 | state | check after the steps: pass |
| 37.009 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 37.009 | state | Both switches run with spanning tree off. pass |
| 37.009 | state | Both cables of every host are eligible in its LACP bond. pass |
| 37.009 | streams | measurement ended; captures wait for final replies |
| 37.522 | stopped | captures and streams stopped |
| 37.553 | switch1 log | script,info networka switch-reboot-cables-down end |
| 37.578 | switch2 log | script,info networka switch-reboot-cables-down end |
| 37.580 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
