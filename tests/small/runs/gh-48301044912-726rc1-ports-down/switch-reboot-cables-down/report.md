# FAIL — switch-reboot-cables-down

Reboot switch1 in its current MLAG role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure one host stream through switch1 and two around it. Prove the stream paths first, verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:bond0 → host2:bond0 | 0 s | 5 at one ping every 100 ms | 0.415997 to 0.623005 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host3:bond0 | 0 s | 4 at one ping every 100 ms | 0.308889 to 0.513079 s | fail |
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 5 at one ping every 100 ms | 0.416005 to 0.624002 s | pass |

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

- Uptime before dispatch was 56 s. The switch reported 7 s at +10.1268 s.
- QEMU reported the switch's reset at +0.281856 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.382269 s.
- The switch started its port behind switch1:eth1 at +5.05413 s, and that cable was up at both ends by +5.10067 s.
- The switch started its port behind switch1:eth2 at +5.0545 s, and that cable was up at both ends by +5.10019 s.
- The switch started its port behind switch1:eth3 at +5.05607 s, and that cable was up at both ends by +5.09368 s.
- The switch started its port behind switch1:eth4 at +5.05688 s, and that cable was up at both ends by +5.09619 s.
- Full lab state was pass at +22.8763 s, against a 60 s limit.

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

