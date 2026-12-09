# ERROR — primary-power-loss

Withdraw all data links of switch1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- The run stopped: Switch recovery exceeded 180 s.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| switch1 power lost | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power lost | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch1 power lost | host1:via-switch1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power lost | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| switch1 power restored | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power restored | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch1 power restored | host1:via-switch1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch1 power restored | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.295 | test | primary-power-loss started in lab medium-mlag |
| -0.783 | state | lab state before the test, try 1: pass |
| -0.745 | access-switch log | script,info networka primary-power-loss start |
| -0.710 | switch1 log | script,info networka primary-power-loss start |
| -0.669 | switch2 log | script,info networka primary-power-loss start |
| -0.665 | switch log | marker 'networka primary-power-loss start' written on access-switch, switch1, switch2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.119 | state | All three switches run with spanning tree off. pass |
| -0.119 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.119 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.061 | capture | started at access-switch:eth1 |
| -0.061 | capture | started at access-switch:eth2 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:via-switch1 |
| -0.061 | capture | started at host1:via-switch2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.008 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.006 | quiet window | clean |
| 4.007 | step | Baseline |
| 8.007 | step | switch1 power lost |
| 8.224 | power | cutting power to switch1 |
| 8.568 | power | switch1 off and all data cables down |
| 8.586 | switch2 log | interface,info ether2 link down |
| 8.588 | switch2 log | bridge,warning "bridge" peer link down |
| 8.748 | access-switch log | interface,info ether2 link down |
| 28.568 | step | switch1 power restored |
| 28.606 | power | restoring power to switch1 |
| 28.766 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.373 | power | switch1 running and all data cables up |
| 29.596 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 43.988 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea5:3600 via rest-api |
| 45.337 | recovery | full lab state after the power loss of switch1: fail |
| 50.852 | recovery | full lab state after the power loss of switch1: fail |
| 56.357 | recovery | full lab state after the power loss of switch1: fail |
| 61.874 | recovery | full lab state after the power loss of switch1: fail |
| 67.391 | recovery | full lab state after the power loss of switch1: fail |
| 72.896 | recovery | full lab state after the power loss of switch1: fail |
| 78.424 | recovery | full lab state after the power loss of switch1: fail |
| 83.939 | recovery | full lab state after the power loss of switch1: fail |
| 89.444 | recovery | full lab state after the power loss of switch1: fail |
| 94.970 | recovery | full lab state after the power loss of switch1: fail |
| 100.477 | recovery | full lab state after the power loss of switch1: fail |
| 105.982 | recovery | full lab state after the power loss of switch1: fail |
| 111.496 | recovery | full lab state after the power loss of switch1: fail |
| 117.004 | recovery | full lab state after the power loss of switch1: fail |
| 122.509 | recovery | full lab state after the power loss of switch1: fail |
| 128.025 | recovery | full lab state after the power loss of switch1: fail |
| 133.542 | recovery | full lab state after the power loss of switch1: fail |
| 139.048 | recovery | full lab state after the power loss of switch1: fail |
| 144.564 | recovery | full lab state after the power loss of switch1: fail |
| 150.080 | recovery | full lab state after the power loss of switch1: fail |
| 155.585 | recovery | full lab state after the power loss of switch1: fail |
| 161.091 | recovery | full lab state after the power loss of switch1: fail |
| 166.596 | recovery | full lab state after the power loss of switch1: fail |
| 172.102 | recovery | full lab state after the power loss of switch1: fail |
| 177.610 | recovery | full lab state after the power loss of switch1: fail |
| 183.126 | recovery | full lab state after the power loss of switch1: fail |
| 188.642 | recovery | full lab state after the power loss of switch1: fail |
| 194.167 | recovery | full lab state after the power loss of switch1: fail |
| 199.661 | recovery | full lab state after the power loss of switch1: fail |
| 205.177 | recovery | full lab state after the power loss of switch1: fail |
| 209.250 | recovery | restored power and cables after an interrupted action on switch1 |
| 209.250 | streams | measurement ended; captures wait for final replies |
| 209.768 | stopped | captures and streams stopped |
| 209.768 | run error | Switch recovery exceeded 180 s. |
| 209.797 | access-switch log | script,info networka primary-power-loss end |
| 210.028 | switch1 log | script,info networka primary-power-loss end |
| 210.061 | switch2 log | script,info networka primary-power-loss end |
| 210.066 | switch log | marker 'networka primary-power-loss end' written on access-switch, switch1, switch2 |
