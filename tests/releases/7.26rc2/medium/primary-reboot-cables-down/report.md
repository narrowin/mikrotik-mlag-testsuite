# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.519008 to 0.727003 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 6 at one ping every 100 ms | 0.519007 to 0.726999 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.520004 to 0.728169 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 6 at one ping every 100 ms | 0.520019 to 0.728026 s | fail |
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

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 47 s. The switch reported 8 s at +10.6976 s.
- QEMU reported the switch's reset at +0.283136 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.385328 s.
- The switch started its port behind switch1:eth1 at +5.618 s, and that cable was up at both ends by +5.67126 s.
- The switch started its port behind switch1:eth2 at +5.61868 s, and that cable was up at both ends by +5.66826 s.
- The switch started its port behind switch1:eth3 at +5.61962 s, and that cable was up at both ends by +5.66373 s.
- Full lab state was pass at +22.8537 s, against a 60 s limit.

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

- switch1 · 46 samples, 2 unreachable, longest interval 5.00565 s.
- switch2 · 51 samples, 0 unreachable, longest interval 1.00011 s.
- access-switch · 51 samples, 0 unreachable, longest interval 1.00082 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.867 s; first unreachable sample: switch1 at 8.868 s; traffic back: host1-to-host2 at 8.935 s, host2-to-host1 at 8.935 s, host1-via-switch1-to-host2 at 8.943 s, host1-via-switch2-to-host2 at 8.943 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch2 connected, switch1 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.133 | 3.867 | 119 | 84 |
| switch1 | ether2 | -0.133 | 3.867 | 18 | 18 |
| switch1 | ether3 | -0.133 | 3.867 | 120 | 45 |
| switch1 | ether4 | -0.133 | 3.867 | 44 | 121 |
| switch1 | access-switch | -0.133 | 3.867 | 120 | 45 |
| switch1 | host2 | -0.133 | 3.867 | 44 | 121 |
| switch1 | mgmt | -0.133 | 3.867 | 119 | 83 |
| switch2 | ether1 | -0.134 | 3.867 | 143 | 101 |
| switch2 | ether2 | -0.134 | 3.867 | 19 | 18 |
| switch2 | ether3 | -0.134 | 3.867 | 46 | 122 |
| switch2 | ether4 | -0.134 | 3.867 | 122 | 46 |
| switch2 | access-switch | -0.134 | 3.867 | 46 | 122 |
| switch2 | host2 | -0.134 | 3.867 | 122 | 46 |
| switch2 | mgmt | -0.134 | 3.867 | 142 | 100 |
| access-switch | ether1 | -0.133 | 3.867 | 49 | 41 |
| access-switch | ether2 | -0.133 | 3.867 | 42 | 118 |
| access-switch | ether3 | -0.133 | 3.867 | 118 | 43 |
| access-switch | ether4 | -0.133 | 3.867 | 152 | 152 |
| access-switch | mgmt | -0.133 | 3.867 | 50 | 40 |
| access-switch | uplink | -0.133 | 3.867 | 160 | 161 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.867 | 7.867 | 31 | 28 |
| switch1 | ether2 | 3.867 | 7.867 | 10 | 10 |
| switch1 | ether3 | 3.867 | 7.867 | 118 | 42 |
| switch1 | ether4 | 3.867 | 7.867 | 42 | 118 |
| switch1 | access-switch | 3.867 | 7.867 | 118 | 42 |
| switch1 | host2 | 3.867 | 7.867 | 42 | 118 |
| switch1 | mgmt | 3.867 | 7.867 | 30 | 28 |
| switch2 | ether1 | 3.867 | 7.867 | 31 | 27 |
| switch2 | ether2 | 3.867 | 7.867 | 10 | 10 |
| switch2 | ether3 | 3.867 | 7.867 | 41 | 118 |
| switch2 | ether4 | 3.867 | 7.867 | 117 | 42 |
| switch2 | access-switch | 3.867 | 7.867 | 41 | 118 |
| switch2 | host2 | 3.867 | 7.867 | 117 | 42 |
| switch2 | mgmt | 3.867 | 7.867 | 31 | 27 |
| access-switch | ether1 | 3.867 | 7.868 | 28 | 24 |
| access-switch | ether2 | 3.867 | 7.868 | 42 | 118 |
| access-switch | ether3 | 3.867 | 7.868 | 118 | 41 |
| access-switch | ether4 | 3.867 | 7.868 | 152 | 152 |
| access-switch | mgmt | 3.867 | 7.868 | 26 | 24 |
| access-switch | uplink | 3.867 | 7.868 | 160 | 159 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.867 | 46.114 | 387 | 328 |
| switch1 | ether2 | 7.867 | 46.114 | 76 | 70 |
| switch1 | ether3 | 7.867 | 46.114 | 617 | 226 |
| switch1 | ether4 | 7.867 | 46.114 | 223 | 610 |
| switch1 | access-switch | 7.867 | 46.114 | 617 | 226 |
| switch1 | bridge | 7.867 | 46.114 | 9 | 0 |
| switch1 | host2 | 7.867 | 46.114 | 223 | 610 |
| switch1 | lo | 7.867 | 46.114 | 2 | 2 |
| switch1 | mgmt | 7.867 | 46.114 | 360 | 308 |
| switch2 | ether1 | 7.867 | 46.871 | 363 | 323 |
| switch2 | ether2 | 7.867 | 46.871 | 76 | 86 |
| switch2 | ether3 | 7.867 | 46.871 | 904 | 1325 |
| switch2 | ether4 | 7.867 | 46.871 | 1324 | 903 |
| switch2 | access-switch | 7.867 | 46.871 | 904 | 1325 |
| switch2 | bridge | 7.867 | 46.871 | 4 | 0 |
| switch2 | host2 | 7.867 | 46.871 | 1324 | 903 |
| switch2 | lo | 7.867 | 46.871 | 1 | 1 |
| switch2 | mgmt | 7.867 | 46.871 | 365 | 321 |
| access-switch | ether1 | 7.868 | 46.872 | 340 | 316 |
| access-switch | ether2 | 7.868 | 46.872 | 245 | 665 |
| access-switch | ether3 | 7.868 | 46.872 | 1325 | 904 |
| access-switch | ether4 | 7.868 | 46.872 | 1502 | 1504 |
| access-switch | lo | 7.868 | 46.872 | 1 | 1 |
| access-switch | mgmt | 7.868 | 46.872 | 342 | 314 |
| access-switch | uplink | 7.868 | 46.872 | 1570 | 1569 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 46.114 | 49.114 | 24 | 23 |
| switch1 | ether2 | 46.114 | 49.114 | 11 | 11 |
| switch1 | ether3 | 46.114 | 49.114 | 90 | 32 |
| switch1 | ether4 | 46.114 | 49.114 | 32 | 90 |
| switch1 | access-switch | 46.114 | 49.114 | 90 | 32 |
| switch1 | host2 | 46.114 | 49.114 | 32 | 90 |
| switch1 | mgmt | 46.114 | 49.114 | 24 | 23 |
| switch2 | ether1 | 46.871 | 49.871 | 23 | 21 |
| switch2 | ether2 | 46.871 | 49.871 | 10 | 11 |
| switch2 | ether3 | 46.871 | 49.871 | 32 | 91 |
| switch2 | ether4 | 46.871 | 49.871 | 91 | 32 |
| switch2 | access-switch | 46.871 | 49.871 | 32 | 91 |
| switch2 | host2 | 46.871 | 49.871 | 91 | 32 |
| switch2 | mgmt | 46.871 | 49.871 | 23 | 21 |
| access-switch | ether1 | 46.872 | 49.872 | 23 | 22 |
| access-switch | ether2 | 46.872 | 49.872 | 31 | 90 |
| access-switch | ether3 | 46.872 | 49.872 | 91 | 32 |
| access-switch | ether4 | 46.872 | 49.872 | 117 | 117 |
| access-switch | mgmt | 46.872 | 49.872 | 23 | 22 |
| access-switch | uplink | 46.872 | 49.872 | 122 | 122 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 502 samples, 0 unreachable, longest interval 0.11939 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.033 | 4.073 | 121 | 43 |
| host2 | eth2 | -0.033 | 4.073 | 42 | 121 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.073 | 8.077 | 121 | 42 |
| host2 | eth2 | 4.073 | 8.077 | 43 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.077 | 47.061 | 655 | 242 |
| host2 | eth2 | 8.077 | 47.061 | 902 | 1322 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 47.061 | 50.064 | 88 | 36 |
| host2 | eth2 | 47.061 | 50.064 | 33 | 93 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.252 | test | primary-reboot-cables-down started in lab medium-mlag |
| -0.752 | state | lab state before the test, try 1: pass |
| -0.715 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.685 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.660 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.658 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.134 | state | check before the steps: pass |
| -0.134 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.134 | state | All three switches run with spanning tree off. pass |
| -0.134 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.134 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.134 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.134 | state | watching host bonds on host2 |
| -0.134 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.133 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.133 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fa:8f:03 |
| -0.133 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:fa:8f:03 |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.115 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.126 | quiet window | clean |
| 4.126 | step | Baseline |
| 8.126 | step | Reboot switch1 with its cables down |
| 8.239 | reboot | dispatching the reboot to switch1 |
| 8.270 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.271 | switch2 log | bridge,warning "bridge" peer link down |
| 8.273 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.273 | switch1 log | bridge,warning "bridge" peer link down |
| 8.274 | reboot | switch1 command returned: accepted |
| 8.377 | host2 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:fa:8f:03 → 52:54:00:92:c7:03; between 8.277 and 8.442 s |
| 8.416 | host1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.519 to 0.727 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 6, access-switch:eth2 3 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.416 | host2-to-host1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.519 to 0.727 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 6, access-switch:eth2 0 of 6, host2:eth1 2 of 6, host2:eth2 3 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.423 | host1-via-switch2-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 6, access-switch:eth2 3 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.423 | host1-via-switch1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 6, access-switch:eth2 2 of 6, host2:eth1 0 of 6, host2:eth2 0 of 6, switch1:eth1 0 of 6, switch2:eth1 0 of 6 |
| 8.522 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.578 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.477 and 8.633 s |
| 8.610 | cable | switch1:eth3 set down |
| 8.617 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 6 ms |
| 8.620 | cable | switch1:eth1 set down |
| 8.620 | cable | switch1:eth1 down at both ends |
| 8.624 | cable | switch1:eth2 set down |
| 8.624 | cable | switch1:eth2 down at both ends |
| 8.678 | host2 eth2 | eligible no → yes; between 8.577 and 8.732 s |
| 8.843 | switch2 log | interface,info ether2 link down |
| 8.867 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.868 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 9.364 | access-switch log | interface,info ether2 link down |
| 13.857 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.857 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.858 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.883 | host2 eth1 | carrier no → yes, partner system 52:54:00:fa:8f:03 → 00:00:00:00:00:00; between 13.782 and 13.938 s |
| 13.898 | cable | switch1:eth3 set up |
| 13.902 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 4 ms |
| 13.907 | cable | switch1:eth2 set up |
| 13.907 | cable | switch1:eth2 up at both ends |
| 13.910 | cable | switch1:eth1 set up |
| 13.910 | cable | switch1:eth1 up at both ends |
| 14.367 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.838 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.873 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.653 | recovery | full lab state after reboot of switch1: fail |
| 19.855 | switch1 log | bridge,warning "bridge" peer link down |
| 23.278 | switch1 log | interface,info access-switch link up |
| 23.283 | switch1 log | interface,info host2 link up |
| 23.411 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:fa:8f:03; between 23.310 and 23.461 s |
| 23.511 | host2 eth2 | partner system 52:54:00:92:c7:03 → 52:54:00:fa:8f:03; between 23.410 and 23.556 s |
| 23.611 | host2 eth2 | aggregator 1 → 2; between 23.511 and 23.676 s |
| 23.857 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.857 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.869 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.112 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.371 | recovery | full lab state after reboot of switch1: fail |
| 25.824 | host2 eth1 | eligible no → yes; between 25.724 and 25.871 s |
| 31.092 | recovery | full lab state after reboot of switch1: pass |
| 47.093 | step | Reboot recovery |
| 50.093 | state | MLAG-state sampling stopped |
| 50.113 | state | host-bond sampling stopped |
| 50.113 | steps | last step ended |
| 51.252 | state | check after the steps: pass |
| 51.252 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 51.252 | state | All three switches run with spanning tree off. pass |
| 51.252 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 51.252 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 51.252 | streams | measurement ended; captures wait for final replies |
| 51.765 | stopped | captures and streams stopped |
| 51.806 | access-switch log | script,info networka primary-reboot-cables-down end |
| 51.838 | switch1 log | script,info networka primary-reboot-cables-down end |
| 51.872 | switch2 log | script,info networka primary-reboot-cables-down end |
| 51.873 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
