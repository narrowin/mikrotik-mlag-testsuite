# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 65 at one ping every 100 ms | 6.44799 to 6.65601 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 67 at one ping every 100 ms | 6.43203 to 6.64002 s | fail |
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

- Uptime before dispatch was 44 s. The switch reported 11 s at +14.3893 s.
- Full lab state was pass at +20.4015 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.277 | test | primary-reboot started in lab medium-mlag |
| -0.769 | state | lab state before the test, try 1: pass |
| -0.744 | access-switch log | script,info networka primary-reboot start |
| -0.704 | switch1 log | script,info networka primary-reboot start |
| -0.661 | switch2 log | script,info networka primary-reboot start |
| -0.655 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.109 | state | All three switches run with spanning tree off. pass |
| -0.109 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.109 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.057 | capture | started at host1:eth1 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.820 | quiet window | clean |
| 3.820 | step | Baseline |
| 7.820 | step | Reboot switch1 |
| 7.883 | reboot | dispatching the reboot to switch1 |
| 7.925 | switch2 log | bridge,warning "bridge" peer rebooted |
| 7.926 | switch2 log | bridge,warning "bridge" peer link down |
| 7.926 | reboot | switch1 command returned: accepted |
| 7.927 | switch1 log | bridge,warning "bridge" peer disconnected |
| 7.928 | switch1 log | bridge,warning "bridge" peer link down |
| 8.108 | host1-to-host2 | 63 pings lost at one ping every 100 ms, traffic stopped for 6.448 to 6.656 s, reply absent at source, request absent at destination |
| 8.108 | host2-to-host1 | 64 pings lost at one ping every 100 ms, traffic stopped for 6.432 to 6.64 s, request absent at destination |
| 16.582 | switch1 log | interface,info lo link up |
| 16.582 | switch1 log | interface,info mgmt link up |
| 16.582 | switch1 log | interface,info access-switch link up |
| 16.582 | switch1 log | interface,info host2 link up |
| 21.328 | switch1 log | bridge,warning "bridge" peer link down |
| 22.778 | recovery | full lab state after reboot of switch1: fail |
| 22.930 | switch1 log | interface,info access-switch link down |
| 22.932 | switch1 log | interface,info access-switch link up |
| 22.937 | switch1 log | interface,info host2 link down |
| 22.938 | switch1 log | interface,info host2 link up |
| 23.276 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 23.292 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source |
| 28.285 | recovery | full lab state after reboot of switch1: pass |
| 44.285 | step | Reboot recovery |
| 47.285 | steps | last step ended |
| 48.402 | state | check after the steps: pass |
| 48.402 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.402 | state | All three switches run with spanning tree off. pass |
| 48.402 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.402 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.402 | streams | measurement ended; captures wait for final replies |
| 48.914 | stopped | captures and streams stopped |
| 48.943 | access-switch log | script,info networka primary-reboot end |
| 48.973 | switch1 log | script,info networka primary-reboot end |
| 49.009 | switch2 log | script,info networka primary-reboot end |
| 49.013 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
