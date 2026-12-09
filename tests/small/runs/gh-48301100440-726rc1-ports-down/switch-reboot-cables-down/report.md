# FAIL — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.200307 to 0.407995 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 3 at one ping every 100 ms | 0.200341 to 0.407016 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 6 at one ping every 100 ms | 0.512363 to 0.720003 s | pass |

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

- Uptime before dispatch was 57 s. The switch reported 8 s at +10.5212 s.
- QEMU reported the switch's reset at +0.290414 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.402495 s.
- The switch started its port behind switch1:eth1 at +5.43349 s, and that cable was up at both ends by +5.48641 s.
- The switch started its port behind switch1:eth2 at +5.43395 s, and that cable was up at both ends by +5.48466 s.
- The switch started its port behind switch1:eth3 at +5.43506 s, and that cable was up at both ends by +5.48715 s.
- The switch started its port behind switch1:eth4 at +5.44261 s, and that cable was up at both ends by +5.48693 s.
- Full lab state was pass at +23.3805 s, against a 60 s limit.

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

- switch1 · 33 samples, 2 unreachable, longest interval 5.00479 s.
- switch2 · 37 samples, 0 unreachable, longest interval 1.00055 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.731 s; first unreachable sample: switch1 at 8.730 s; traffic back: host1-to-host2 at 8.723 s, host2-to-host3 at 8.723 s, host1-to-host3 at 8.731 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.270 | 3.730 | 75 | 61 |
| switch1 | ether2 | -0.270 | 3.730 | 26 | 24 |
| switch1 | ether3 | -0.270 | 3.730 | 50 | 47 |
| switch1 | ether4 | -0.270 | 3.730 | 16 | 8 |
| switch1 | ether5 | -0.270 | 3.730 | 51 | 46 |
| switch1 | bridge | -0.270 | 3.730 | 0 | 3 |
| switch1 | host1 | -0.270 | 3.730 | 50 | 47 |
| switch1 | host2 | -0.270 | 3.730 | 16 | 8 |
| switch1 | host3 | -0.270 | 3.730 | 51 | 46 |
| switch1 | lo | -0.270 | 3.730 | 1 | 1 |
| switch1 | mgmt | -0.270 | 3.730 | 77 | 62 |
| switch2 | ether1 | -0.270 | 3.731 | 73 | 59 |
| switch2 | ether2 | -0.270 | 3.731 | 24 | 26 |
| switch2 | ether3 | -0.270 | 3.731 | 51 | 44 |
| switch2 | ether4 | -0.270 | 3.731 | 85 | 83 |
| switch2 | ether5 | -0.270 | 3.731 | 50 | 45 |
| switch2 | bridge | -0.270 | 3.731 | 0 | 3 |
| switch2 | host1 | -0.270 | 3.731 | 51 | 44 |
| switch2 | host2 | -0.270 | 3.731 | 85 | 83 |
| switch2 | host3 | -0.270 | 3.731 | 50 | 45 |
| switch2 | lo | -0.270 | 3.731 | 1 | 1 |
| switch2 | mgmt | -0.270 | 3.731 | 75 | 61 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.730 | 7.730 | 40 | 28 |
| switch1 | ether2 | 3.730 | 7.730 | 12 | 11 |
| switch1 | ether3 | 3.730 | 7.730 | 44 | 45 |
| switch1 | ether4 | 3.730 | 7.730 | 5 | 4 |
| switch1 | ether5 | 3.730 | 7.730 | 44 | 45 |
| switch1 | host1 | 3.730 | 7.730 | 44 | 45 |
| switch1 | host2 | 3.730 | 7.730 | 5 | 4 |
| switch1 | host3 | 3.730 | 7.730 | 44 | 45 |
| switch1 | mgmt | 3.730 | 7.730 | 40 | 28 |
| switch2 | ether1 | 3.731 | 7.731 | 36 | 26 |
| switch2 | ether2 | 3.731 | 7.731 | 11 | 12 |
| switch2 | ether3 | 3.731 | 7.731 | 45 | 44 |
| switch2 | ether4 | 3.731 | 7.731 | 84 | 85 |
| switch2 | ether5 | 3.731 | 7.731 | 45 | 44 |
| switch2 | host1 | 3.731 | 7.731 | 45 | 44 |
| switch2 | host2 | 3.731 | 7.731 | 84 | 85 |
| switch2 | host3 | 3.731 | 7.731 | 45 | 44 |
| switch2 | mgmt | 3.731 | 7.731 | 36 | 25 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.730 | 35.738 | 339 | 245 |
| switch1 | ether2 | 7.730 | 35.738 | 63 | 56 |
| switch1 | ether3 | 7.730 | 35.738 | 113 | 113 |
| switch1 | ether4 | 7.730 | 35.738 | 18 | 18 |
| switch1 | ether5 | 7.730 | 35.738 | 113 | 113 |
| switch1 | bridge | 7.730 | 35.738 | 9 | 8 |
| switch1 | host1 | 7.730 | 35.738 | 113 | 113 |
| switch1 | host2 | 7.730 | 35.738 | 18 | 18 |
| switch1 | host3 | 7.730 | 35.738 | 113 | 113 |
| switch1 | lo | 7.730 | 35.738 | 1 | 1 |
| switch1 | mgmt | 7.730 | 35.738 | 310 | 224 |
| switch2 | ether1 | 7.731 | 35.734 | 302 | 230 |
| switch2 | ether2 | 7.731 | 35.734 | 60 | 70 |
| switch2 | ether3 | 7.731 | 35.734 | 464 | 461 |
| switch2 | ether4 | 7.731 | 35.734 | 568 | 564 |
| switch2 | ether5 | 7.731 | 35.734 | 464 | 459 |
| switch2 | bridge | 7.731 | 35.734 | 4 | 15 |
| switch2 | host1 | 7.731 | 35.734 | 464 | 461 |
| switch2 | host2 | 7.731 | 35.734 | 568 | 564 |
| switch2 | host3 | 7.731 | 35.734 | 464 | 459 |
| switch2 | lo | 7.731 | 35.734 | 1 | 1 |
| switch2 | mgmt | 7.731 | 35.734 | 304 | 229 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 37 samples, 0 unreachable, longest interval 1.00068 s.
- host2 · 37 samples, 0 unreachable, longest interval 1.00025 s.
- host3 · 37 samples, 0 unreachable, longest interval 1.00042 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.269 | 3.732 | 43 | 47 |
| host1 | eth2 | -0.269 | 3.732 | 41 | 48 |
| host2 | eth1 | -0.269 | 3.731 | 4 | 11 |
| host2 | eth2 | -0.269 | 3.731 | 80 | 84 |
| host3 | eth1 | -0.269 | 3.732 | 42 | 48 |
| host3 | eth2 | -0.269 | 3.732 | 42 | 47 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.732 | 7.733 | 44 | 44 |
| host1 | eth2 | 3.732 | 7.733 | 43 | 44 |
| host2 | eth1 | 3.731 | 7.731 | 4 | 6 |
| host2 | eth2 | 3.731 | 7.731 | 83 | 82 |
| host3 | eth1 | 3.732 | 7.732 | 44 | 43 |
| host3 | eth2 | 3.732 | 7.732 | 43 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.733 | 35.735 | 123 | 126 |
| host1 | eth2 | 7.733 | 35.735 | 462 | 465 |
| host2 | eth1 | 7.731 | 35.734 | 18 | 24 |
| host2 | eth2 | 7.731 | 35.734 | 566 | 570 |
| host3 | eth1 | 7.732 | 35.734 | 120 | 127 |
| host3 | eth2 | 7.732 | 35.734 | 460 | 465 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.024 | test | switch-reboot-cables-down started in lab small-mlag |
| -6.481 | state | lab state before the test, try 1: fail |
| -1.241 | state | lab state before the test, try 2: pass |
| -1.210 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.169 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.165 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.271 | state | check before the steps: pass |
| -0.271 | state | Both switches show MLAG connected. pass |
| -0.271 | state | Both switches run with spanning tree off. pass |
| -0.271 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.271 | state | watching MLAG state on switch1, switch2 |
| -0.271 | state | watching host bonds on host1, host2, host3 |
| -0.270 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.270 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.269 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:7a:03 |
| -0.269 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:7a:03 |
| -0.269 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:7a:02 |
| -0.269 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:7a:02 |
| -0.269 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:7a:04 |
| -0.269 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:a4:7a:04 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host3:eth1 |
| -0.061 | capture | started at host3:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.963 | quiet window | clean |
| 3.963 | step | Baseline |
| 7.963 | step | Reboot switch1 with its cables down |
| 8.062 | reboot | dispatching the reboot to switch1 |
| 8.102 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.103 | switch2 log | bridge,warning "bridge" peer link down |
| 8.104 | reboot | switch1 command returned: accepted |
| 8.104 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.104 | switch1 log | bridge,warning "bridge" peer link down |
| 8.218 | host1-to-host3 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.512 to 0.72 s, request absent at destination; lost requests seen at host1:eth1 3 of 6, host1:eth2 1 of 6, host2:eth2 0 of 6, host3:eth1 0 of 6, host3:eth2 0 of 6 |
| 8.352 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.454 | cable | switch1:eth3 set down |
| 8.456 | cable | switch1:eth4 set down |
| 8.457 | cable | switch1:eth2 set down |
| 8.459 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.460 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 4 ms |
| 8.461 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 4 ms |
| 8.464 | cable | switch1:eth1 set down |
| 8.464 | cable | switch1:eth1 down at both ends |
| 8.522 | host2-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.2 to 0.407 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 0 of 3, host2:eth2 1 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3 |
| 8.522 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.2 to 0.408 s, request absent at destination; lost requests seen at host1:eth1 0 of 3, host1:eth2 1 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3 |
| 8.730 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.731 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.731 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.731 and 8.786 s |
| 8.731 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:7a:03 → 52:54:00:be:63:03; between 7.731 and 8.786 s |
| 8.732 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.732 and 8.787 s |
| 8.732 | host3 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:7a:04 → 52:54:00:be:63:04; between 7.732 and 8.787 s |
| 8.733 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.732 and 8.787 s |
| 8.733 | host1 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:a4:7a:02 → 52:54:00:be:63:02; between 7.732 and 8.787 s |
| 9.432 | switch2 log | interface,info ether2 link down |
| 9.732 | host2 eth2 | eligible no → yes; between 8.731 and 9.796 s |
| 9.732 | host3 eth2 | eligible no → yes; between 8.732 and 9.781 s |
| 9.733 | host1 eth2 | eligible no → yes; between 8.732 and 9.797 s |
| 13.495 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.495 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.497 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.504 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 13.542 | cable | switch1:eth2 set up |
| 13.545 | cable | switch1:eth3 set up |
| 13.546 | cable | switch1:eth4 set up |
| 13.546 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 4 ms |
| 13.548 | cable | switch1:eth1 set up |
| 13.548 | cable | switch1:eth1 up at both ends |
| 13.548 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 3 ms |
| 13.549 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 13.732 | host2 eth1 | carrier no → yes, partner system 52:54:00:a4:7a:03 → 00:00:00:00:00:00; between 12.731 and 13.786 s |
| 13.732 | host3 eth1 | carrier no → yes, partner system 52:54:00:a4:7a:04 → 00:00:00:00:00:00; between 12.732 and 13.797 s |
| 13.733 | host1 eth1 | carrier no → yes, partner system 52:54:00:a4:7a:02 → 00:00:00:00:00:00; between 12.733 and 13.787 s |
| 14.426 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.735 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.490 | switch1 log | bridge,warning "bridge" peer link down |
| 19.518 | recovery | full lab state after reboot of switch1: fail |
| 23.101 | switch1 log | interface,info host1 link up |
| 23.106 | switch1 log | interface,info host2 link up |
| 23.109 | switch1 log | interface,info host3 link up |
| 23.497 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.497 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.497 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 23.732 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.733 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:a4:7a:03; between 22.732 and 23.797 s |
| 23.733 | host2 eth2 | partner system 52:54:00:be:63:03 → 52:54:00:a4:7a:03; between 22.732 and 23.797 s |
| 23.733 | host3 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:a4:7a:04; between 22.733 and 23.783 s |
| 23.733 | host3 eth2 | partner system 52:54:00:be:63:04 → 52:54:00:a4:7a:04; between 22.733 and 23.783 s |
| 23.734 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:a4:7a:02; between 22.733 and 23.788 s |
| 23.734 | host1 eth2 | partner system 52:54:00:be:63:02 → 52:54:00:a4:7a:02; between 22.733 and 23.788 s |
| 23.736 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.482 | recovery | full lab state after reboot of switch1: fail |
| 25.733 | host2 eth1 | eligible no → yes; between 24.732 and 25.782 s |
| 25.733 | host3 eth1 | eligible no → yes; between 24.733 and 25.788 s |
| 25.734 | host1 eth1 | eligible no → yes; between 24.733 and 25.798 s |
| 31.442 | recovery | full lab state after reboot of switch1: pass |
| 36.443 | state | MLAG-state sampling stopped |
| 36.443 | state | host-bond sampling stopped |
| 36.443 | steps | last step ended |
| 37.917 | state | check after the steps: pass |
| 37.917 | state | Both switches show MLAG connected. pass |
| 37.917 | state | Both switches run with spanning tree off. pass |
| 37.917 | state | Both cables of every host are eligible in its LACP bond. pass |
| 37.917 | streams | measurement ended; captures wait for final replies |
| 38.428 | stopped | captures and streams stopped |
| 38.465 | switch1 log | script,info networka switch-reboot-cables-down end |
| 38.492 | switch2 log | script,info networka switch-reboot-cables-down end |
| 38.494 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
