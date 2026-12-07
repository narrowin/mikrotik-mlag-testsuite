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

- Uptime before dispatch was 162 s. The switch reported 10 s at +13.3306 s.
- Full lab state was pass at +20.062 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.715 | test | switch-reboot started in lab small-mlag |
| -1.122 | state | lab state before the test, try 1: pass |
| -1.084 | switch1 log | script,info networka switch-reboot start |
| -1.039 | switch2 log | script,info networka switch-reboot start |
| -1.035 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both switches show MLAG connected. pass |
| -0.114 | state | Both switches run with spanning tree off. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host3:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.002 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.034 | quiet window | clean |
| 4.034 | step | Reboot switch1 |
| 4.141 | reboot | dispatching the reboot to switch1 |
| 4.168 | switch2 log | bridge,warning "bridge" peer rebooted |
| 4.169 | reboot | switch1 command returned: accepted |
| 4.170 | switch2 log | bridge,warning "bridge" peer link down |
| 4.171 | switch1 log | bridge,warning "bridge" peer disconnected |
| 4.172 | switch1 log | bridge,warning "bridge" peer link down |
| 12.237 | switch1 log | interface,info lo link up |
| 12.237 | switch1 log | interface,info mgmt link up |
| 12.237 | switch1 log | interface,info host1 link up |
| 12.237 | switch1 log | interface,info host2 link up |
| 12.237 | switch1 log | interface,info host3 link up |
| 16.883 | switch1 log | bridge,warning "bridge" peer link down |
| 18.333 | recovery | full lab state after reboot of switch1: fail |
| 19.181 | switch1 log | interface,info host1 link down |
| 19.183 | switch1 log | interface,info host1 link up |
| 19.188 | switch1 log | interface,info host2 link down |
| 19.189 | switch1 log | interface,info host2 link up |
| 19.192 | switch1 log | interface,info host3 link down |
| 19.193 | switch1 log | interface,info host3 link up |
| 24.203 | recovery | full lab state after reboot of switch1: pass |
| 29.204 | steps | last step ended |
| 30.683 | state | check after the steps: pass |
| 30.683 | state | Both switches show MLAG connected. pass |
| 30.683 | state | Both switches run with spanning tree off. pass |
| 30.683 | state | Both cables of every host are eligible in its LACP bond. pass |
| 30.683 | streams | measurement ended; captures wait for final replies |
| 31.201 | stopped | captures and streams stopped |
| 31.231 | switch1 log | script,info networka switch-reboot end |
| 31.261 | switch2 log | script,info networka switch-reboot end |
| 31.262 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
