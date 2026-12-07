# PASS — switch-reboot

Reboot switch1 in its current MLAG role while measuring both host streams. Verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 162 s. The switch reported 11 s at +14.3846 s.
- Full lab state was pass at +22.0868 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.107 | test | switch-reboot started in lab small-strict |
| -1.548 | state | lab state before the test, try 1: pass |
| -1.508 | switch1 log | script,info networka switch-reboot start |
| -1.469 | switch2 log | script,info networka switch-reboot start |
| -1.462 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.108 | state | check before the steps: pass |
| -0.108 | state | Both switches show MLAG connected. pass |
| -0.108 | state | Both switches run with spanning tree off. pass |
| -0.108 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.108 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.056 | capture | started at host1:bond0 |
| -0.056 | capture | started at host2:bond0 |
| -0.056 | capture | started at host3:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.001 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.906 | quiet window | clean |
| 3.907 | step | Reboot switch1 |
| 3.963 | reboot | dispatching the reboot to switch1 |
| 4.005 | switch2 log | bridge,warning "bridge" peer rebooted |
| 4.006 | switch2 log | bridge,warning "bridge" peer link down |
| 4.006 | reboot | switch1 command returned: accepted |
| 4.007 | switch1 log | bridge,warning "bridge" peer disconnected |
| 4.007 | switch1 log | bridge,warning "bridge" peer link down |
| 17.222 | switch1 log | bridge,warning "bridge" peer link down |
| 19.336 | switch1 log | interface,info host1 link up |
| 19.346 | switch1 log | interface,info host2 link up |
| 19.456 | switch1 log | interface,info host3 link up |
| 19.707 | recovery | full lab state after reboot of switch1: fail |
| 26.050 | recovery | full lab state after reboot of switch1: pass |
| 31.050 | steps | last step ended |
| 33.003 | state | check after the steps: pass |
| 33.003 | state | Both switches show MLAG connected. pass |
| 33.003 | state | Both switches run with spanning tree off. pass |
| 33.003 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 33.003 | state | Both cables of every host are eligible in its LACP bond. pass |
| 33.003 | streams | measurement ended; captures wait for final replies |
| 33.519 | stopped | captures and streams stopped |
| 33.542 | switch1 log | script,info networka switch-reboot end |
| 33.582 | switch2 log | script,info networka switch-reboot end |
| 33.585 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
