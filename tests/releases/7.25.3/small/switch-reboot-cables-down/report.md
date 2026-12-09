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
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 4 at one ping every 100 ms | 0.208027 to 0.416017 s | pass |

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

- Uptime before dispatch was 161 s. The switch reported 7 s at +10.1087 s.
- QEMU reported the switch's reset at +0.286862 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.393468 s.
- The switch started its port behind switch1:eth1 at +5.03222 s, and that cable was up at both ends by +5.07839 s.
- The switch started its port behind switch1:eth2 at +5.03267 s, and that cable was up at both ends by +5.07985 s.
- The switch started its port behind switch1:eth3 at +5.0335 s, and that cable was up at both ends by +5.07482 s.
- The switch started its port behind switch1:eth4 at +5.03561 s, and that cable was up at both ends by +5.06978 s.
- Full lab state was pass at +11.0385 s, against a 60 s limit.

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

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 21 samples, 2 unreachable, longest interval 5.00514 s.
- switch2 · 25 samples, 0 unreachable, longest interval 1.00018 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 peer port not running at 9.877 s; first unreachable sample: switch1 at 8.876 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 8.426 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.125 | 3.876 | 136 | 100 |
| switch1 | ether2 | -0.125 | 3.876 | 24 | 24 |
| switch1 | ether3 | -0.125 | 3.876 | 62 | 63 |
| switch1 | ether4 | -0.125 | 3.876 | 9 | 10 |
| switch1 | ether5 | -0.125 | 3.876 | 63 | 64 |
| switch1 | host1 | -0.125 | 3.876 | 62 | 63 |
| switch1 | host2 | -0.125 | 3.876 | 9 | 10 |
| switch1 | host3 | -0.125 | 3.876 | 63 | 64 |
| switch1 | mgmt | -0.125 | 3.876 | 135 | 98 |
| switch2 | ether1 | -0.124 | 3.876 | 143 | 92 |
| switch2 | ether2 | -0.124 | 3.876 | 20 | 20 |
| switch2 | ether3 | -0.124 | 3.876 | 45 | 45 |
| switch2 | ether4 | -0.124 | 3.876 | 83 | 84 |
| switch2 | ether5 | -0.124 | 3.876 | 45 | 46 |
| switch2 | host1 | -0.124 | 3.876 | 45 | 45 |
| switch2 | host2 | -0.124 | 3.876 | 83 | 84 |
| switch2 | host3 | -0.124 | 3.876 | 45 | 46 |
| switch2 | mgmt | -0.124 | 3.876 | 142 | 91 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.876 | 7.876 | 38 | 26 |
| switch1 | ether2 | 3.876 | 7.876 | 8 | 8 |
| switch1 | ether3 | 3.876 | 7.876 | 43 | 43 |
| switch1 | ether4 | 3.876 | 7.876 | 4 | 3 |
| switch1 | ether5 | 3.876 | 7.876 | 43 | 42 |
| switch1 | host1 | 3.876 | 7.876 | 43 | 43 |
| switch1 | host2 | 3.876 | 7.876 | 4 | 3 |
| switch1 | host3 | 3.876 | 7.876 | 43 | 42 |
| switch1 | mgmt | 3.876 | 7.876 | 37 | 26 |
| switch2 | ether1 | 3.876 | 7.877 | 36 | 24 |
| switch2 | ether2 | 3.876 | 7.877 | 8 | 8 |
| switch2 | ether3 | 3.876 | 7.877 | 42 | 42 |
| switch2 | ether4 | 3.876 | 7.877 | 81 | 80 |
| switch2 | ether5 | 3.876 | 7.877 | 43 | 42 |
| switch2 | host1 | 3.876 | 7.877 | 42 | 42 |
| switch2 | host2 | 3.876 | 7.877 | 81 | 80 |
| switch2 | host3 | 3.876 | 7.877 | 43 | 42 |
| switch2 | mgmt | 3.876 | 7.877 | 36 | 24 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.876 | 23.883 | 200 | 143 |
| switch1 | ether2 | 7.876 | 23.883 | 49 | 42 |
| switch1 | ether3 | 7.876 | 23.883 | 76 | 75 |
| switch1 | ether4 | 7.876 | 23.883 | 15 | 11 |
| switch1 | ether5 | 7.876 | 23.883 | 77 | 74 |
| switch1 | bridge | 7.876 | 23.883 | 8 | 4 |
| switch1 | host1 | 7.876 | 23.883 | 76 | 76 |
| switch1 | host2 | 7.876 | 23.883 | 15 | 12 |
| switch1 | host3 | 7.876 | 23.883 | 77 | 75 |
| switch1 | mgmt | 7.876 | 23.883 | 171 | 122 |
| switch2 | ether1 | 7.877 | 23.878 | 160 | 115 |
| switch2 | ether2 | 7.877 | 23.878 | 43 | 52 |
| switch2 | ether3 | 7.877 | 23.878 | 254 | 248 |
| switch2 | ether4 | 7.877 | 23.878 | 327 | 326 |
| switch2 | ether5 | 7.877 | 23.878 | 251 | 248 |
| switch2 | bridge | 7.877 | 23.878 | 4 | 13 |
| switch2 | host1 | 7.877 | 23.878 | 254 | 248 |
| switch2 | host2 | 7.877 | 23.878 | 327 | 326 |
| switch2 | host3 | 7.877 | 23.878 | 251 | 248 |
| switch2 | mgmt | 7.877 | 23.878 | 161 | 114 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 25 samples, 0 unreachable, longest interval 1.00035 s.
- host2 · 25 samples, 0 unreachable, longest interval 1.00037 s.
- host3 · 25 samples, 0 unreachable, longest interval 1.00034 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.124 | 3.876 | 42 | 41 |
| host1 | eth2 | -0.124 | 3.876 | 42 | 41 |
| host2 | eth1 | -0.123 | 3.877 | 4 | 4 |
| host2 | eth2 | -0.123 | 3.877 | 80 | 80 |
| host3 | eth1 | -0.123 | 3.877 | 42 | 42 |
| host3 | eth2 | -0.123 | 3.877 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.876 | 7.877 | 44 | 44 |
| host1 | eth2 | 3.876 | 7.877 | 43 | 43 |
| host2 | eth1 | 3.877 | 7.877 | 3 | 4 |
| host2 | eth2 | 3.877 | 7.877 | 82 | 83 |
| host3 | eth1 | 3.877 | 7.878 | 43 | 44 |
| host3 | eth2 | 3.877 | 7.878 | 43 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.877 | 23.878 | 90 | 89 |
| host1 | eth2 | 7.877 | 23.878 | 249 | 254 |
| host2 | eth1 | 7.877 | 23.879 | 14 | 18 |
| host2 | eth2 | 7.877 | 23.879 | 326 | 327 |
| host3 | eth1 | 7.878 | 23.879 | 87 | 90 |
| host3 | eth2 | 7.878 | 23.879 | 248 | 251 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.564 | test | switch-reboot-cables-down started in lab small-mlag |
| -1.050 | state | lab state before the test, try 1: pass |
| -1.021 | switch1 log | script,info networka switch-reboot-cables-down start |
| -0.987 | switch2 log | script,info networka switch-reboot-cables-down start |
| -0.985 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | Both switches show MLAG connected. pass |
| -0.125 | state | Both switches run with spanning tree off. pass |
| -0.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.125 | state | watching MLAG state on switch1, switch2 |
| -0.125 | state | watching host bonds on host1, host2, host3 |
| -0.125 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.124 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.124 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9a:79:02 |
| -0.124 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9a:79:02 |
| -0.123 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:9a:79:03 |
| -0.123 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:9a:79:03 |
| -0.123 | host3 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:9a:79:04 |
| -0.123 | host3 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:9a:79:04 |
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
| 3.944 | quiet window | clean |
| 3.944 | step | Baseline |
| 7.945 | step | Reboot switch1 with its cables down |
| 8.049 | reboot | dispatching the reboot to switch1 |
| 8.094 | reboot | switch1 command returned: accepted |
| 8.218 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host1:eth1 3 of 3, host1:eth2 0 of 3, host2:eth2 0 of 3, host3:eth1 0 of 3, host3:eth2 0 of 3 |
| 8.336 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.434 | cable | switch1:eth4 set down |
| 8.434 | cable | switch1:eth2 set down |
| 8.438 | cable | switch1:eth3 set down |
| 8.439 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 5 ms |
| 8.439 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 5 ms |
| 8.441 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 3 ms |
| 8.442 | cable | switch1:eth1 set down |
| 8.442 | cable | switch1:eth1 down at both ends |
| 8.876 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.877 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.876 and 8.927 s |
| 8.878 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.877 and 8.942 s |
| 8.878 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.877 and 8.927 s |
| 9.162 | switch2 log | interface,info ether2 link down |
| 9.164 | switch2 log | bridge,warning "bridge" peer link down |
| 9.877 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 9.877 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:9a:79:02 → 52:54:00:a1:4c:02; between 8.876 and 9.942 s |
| 9.878 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:9a:79:03 → 52:54:00:a1:4c:03; between 8.877 and 9.942 s |
| 9.878 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:9a:79:04 → 52:54:00:a1:4c:04; between 8.877 and 9.932 s |
| 13.081 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.081 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.082 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.084 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 13.114 | cable | switch1:eth4 set up |
| 13.118 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 5 ms |
| 13.121 | cable | switch1:eth3 set up |
| 13.124 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 13.124 | cable | switch1:eth2 set up |
| 13.127 | cable | switch1:eth1 set up |
| 13.127 | cable | switch1:eth1 up at both ends |
| 13.129 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 5 ms |
| 13.166 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.877 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 13.878 | host1 eth1 | carrier no → yes, partner system 52:54:00:9a:79:02 → 00:00:00:00:00:00; between 12.877 and 13.942 s |
| 13.878 | host2 eth1 | carrier no → yes, partner system 52:54:00:9a:79:03 → 00:00:00:00:00:00; between 12.878 and 13.923 s |
| 13.879 | host3 eth1 | carrier no → yes, partner system 52:54:00:9a:79:04 → 00:00:00:00:00:00; between 12.878 and 13.924 s |
| 14.877 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 14.878 | host1 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:9a:79:02; between 13.877 and 14.942 s |
| 14.878 | host1 eth2 | partner system 52:54:00:a1:4c:02 → 52:54:00:9a:79:02; between 13.877 and 14.942 s |
| 14.878 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:9a:79:03; between 13.878 and 14.943 s |
| 14.878 | host2 eth2 | partner system 52:54:00:a1:4c:03 → 52:54:00:9a:79:03; between 13.878 and 14.943 s |
| 14.879 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:9a:79:04; between 13.878 and 14.928 s |
| 14.879 | host3 eth2 | partner system 52:54:00:a1:4c:04 → 52:54:00:9a:79:04; between 13.878 and 14.928 s |
| 14.882 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 15.073 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.073 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 15.073 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 16.642 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 1 of 1, host3:eth2 0 of 1 |
| 16.878 | host1 eth1 | eligible no → yes; between 15.877 and 16.932 s |
| 16.878 | host2 eth1 | eligible no → yes; between 15.878 and 16.923 s |
| 16.879 | host3 eth1 | eligible no → yes; between 15.878 and 16.928 s |
| 19.087 | recovery | full lab state after reboot of switch1: pass |
| 24.088 | state | MLAG-state sampling stopped |
| 24.088 | state | host-bond sampling stopped |
| 24.088 | steps | last step ended |
| 25.555 | state | check after the steps: pass |
| 25.555 | state | Both switches show MLAG connected. pass |
| 25.555 | state | Both switches run with spanning tree off. pass |
| 25.555 | state | Both cables of every host are eligible in its LACP bond. pass |
| 25.555 | streams | measurement ended; captures wait for final replies |
| 26.070 | stopped | captures and streams stopped |
| 26.104 | switch1 log | script,info networka switch-reboot-cables-down end |
| 26.138 | switch2 log | script,info networka switch-reboot-cables-down end |
| 26.145 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
