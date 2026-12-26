# PASS — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.106012 to 0.311979 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 161 s. The switch reported 8 s at +11.7381 s.
- QEMU reported the switch's reset at +0.302306 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.381613 s.
- The switch started its port behind switch1:eth1 at +6.63322 s, and that cable was up at both ends by +6.68593 s.
- The switch started its port behind switch1:eth2 at +6.63594 s, and that cable was up at both ends by +6.68186 s.
- The switch started its port behind switch1:eth3 at +6.65002 s, and that cable was up at both ends by +6.69511 s.
- The switch started its port behind switch1:eth4 at +6.65995 s, and that cable was up at both ends by +6.70799 s.
- Full lab state was pass at +18.5645 s, against a 60 s limit.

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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 117 frames (61 from 52:54:00:44:29:01, 56 from 52:54:00:9d:dd:01), most in 10 s: 65, from 22.7325 s (Reboot switch1 with its cables down), most in 1 s: 29 · pass.
- switch2:eth1 · 117 frames (61 from 52:54:00:44:29:01, 56 from 52:54:00:9d:dd:01), most in 10 s: 65, from 22.7325 s (Reboot switch1 with its cables down), most in 1 s: 29 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 28 samples, 2 unreachable, longest interval 5.00484 s.
- switch2 · 32 samples, 0 unreachable, longest interval 1.00014 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.872 s; first unreachable sample: switch1 at 8.871 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 8.424 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.130 | 3.871 | 156 | 117 |
| switch1 | ether2 | -0.130 | 3.871 | 23 | 23 |
| switch1 | ether3 | -0.130 | 3.871 | 54 | 55 |
| switch1 | ether4 | -0.130 | 3.871 | 8 | 9 |
| switch1 | ether5 | -0.130 | 3.871 | 54 | 55 |
| switch1 | host1 | -0.130 | 3.871 | 54 | 55 |
| switch1 | host2 | -0.130 | 3.871 | 8 | 9 |
| switch1 | host3 | -0.130 | 3.871 | 54 | 55 |
| switch1 | mgmt | -0.130 | 3.871 | 157 | 116 |
| switch2 | ether1 | -0.129 | 3.871 | 119 | 86 |
| switch2 | ether2 | -0.129 | 3.871 | 16 | 16 |
| switch2 | ether3 | -0.129 | 3.871 | 44 | 45 |
| switch2 | ether4 | -0.129 | 3.871 | 82 | 83 |
| switch2 | ether5 | -0.129 | 3.871 | 44 | 45 |
| switch2 | host1 | -0.129 | 3.871 | 44 | 45 |
| switch2 | host2 | -0.129 | 3.871 | 82 | 83 |
| switch2 | host3 | -0.129 | 3.871 | 44 | 45 |
| switch2 | mgmt | -0.129 | 3.871 | 118 | 85 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.871 | 7.871 | 40 | 28 |
| switch1 | ether2 | 3.871 | 7.871 | 10 | 10 |
| switch1 | ether3 | 3.871 | 7.871 | 42 | 42 |
| switch1 | ether4 | 3.871 | 7.871 | 4 | 4 |
| switch1 | ether5 | 3.871 | 7.871 | 42 | 42 |
| switch1 | host1 | 3.871 | 7.871 | 42 | 42 |
| switch1 | host2 | 3.871 | 7.871 | 4 | 4 |
| switch1 | host3 | 3.871 | 7.871 | 42 | 42 |
| switch1 | mgmt | 3.871 | 7.871 | 38 | 28 |
| switch2 | ether1 | 3.871 | 7.871 | 39 | 27 |
| switch2 | ether2 | 3.871 | 7.871 | 10 | 10 |
| switch2 | ether3 | 3.871 | 7.871 | 42 | 42 |
| switch2 | ether4 | 3.871 | 7.871 | 81 | 81 |
| switch2 | ether5 | 3.871 | 7.871 | 43 | 43 |
| switch2 | host1 | 3.871 | 7.871 | 42 | 42 |
| switch2 | host2 | 3.871 | 7.871 | 81 | 81 |
| switch2 | host3 | 3.871 | 7.871 | 43 | 43 |
| switch2 | mgmt | 3.871 | 7.871 | 39 | 27 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.871 | 31.129 | 283 | 203 |
| switch1 | ether2 | 7.871 | 31.129 | 46 | 32 |
| switch1 | ether3 | 7.871 | 31.129 | 64 | 65 |
| switch1 | ether4 | 7.871 | 31.129 | 9 | 14 |
| switch1 | ether5 | 7.871 | 31.129 | 63 | 66 |
| switch1 | bridge | 7.871 | 31.129 | 9 | 2 |
| switch1 | host1 | 7.871 | 31.129 | 64 | 65 |
| switch1 | host2 | 7.871 | 31.129 | 9 | 14 |
| switch1 | host3 | 7.871 | 31.129 | 63 | 66 |
| switch1 | lo | 7.871 | 31.129 | 1 | 1 |
| switch1 | mgmt | 7.871 | 31.129 | 256 | 183 |
| switch2 | ether1 | 7.871 | 30.874 | 239 | 181 |
| switch2 | ether2 | 7.871 | 30.874 | 37 | 54 |
| switch2 | ether3 | 7.871 | 30.874 | 415 | 409 |
| switch2 | ether4 | 7.871 | 30.874 | 470 | 466 |
| switch2 | ether5 | 7.871 | 30.874 | 414 | 408 |
| switch2 | bridge | 7.871 | 30.874 | 4 | 14 |
| switch2 | host1 | 7.871 | 30.874 | 415 | 409 |
| switch2 | host2 | 7.871 | 30.874 | 470 | 466 |
| switch2 | host3 | 7.871 | 30.874 | 414 | 408 |
| switch2 | lo | 7.871 | 30.874 | 1 | 1 |
| switch2 | mgmt | 7.871 | 30.874 | 241 | 181 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 32 samples, 0 unreachable, longest interval 1.00035 s.
- host2 · 32 samples, 0 unreachable, longest interval 1.00039 s.
- host3 · 32 samples, 0 unreachable, longest interval 1.0003 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.129 | 3.872 | 42 | 41 |
| host1 | eth2 | -0.129 | 3.872 | 42 | 41 |
| host2 | eth1 | -0.128 | 3.872 | 4 | 3 |
| host2 | eth2 | -0.128 | 3.872 | 80 | 79 |
| host3 | eth1 | -0.128 | 3.873 | 42 | 41 |
| host3 | eth2 | -0.128 | 3.873 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.872 | 7.872 | 43 | 43 |
| host1 | eth2 | 3.872 | 7.872 | 43 | 43 |
| host2 | eth1 | 3.872 | 7.873 | 4 | 4 |
| host2 | eth2 | 3.872 | 7.873 | 83 | 83 |
| host3 | eth1 | 3.873 | 7.873 | 43 | 43 |
| host3 | eth2 | 3.873 | 7.873 | 44 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.872 | 30.875 | 71 | 74 |
| host1 | eth2 | 7.872 | 30.875 | 409 | 415 |
| host2 | eth1 | 7.873 | 30.875 | 14 | 15 |
| host2 | eth2 | 7.873 | 30.875 | 466 | 470 |
| host3 | eth1 | 7.873 | 30.875 | 70 | 73 |
| host3 | eth2 | 7.873 | 30.875 | 408 | 414 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.418467 to 33.0497 s, switch2 -0.384883 to 33.0921 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.005 | test | switch-reboot-cables-down started in lab small-mlag |
| -0.448 | state | lab state before the test, try 1: pass |
| -0.418 | switch1 log | script,info networka switch-reboot-cables-down start |
| -0.385 | switch2 log | script,info networka switch-reboot-cables-down start |
| -0.382 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | Both switches show MLAG connected. pass |
| -0.130 | state | Both switches run with spanning tree off. pass |
| -0.130 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch1, switch2 |
| -0.130 | state | watching host bonds on host1, host2, host3 |
| -0.130 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.129 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:02 |
| -0.129 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:02 |
| -0.128 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:03 |
| -0.128 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:03 |
| -0.128 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:04 |
| -0.128 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:44:29:04 |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:eth1 |
| -0.111 | capture | started at host2:bond0 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host3:eth1 |
| -0.061 | capture | started at host3:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.974 | quiet window | clean |
| 3.974 | step | Baseline |
| 7.974 | step | Reboot switch1 with its cables down |
| 8.082 | reboot | dispatching the reboot to switch1 |
| 8.124 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.124 | switch2 log | bridge,warning "bridge" peer link down |
| 8.126 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.126 | switch1 log | bridge,warning "bridge" peer link down |
| 8.127 | reboot | switch1 command returned: accepted |
| 8.318 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.106 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2 |
| 8.384 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.453 | cable | switch1:eth3 set down |
| 8.455 | cable | switch1:eth4 set down |
| 8.458 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.459 | cable | switch1:eth2 set down |
| 8.460 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 5 ms |
| 8.463 | cable | switch1:eth1 set down |
| 8.463 | cable | switch1:eth1 down at both ends |
| 8.463 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 4 ms |
| 8.734 | switch2 log | interface,info ether2 link down |
| 8.871 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.872 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.873 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.872 and 8.920 s |
| 8.873 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.872 and 8.928 s |
| 8.873 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.873 and 8.938 s |
| 14.715 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.718 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.732 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.742 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 14.760 | cable | switch1:eth2 set up |
| 14.764 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 3 ms |
| 14.767 | cable | switch1:eth1 set up |
| 14.768 | cable | switch1:eth1 up at both ends |
| 14.774 | cable | switch1:eth3 set up |
| 14.777 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 14.785 | cable | switch1:eth4 set up |
| 14.790 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 4 ms |
| 14.873 | host1 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:44:29:02 → 00:00:00:00:00:00; between 13.873 and 14.938 s |
| 14.874 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:44:29:03 → 00:00:00:00:00:00; between 13.873 and 14.928 s |
| 14.874 | host3 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:44:29:04 → 00:00:00:00:00:00; between 13.874 and 14.923 s |
| 14.876 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.748 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 20.723 | switch1 log | bridge,warning "bridge" peer link down |
| 20.724 | recovery | full lab state after reboot of switch1: fail |
| 23.128 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.134 | switch1 log | interface,info host1 link up |
| 23.142 | switch1 log | interface,info host2 link up |
| 23.147 | switch1 log | interface,info host3 link up |
| 23.719 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.719 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.719 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 23.873 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.874 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:44:29:02; between 22.873 and 23.929 s |
| 23.874 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:44:29:03; between 22.874 and 23.929 s |
| 23.875 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:44:29:04; between 22.874 and 23.940 s |
| 25.874 | host1 eth1 | eligible no → yes; between 24.874 and 25.939 s |
| 25.875 | host2 eth1 | eligible no → yes; between 24.874 and 25.939 s |
| 25.875 | host3 eth1 | eligible no → yes; between 24.874 and 25.929 s |
| 26.646 | recovery | full lab state after reboot of switch1: pass |
| 31.647 | state | MLAG-state sampling stopped |
| 31.647 | state | host-bond sampling stopped |
| 31.648 | steps | last step ended |
| 32.500 | state | check after the steps: pass |
| 32.500 | state | Both switches show MLAG connected. pass |
| 32.500 | state | Both switches run with spanning tree off. pass |
| 32.500 | state | Both cables of every host are eligible in its LACP bond. pass |
| 32.500 | streams | measurement ended; captures wait for final replies |
| 33.016 | stopped | captures and streams stopped |
| 33.050 | switch1 log | script,info networka switch-reboot-cables-down end |
| 33.092 | switch2 log | script,info networka switch-reboot-cables-down end |
| 33.103 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
