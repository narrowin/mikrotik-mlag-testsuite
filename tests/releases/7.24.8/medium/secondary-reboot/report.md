# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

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
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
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
| -665.707 | access-switch log | script,info networka access-uplink-member-loss start |
| -665.676 | switch1 log | script,info networka access-uplink-member-loss start |
| -665.644 | switch2 log | script,info networka access-uplink-member-loss start |
| -656.684 | switch1 log | interface,info access-switch link down |
| -656.087 | access-switch log | interface,info ether2 link down |
| -655.938 | switch1 log | interface,info ether3 link down |
| -648.654 | switch1 log | interface,info access-switch link up |
| -648.087 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| -647.942 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| -594.066 | access-switch log | script,info networka access-uplink-member-loss end |
| -594.032 | switch1 log | script,info networka access-uplink-member-loss end |
| -594.010 | switch2 log | script,info networka access-uplink-member-loss end |
| -591.193 | access-switch log | script,info networka baseline start |
| -591.162 | switch1 log | script,info networka baseline start |
| -591.135 | switch2 log | script,info networka baseline start |
| -579.705 | access-switch log | script,info networka baseline end |
| -579.658 | switch1 log | script,info networka baseline end |
| -579.636 | switch2 log | script,info networka baseline end |
| -576.511 | access-switch log | script,info networka primary-power-loss start |
| -576.476 | switch1 log | script,info networka primary-power-loss start |
| -576.435 | switch2 log | script,info networka primary-power-loss start |
| -567.181 | switch2 log | interface,info ether2 link down |
| -567.178 | switch2 log | bridge,warning "bridge" peer link down |
| -567.019 | access-switch log | interface,info ether2 link down |
| -547.000 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| -546.170 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| -531.778 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea5:3600 via rest-api |
| -365.969 | access-switch log | script,info networka primary-power-loss end |
| -365.738 | switch1 log | script,info networka primary-power-loss end |
| -365.705 | switch2 log | script,info networka primary-power-loss end |
| -244.320 | access-switch log | script,info networka primary-reboot-cables-down end |
| -244.298 | switch1 log | script,info networka primary-reboot-cables-down end |
| -244.276 | switch2 log | script,info networka primary-reboot-cables-down end |
| -122.851 | access-switch log | script,info networka primary-reboot end |
| -122.829 | switch1 log | script,info networka primary-reboot end |
| -122.804 | switch2 log | script,info networka primary-reboot end |
| -1.384 | access-switch log | script,info networka secondary-power-loss end |
| -1.363 | switch1 log | script,info networka secondary-power-loss end |
| -1.340 | switch2 log | script,info networka secondary-power-loss end |
| 0.000 | test | secondary-reboot started in lab medium-mlag |
| 0.517 | state | lab state before the test, try 1: fail |
| 5.749 | state | lab state before the test, try 2: fail |
| 10.990 | state | lab state before the test, try 3: fail |
| 16.220 | state | lab state before the test, try 4: fail |
| 21.449 | state | lab state before the test, try 5: fail |
| 26.689 | state | lab state before the test, try 6: fail |
| 31.919 | state | lab state before the test, try 7: fail |
| 37.159 | state | lab state before the test, try 8: fail |
| 42.388 | state | lab state before the test, try 9: fail |
| 47.633 | state | lab state before the test, try 10: fail |
| 52.854 | state | lab state before the test, try 11: fail |
| 58.085 | state | lab state before the test, try 12: fail |
| 63.325 | state | lab state before the test, try 13: fail |
| 68.565 | state | lab state before the test, try 14: fail |
| 73.794 | state | lab state before the test, try 15: fail |
| 79.035 | state | lab state before the test, try 16: fail |
| 84.255 | state | lab state before the test, try 17: fail |
| 89.496 | state | lab state before the test, try 18: fail |
| 94.725 | state | lab state before the test, try 19: fail |
| 99.971 | state | lab state before the test, try 20: fail |
| 105.212 | state | lab state before the test, try 21: fail |
| 110.456 | state | lab state before the test, try 22: fail |
| 115.686 | state | lab state before the test, try 23: fail |
| 120.001 | state | start deadline of 120 s passed |
| 120.001 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.023 | access-switch log | script,info networka secondary-reboot end |
| 120.046 | switch1 log | script,info networka secondary-reboot end |
| 120.067 | switch2 log | script,info networka secondary-reboot end |
| 120.069 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
