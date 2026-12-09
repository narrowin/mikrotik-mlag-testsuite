# FAIL — secondary-power-loss

Withdraw all data links of switch2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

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
| switch2 power lost | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch2 power lost | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch2 power lost | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| switch2 power lost | host1:via-switch2 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch2 power restored | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch2 power restored | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| switch2 power restored | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| switch2 power restored | host1:via-switch2 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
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
| -544.301 | access-switch log | script,info networka access-uplink-member-loss start |
| -544.269 | switch1 log | script,info networka access-uplink-member-loss start |
| -544.237 | switch2 log | script,info networka access-uplink-member-loss start |
| -535.277 | switch1 log | interface,info access-switch link down |
| -534.680 | access-switch log | interface,info ether2 link down |
| -534.531 | switch1 log | interface,info ether3 link down |
| -527.247 | switch1 log | interface,info access-switch link up |
| -526.680 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| -526.535 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| -472.659 | access-switch log | script,info networka access-uplink-member-loss end |
| -472.625 | switch1 log | script,info networka access-uplink-member-loss end |
| -472.603 | switch2 log | script,info networka access-uplink-member-loss end |
| -469.786 | access-switch log | script,info networka baseline start |
| -469.755 | switch1 log | script,info networka baseline start |
| -469.728 | switch2 log | script,info networka baseline start |
| -458.298 | access-switch log | script,info networka baseline end |
| -458.251 | switch1 log | script,info networka baseline end |
| -458.229 | switch2 log | script,info networka baseline end |
| -455.104 | access-switch log | script,info networka primary-power-loss start |
| -455.069 | switch1 log | script,info networka primary-power-loss start |
| -455.028 | switch2 log | script,info networka primary-power-loss start |
| -445.774 | switch2 log | interface,info ether2 link down |
| -445.772 | switch2 log | bridge,warning "bridge" peer link down |
| -445.612 | access-switch log | interface,info ether2 link down |
| -425.594 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| -424.763 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| -410.371 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea5:3600 via rest-api |
| -244.562 | access-switch log | script,info networka primary-power-loss end |
| -244.331 | switch1 log | script,info networka primary-power-loss end |
| -244.298 | switch2 log | script,info networka primary-power-loss end |
| -122.913 | access-switch log | script,info networka primary-reboot-cables-down end |
| -122.891 | switch1 log | script,info networka primary-reboot-cables-down end |
| -122.869 | switch2 log | script,info networka primary-reboot-cables-down end |
| -1.444 | access-switch log | script,info networka primary-reboot end |
| -1.422 | switch1 log | script,info networka primary-reboot end |
| -1.397 | switch2 log | script,info networka primary-reboot end |
| 0.000 | test | secondary-power-loss started in lab medium-mlag |
| 0.503 | state | lab state before the test, try 1: fail |
| 5.733 | state | lab state before the test, try 2: fail |
| 10.973 | state | lab state before the test, try 3: fail |
| 16.213 | state | lab state before the test, try 4: fail |
| 21.444 | state | lab state before the test, try 5: fail |
| 26.684 | state | lab state before the test, try 6: fail |
| 31.916 | state | lab state before the test, try 7: fail |
| 37.145 | state | lab state before the test, try 8: fail |
| 42.374 | state | lab state before the test, try 9: fail |
| 47.604 | state | lab state before the test, try 10: fail |
| 52.844 | state | lab state before the test, try 11: fail |
| 58.074 | state | lab state before the test, try 12: fail |
| 63.304 | state | lab state before the test, try 13: fail |
| 68.545 | state | lab state before the test, try 14: fail |
| 73.785 | state | lab state before the test, try 15: fail |
| 79.026 | state | lab state before the test, try 16: fail |
| 84.266 | state | lab state before the test, try 17: fail |
| 89.496 | state | lab state before the test, try 18: fail |
| 94.726 | state | lab state before the test, try 19: fail |
| 99.955 | state | lab state before the test, try 20: fail |
| 105.195 | state | lab state before the test, try 21: fail |
| 110.435 | state | lab state before the test, try 22: fail |
| 115.664 | state | lab state before the test, try 23: fail |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.000 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.023 | access-switch log | script,info networka secondary-power-loss end |
| 120.044 | switch1 log | script,info networka secondary-power-loss end |
| 120.067 | switch2 log | script,info networka secondary-power-loss end |
| 120.069 | switch log | marker 'networka secondary-power-loss end' written on access-switch, switch1, switch2 |
