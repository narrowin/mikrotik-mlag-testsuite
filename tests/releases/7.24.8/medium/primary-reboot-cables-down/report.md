# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch lacp\_member: expected {"actor": {"synchronization": true, "collecting": true, "distributing": true}, "partner": {"synchronization": true, "collecting": true, "distributing": true}}, observed {"actor": {"synchronization": false, "collecting": false, "distributing": false}, "partner": {"synchronization": true, "collecting": false, "distributing": false}}; host2 bond\_member: expected {"carrier": true, "eligible": true}, observed {"carrier": true, "eligible": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -301.365 | access-switch log | script,info networka access-uplink-member-loss start |
| -301.333 | switch1 log | script,info networka access-uplink-member-loss start |
| -301.301 | switch2 log | script,info networka access-uplink-member-loss start |
| -292.341 | switch1 log | interface,info access-switch link down |
| -291.744 | access-switch log | interface,info ether2 link down |
| -291.595 | switch1 log | interface,info ether3 link down |
| -284.311 | switch1 log | interface,info access-switch link up |
| -283.744 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| -283.599 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| -229.723 | access-switch log | script,info networka access-uplink-member-loss end |
| -229.690 | switch1 log | script,info networka access-uplink-member-loss end |
| -229.667 | switch2 log | script,info networka access-uplink-member-loss end |
| -226.850 | access-switch log | script,info networka baseline start |
| -226.819 | switch1 log | script,info networka baseline start |
| -226.792 | switch2 log | script,info networka baseline start |
| -215.363 | access-switch log | script,info networka baseline end |
| -215.315 | switch1 log | script,info networka baseline end |
| -215.293 | switch2 log | script,info networka baseline end |
| -212.168 | access-switch log | script,info networka primary-power-loss start |
| -212.133 | switch1 log | script,info networka primary-power-loss start |
| -212.092 | switch2 log | script,info networka primary-power-loss start |
| -202.838 | switch2 log | interface,info ether2 link down |
| -202.836 | switch2 log | bridge,warning "bridge" peer link down |
| -202.676 | access-switch log | interface,info ether2 link down |
| -182.658 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| -181.827 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| -167.435 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea5:3600 via rest-api |
| -1.626 | access-switch log | script,info networka primary-power-loss end |
| -1.396 | switch1 log | script,info networka primary-power-loss end |
| -1.363 | switch2 log | script,info networka primary-power-loss end |
| 0.000 | test | primary-reboot-cables-down started in lab medium-mlag |
| 0.484 | state | lab state before the test, try 1: fail |
| 5.725 | state | lab state before the test, try 2: fail |
| 10.954 | state | lab state before the test, try 3: fail |
| 16.195 | state | lab state before the test, try 4: fail |
| 21.436 | state | lab state before the test, try 5: fail |
| 26.671 | state | lab state before the test, try 6: fail |
| 31.902 | state | lab state before the test, try 7: fail |
| 37.131 | state | lab state before the test, try 8: fail |
| 42.362 | state | lab state before the test, try 9: fail |
| 47.592 | state | lab state before the test, try 10: fail |
| 52.822 | state | lab state before the test, try 11: fail |
| 58.052 | state | lab state before the test, try 12: fail |
| 63.283 | state | lab state before the test, try 13: fail |
| 68.514 | state | lab state before the test, try 14: fail |
| 73.744 | state | lab state before the test, try 15: fail |
| 78.974 | state | lab state before the test, try 16: fail |
| 84.204 | state | lab state before the test, try 17: fail |
| 89.444 | state | lab state before the test, try 18: fail |
| 94.685 | state | lab state before the test, try 19: fail |
| 99.916 | state | lab state before the test, try 20: fail |
| 105.146 | state | lab state before the test, try 21: fail |
| 110.376 | state | lab state before the test, try 22: fail |
| 115.606 | state | lab state before the test, try 23: fail |
| 120.001 | state | start deadline of 120 s passed |
| 120.001 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.022 | access-switch log | script,info networka primary-reboot-cables-down end |
| 120.045 | switch1 log | script,info networka primary-reboot-cables-down end |
| 120.067 | switch2 log | script,info networka primary-reboot-cables-down end |
| 120.069 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
