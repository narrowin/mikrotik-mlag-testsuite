# PASS — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.40149 to 2.60608 s | pass |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 30 at one ping every 100 ms | 2.39907 to 2.61545 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 376 s. The switch reported 16 s at +23.7923 s.
- Full lab state was pass at +25.5701 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.718 | test | reboot-a-primary started in lab two-pair-strict-min-links-1 |
| -4.499 | switch-a1 log | system,error,critical login failure for user root from 172.30.116.1 via ssh |
| -4.497 | switch-a1 log | system,error,critical login failure for user admin from 172.30.116.1 via ssh |
| -4.117 | switch-a1 log | script,info networka reboot-a-primary start |
| -3.907 | switch-a2 log | system,error,critical login failure for user root from 172.30.116.1 via ssh |
| -3.905 | switch-a2 log | system,error,critical login failure for user admin from 172.30.116.1 via ssh |
| -3.514 | switch-a2 log | script,info networka reboot-a-primary start |
| -3.305 | switch-b1 log | system,error,critical login failure for user root from 172.30.116.1 via ssh |
| -3.303 | switch-b1 log | system,error,critical login failure for user admin from 172.30.116.1 via ssh |
| -2.900 | switch-b1 log | script,info networka reboot-a-primary start |
| -2.305 | switch-b2 log | script,info networka reboot-a-primary start |
| -2.300 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.741 | quiet window | clean |
| 3.741 | step | Baseline |
| 7.742 | step | Reboot switch-a1 |
| 7.787 | reboot | dispatching the reboot to switch-a1 |
| 7.841 | reboot | switch-a1 command returned: accepted |
| 8.182 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.401 to 2.606 s, request absent at destination |
| 8.264 | host2-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.399 to 2.615 s, reply absent at source, request absent at destination |
| 10.640 | switch-b1 log | interface,info inter-pair link down |
| 22.908 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 24.539 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 24.548 | switch-a2 log | bridge,warning "bridge" peer link down |
| 24.722 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.306 to 0.514 s, request absent at destination |
| 24.738 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.309 to 0.515 s, request absent at destination |
| 26.697 | switch-a1 log | interface,info inter-pair link up |
| 26.807 | switch-b1 log | interface,info inter-pair link up |
| 26.870 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.106 to 0.314 s, reply absent at source |
| 26.886 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 33.357 | recovery | full lab state after reboot of switch-a1: pass |
| 49.360 | step | Reboot recovery |
| 52.364 | steps | last step ended |
| 54.708 | state | check after the steps: pass |
| 54.708 | state | All four switches run RouterOS 7.26beta7. pass |
| 54.708 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 54.708 | state | All four switches run with spanning tree off. pass |
| 54.708 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 54.708 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 54.708 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 54.708 | state | Both cables of every host are eligible in its LACP bond. pass |
| 54.709 | streams | measurement ended; captures wait for final replies |
| 55.217 | stopped | captures and streams stopped |
| 55.248 | switch-a1 log | script,info networka reboot-a-primary end |
| 55.306 | switch-a2 log | script,info networka reboot-a-primary end |
| 55.353 | switch-b1 log | script,info networka reboot-a-primary end |
| 55.398 | switch-b2 log | script,info networka reboot-a-primary end |
| 55.403 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
