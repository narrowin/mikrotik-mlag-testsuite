# FAIL — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 46 at one ping every 100 ms | 4.47203 to 6.7694 s | fail |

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

- Uptime before dispatch was 162 s. The switch reported 8 s at +10.36 s.
- QEMU reported the switch's reset at +0.286429 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.406118 s.
- The switch started its port behind switch1:eth1 at +5.25945 s, and that cable was up at both ends by +5.31574 s.
- The switch started its port behind switch1:eth2 at +5.25987 s, and that cable was up at both ends by +5.31389 s.
- The switch started its port behind switch1:eth3 at +5.26138 s, and that cable was up at both ends by +5.31524 s.
- The switch started its port behind switch1:eth4 at +5.26363 s, and that cable was up at both ends by +5.31548 s.
- Full lab state was pass at +17.2756 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 27 samples, 2 unreachable, longest interval 5.00522 s.
- switch2 · 31 samples, 0 unreachable, longest interval 1.00027 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 peer port not running at 9.874 s; first unreachable sample: switch1 at 8.873 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 20.476 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.128 | 3.873 | 157 | 112 |
| switch1 | ether2 | -0.128 | 3.873 | 24 | 24 |
| switch1 | ether3 | -0.128 | 3.873 | 60 | 60 |
| switch1 | ether4 | -0.128 | 3.873 | 9 | 10 |
| switch1 | ether5 | -0.128 | 3.873 | 60 | 61 |
| switch1 | host1 | -0.128 | 3.873 | 60 | 60 |
| switch1 | host2 | -0.128 | 3.873 | 9 | 10 |
| switch1 | host3 | -0.128 | 3.873 | 60 | 61 |
| switch1 | mgmt | -0.128 | 3.873 | 156 | 111 |
| switch2 | ether1 | -0.127 | 3.873 | 150 | 101 |
| switch2 | ether2 | -0.127 | 3.873 | 20 | 20 |
| switch2 | ether3 | -0.127 | 3.873 | 48 | 48 |
| switch2 | ether4 | -0.127 | 3.873 | 88 | 89 |
| switch2 | ether5 | -0.127 | 3.873 | 48 | 49 |
| switch2 | host1 | -0.127 | 3.873 | 48 | 48 |
| switch2 | host2 | -0.127 | 3.873 | 88 | 89 |
| switch2 | host3 | -0.127 | 3.873 | 48 | 49 |
| switch2 | mgmt | -0.127 | 3.873 | 149 | 100 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.873 | 7.873 | 36 | 27 |
| switch1 | ether2 | 3.873 | 7.873 | 8 | 8 |
| switch1 | ether3 | 3.873 | 7.873 | 42 | 43 |
| switch1 | ether4 | 3.873 | 7.873 | 4 | 3 |
| switch1 | ether5 | 3.873 | 7.873 | 43 | 42 |
| switch1 | host1 | 3.873 | 7.873 | 42 | 43 |
| switch1 | host2 | 3.873 | 7.873 | 4 | 3 |
| switch1 | host3 | 3.873 | 7.873 | 43 | 42 |
| switch1 | mgmt | 3.873 | 7.873 | 36 | 27 |
| switch2 | ether1 | 3.873 | 7.874 | 33 | 21 |
| switch2 | ether2 | 3.873 | 7.874 | 8 | 8 |
| switch2 | ether3 | 3.873 | 7.874 | 41 | 42 |
| switch2 | ether4 | 3.873 | 7.874 | 81 | 80 |
| switch2 | ether5 | 3.873 | 7.874 | 43 | 42 |
| switch2 | host1 | 3.873 | 7.874 | 41 | 42 |
| switch2 | host2 | 3.873 | 7.874 | 81 | 80 |
| switch2 | host3 | 3.873 | 7.874 | 43 | 42 |
| switch2 | mgmt | 3.873 | 7.874 | 33 | 21 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.873 | 29.880 | 269 | 196 |
| switch1 | ether2 | 7.873 | 29.880 | 62 | 57 |
| switch1 | ether3 | 7.873 | 29.880 | 90 | 138 |
| switch1 | ether4 | 7.873 | 29.880 | 20 | 18 |
| switch1 | ether5 | 7.873 | 29.880 | 90 | 91 |
| switch1 | bridge | 7.873 | 29.880 | 9 | 5 |
| switch1 | host1 | 7.873 | 29.880 | 90 | 138 |
| switch1 | host2 | 7.873 | 29.880 | 20 | 18 |
| switch1 | host3 | 7.873 | 29.880 | 90 | 91 |
| switch1 | mgmt | 7.873 | 29.880 | 242 | 179 |
| switch2 | ether1 | 7.874 | 29.876 | 231 | 172 |
| switch2 | ether2 | 7.874 | 29.876 | 61 | 64 |
| switch2 | ether3 | 7.874 | 29.876 | 309 | 305 |
| switch2 | ether4 | 7.874 | 29.876 | 450 | 448 |
| switch2 | ether5 | 7.874 | 29.876 | 311 | 307 |
| switch2 | bridge | 7.874 | 29.876 | 4 | 11 |
| switch2 | host1 | 7.874 | 29.876 | 309 | 305 |
| switch2 | host2 | 7.874 | 29.876 | 450 | 448 |
| switch2 | host3 | 7.874 | 29.876 | 311 | 307 |
| switch2 | mgmt | 7.874 | 29.876 | 232 | 172 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 31 samples, 0 unreachable, longest interval 1.00026 s.
- host2 · 31 samples, 0 unreachable, longest interval 1.001 s.
- host3 · 31 samples, 0 unreachable, longest interval 1.00023 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.127 | 3.873 | 42 | 42 |
| host1 | eth2 | -0.127 | 3.873 | 41 | 42 |
| host2 | eth1 | -0.127 | 3.874 | 4 | 4 |
| host2 | eth2 | -0.127 | 3.874 | 80 | 79 |
| host3 | eth1 | -0.126 | 3.874 | 42 | 42 |
| host3 | eth2 | -0.126 | 3.874 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.873 | 7.873 | 44 | 43 |
| host1 | eth2 | 3.873 | 7.873 | 43 | 42 |
| host2 | eth1 | 3.874 | 7.875 | 4 | 4 |
| host2 | eth2 | 3.874 | 7.875 | 83 | 83 |
| host3 | eth1 | 3.874 | 7.874 | 44 | 44 |
| host3 | eth2 | 3.874 | 7.874 | 44 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.873 | 29.876 | 148 | 101 |
| host1 | eth2 | 7.873 | 29.876 | 305 | 308 |
| host2 | eth1 | 7.875 | 29.877 | 18 | 23 |
| host2 | eth2 | 7.875 | 29.877 | 445 | 448 |
| host3 | eth1 | 7.874 | 29.876 | 98 | 100 |
| host3 | eth2 | 7.874 | 29.876 | 305 | 310 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.643 | test | switch-reboot-cables-down started in lab small-mlag |
| -1.104 | state | lab state before the test, try 1: pass |
| -1.081 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.042 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.036 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | Both switches show MLAG connected. pass |
| -0.128 | state | Both switches run with spanning tree off. pass |
| -0.128 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.128 | state | watching MLAG state on switch1, switch2 |
| -0.128 | state | watching host bonds on host1, host2, host3 |
| -0.128 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.127 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:02 |
| -0.127 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:02 |
| -0.127 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.127 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:03 |
| -0.127 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:03 |
| -0.126 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:04 |
| -0.126 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:5f:04 |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host1:eth1 |
| -0.112 | capture | started at host1:eth2 |
| -0.112 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host3:eth1 |
| -0.061 | capture | started at host3:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.994 | quiet window | clean |
| 3.995 | step | Baseline |
| 7.995 | step | Reboot switch1 with its cables down |
| 8.110 | reboot | dispatching the reboot to switch1 |
| 8.144 | reboot | switch1 command returned: accepted |
| 8.308 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination; lost requests seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 0 of 2 |
| 8.396 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.504 | cable | switch1:eth2 set down |
| 8.505 | cable | switch1:eth3 set down |
| 8.507 | cable | switch1:eth4 set down |
| 8.508 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 3 ms |
| 8.510 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 3 ms |
| 8.511 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.516 | cable | switch1:eth1 set down |
| 8.516 | cable | switch1:eth1 down at both ends |
| 8.873 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.874 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.873 and 8.939 s |
| 8.874 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.874 and 8.929 s |
| 8.875 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.874 and 8.929 s |
| 9.328 | switch2 log | interface,info ether2 link down |
| 9.331 | switch2 log | bridge,warning "bridge" peer link down |
| 9.874 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 13.369 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.369 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.371 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.373 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 13.419 | cable | switch1:eth2 set up |
| 13.420 | cable | switch1:eth4 set up |
| 13.420 | cable | switch1:eth3 set up |
| 13.423 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 4 ms |
| 13.425 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 13.425 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 5 ms |
| 13.425 | cable | switch1:eth1 set up |
| 13.425 | cable | switch1:eth1 up at both ends |
| 13.874 | host1 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:3c:5f:02 → 00:00:00:00:00:00; between 12.874 and 13.929 s |
| 13.875 | host3 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:3c:5f:04 → 52:54:00:42:c0:04; between 12.874 and 13.929 s |
| 13.875 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:3c:5f:03 → 00:00:00:00:00:00; between 12.875 and 13.920 s |
| 14.359 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.874 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:3c:5f:02; between 13.874 and 14.939 s |
| 14.874 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 14.875 | host3 eth1 | aggregator 2 → 1, partner system 52:54:00:42:c0:04 → 52:54:00:3c:5f:04; between 13.874 and 14.922 s |
| 14.875 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:3c:5f:03; between 13.875 and 14.940 s |
| 14.878 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 16.004 | host1-to-host3 | 44 pings lost at one ping every 100 ms, traffic stopped for 4.472 to 6.769 s, request absent at destination; lost requests seen at host1:eth1 44 of 44, host1:eth2 0 of 44, host2:eth2 0 of 44, host3:eth1 0 of 44, host3:eth2 0 of 44 |
| 19.423 | recovery | full lab state after reboot of switch1: fail |
| 22.875 | host1 eth1 | eligible no → yes; between 21.875 and 22.921 s |
| 22.876 | host3 eth1 | eligible no → yes; between 21.875 and 22.930 s |
| 22.876 | host2 eth1 | eligible no → yes; between 21.876 and 22.922 s |
| 25.385 | recovery | full lab state after reboot of switch1: pass |
| 30.386 | state | MLAG-state sampling stopped |
| 30.386 | state | host-bond sampling stopped |
| 30.386 | steps | last step ended |
| 31.874 | state | check after the steps: pass |
| 31.874 | state | Both switches show MLAG connected. pass |
| 31.874 | state | Both switches run with spanning tree off. pass |
| 31.874 | state | Both cables of every host are eligible in its LACP bond. pass |
| 31.874 | streams | measurement ended; captures wait for final replies |
| 32.388 | stopped | captures and streams stopped |
| 32.417 | switch1 log | script,info networka switch-reboot-cables-down end |
| 32.463 | switch2 log | script,info networka switch-reboot-cables-down end |
| 32.464 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
