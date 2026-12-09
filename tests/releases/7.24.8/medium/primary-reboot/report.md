# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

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
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot switch1 | host1:via-switch1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch1 | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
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
| -422.835 | access-switch log | script,info networka access-uplink-member-loss start |
| -422.804 | switch1 log | script,info networka access-uplink-member-loss start |
| -422.772 | switch2 log | script,info networka access-uplink-member-loss start |
| -413.811 | switch1 log | interface,info access-switch link down |
| -413.214 | access-switch log | interface,info ether2 link down |
| -413.066 | switch1 log | interface,info ether3 link down |
| -405.781 | switch1 log | interface,info access-switch link up |
| -405.214 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| -405.069 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| -351.194 | access-switch log | script,info networka access-uplink-member-loss end |
| -351.160 | switch1 log | script,info networka access-uplink-member-loss end |
| -351.137 | switch2 log | script,info networka access-uplink-member-loss end |
| -348.320 | access-switch log | script,info networka baseline start |
| -348.290 | switch1 log | script,info networka baseline start |
| -348.263 | switch2 log | script,info networka baseline start |
| -336.833 | access-switch log | script,info networka baseline end |
| -336.785 | switch1 log | script,info networka baseline end |
| -336.763 | switch2 log | script,info networka baseline end |
| -333.638 | access-switch log | script,info networka primary-power-loss start |
| -333.604 | switch1 log | script,info networka primary-power-loss start |
| -333.562 | switch2 log | script,info networka primary-power-loss start |
| -324.308 | switch2 log | interface,info ether2 link down |
| -324.306 | switch2 log | bridge,warning "bridge" peer link down |
| -324.146 | access-switch log | interface,info ether2 link down |
| -304.128 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| -303.298 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| -288.906 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea5:3600 via rest-api |
| -123.097 | access-switch log | script,info networka primary-power-loss end |
| -122.866 | switch1 log | script,info networka primary-power-loss end |
| -122.833 | switch2 log | script,info networka primary-power-loss end |
| -1.448 | access-switch log | script,info networka primary-reboot-cables-down end |
| -1.425 | switch1 log | script,info networka primary-reboot-cables-down end |
| -1.404 | switch2 log | script,info networka primary-reboot-cables-down end |
| 0.000 | test | primary-reboot started in lab medium-mlag |
| 0.503 | state | lab state before the test, try 1: fail |
| 5.733 | state | lab state before the test, try 2: fail |
| 10.963 | state | lab state before the test, try 3: fail |
| 16.193 | state | lab state before the test, try 4: fail |
| 21.423 | state | lab state before the test, try 5: fail |
| 26.653 | state | lab state before the test, try 6: fail |
| 31.894 | state | lab state before the test, try 7: fail |
| 37.134 | state | lab state before the test, try 8: fail |
| 42.364 | state | lab state before the test, try 9: fail |
| 47.604 | state | lab state before the test, try 10: fail |
| 52.834 | state | lab state before the test, try 11: fail |
| 58.055 | state | lab state before the test, try 12: fail |
| 63.289 | state | lab state before the test, try 13: fail |
| 68.518 | state | lab state before the test, try 14: fail |
| 73.759 | state | lab state before the test, try 15: fail |
| 78.988 | state | lab state before the test, try 16: fail |
| 84.218 | state | lab state before the test, try 17: fail |
| 89.448 | state | lab state before the test, try 18: fail |
| 94.678 | state | lab state before the test, try 19: fail |
| 99.898 | state | lab state before the test, try 20: fail |
| 105.138 | state | lab state before the test, try 21: fail |
| 110.383 | state | lab state before the test, try 22: fail |
| 115.613 | state | lab state before the test, try 23: fail |
| 120.001 | state | start deadline of 120 s passed |
| 120.001 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.021 | access-switch log | script,info networka primary-reboot end |
| 120.043 | switch1 log | script,info networka primary-reboot end |
| 120.068 | switch2 log | script,info networka primary-reboot end |
| 120.083 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
