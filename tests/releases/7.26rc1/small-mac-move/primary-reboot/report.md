# FAIL — primary-reboot

Reboot switch1 in its checked primary role and measure both directions on the host bonds.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 5 s | 59 at one ping every 100 ms | 5.91451 to 6.12003 s | fail |
| Reboot switch1 | host2:bond0 → host1:bond0 | 5 s | 59 at one ping every 100 ms | 5.9145 to 6.12003 s | fail |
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

- Uptime before dispatch was 45 s. The switch reported 10 s at +13.378 s.
- Full lab state was pass at +19.798 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.455 | test | primary-reboot started in lab small-mlag-mac-move |
| -0.911 | state | lab state before the test, try 1: pass |
| -0.888 | switch1 log | script,info networka primary-reboot start |
| -0.845 | switch2 log | script,info networka primary-reboot start |
| -0.843 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.111 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.906 | quiet window | clean |
| 3.906 | step | Baseline |
| 7.906 | step | Reboot switch1 |
| 7.982 | reboot | dispatching the reboot to switch1 |
| 8.021 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.023 | switch2 log | bridge,warning "bridge" peer link down |
| 8.025 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.025 | reboot | switch1 command returned: accepted |
| 8.026 | switch1 log | bridge,warning "bridge" peer link down |
| 8.216 | host1-to-host2 | 59 pings lost at one ping every 100 ms, traffic stopped for 5.915 to 6.12 s, request absent at destination |
| 8.216 | host2-to-host1 | 59 pings lost at one ping every 100 ms, traffic stopped for 5.915 to 6.12 s, request absent at destination |
| 16.015 | switch1 log | interface,info lo link up |
| 16.015 | switch1 log | interface,info mgmt link up |
| 16.015 | switch1 log | interface,info host1 link up |
| 16.015 | switch1 log | interface,info host2 link up |
| 20.743 | switch1 log | bridge,warning "bridge" peer link down |
| 22.071 | recovery | full lab state after reboot of switch1: fail |
| 23.026 | switch1 log | interface,info host1 link down |
| 23.027 | switch1 log | interface,info host1 link up |
| 23.033 | switch1 log | interface,info host2 link down |
| 23.036 | switch1 log | interface,info host2 link up |
| 27.780 | recovery | full lab state after reboot of switch1: pass |
| 43.780 | step | Reboot recovery |
| 46.780 | steps | last step ended |
| 48.080 | state | check after the steps: pass |
| 48.080 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 48.080 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 48.080 | streams | measurement ended; captures wait for final replies |
| 48.589 | stopped | captures and streams stopped |
| 48.622 | switch1 log | script,info networka primary-reboot end |
| 48.656 | switch2 log | script,info networka primary-reboot end |
| 48.657 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
