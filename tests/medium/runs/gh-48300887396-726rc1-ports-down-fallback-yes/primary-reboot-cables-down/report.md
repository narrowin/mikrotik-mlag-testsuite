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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 9 at one ping every 100 ms | 0.415009 to 0.62403 s | pass |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 10 at one ping every 100 ms | 0.408441 to 0.61704 s | pass |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 8 at one ping every 100 ms | 0.312034 to 0.523802 s | pass |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 6 at one ping every 100 ms | 0.209004 to 0.415985 s | fail |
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

- Uptime before dispatch was 57 s. The switch reported 9 s at +12.264 s.
- QEMU reported the switch's reset at +0.315276 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.43186 s.
- The switch started its port behind switch1:eth1 at +7.15512 s, and that cable was up at both ends by +7.21357 s.
- The switch started its port behind switch1:eth2 at +7.15568 s, and that cable was up at both ends by +7.21926 s.
- The switch started its port behind switch1:eth3 at +7.16293 s, and that cable was up at both ends by +7.20806 s.
- Full lab state was pass at +18.6891 s, against a 60 s limit.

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

- switch1 · 41 samples, 2 unreachable, longest interval 5.00535 s.
- switch2 · 47 samples, 0 unreachable, longest interval 1.00037 s.
- access-switch · 47 samples, 0 unreachable, longest interval 1.00011 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: access-switch None at 8.631 s; first unreachable sample: switch1 at 8.632 s; traffic back: host1-to-host2 at 9.035 s, host2-to-host1 at 9.028 s, host1-via-switch1-to-host2 at 8.940 s, host1-via-switch2-to-host2 at 8.940 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (access-switch None, switch1 connected, switch2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.369 | 3.631 | 72 | 64 |
| switch1 | ether2 | -0.369 | 3.631 | 33 | 33 |
| switch1 | ether3 | -0.369 | 3.631 | 125 | 49 |
| switch1 | ether4 | -0.369 | 3.631 | 54 | 117 |
| switch1 | access-switch | -0.369 | 3.631 | 125 | 49 |
| switch1 | host2 | -0.369 | 3.631 | 54 | 117 |
| switch1 | lo | -0.369 | 3.631 | 1 | 1 |
| switch1 | mgmt | -0.369 | 3.631 | 74 | 66 |
| switch2 | ether1 | -0.369 | 3.632 | 71 | 63 |
| switch2 | ether2 | -0.369 | 3.632 | 33 | 33 |
| switch2 | ether3 | -0.369 | 3.632 | 51 | 123 |
| switch2 | ether4 | -0.369 | 3.632 | 128 | 47 |
| switch2 | access-switch | -0.369 | 3.632 | 51 | 123 |
| switch2 | host2 | -0.369 | 3.632 | 128 | 47 |
| switch2 | lo | -0.369 | 3.632 | 1 | 1 |
| switch2 | mgmt | -0.369 | 3.632 | 73 | 65 |
| access-switch | ether1 | -0.370 | 3.631 | 68 | 58 |
| access-switch | ether2 | -0.370 | 3.631 | 50 | 127 |
| access-switch | ether3 | -0.370 | 3.631 | 123 | 51 |
| access-switch | ether4 | -0.370 | 3.631 | 160 | 149 |
| access-switch | lo | -0.370 | 3.631 | 1 | 1 |
| access-switch | mgmt | -0.370 | 3.631 | 70 | 59 |
| access-switch | uplink | -0.370 | 3.631 | 173 | 178 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.631 | 7.631 | 34 | 28 |
| switch1 | ether2 | 3.631 | 7.631 | 12 | 12 |
| switch1 | ether3 | 3.631 | 7.631 | 120 | 45 |
| switch1 | ether4 | 3.631 | 7.631 | 44 | 120 |
| switch1 | access-switch | 3.631 | 7.631 | 120 | 45 |
| switch1 | host2 | 3.631 | 7.631 | 44 | 120 |
| switch1 | mgmt | 3.631 | 7.631 | 34 | 27 |
| switch2 | ether1 | 3.632 | 7.632 | 34 | 27 |
| switch2 | ether2 | 3.632 | 7.632 | 12 | 12 |
| switch2 | ether3 | 3.632 | 7.632 | 42 | 121 |
| switch2 | ether4 | 3.632 | 7.632 | 120 | 43 |
| switch2 | access-switch | 3.632 | 7.632 | 42 | 121 |
| switch2 | host2 | 3.632 | 7.632 | 120 | 43 |
| switch2 | mgmt | 3.632 | 7.632 | 34 | 27 |
| access-switch | ether1 | 3.631 | 7.631 | 32 | 28 |
| access-switch | ether2 | 3.631 | 7.631 | 45 | 120 |
| access-switch | ether3 | 3.631 | 7.631 | 122 | 43 |
| access-switch | ether4 | 3.631 | 7.631 | 157 | 159 |
| access-switch | mgmt | 3.631 | 7.631 | 32 | 28 |
| access-switch | uplink | 3.631 | 7.631 | 167 | 163 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.631 | 42.956 | 342 | 282 |
| switch1 | ether2 | 7.631 | 42.956 | 70 | 72 |
| switch1 | ether3 | 7.631 | 42.956 | 511 | 190 |
| switch1 | ether4 | 7.631 | 42.956 | 189 | 508 |
| switch1 | access-switch | 7.631 | 42.956 | 511 | 190 |
| switch1 | bridge | 7.631 | 42.956 | 9 | 0 |
| switch1 | host2 | 7.631 | 42.956 | 189 | 508 |
| switch1 | lo | 7.631 | 42.956 | 1 | 1 |
| switch1 | mgmt | 7.631 | 42.956 | 311 | 259 |
| switch2 | ether1 | 7.632 | 42.636 | 309 | 278 |
| switch2 | ether2 | 7.632 | 42.636 | 75 | 76 |
| switch2 | ether3 | 7.632 | 42.636 | 848 | 1204 |
| switch2 | ether4 | 7.632 | 42.636 | 1196 | 848 |
| switch2 | access-switch | 7.632 | 42.636 | 848 | 1204 |
| switch2 | bridge | 7.632 | 42.636 | 4 | 0 |
| switch2 | host2 | 7.632 | 42.636 | 1196 | 848 |
| switch2 | lo | 7.632 | 42.636 | 1 | 1 |
| switch2 | mgmt | 7.632 | 42.636 | 310 | 275 |
| access-switch | ether1 | 7.631 | 42.634 | 303 | 265 |
| access-switch | ether2 | 7.631 | 42.634 | 206 | 549 |
| access-switch | ether3 | 7.631 | 42.634 | 1204 | 848 |
| access-switch | ether4 | 7.631 | 42.634 | 1332 | 1345 |
| access-switch | lo | 7.631 | 42.634 | 1 | 1 |
| access-switch | mgmt | 7.631 | 42.634 | 305 | 264 |
| access-switch | uplink | 7.631 | 42.634 | 1410 | 1397 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 42.956 | 45.957 | 25 | 21 |
| switch1 | ether2 | 42.956 | 45.957 | 8 | 8 |
| switch1 | ether3 | 42.956 | 45.957 | 89 | 32 |
| switch1 | ether4 | 42.956 | 45.957 | 31 | 89 |
| switch1 | access-switch | 42.956 | 45.957 | 89 | 32 |
| switch1 | host2 | 42.956 | 45.957 | 31 | 89 |
| switch1 | mgmt | 42.956 | 45.957 | 25 | 21 |
| switch2 | ether1 | 42.636 | 45.636 | 24 | 24 |
| switch2 | ether2 | 42.636 | 45.636 | 8 | 13 |
| switch2 | ether3 | 42.636 | 45.636 | 32 | 89 |
| switch2 | ether4 | 42.636 | 45.636 | 89 | 32 |
| switch2 | access-switch | 42.636 | 45.636 | 32 | 89 |
| switch2 | host2 | 42.636 | 45.636 | 89 | 32 |
| switch2 | mgmt | 42.636 | 45.636 | 24 | 24 |
| access-switch | ether1 | 42.634 | 45.635 | 29 | 20 |
| access-switch | ether2 | 42.634 | 45.635 | 31 | 94 |
| access-switch | ether3 | 42.634 | 45.635 | 89 | 32 |
| access-switch | ether4 | 42.634 | 45.635 | 119 | 115 |
| access-switch | mgmt | 42.634 | 45.635 | 29 | 20 |
| access-switch | uplink | 42.634 | 45.635 | 120 | 126 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 464 samples, 0 unreachable, longest interval 0.119085 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.068 | 4.237 | 131 | 48 |
| host2 | eth2 | -0.068 | 4.237 | 49 | 137 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.237 | 8.141 | 117 | 43 |
| host2 | eth2 | 4.237 | 8.141 | 42 | 118 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.141 | 43.014 | 541 | 205 |
| host2 | eth2 | 8.141 | 43.014 | 849 | 1194 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 43.014 | 46.017 | 90 | 37 |
| host2 | eth2 | 43.014 | 46.017 | 31 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.815 | test | primary-reboot-cables-down started in lab medium-mlag |
| -6.269 | state | lab state before the test, try 1: fail |
| -1.037 | state | lab state before the test, try 2: pass |
| -1.009 | access-switch log | script,info networka primary-reboot-cables-down start |
| -0.970 | switch1 log | script,info networka primary-reboot-cables-down start |
| -0.920 | switch2 log | script,info networka primary-reboot-cables-down start |
| -0.918 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.371 | state | check before the steps: pass |
| -0.371 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.371 | state | All three switches run with spanning tree off. pass |
| -0.371 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.371 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.370 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.370 | state | watching host bonds on host2 |
| -0.370 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.369 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.369 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:af:c2:03 |
| -0.369 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:af:c2:03 |
| -0.369 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.102 | capture | started at access-switch:eth1 |
| -0.102 | capture | started at access-switch:eth2 |
| -0.102 | capture | started at host1:eth1 |
| -0.102 | capture | started at host1:via-switch1 |
| -0.102 | capture | started at host1:via-switch2 |
| -0.102 | capture | started at host2:bond0 |
| -0.102 | capture | started at host2:eth1 |
| -0.102 | capture | started at host2:eth2 |
| -0.102 | capture | started at switch1:eth1 |
| -0.102 | capture | started at switch2:eth1 |
| -0.047 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.043 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.040 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.036 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.241 | quiet window | clean |
| 4.241 | step | Baseline |
| 8.241 | step | Reboot switch1 with its cables down |
| 8.363 | reboot | dispatching the reboot to switch1 |
| 8.420 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.420 | reboot | switch1 command returned: accepted |
| 8.421 | switch2 log | bridge,warning "bridge" peer link down |
| 8.422 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.423 | switch1 log | bridge,warning "bridge" peer link down |
| 8.620 | host1-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.415 to 0.624 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 1 of 5, access-switch:eth2 3 of 5, host2:eth1 0 of 5, host2:eth2 1 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5; lost replies seen at access-switch:eth1 0 of 5, access-switch:eth2 0 of 5, host2:eth1 1 of 5, host2:eth2 0 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 8.620 | host2-to-host1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.408 to 0.617 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 5, access-switch:eth2 0 of 5, host2:eth1 2 of 5, host2:eth2 1 of 5, switch1:eth1 0 of 5, switch2:eth1 0 of 5 |
| 8.628 | host1-via-switch1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.524 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 4, access-switch:eth2 1 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4, switch1:eth1 0 of 4, switch2:eth1 0 of 4 |
| 8.632 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.633 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.679 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.731 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 3, access-switch:eth2 1 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.742 | host2 eth1 | carrier yes → no; between 8.641 and 8.791 s |
| 8.742 | host2 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:af:c2:03 → 52:54:00:b3:0c:03; between 8.641 and 8.791 s |
| 8.785 | cable | switch1:eth3 set down |
| 8.789 | cable | switch1:eth1 set down |
| 8.790 | cable | switch1:eth1 down at both ends |
| 8.793 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 8 ms |
| 8.795 | cable | switch1:eth2 set down |
| 8.795 | cable | switch1:eth2 down at both ends |
| 8.842 | host2 eth1 | eligible yes → no; between 8.741 and 8.907 s |
| 9.042 | host2 eth2 | eligible no → yes; between 8.942 and 9.097 s |
| 9.656 | access-switch log | interface,info ether2 link down |
| 9.719 | switch2 log | interface,info ether2 link down |
| 14.637 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.519 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.519 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.526 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.549 | host2 eth1 | carrier no → yes; between 15.448 and 15.615 s |
| 15.566 | cable | switch1:eth3 set up |
| 15.572 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 5 ms |
| 15.577 | cable | switch1:eth1 set up |
| 15.577 | cable | switch1:eth1 up at both ends |
| 15.583 | cable | switch1:eth2 set up |
| 15.583 | cable | switch1:eth2 up at both ends |
| 15.648 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 15.649 | host2 eth1 | partner system 52:54:00:af:c2:03 → 00:00:00:00:00:00; between 15.548 and 15.714 s |
| 15.729 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 21.324 | recovery | full lab state after reboot of switch1: fail |
| 21.519 | switch1 log | bridge,warning "bridge" peer link down |
| 23.435 | switch1 log | interface,info access-switch link up |
| 23.443 | switch1 log | interface,info host2 link up |
| 23.480 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:af:c2:03; between 23.379 and 23.529 s |
| 23.522 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.522 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.580 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 3 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 23.580 | host2 eth2 | partner system 52:54:00:b3:0c:03 → 52:54:00:af:c2:03; between 23.479 and 23.626 s |
| 23.595 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 23.603 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 23.603 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 23.634 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.680 | host2 eth2 | aggregator 2 → 1; between 23.580 and 23.745 s |
| 23.954 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.867 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 25.883 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.891 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 26.083 | host2 eth1 | eligible no → yes; between 25.982 and 26.128 s |
| 27.053 | recovery | full lab state after reboot of switch1: pass |
| 43.053 | step | Reboot recovery |
| 46.054 | state | MLAG-state sampling stopped |
| 46.082 | state | host-bond sampling stopped |
| 46.082 | steps | last step ended |
| 47.200 | state | check after the steps: pass |
| 47.200 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.200 | state | All three switches run with spanning tree off. pass |
| 47.200 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.200 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.200 | streams | measurement ended; captures wait for final replies |
| 47.713 | stopped | captures and streams stopped |
| 47.752 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.793 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.824 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.827 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
