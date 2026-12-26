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
| Reboot switch1 with its cables down | host1:bond0 → host3:bond0 | 4 s | 3 at one ping every 100 ms | 0.10401 to 0.312029 s | pass |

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

- Uptime before dispatch was 159 s. The switch reported 8 s at +11.4103 s.
- QEMU reported the switch's reset at +0.286409 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 were down at both ends by +0.371564 s.
- The switch started its port behind switch1:eth1 at +6.32987 s, and that cable was up at both ends by +6.36526 s.
- The switch started its port behind switch1:eth2 at +6.3305 s, and that cable was up at both ends by +6.37007 s.
- The switch started its port behind switch1:eth3 at +6.34149 s, and that cable was up at both ends by +6.37354 s.
- The switch started its port behind switch1:eth4 at +6.34475 s, and that cable was up at both ends by +6.3766 s.
- Full lab state was pass at +12.3554 s, against a 60 s limit.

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
- switch1:eth1 · 117 frames (59 from 52:54:00:60:32:01, 58 from 52:54:00:a5:0e:01), most in 10 s: 64, from 15.0951 s (Reboot switch1 with its cables down), most in 1 s: 28 · pass.
- switch2:eth1 · 117 frames (59 from 52:54:00:60:32:01, 58 from 52:54:00:a5:0e:01), most in 10 s: 64, from 15.0951 s (Reboot switch1 with its cables down), most in 1 s: 28 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 22 samples, 2 unreachable, longest interval 5.00478 s.
- switch2 · 26 samples, 0 unreachable, longest interval 1.00023 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 peer port not running at 9.879 s; first unreachable sample: switch1 at 8.879 s; traffic back: host1-to-host2 no outage, host2-to-host3 no outage, host1-to-host3 at 17.888 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.122 | 3.878 | 112 | 85 |
| switch1 | ether2 | -0.122 | 3.878 | 18 | 18 |
| switch1 | ether3 | -0.122 | 3.878 | 45 | 45 |
| switch1 | ether4 | -0.122 | 3.878 | 7 | 7 |
| switch1 | ether5 | -0.122 | 3.878 | 45 | 45 |
| switch1 | host1 | -0.122 | 3.878 | 45 | 45 |
| switch1 | host2 | -0.122 | 3.878 | 7 | 7 |
| switch1 | host3 | -0.122 | 3.878 | 45 | 45 |
| switch1 | mgmt | -0.122 | 3.878 | 111 | 84 |
| switch2 | ether1 | -0.122 | 3.879 | 137 | 91 |
| switch2 | ether2 | -0.122 | 3.879 | 10 | 10 |
| switch2 | ether3 | -0.122 | 3.879 | 42 | 42 |
| switch2 | ether4 | -0.122 | 3.879 | 81 | 81 |
| switch2 | ether5 | -0.122 | 3.879 | 43 | 43 |
| switch2 | host1 | -0.122 | 3.879 | 42 | 42 |
| switch2 | host2 | -0.122 | 3.879 | 81 | 81 |
| switch2 | host3 | -0.122 | 3.879 | 43 | 43 |
| switch2 | mgmt | -0.122 | 3.879 | 136 | 89 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.878 | 7.879 | 39 | 26 |
| switch1 | ether2 | 3.878 | 7.879 | 12 | 10 |
| switch1 | ether3 | 3.878 | 7.879 | 43 | 43 |
| switch1 | ether4 | 3.878 | 7.879 | 5 | 4 |
| switch1 | ether5 | 3.878 | 7.879 | 42 | 43 |
| switch1 | host1 | 3.878 | 7.879 | 43 | 43 |
| switch1 | host2 | 3.878 | 7.879 | 5 | 4 |
| switch1 | host3 | 3.878 | 7.879 | 42 | 43 |
| switch1 | mgmt | 3.878 | 7.879 | 39 | 26 |
| switch2 | ether1 | 3.879 | 7.879 | 39 | 28 |
| switch2 | ether2 | 3.879 | 7.879 | 10 | 12 |
| switch2 | ether3 | 3.879 | 7.879 | 42 | 42 |
| switch2 | ether4 | 3.879 | 7.879 | 79 | 80 |
| switch2 | ether5 | 3.879 | 7.879 | 41 | 42 |
| switch2 | host1 | 3.879 | 7.879 | 42 | 42 |
| switch2 | host2 | 3.879 | 7.879 | 79 | 80 |
| switch2 | host3 | 3.879 | 7.879 | 41 | 42 |
| switch2 | mgmt | 3.879 | 7.879 | 39 | 28 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.879 | 25.126 | 204 | 144 |
| switch1 | ether2 | 7.879 | 25.126 | 45 | 42 |
| switch1 | ether3 | 7.879 | 25.126 | 76 | 73 |
| switch1 | ether4 | 7.879 | 25.126 | 13 | 11 |
| switch1 | ether5 | 7.879 | 25.126 | 76 | 76 |
| switch1 | bridge | 7.879 | 25.126 | 6 | 7 |
| switch1 | host1 | 7.879 | 25.126 | 76 | 74 |
| switch1 | host2 | 7.879 | 25.126 | 13 | 12 |
| switch1 | host3 | 7.879 | 25.126 | 76 | 77 |
| switch1 | mgmt | 7.879 | 25.126 | 176 | 123 |
| switch2 | ether1 | 7.879 | 24.880 | 172 | 119 |
| switch2 | ether2 | 7.879 | 24.880 | 44 | 48 |
| switch2 | ether3 | 7.879 | 24.880 | 276 | 274 |
| switch2 | ether4 | 7.879 | 24.880 | 348 | 345 |
| switch2 | ether5 | 7.879 | 24.880 | 278 | 271 |
| switch2 | bridge | 7.879 | 24.880 | 4 | 10 |
| switch2 | host1 | 7.879 | 24.880 | 276 | 274 |
| switch2 | host2 | 7.879 | 24.880 | 348 | 345 |
| switch2 | host3 | 7.879 | 24.880 | 278 | 271 |
| switch2 | mgmt | 7.879 | 24.880 | 173 | 118 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 26 samples, 0 unreachable, longest interval 1.00042 s.
- host2 · 26 samples, 0 unreachable, longest interval 1.001 s.
- host3 · 26 samples, 0 unreachable, longest interval 1.00013 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.122 | 3.879 | 42 | 42 |
| host1 | eth2 | -0.122 | 3.879 | 41 | 42 |
| host2 | eth1 | -0.121 | 3.880 | 4 | 4 |
| host2 | eth2 | -0.121 | 3.880 | 80 | 80 |
| host3 | eth1 | -0.121 | 3.880 | 42 | 42 |
| host3 | eth2 | -0.121 | 3.880 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.879 | 7.879 | 44 | 44 |
| host1 | eth2 | 3.879 | 7.879 | 43 | 42 |
| host2 | eth1 | 3.880 | 7.881 | 4 | 5 |
| host2 | eth2 | 3.880 | 7.881 | 82 | 81 |
| host3 | eth1 | 3.880 | 7.880 | 44 | 43 |
| host3 | eth2 | 3.880 | 7.880 | 43 | 42 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.879 | 24.881 | 83 | 86 |
| host1 | eth2 | 7.879 | 24.881 | 273 | 275 |
| host2 | eth1 | 7.881 | 24.882 | 13 | 16 |
| host2 | eth2 | 7.881 | 24.882 | 343 | 346 |
| host3 | eth1 | 7.880 | 24.881 | 85 | 86 |
| host3 | eth2 | 7.880 | 24.881 | 270 | 277 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.412817 to 26.732 s, switch2 -0.373149 to 26.7524 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.964 | test | switch-reboot-cables-down started in lab small-mlag |
| -0.448 | state | lab state before the test, try 1: pass |
| -0.413 | switch1 log | script,info networka switch-reboot-cables-down start |
| -0.373 | switch2 log | script,info networka switch-reboot-cables-down start |
| -0.373 | switch log | marker 'networka switch-reboot-cables-down start' written on switch1, switch2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | Both switches show MLAG connected. pass |
| -0.123 | state | Both switches run with spanning tree off. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.122 | state | watching MLAG state on switch1, switch2 |
| -0.122 | state | watching host bonds on host1, host2, host3 |
| -0.122 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.122 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| -0.122 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:02 |
| -0.122 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:02 |
| -0.121 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:03 |
| -0.121 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:03 |
| -0.121 | host3 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:04 |
| -0.121 | host3 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:60:32:04 |
| -0.109 | capture | started at host1:bond0 |
| -0.109 | capture | started at host1:eth1 |
| -0.108 | capture | started at host1:eth2 |
| -0.108 | capture | started at host2:bond0 |
| -0.058 | capture | started at host2:eth2 |
| -0.058 | capture | started at host3:bond0 |
| -0.058 | capture | started at host3:eth1 |
| -0.058 | capture | started at host3:eth2 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.003 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.891 | quiet window | clean |
| 3.891 | step | Baseline |
| 7.891 | step | Reboot switch1 with its cables down |
| 7.981 | reboot | dispatching the reboot to switch1 |
| 8.026 | reboot | switch1 command returned: accepted |
| 8.216 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth2 0 of 1, host3:eth1 0 of 1, host3:eth2 0 of 1 |
| 8.267 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3, switch1:eth4 down |
| 8.349 | cable | switch1:eth2 set down |
| 8.349 | cable | switch1:eth4 set down |
| 8.350 | cable | switch1:eth3 set down |
| 8.351 | cable | switch1:eth1 set down |
| 8.351 | cable | switch1:eth1 down at both ends |
| 8.351 | cable | switch1:eth2 down at both ends, seen at host1:eth1 after 2 ms |
| 8.352 | cable | switch1:eth4 down at both ends, seen at host3:eth1 after 2 ms |
| 8.352 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 2 ms |
| 8.879 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.880 | host1 eth1 | carrier yes → no, eligible yes → no; between 7.879 and 8.934 s |
| 8.880 | host3 eth1 | carrier yes → no, eligible yes → no; between 7.879 and 8.934 s |
| 8.881 | host2 eth1 | carrier yes → no, eligible yes → no; between 7.880 and 8.935 s |
| 9.093 | switch2 log | interface,info ether2 link down |
| 9.096 | switch2 log | bridge,warning "bridge" peer link down |
| 9.879 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 14.311 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 14.311 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 14.322 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 14.326 | reboot | switch1 started its port behind switch1:eth4; setting the cable up |
| 14.346 | cable | switch1:eth1 set up |
| 14.346 | cable | switch1:eth1 up at both ends |
| 14.347 | cable | switch1:eth2 set up |
| 14.351 | cable | switch1:eth2 up at both ends, seen at host1:eth1 after 4 ms |
| 14.352 | cable | switch1:eth3 set up |
| 14.354 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 2 ms |
| 14.356 | cable | switch1:eth4 set up |
| 14.357 | cable | switch1:eth4 up at both ends, seen at host3:eth1 after 2 ms |
| 14.880 | host1 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:60:32:02 → 00:00:00:00:00:00; between 13.879 and 14.945 s |
| 14.880 | host3 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:60:32:04 → 00:00:00:00:00:00; between 13.880 and 14.930 s |
| 14.881 | host2 eth1 | carrier no → yes, aggregator 1 → 2, partner system 52:54:00:60:32:03 → 00:00:00:00:00:00; between 13.880 and 14.927 s |
| 14.883 | switch1 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.093 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.880 | switch2 MLAG | mlag-state connected, mlag-active-role primary |
| 15.880 | host1 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:60:32:02; between 14.879 and 15.934 s |
| 15.881 | host3 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:60:32:04; between 14.880 and 15.927 s |
| 15.881 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:60:32:03; between 14.880 and 15.935 s |
| 16.324 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 16.324 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 16.324 | switch1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 17.784 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth2 0 of 2, host3:eth1 0 of 2, host3:eth2 2 of 2; lost replies seen at host1:eth1 2 of 2, host1:eth2 0 of 2, host2:eth2 0 of 2, host3:eth1 2 of 2, host3:eth2 0 of 2 |
| 17.880 | host1 eth1 | eligible no → yes; between 16.880 and 17.929 s |
| 17.881 | host2 eth1 | eligible no → yes; between 16.881 and 17.928 s |
| 18.881 | host3 eth1 | eligible no → yes; between 17.880 and 18.930 s |
| 20.336 | recovery | full lab state after reboot of switch1: pass |
| 25.337 | state | MLAG-state sampling stopped |
| 25.337 | state | host-bond sampling stopped |
| 25.337 | steps | last step ended |
| 26.178 | state | check after the steps: pass |
| 26.178 | state | Both switches show MLAG connected. pass |
| 26.178 | state | Both switches run with spanning tree off. pass |
| 26.178 | state | Both cables of every host are eligible in its LACP bond. pass |
| 26.178 | streams | measurement ended; captures wait for final replies |
| 26.690 | stopped | captures and streams stopped |
| 26.732 | switch1 log | script,info networka switch-reboot-cables-down end |
| 26.752 | switch2 log | script,info networka switch-reboot-cables-down end |
| 26.755 | switch log | marker 'networka switch-reboot-cables-down end' written on switch1, switch2 |
