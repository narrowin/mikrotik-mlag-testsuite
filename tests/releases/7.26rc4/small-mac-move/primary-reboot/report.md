# FAIL — primary-reboot

Reboot switch1 in its checked primary role and measure both directions on the host bonds.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 5 s | 54 at one ping every 100 ms | 5.28815 to 5.49601 s | fail |
| Reboot switch1 | host2:bond0 → host1:bond0 | 5 s | 54 at one ping every 100 ms | 5.2881 to 5.49688 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 44 s. The switch reported 6 s at +9.36857 s.
- Full lab state was pass at +21.8107 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.937 | test | primary-reboot started in lab small-mlag-mac-move |
| -0.428 | state | lab state before the test, try 1: pass |
| -0.405 | switch1 log | script,info networka primary-reboot start |
| -0.362 | switch2 log | script,info networka primary-reboot start |
| -0.359 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.109 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.827 | quiet window | clean |
| 3.827 | step | Baseline |
| 7.827 | step | Reboot switch1 |
| 7.910 | reboot | dispatching the reboot to switch1 |
| 7.951 | switch2 log | bridge,warning "bridge" peer rebooted |
| 7.952 | switch2 log | bridge,warning "bridge" peer link down |
| 7.953 | switch1 log | bridge,warning "bridge" peer disconnected |
| 7.953 | reboot | switch1 command returned: accepted |
| 7.954 | switch1 log | bridge,warning "bridge" peer link down |
| 8.111 | host1-to-host2 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.288 to 5.496 s, request absent at destination |
| 8.111 | host2-to-host1 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.288 to 5.497 s, request absent at destination |
| 16.764 | switch1 log | interface,info lo link up |
| 16.764 | switch1 log | interface,info mgmt link up |
| 16.764 | switch1 log | interface,info host1 link up |
| 16.764 | switch1 log | interface,info host2 link up |
| 18.086 | recovery | full lab state after reboot of switch1: fail |
| 21.519 | switch1 log | bridge,warning "bridge" peer link down |
| 22.969 | switch1 log | interface,info host1 link down |
| 22.970 | switch1 log | interface,info host1 link up |
| 22.977 | switch1 log | interface,info host2 link down |
| 22.979 | switch1 log | interface,info host2 link up |
| 23.279 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 23.279 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 23.904 | recovery | full lab state after reboot of switch1: fail |
| 29.721 | recovery | full lab state after reboot of switch1: pass |
| 45.721 | step | Reboot recovery |
| 48.721 | steps | last step ended |
| 49.595 | state | check after the steps: pass |
| 49.595 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 49.595 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 49.595 | streams | measurement ended; captures wait for final replies |
| 50.111 | stopped | captures and streams stopped |
| 50.147 | switch1 log | script,info networka primary-reboot end |
| 50.177 | switch2 log | script,info networka primary-reboot end |
| 50.180 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
