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
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 3 at one ping every 100 ms | 0.208014 to 0.416012 s | pass |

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

- Uptime before dispatch was 163 s. The switch reported 9 s at +11.5661 s.
- QEMU reported the switch's reset at +0.322677 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.445789 s.
- The switch started its port behind switch1:eth1 at +6.4849 s, and that cable was up at both ends by +6.52925 s.
- The switch started its port behind switch1:eth2 at +6.48787 s, and that cable was up at both ends by +6.52756 s.
- The switch started its port behind switch1:eth3 at +6.48951 s, and that cable was up at both ends by +6.53724 s.
- The switch started its port behind switch1:eth4 at +6.49404 s, and that cable was up at both ends by +6.53712 s.
- Full lab state was pass at +18.4714 s, against a 60 s limit.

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

- switch1 · 28 samples, 2 unreachable, longest interval 5.005 s.
- switch2 · 32 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.872 s; first unreachable sample: switch1 at 8.871 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 8.532 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.130 | 3.871 | 160 | 115 |
| switch1 | ether2 | -0.130 | 3.871 | 23 | 23 |
| switch1 | ether3 | -0.130 | 3.871 | 67 | 67 |
| switch1 | ether4 | -0.130 | 3.871 | 9 | 10 |
| switch1 | ether5 | -0.130 | 3.871 | 66 | 67 |
| switch1 | host1 | -0.130 | 3.871 | 67 | 67 |
| switch1 | host2 | -0.130 | 3.871 | 9 | 10 |
| switch1 | host3 | -0.130 | 3.871 | 66 | 67 |
| switch1 | mgmt | -0.130 | 3.871 | 158 | 113 |
| switch2 | ether1 | -0.129 | 3.871 | 141 | 99 |
| switch2 | ether2 | -0.129 | 3.871 | 19 | 19 |
| switch2 | ether3 | -0.129 | 3.871 | 46 | 46 |
| switch2 | ether4 | -0.129 | 3.871 | 83 | 84 |
| switch2 | ether5 | -0.129 | 3.871 | 45 | 46 |
| switch2 | host1 | -0.129 | 3.871 | 46 | 46 |
| switch2 | host2 | -0.129 | 3.871 | 83 | 84 |
| switch2 | host3 | -0.129 | 3.871 | 45 | 46 |
| switch2 | mgmt | -0.129 | 3.871 | 140 | 98 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.871 | 7.871 | 38 | 28 |
| switch1 | ether2 | 3.871 | 7.871 | 10 | 8 |
| switch1 | ether3 | 3.871 | 7.871 | 42 | 43 |
| switch1 | ether4 | 3.871 | 7.871 | 6 | 4 |
| switch1 | ether5 | 3.871 | 7.871 | 43 | 43 |
| switch1 | host1 | 3.871 | 7.871 | 42 | 43 |
| switch1 | host2 | 3.871 | 7.871 | 6 | 4 |
| switch1 | host3 | 3.871 | 7.871 | 43 | 43 |
| switch1 | mgmt | 3.871 | 7.871 | 38 | 28 |
| switch2 | ether1 | 3.871 | 7.871 | 38 | 27 |
| switch2 | ether2 | 3.871 | 7.871 | 8 | 10 |
| switch2 | ether3 | 3.871 | 7.871 | 41 | 41 |
| switch2 | ether4 | 3.871 | 7.871 | 80 | 80 |
| switch2 | ether5 | 3.871 | 7.871 | 42 | 42 |
| switch2 | host1 | 3.871 | 7.871 | 41 | 41 |
| switch2 | host2 | 3.871 | 7.871 | 80 | 80 |
| switch2 | host3 | 3.871 | 7.871 | 42 | 42 |
| switch2 | mgmt | 3.871 | 7.871 | 38 | 27 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.871 | 30.878 | 282 | 196 |
| switch1 | ether2 | 7.871 | 30.878 | 42 | 31 |
| switch1 | ether3 | 7.871 | 30.878 | 60 | 60 |
| switch1 | ether4 | 7.871 | 30.878 | 13 | 13 |
| switch1 | ether5 | 7.871 | 30.878 | 60 | 60 |
| switch1 | bridge | 7.871 | 30.878 | 9 | 2 |
| switch1 | host1 | 7.871 | 30.878 | 60 | 60 |
| switch1 | host2 | 7.871 | 30.878 | 13 | 13 |
| switch1 | host3 | 7.871 | 30.878 | 60 | 60 |
| switch1 | lo | 7.871 | 30.878 | 1 | 1 |
| switch1 | mgmt | 7.871 | 30.878 | 253 | 176 |
| switch2 | ether1 | 7.871 | 30.874 | 237 | 178 |
| switch2 | ether2 | 7.871 | 30.874 | 35 | 50 |
| switch2 | ether3 | 7.871 | 30.874 | 413 | 409 |
| switch2 | ether4 | 7.871 | 30.874 | 471 | 466 |
| switch2 | ether5 | 7.871 | 30.874 | 416 | 409 |
| switch2 | bridge | 7.871 | 30.874 | 4 | 12 |
| switch2 | host1 | 7.871 | 30.874 | 413 | 409 |
| switch2 | host2 | 7.871 | 30.874 | 471 | 466 |
| switch2 | host3 | 7.871 | 30.874 | 416 | 409 |
| switch2 | lo | 7.871 | 30.874 | 1 | 1 |
| switch2 | mgmt | 7.871 | 30.874 | 239 | 177 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 32 samples, 0 unreachable, longest interval 1.00056 s.
- host2 · 32 samples, 0 unreachable, longest interval 1.00029 s.
- host3 · 32 samples, 0 unreachable, longest interval 1.00064 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.129 | 3.872 | 41 | 42 |
| host1 | eth2 | -0.129 | 3.872 | 42 | 42 |
| host2 | eth1 | -0.128 | 3.872 | 4 | 3 |
| host2 | eth2 | -0.128 | 3.872 | 80 | 80 |
| host3 | eth1 | -0.128 | 3.873 | 42 | 41 |
| host3 | eth2 | -0.128 | 3.873 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.872 | 7.872 | 44 | 43 |
| host1 | eth2 | 3.872 | 7.872 | 42 | 42 |
| host2 | eth1 | 3.872 | 7.873 | 4 | 6 |
| host2 | eth2 | 3.872 | 7.873 | 82 | 82 |
| host3 | eth1 | 3.873 | 7.873 | 44 | 44 |
| host3 | eth2 | 3.873 | 7.873 | 43 | 43 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.872 | 30.874 | 71 | 72 |
| host1 | eth2 | 7.872 | 30.874 | 409 | 413 |
| host2 | eth1 | 7.873 | 30.875 | 14 | 18 |
| host2 | eth2 | 7.873 | 30.875 | 466 | 471 |
| host3 | eth1 | 7.873 | 30.876 | 67 | 71 |
| host3 | eth2 | 7.873 | 30.876 | 409 | 416 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.652 | test | switch-reboot-cables-down started in lab small-mlag |
| -1.106 | state | lab state before the test, try 1: pass |
| -1.072 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.028 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.020 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | Both switches show MLAG connected. pass |
| -0.130 | state | Both switches run with spanning tree off. pass |
| -0.130 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.130 | state | watching MLAG state on switch1, switch2 |
| -0.130 | state | watching host bonds on host1, host2, host3 |
| -0.130 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.129 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.129 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:83:02 |
| -0.129 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:83:02 |
| -0.128 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:83:03 |
| -0.128 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:83:03 |
| -0.128 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:31:83:04 |
| -0.128 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:31:83:04 |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at host3:eth1 |
| -0.063 | capture | started at host3:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.998 | quiet window | clean |
| 3.998 | step | Baseline |
| 7.998 | step | Reboot switch1 with its cables down |
| 8.108 | reboot | dispatching the reboot to switch1 |
| 8.141 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.142 | switch2 log | bridge,warning "bridge" peer link down |
| 8.143 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.144 | reboot | switch1 command returned: accepted |
| 8.144 | switch1 log | bridge,warning "bridge" peer link down |
| 8.324 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3 |
| 8.431 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.542 | cable | switch1:eth3 set down |
| 8.544 | cable | switch1:eth4 set down |
| 8.547 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.549 | cable | switch1:eth2 set down |
| 8.551 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 7 ms |
| 8.554 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 4 ms |
| 8.554 | cable | switch1:eth1 set down |
| 8.554 | cable | switch1:eth1 down at both ends |
| 8.581 | switch2 log | interface,info ether2 link down |
| 8.871 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.872 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.872 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.871 and 8.927 s |
| 8.873 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.872 and 8.923 s |
| 8.873 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.873 and 8.939 s |
| 14.593 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.596 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.598 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.602 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 14.629 | cable | switch1:eth2 set up |
| 14.636 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 7 ms |
| 14.636 | cable | switch1:eth1 set up |
| 14.638 | cable | switch1:eth1 up at both ends |
| 14.643 | cable | switch1:eth4 set up |
| 14.643 | cable | switch1:eth3 set up |
| 14.645 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 2 ms |
| 14.646 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 14.873 | host1 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:31:83:02 → 00:00:00:00:00:00; between 13.872 and 14.938 s |
| 14.873 | host2 eth1 | carrier no → yes, aggregator 2 → 1, partner system 52:54:00:31:83:03 → 00:00:00:00:00:00; between 13.873 and 14.938 s |
| 14.874 | host3 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:31:83:04 → 00:00:00:00:00:00; between 13.874 and 14.931 s |
| 14.876 | switch1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 15.476 | switch1 log | interface,info lo link up |
| 15.476 | switch1 log | interface,info mgmt link up |
| 15.587 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.597 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.877 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.592 | switch1 log | bridge,warning "bridge" peer link down |
| 20.627 | recovery | full lab state after reboot of switch1: fail |
| 23.153 | switch1 log | interface,info host1 link up |
| 23.158 | switch1 log | interface,info host2 link up |
| 23.162 | switch1 log | interface,info host3 link up |
| 23.591 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.591 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.591 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 23.873 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 23.874 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:31:83:02; between 22.873 and 23.928 s |
| 23.874 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:31:83:03; between 22.874 and 23.939 s |
| 23.875 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:31:83:04; between 22.874 and 23.929 s |
| 23.877 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 25.874 | host1 eth1 | eligible no → yes; between 24.873 and 26.000 s |
| 25.874 | host2 eth1 | eligible no → yes; between 24.874 and 25.929 s |
| 25.875 | host3 eth1 | eligible no → yes; between 24.875 and 25.940 s |
| 26.580 | recovery | full lab state after reboot of switch1: pass |
| 31.580 | state | MLAG-state sampling stopped |
| 31.580 | state | host-bond sampling stopped |
| 31.581 | steps | last step ended |
| 33.044 | state | check after the steps: pass |
| 33.044 | state | Both switches show MLAG connected. pass |
| 33.044 | state | Both switches run with spanning tree off. pass |
| 33.044 | state | Both cables of every host are eligible in its LACP bond. pass |
| 33.044 | streams | measurement ended; captures wait for final replies |
| 33.557 | stopped | captures and streams stopped |
| 33.578 | switch1 log | script,info networka switch-reboot-cables-down end |
| 33.617 | switch2 log | script,info networka switch-reboot-cables-down end |
| 33.623 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
