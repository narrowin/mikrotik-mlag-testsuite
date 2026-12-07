# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring both host streams. Verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 55 at one ping every 100 ms | 5.48802 to 5.69602 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 53 at one ping every 100 ms | 5.28623 to 5.4904 s | fail |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 156 s. The switch reported 9 s at +12.3006 s.
- Full lab state was pass at +20.0398 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.129 | test | switch-reboot started in lab small-strict |
| -1.549 | state | lab state before the test, try 1: pass |
| -1.516 | switch1 log | script,info networka switch-reboot start |
| -1.471 | switch2 log | script,info networka switch-reboot start |
| -1.463 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both switches show MLAG connected. pass |
| -0.110 | state | Both switches run with spanning tree off. pass |
| -0.110 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at host3:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.001 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.966 | quiet window | clean |
| 3.966 | step | Reboot switch1 |
| 4.030 | reboot | dispatching the reboot to switch1 |
| 4.069 | switch2 log | bridge,warning "bridge" peer rebooted |
| 4.070 | switch2 log | bridge,warning "bridge" peer link down |
| 4.070 | switch1 log | bridge,warning "bridge" peer disconnected |
| 4.071 | switch1 log | bridge,warning "bridge" peer link down |
| 4.073 | reboot | switch1 command returned: accepted |
| 4.262 | host1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.488 to 5.696 s, late reply, request absent at destination |
| 4.262 | host2-to-host3 | 53 pings lost at one ping every 100 ms, traffic stopped for 5.286 to 5.49 s, request absent at destination |
| 11.409 | switch1 log | interface,info lo link up |
| 11.409 | switch1 log | interface,info mgmt link up |
| 15.353 | switch1 log | bridge,warning "bridge" peer link down |
| 17.684 | recovery | full lab state after reboot of switch1: fail |
| 19.623 | switch1 log | interface,info host2 link up |
| 19.623 | switch1 log | interface,info host1 link up |
| 19.633 | switch1 log | interface,info host3 link up |
| 24.070 | recovery | full lab state after reboot of switch1: pass |
| 29.070 | steps | last step ended |
| 31.042 | state | check after the steps: pass |
| 31.042 | state | Both switches show MLAG connected. pass |
| 31.042 | state | Both switches run with spanning tree off. pass |
| 31.042 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 31.042 | state | Both cables of every host are eligible in its LACP bond. pass |
| 31.042 | streams | measurement ended; captures wait for final replies |
| 31.557 | stopped | captures and streams stopped |
| 31.595 | switch1 log | script,info networka switch-reboot end |
| 31.630 | switch2 log | script,info networka switch-reboot end |
| 31.633 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
