# PASS — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure two host streams through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.104 to 0.312695 s | pass |
| Reboot switch1 with its cables down | host2:via-switch1 → host3:bond0 | 4 s | 2 at one ping every 100 ms | 0.104001 to 0.312063 s | pass |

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

- Uptime before dispatch was 163 s. The switch reported 9 s at +11.8309 s.
- QEMU reported the switch's reset at +0.298636 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.382341 s.
- The switch started its port behind switch1:eth1 at +6.71555 s, and that cable was up at both ends by +6.77564 s.
- The switch started its port behind switch1:eth2 at +6.71616 s, and that cable was up at both ends by +6.76799 s.
- The switch started its port behind switch1:eth3 at +6.7184 s, and that cable was up at both ends by +6.76646 s.
- The switch started its port behind switch1:eth4 at +6.74826 s, and that cable was up at both ends by +6.78592 s.
- Full lab state was pass at +18.759 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host3:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host3:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host3 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 replies at host2:eth1 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 122 frames (64 from 52:54:00:24:49:01, 58 from 52:54:00:ed:a6:01), most in 10 s: 66, from 22.9782 s (Reboot switch1 with its cables down), most in 1 s: 30 · pass.
- switch2:eth1 · 122 frames (64 from 52:54:00:24:49:01, 58 from 52:54:00:ed:a6:01), most in 10 s: 66, from 22.9782 s (Reboot switch1 with its cables down), most in 1 s: 30 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 27 samples, 2 unreachable, longest interval 5.00548 s.
- switch2 · 33 samples, 0 unreachable, longest interval 1.00019 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.862 s; first unreachable sample: switch1 at 8.862 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 8.526 s, host2-via-switch1-to-host3 at 8.526 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.139 | 3.861 | 149 | 108 |
| switch1 | ether2 | -0.139 | 3.861 | 27 | 26 |
| switch1 | ether3 | -0.139 | 3.861 | 75 | 74 |
| switch1 | ether4 | -0.139 | 3.861 | 74 | 75 |
| switch1 | ether5 | -0.139 | 3.861 | 138 | 137 |
| switch1 | host1 | -0.139 | 3.861 | 75 | 74 |
| switch1 | host2 | -0.139 | 3.861 | 74 | 75 |
| switch1 | host3 | -0.139 | 3.861 | 138 | 137 |
| switch1 | mgmt | -0.139 | 3.861 | 147 | 106 |
| switch2 | ether1 | -0.139 | 3.862 | 127 | 95 |
| switch2 | ether2 | -0.139 | 3.862 | 18 | 19 |
| switch2 | ether3 | -0.139 | 3.862 | 36 | 36 |
| switch2 | ether4 | -0.139 | 3.862 | 63 | 63 |
| switch2 | ether5 | -0.139 | 3.862 | 35 | 35 |
| switch2 | host1 | -0.139 | 3.862 | 36 | 36 |
| switch2 | host2 | -0.139 | 3.862 | 63 | 63 |
| switch2 | host3 | -0.139 | 3.862 | 35 | 35 |
| switch2 | mgmt | -0.139 | 3.862 | 126 | 94 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.861 | 7.862 | 30 | 20 |
| switch1 | ether2 | 3.861 | 7.862 | 7 | 7 |
| switch1 | ether3 | 3.861 | 7.862 | 32 | 33 |
| switch1 | ether4 | 3.861 | 7.862 | 34 | 34 |
| switch1 | ether5 | 3.861 | 7.862 | 64 | 64 |
| switch1 | host1 | 3.861 | 7.862 | 32 | 33 |
| switch1 | host2 | 3.861 | 7.862 | 34 | 34 |
| switch1 | host3 | 3.861 | 7.862 | 64 | 64 |
| switch1 | mgmt | 3.861 | 7.862 | 30 | 20 |
| switch2 | ether1 | 3.862 | 7.862 | 35 | 27 |
| switch2 | ether2 | 3.862 | 7.862 | 9 | 9 |
| switch2 | ether3 | 3.862 | 7.862 | 42 | 42 |
| switch2 | ether4 | 3.862 | 7.862 | 84 | 84 |
| switch2 | ether5 | 3.862 | 7.862 | 45 | 45 |
| switch2 | host1 | 3.862 | 7.862 | 42 | 42 |
| switch2 | host2 | 3.862 | 7.862 | 84 | 84 |
| switch2 | host3 | 3.862 | 7.862 | 45 | 45 |
| switch2 | mgmt | 3.862 | 7.862 | 35 | 27 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.862 | 31.114 | 280 | 200 |
| switch1 | ether2 | 7.862 | 31.114 | 42 | 29 |
| switch1 | ether3 | 7.862 | 31.114 | 52 | 54 |
| switch1 | ether4 | 7.862 | 31.114 | 53 | 54 |
| switch1 | ether5 | 7.862 | 31.114 | 95 | 95 |
| switch1 | bridge | 7.862 | 31.114 | 8 | 2 |
| switch1 | host1 | 7.862 | 31.114 | 52 | 54 |
| switch1 | host2 | 7.862 | 31.114 | 53 | 54 |
| switch1 | host3 | 7.862 | 31.114 | 95 | 95 |
| switch1 | lo | 7.862 | 31.114 | 1 | 1 |
| switch1 | mgmt | 7.862 | 31.114 | 253 | 177 |
| switch2 | ether1 | 7.862 | 31.864 | 255 | 193 |
| switch2 | ether2 | 7.862 | 31.864 | 40 | 56 |
| switch2 | ether3 | 7.862 | 31.864 | 429 | 426 |
| switch2 | ether4 | 7.862 | 31.864 | 659 | 653 |
| switch2 | ether5 | 7.862 | 31.864 | 593 | 589 |
| switch2 | bridge | 7.862 | 31.864 | 4 | 12 |
| switch2 | host1 | 7.862 | 31.864 | 429 | 426 |
| switch2 | host2 | 7.862 | 31.864 | 659 | 653 |
| switch2 | host3 | 7.862 | 31.864 | 593 | 589 |
| switch2 | lo | 7.862 | 31.864 | 1 | 1 |
| switch2 | mgmt | 7.862 | 31.864 | 257 | 193 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 33 samples, 0 unreachable, longest interval 1.00087 s.
- host2 · 33 samples, 0 unreachable, longest interval 1.00043 s.
- host3 · 33 samples, 0 unreachable, longest interval 1.00196 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.138 | 3.863 | 42 | 43 |
| host1 | eth2 | -0.138 | 3.863 | 42 | 42 |
| host2 | eth1 | -0.138 | 3.863 | 42 | 42 |
| host2 | eth2 | -0.138 | 3.863 | 79 | 80 |
| host3 | eth1 | -0.137 | 3.865 | 79 | 81 |
| host3 | eth2 | -0.137 | 3.865 | 41 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.863 | 7.863 | 44 | 43 |
| host1 | eth2 | 3.863 | 7.863 | 42 | 42 |
| host2 | eth1 | 3.863 | 7.864 | 45 | 45 |
| host2 | eth2 | 3.863 | 7.864 | 84 | 84 |
| host3 | eth1 | 3.865 | 7.866 | 85 | 85 |
| host3 | eth2 | 3.865 | 7.866 | 45 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.863 | 31.866 | 78 | 80 |
| host1 | eth2 | 7.863 | 31.866 | 426 | 429 |
| host2 | eth1 | 7.864 | 31.866 | 78 | 80 |
| host2 | eth2 | 7.864 | 31.866 | 653 | 659 |
| host3 | eth1 | 7.866 | 31.868 | 139 | 143 |
| host3 | eth2 | 7.866 | 31.868 | 590 | 595 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.447458 to 33.4126 s, switch2 -0.407956 to 33.4503 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.044 | test | switch-reboot-cables-down started in lab small-mlag |
| -0.469 | state | lab state before the test, try 1: pass |
| -0.447 | switch1 log | script,info networka switch-reboot-cables-down start |
| -0.408 | switch2 log | script,info networka switch-reboot-cables-down start |
| -0.402 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | Both switches show MLAG connected. pass |
| -0.140 | state | Both switches run with spanning tree off. pass |
| -0.140 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch1, switch2 |
| -0.139 | state | watching host bonds on host1, host2, host3 |
| -0.139 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.138 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:02 |
| -0.138 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:02 |
| -0.138 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:03 |
| -0.138 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:03 |
| -0.137 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:04 |
| -0.137 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:24:49:04 |
| -0.116 | capture | started at host1:bond0 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host2:bond0 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at host2:via-switch1 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host3:eth1 |
| -0.064 | capture | started at host3:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.134 | quiet window | clean |
| 4.134 | step | Baseline |
| 8.134 | step | Reboot switch1 with its cables down |
| 8.256 | reboot | dispatching the reboot to switch1 |
| 8.291 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.291 | switch2 log | bridge,warning "bridge" peer link down |
| 8.292 | reboot | switch1 command returned: accepted |
| 8.293 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.293 | switch1 log | bridge,warning "bridge" peer link down |
| 8.422 | host2-via-switch1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2 |
| 8.422 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2 |
| 8.555 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.624 | cable | switch1:eth4 set down |
| 8.630 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 6 ms |
| 8.630 | cable | switch1:eth2 set down |
| 8.632 | cable | switch1:eth3 set down |
| 8.634 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 4 ms |
| 8.637 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.638 | cable | switch1:eth1 set down |
| 8.639 | cable | switch1:eth1 down at both ends |
| 8.859 | switch2 log | interface,info ether2 link down |
| 8.862 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.862 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.863 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.863 and 8.929 s |
| 8.864 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.863 and 8.929 s |
| 8.866 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.866 and 8.931 s |
| 14.867 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.972 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.972 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.975 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.004 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 15.019 | cable | switch1:eth3 set up |
| 15.020 | cable | switch1:eth2 set up |
| 15.023 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 15.024 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 4 ms |
| 15.032 | cable | switch1:eth1 set up |
| 15.032 | cable | switch1:eth1 up at both ends |
| 15.040 | cable | switch1:eth4 set up |
| 15.042 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 2 ms |
| 15.853 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.864 | host1 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:24:49:02 → 00:00:00:00:00:00; between 14.864 and 15.919 s |
| 15.865 | host2 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:24:49:03 → 00:00:00:00:00:00; between 14.864 and 15.929 s |
| 15.867 | host3 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:24:49:04 → 00:00:00:00:00:00; between 14.866 and 15.916 s |
| 20.970 | switch1 log | bridge,warning "bridge" peer link down |
| 21.053 | recovery | full lab state after reboot of switch1: fail |
| 23.306 | switch1 log | interface,info host1 link up |
| 23.313 | switch1 log | interface,info host2 link up |
| 23.319 | switch1 log | interface,info host3 link up |
| 23.864 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.865 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:24:49:02; between 22.864 and 23.914 s |
| 23.866 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:24:49:03; between 22.865 and 23.930 s |
| 23.867 | host3 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:24:49:04; between 22.867 and 23.932 s |
| 23.980 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.980 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.980 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 24.113 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.866 | host2 eth1 | eligible no → yes; between 24.865 and 25.920 s |
| 25.868 | host3 eth1 | eligible no → yes; between 24.867 and 25.914 s |
| 26.865 | host1 eth1 | eligible no → yes; between 25.865 and 26.920 s |
| 27.015 | recovery | full lab state after reboot of switch1: pass |
| 32.016 | state | MLAG-state sampling stopped |
| 32.016 | state | host-bond sampling stopped |
| 32.017 | steps | last step ended |
| 32.868 | state | check after the steps: pass |
| 32.868 | state | Both switches show MLAG connected. pass |
| 32.868 | state | Both switches run with spanning tree off. pass |
| 32.868 | state | Both cables of every host are eligible in its LACP bond. pass |
| 32.868 | streams | measurement ended; captures wait for final replies |
| 33.380 | stopped | captures and streams stopped |
| 33.413 | switch1 log | script,info networka switch-reboot-cables-down end |
| 33.450 | switch2 log | script,info networka switch-reboot-cables-down end |
| 33.456 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
