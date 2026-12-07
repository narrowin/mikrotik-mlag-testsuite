# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 68 at one ping every 100 ms | 6.55201 to 6.76 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 69 at one ping every 100 ms | 6.53602 to 6.74404 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 38 s. The switch reported 19 s at +21.3271 s.
- Full lab state was pass at +21.8497 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.297 | test | primary-reboot started in lab medium-mlag |
| -0.768 | state | lab state before the test, try 1: pass |
| -0.746 | access-switch log | script,info networka primary-reboot start |
| -0.705 | switch1 log | script,info networka primary-reboot start |
| -0.666 | switch2 log | script,info networka primary-reboot start |
| -0.661 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.109 | state | All three switches run with spanning tree off. pass |
| -0.109 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.109 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:eth1 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.834 | quiet window | clean |
| 3.834 | step | Baseline |
| 7.834 | step | Reboot switch1 |
| 7.903 | reboot | dispatching the reboot to switch1 |
| 7.945 | switch2 log | bridge,warning "bridge" peer rebooted |
| 7.946 | switch2 log | bridge,warning "bridge" peer link down |
| 7.946 | reboot | switch1 command returned: accepted |
| 7.947 | switch1 log | bridge,warning "bridge" peer disconnected |
| 7.948 | switch1 log | bridge,warning "bridge" peer link down |
| 8.107 | host1-to-host2 | 64 pings lost at one ping every 100 ms, traffic stopped for 6.552 to 6.76 s, reply absent at source, request absent at destination |
| 8.115 | host2-to-host1 | 65 pings lost at one ping every 100 ms, traffic stopped for 6.536 to 6.744 s, request absent at destination |
| 23.283 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 23.291 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 23.963 | switch1 log | interface,info lo link up |
| 23.963 | switch1 log | interface,info mgmt link up |
| 23.963 | switch1 log | interface,info access-switch link up |
| 23.963 | switch1 log | interface,info access-switch link down |
| 23.963 | switch1 log | interface,info access-switch link up |
| 23.963 | switch1 log | interface,info host2 link up |
| 24.034 | switch1 log | script,error collector logging could not find the active management route |
| 29.753 | recovery | full lab state after reboot of switch1: pass |
| 45.753 | step | Reboot recovery |
| 48.754 | steps | last step ended |
| 49.856 | state | check after the steps: pass |
| 49.856 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.856 | state | All three switches run with spanning tree off. pass |
| 49.856 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 49.856 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 49.856 | streams | measurement ended; captures wait for final replies |
| 50.368 | stopped | captures and streams stopped |
| 50.407 | access-switch log | script,info networka primary-reboot end |
| 50.447 | switch1 log | script,info networka primary-reboot end |
| 50.492 | switch2 log | script,info networka primary-reboot end |
| 50.496 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
