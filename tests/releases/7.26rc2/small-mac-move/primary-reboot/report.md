# FAIL — primary-reboot

Reboot switch1 in its checked primary role and measure both directions on the host bonds.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 5 s | 54 at one ping every 100 ms | 5.29215 to 5.49638 s | fail |
| Reboot switch1 | host2:bond0 → host1:bond0 | 5 s | 54 at one ping every 100 ms | 5.29085 to 5.49508 s | fail |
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

- Uptime before dispatch was 45 s. The switch reported 10 s at +13.3748 s.
- Full lab state was pass at +19.8231 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.445 | test | primary-reboot started in lab small-mlag-mac-move |
| -0.939 | state | lab state before the test, try 1: pass |
| -0.912 | switch1 log | script,info networka primary-reboot start |
| -0.874 | switch2 log | script,info networka primary-reboot start |
| -0.873 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.109 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.843 | quiet window | clean |
| 3.843 | step | Baseline |
| 7.843 | step | Reboot switch1 |
| 7.908 | reboot | dispatching the reboot to switch1 |
| 7.946 | switch2 log | bridge,warning "bridge" peer rebooted |
| 7.948 | switch2 log | bridge,warning "bridge" peer link down |
| 7.949 | switch1 log | bridge,warning "bridge" peer disconnected |
| 7.950 | switch1 log | bridge,warning "bridge" peer link down |
| 7.951 | reboot | switch1 command returned: accepted |
| 8.108 | host1-to-host2 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.292 to 5.496 s, request absent at destination |
| 8.116 | host2-to-host1 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.291 to 5.495 s, request absent at destination |
| 15.350 | switch1 log | interface,info lo link up |
| 15.350 | switch1 log | interface,info mgmt link up |
| 15.350 | switch1 log | interface,info host1 link up |
| 15.350 | switch1 log | interface,info host2 link up |
| 20.086 | switch1 log | bridge,warning "bridge" peer link down |
| 22.014 | recovery | full lab state after reboot of switch1: fail |
| 22.957 | switch1 log | interface,info host1 link down |
| 22.958 | switch1 log | interface,info host1 link up |
| 22.965 | switch1 log | interface,info host2 link down |
| 22.969 | switch1 log | interface,info host2 link up |
| 23.380 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 23.388 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 27.731 | recovery | full lab state after reboot of switch1: pass |
| 43.731 | step | Reboot recovery |
| 46.732 | steps | last step ended |
| 48.064 | state | check after the steps: pass |
| 48.064 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 48.064 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 48.064 | streams | measurement ended; captures wait for final replies |
| 48.573 | stopped | captures and streams stopped |
| 48.612 | switch1 log | script,info networka primary-reboot end |
| 48.644 | switch2 log | script,info networka primary-reboot end |
| 48.649 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
