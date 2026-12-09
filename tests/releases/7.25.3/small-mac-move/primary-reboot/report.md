# PASS — primary-reboot

Reboot switch1 in its checked primary role and measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 5 s | 26 at one ping every 100 ms | 2.60005 to 2.80803 s | pass |
| Reboot switch1 | host2:bond0 → host1:bond0 | 5 s | 26 at one ping every 100 ms | 2.60003 to 2.80803 s | pass |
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

- Uptime before dispatch was 45 s. The switch reported 10 s at +13.3499 s.
- Full lab state was pass at +14.0658 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.485 | test | primary-reboot started in lab small-mlag-mac-move |
| -0.929 | state | lab state before the test, try 1: pass |
| -0.891 | switch1 log | script,info networka primary-reboot start |
| -0.857 | switch2 log | script,info networka primary-reboot start |
| -0.853 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.112 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.892 | quiet window | clean |
| 3.892 | step | Baseline |
| 7.892 | step | Reboot switch1 |
| 7.977 | reboot | dispatching the reboot to switch1 |
| 8.020 | reboot | switch1 command returned: accepted |
| 8.213 | host1-to-host2 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination |
| 8.213 | host2-to-host1 | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.808 s, request absent at destination |
| 15.689 | switch2 log | bridge,warning "bridge" peer disconnected |
| 15.690 | switch2 log | bridge,warning "bridge" peer link down |
| 16.705 | switch1 log | interface,info lo link up |
| 16.705 | switch1 log | interface,info mgmt link up |
| 16.705 | switch1 log | interface,info host1 link up |
| 16.705 | switch1 log | interface,info host2 link up |
| 16.705 | switch1 log | interface,info host1 link down |
| 16.705 | switch1 log | interface,info host1 link up |
| 16.705 | switch1 log | interface,info host2 link down |
| 16.705 | switch1 log | interface,info host2 link up |
| 22.043 | recovery | full lab state after reboot of switch1: pass |
| 38.043 | step | Reboot recovery |
| 41.043 | steps | last step ended |
| 42.354 | state | check after the steps: pass |
| 42.354 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 42.354 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 42.354 | streams | measurement ended; captures wait for final replies |
| 42.866 | stopped | captures and streams stopped |
| 42.904 | switch1 log | script,info networka primary-reboot end |
| 42.934 | switch2 log | script,info networka primary-reboot end |
| 42.937 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
