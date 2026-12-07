# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring both host streams. Verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 135 at one ping every 100 ms | 13.735 to 13.944 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 135 at one ping every 100 ms | 13.728 to 13.936 s | fail |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 159 s. The switch reported 10 s at +12.3345 s.
- Full lab state was pass at +19.0593 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.609 | test | switch-reboot started in lab small-mlag |
| -1.066 | state | lab state before the test, try 1: pass |
| -1.028 | switch1 log | script,info networka switch-reboot start |
| -0.997 | switch2 log | script,info networka switch-reboot start |
| -0.995 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both switches show MLAG connected. pass |
| -0.111 | state | Both switches run with spanning tree off. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at host3:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.001 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.970 | quiet window | clean |
| 3.970 | step | Reboot switch1 |
| 4.039 | reboot | dispatching the reboot to switch1 |
| 4.081 | switch2 log | bridge,warning "bridge" peer rebooted |
| 4.082 | switch2 log | bridge,warning "bridge" peer link down |
| 4.083 | reboot | switch1 command returned: accepted |
| 4.083 | switch1 log | bridge,warning "bridge" peer disconnected |
| 4.084 | switch1 log | bridge,warning "bridge" peer link down |
| 4.468 | host2-to-host3 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.728 to 13.936 s, request absent at destination |
| 4.469 | host1-to-host2 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.735 to 13.944 s, request absent at destination |
| 10.580 | switch1 log | interface,info lo link up |
| 10.580 | switch1 log | interface,info mgmt link up |
| 10.580 | switch1 log | interface,info host1 link up |
| 10.580 | switch1 log | interface,info host2 link up |
| 10.580 | switch1 log | interface,info host3 link up |
| 15.296 | switch1 log | bridge,warning "bridge" peer link down |
| 17.232 | recovery | full lab state after reboot of switch1: fail |
| 19.086 | switch1 log | interface,info host1 link down |
| 19.087 | switch1 log | interface,info host1 link up |
| 19.092 | switch1 log | interface,info host2 link down |
| 19.092 | switch1 log | interface,info host2 link up |
| 19.096 | switch1 log | interface,info host3 link down |
| 19.099 | switch1 log | interface,info host3 link up |
| 23.099 | recovery | full lab state after reboot of switch1: pass |
| 28.099 | steps | last step ended |
| 29.568 | state | check after the steps: pass |
| 29.568 | state | Both switches show MLAG connected. pass |
| 29.568 | state | Both switches run with spanning tree off. pass |
| 29.568 | state | Both cables of every host are eligible in its LACP bond. pass |
| 29.568 | streams | measurement ended; captures wait for final replies |
| 30.080 | stopped | captures and streams stopped |
| 30.108 | switch1 log | script,info networka switch-reboot end |
| 30.146 | switch2 log | script,info networka switch-reboot end |
| 30.155 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