- switch1 · 33 samples, 2 unreachable, longest interval 5.00551 s.
- switch2 · 37 samples, 0 unreachable, longest interval 1.00099 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.863 s; first unreachable sample: switch1 at 8.862 s; traffic back: host1-to-host2 at 8.629 s, host2-to-host3 at 8.522 s, host1-to-host3 at 8.629 s; a state other than connected before traffic came back: no; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.139 | 3.861 | 75 | 57 |
| switch1 | ether2 | -0.139 | 3.861 | 23 | 21 |
| switch1 | ether3 | -0.139 | 3.861 | 52 | 48 |
| switch1 | ether4 | -0.139 | 3.861 | 16 | 7 |
| switch1 | ether5 | -0.139 | 3.861 | 53 | 47 |
| switch1 | bridge | -0.139 | 3.861 | 0 | 3 |
| switch1 | host1 | -0.139 | 3.861 | 52 | 48 |
| switch1 | host2 | -0.139 | 3.861 | 16 | 7 |
| switch1 | host3 | -0.139 | 3.861 | 53 | 47 |
| switch1 | lo | -0.139 | 3.861 | 1 | 1 |
| switch1 | mgmt | -0.139 | 3.861 | 77 | 59 |
| switch2 | ether1 | -0.139 | 3.861 | 78 | 60 |
| switch2 | ether2 | -0.139 | 3.861 | 21 | 23 |
| switch2 | ether3 | -0.139 | 3.861 | 53 | 45 |
| switch2 | ether4 | -0.139 | 3.861 | 89 | 86 |
| switch2 | ether5 | -0.139 | 3.861 | 52 | 46 |
| switch2 | bridge | -0.139 | 3.861 | 0 | 3 |
| switch2 | host1 | -0.139 | 3.861 | 53 | 45 |
| switch2 | host2 | -0.139 | 3.861 | 89 | 86 |
| switch2 | host3 | -0.139 | 3.861 | 52 | 46 |
| switch2 | lo | -0.139 | 3.861 | 1 | 1 |
| switch2 | mgmt | -0.139 | 3.861 | 80 | 62 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.861 | 7.861 | 34 | 25 |
| switch1 | ether2 | 3.861 | 7.861 | 12 | 11 |
| switch1 | ether3 | 3.861 | 7.861 | 43 | 43 |
| switch1 | ether4 | 3.861 | 7.861 | 5 | 3 |
| switch1 | ether5 | 3.861 | 7.861 | 43 | 43 |
| switch1 | host1 | 3.861 | 7.861 | 43 | 43 |
| switch1 | host2 | 3.861 | 7.861 | 5 | 3 |
| switch1 | host3 | 3.861 | 7.861 | 43 | 43 |
| switch1 | mgmt | 3.861 | 7.861 | 34 | 25 |
| switch2 | ether1 | 3.861 | 7.863 | 36 | 25 |
| switch2 | ether2 | 3.861 | 7.863 | 11 | 12 |
| switch2 | ether3 | 3.861 | 7.863 | 43 | 42 |
| switch2 | ether4 | 3.861 | 7.863 | 81 | 82 |
| switch2 | ether5 | 3.861 | 7.863 | 43 | 42 |
| switch2 | host1 | 3.861 | 7.863 | 43 | 42 |
| switch2 | host2 | 3.861 | 7.863 | 81 | 82 |
| switch2 | host3 | 3.861 | 7.863 | 43 | 42 |
| switch2 | mgmt | 3.861 | 7.863 | 36 | 25 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.861 | 35.870 | 342 | 245 |
| switch1 | ether2 | 7.861 | 35.870 | 64 | 55 |
| switch1 | ether3 | 7.861 | 35.870 | 109 | 111 |
| switch1 | ether4 | 7.861 | 35.870 | 17 | 18 |
| switch1 | ether5 | 7.861 | 35.870 | 109 | 111 |
| switch1 | bridge | 7.861 | 35.870 | 10 | 8 |
| switch1 | host1 | 7.861 | 35.870 | 109 | 111 |
| switch1 | host2 | 7.861 | 35.870 | 17 | 18 |
| switch1 | host3 | 7.861 | 35.870 | 109 | 111 |
| switch1 | lo | 7.861 | 35.870 | 1 | 1 |
| switch1 | mgmt | 7.861 | 35.870 | 312 | 224 |
| switch2 | ether1 | 7.863 | 35.865 | 299 | 232 |
| switch2 | ether2 | 7.863 | 35.865 | 60 | 71 |
| switch2 | ether3 | 7.863 | 35.865 | 464 | 462 |
| switch2 | ether4 | 7.863 | 35.865 | 568 | 562 |
| switch2 | ether5 | 7.863 | 35.865 | 466 | 460 |
| switch2 | bridge | 7.863 | 35.865 | 4 | 16 |
| switch2 | host1 | 7.863 | 35.865 | 464 | 462 |
| switch2 | host2 | 7.863 | 35.865 | 568 | 562 |
| switch2 | host3 | 7.863 | 35.865 | 466 | 460 |
| switch2 | lo | 7.863 | 35.865 | 1 | 1 |
| switch2 | mgmt | 7.863 | 35.865 | 300 | 229 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 37 samples, 0 unreachable, longest interval 1.0013 s.
- host2 · 37 samples, 0 unreachable, longest interval 1.00074 s.
- host3 · 37 samples, 0 unreachable, longest interval 1.00104 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.139 | 3.862 | 44 | 48 |
| host1 | eth2 | -0.139 | 3.862 | 42 | 49 |
| host2 | eth1 | -0.139 | 3.862 | 4 | 11 |
| host2 | eth2 | -0.139 | 3.862 | 82 | 86 |
| host3 | eth1 | -0.138 | 3.862 | 43 | 49 |
| host3 | eth2 | -0.138 | 3.862 | 43 | 48 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.862 | 7.863 | 44 | 44 |
| host1 | eth2 | 3.862 | 7.863 | 43 | 44 |
| host2 | eth1 | 3.862 | 7.863 | 3 | 5 |
| host2 | eth2 | 3.862 | 7.863 | 84 | 83 |
| host3 | eth1 | 3.862 | 7.863 | 44 | 44 |
| host3 | eth2 | 3.862 | 7.863 | 43 | 44 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.863 | 35.866 | 127 | 126 |
| host1 | eth2 | 7.863 | 35.866 | 462 | 464 |
| host2 | eth1 | 7.863 | 35.866 | 22 | 24 |
| host2 | eth2 | 7.863 | 35.866 | 562 | 568 |
| host3 | eth1 | 7.863 | 35.867 | 123 | 126 |
| host3 | eth2 | 7.863 | 35.867 | 460 | 466 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.826 | test | switch-reboot-cables-down started in lab small-mlag |
| -6.302 | state | lab state before the test, try 1: fail |
| -1.074 | state | lab state before the test, try 2: pass |
| -1.039 | switch1 log | script,info networka switch-reboot-cables-down start |
| -1.009 | switch2 log | script,info networka switch-reboot-cables-down start |
| -1.008 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | Both switches show MLAG connected. pass |
| -0.140 | state | Both switches run with spanning tree off. pass |
| -0.140 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.140 | state | watching MLAG state on switch1, switch2 |
| -0.140 | state | watching host bonds on host1, host2, host3 |
| -0.139 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.139 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.139 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:77:70:02 |
| -0.139 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:77:70:02 |
| -0.139 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:77:70:03 |
| -0.139 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:77:70:03 |
| -0.138 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:77:70:04 |
| -0.138 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:77:70:04 |
| -0.081 | capture | started at host1:bond0 |
| -0.081 | capture | started at host1:eth1 |
| -0.081 | capture | started at host1:eth2 |
| -0.081 | capture | started at host2:bond0 |
| -0.081 | capture | started at host2:eth2 |
| -0.081 | capture | started at host3:bond0 |
| -0.081 | capture | started at host3:eth1 |
| -0.081 | capture | started at host3:eth2 |
| -0.027 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.024 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.021 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.950 | quiet window | clean |
| 3.950 | step | Baseline |
| 7.950 | step | Reboot switch1 with its cables down |
| 8.042 | reboot | dispatching the reboot to switch1 |
| 8.075 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.076 | switch2 log | bridge,warning "bridge" peer link down |
| 8.077 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.077 | switch1 log | bridge,warning "bridge" peer link down |
| 8.078 | reboot | switch1 command returned: accepted |
| 8.213 | host1-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.623 s, request absent at destination; lost requests seen at host1:eth1 2 of 5, host1:eth2 2 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5 |
| 8.213 | host2-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.309 to 0.513 s, request absent at destination; lost requests seen at host1:eth1 0 of 4, host1:eth2 0 of 4, host2:eth2 0 of 4, host3:eth1 0 of 4, host3:eth2 0 of 4 |
| 8.213 | host1-to-host3 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, request absent at destination; lost requests seen at host1:eth1 2 of 5, host1:eth2 2 of 5, host2:eth2 0 of 5, host3:eth1 0 of 5, host3:eth2 0 of 5 |
| 8.324 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.413 | cable | switch1:eth3 set down |
| 8.415 | cable | switch1:eth4 set down |
| 8.417 | cable | switch1:eth2 set down |
| 8.418 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.419 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 4 ms |
| 8.422 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 4 ms |
| 8.424 | cable | switch1:eth1 set down |
| 8.424 | cable | switch1:eth1 down at both ends |
| 8.862 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.863 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.863 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.862 and 8.914 s |
| 8.863 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:77:70:03 → 52:54:00:fd:ac:03; between 7.862 and 8.914 s |
| 8.863 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.863 and 8.918 s |
| 8.863 | host3 eth2 | aggregator 1 → 2, partner system 52:54:00:77:70:04 → 52:54:00:fd:ac:04; between 7.863 and 8.918 s |
| 8.863 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.863 and 8.919 s |
| 8.863 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:77:70:02 → 52:54:00:fd:ac:02; between 7.863 and 8.919 s |
| 8.897 | switch2 log | interface,info ether2 link down |
| 13.096 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.096 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.098 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.099 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 13.131 | cable | switch1:eth3 set up |
| 13.135 | cable | switch1:eth4 set up |
| 13.136 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 13.137 | cable | switch1:eth2 set up |
| 13.138 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 3 ms |
| 13.142 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 5 ms |
| 13.142 | cable | switch1:eth1 set up |
| 13.143 | cable | switch1:eth1 up at both ends |
| 13.863 | host2 eth1 | carrier no → yes, partner system 52:54:00:77:70:03 → 00:00:00:00:00:00; between 12.863 and 13.928 s |
| 13.864 | host3 eth1 | carrier no → yes, partner system 52:54:00:77:70:04 → 00:00:00:00:00:00; between 12.863 and 13.913 s |
| 13.864 | host1 eth1 | carrier no → yes, partner system 52:54:00:77:70:02 → 00:00:00:00:00:00; between 12.863 and 13.913 s |
| 13.897 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.867 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.092 | switch1 log | bridge,warning "bridge" peer link down |
| 19.094 | recovery | full lab state after reboot of switch1: fail |
| 23.082 | switch1 log | interface,info host1 link up |
| 23.087 | switch1 log | interface,info host2 link up |
| 23.090 | switch1 log | interface,info host3 link up |
| 23.093 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.094 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.094 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 23.864 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.864 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:77:70:03; between 22.864 and 23.929 s |
| 23.864 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:fd:ac:03 → 52:54:00:77:70:03; between 22.864 and 23.929 s |
| 23.864 | host3 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:77:70:04; between 22.864 and 23.919 s |
| 23.864 | host3 eth2 | aggregator 2 → 1, partner system 52:54:00:fd:ac:04 → 52:54:00:77:70:04; between 22.864 and 23.919 s |
| 23.865 | host1 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:77:70:02; between 22.864 and 23.910 s |
| 23.865 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:fd:ac:02 → 52:54:00:77:70:02; between 22.864 and 23.910 s |
| 23.869 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.036 | recovery | full lab state after reboot of switch1: fail |
| 25.864 | host2 eth1 | eligible no → yes; between 24.864 and 25.919 s |
| 25.865 | host1 eth1 | eligible no → yes; between 24.865 and 25.921 s |
| 25.866 | host3 eth1 | eligible no → yes; between 24.865 and 25.920 s |
| 30.918 | recovery | full lab state after reboot of switch1: pass |
| 35.919 | state | MLAG-state sampling stopped |
| 35.920 | state | host-bond sampling stopped |
| 35.920 | steps | last step ended |
| 37.393 | state | check after the steps: pass |
| 37.393 | state | Both switches show MLAG connected. pass |
| 37.393 | state | Both switches run with spanning tree off. pass |
| 37.393 | state | Both cables of every host are eligible in its LACP bond. pass |
| 37.393 | streams | measurement ended; captures wait for final replies |
| 37.906 | stopped | captures and streams stopped |
| 37.929 | switch1 log | script,info networka switch-reboot-cables-down end |
| 37.952 | switch2 log | script,info networka switch-reboot-cables-down end |
| 37.953 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
