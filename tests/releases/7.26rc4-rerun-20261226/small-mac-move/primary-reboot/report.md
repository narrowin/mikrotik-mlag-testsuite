# ERROR — primary-reboot

Reboot switch1 in its checked primary role and measure both directions on the host bonds.

- Step Reboot switch1 is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:bond0 → host2:bond0 | 5 s | 49 at one ping every 100 ms | 4.80013 to 6.05634 s | error |
| Reboot switch1 | host2:bond0 → host1:bond0 | 5 s | 39 at one ping every 100 ms | 3.79874 to 6.05639 s | error |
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

- Uptime before dispatch was 45 s. The switch reported 6 s at +9.36784 s.
- Full lab state was pass at +21.76 s, against a 60 s limit.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 197 frames (96 from 52:54:00:94:99:01, 101 from 52:54:00:a3:ea:01), most in 10 s: 68, from 22.8728 s (Reboot switch1), most in 1 s: 32 · pass.
- switch2:eth1 · 197 frames (96 from 52:54:00:94:99:01, 101 from 52:54:00:a3:ea:01), most in 10 s: 68, from 22.8728 s (Reboot switch1), most in 1 s: 32 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.395491 to 50.1544 s, switch2 -0.359095 to 50.1801 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.979 | test | primary-reboot started in lab small-mlag-mac-move |
| -0.431 | state | lab state before the test, try 1: pass |
| -0.395 | switch1 log | script,info networka primary-reboot start |
| -0.359 | switch2 log | script,info networka primary-reboot start |
| -0.355 | switch log | marker 'networka primary-reboot start' written on switch1, switch2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.114 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.883 | quiet window | clean |
| 3.883 | step | Baseline |
| 7.883 | step | Reboot switch1 |
| 7.981 | reboot | dispatching the reboot to switch1 |
| 8.019 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.019 | switch2 log | bridge,warning "bridge" peer link down |
| 8.021 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.022 | switch1 log | bridge,warning "bridge" peer link down |
| 8.024 | reboot | switch1 command returned: accepted |
| 8.214 | host2-to-host1 | 38 pings lost at one ping every 100 ms, traffic stopped for 3.799 to 6.056 s, request absent at destination |
| 8.215 | host1-to-host2 | 48 pings lost at one ping every 100 ms, traffic stopped for 4.8 to 6.056 s, request absent at destination |
| 16.192 | switch1 log | interface,info lo link up |
| 16.192 | switch1 log | interface,info mgmt link up |
| 16.192 | switch1 log | interface,info host1 link up |
| 16.192 | switch1 log | interface,info host2 link up |
| 18.139 | recovery | full lab state after reboot of switch1: fail |
| 20.868 | switch1 log | bridge,warning "bridge" peer link down |
| 23.032 | switch1 log | interface,info host1 link down |
| 23.035 | switch1 log | interface,info host1 link up |
| 23.043 | switch1 log | interface,info host2 link down |
| 23.044 | switch1 log | interface,info host2 link up |
| 23.446 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 23.446 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 23.925 | recovery | full lab state after reboot of switch1: fail |
| 29.741 | recovery | full lab state after reboot of switch1: pass |
| 45.741 | step | Reboot recovery |
| 48.742 | steps | last step ended |
| 49.617 | state | check after the steps: pass |
| 49.617 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 49.617 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 49.617 | streams | measurement ended; captures wait for final replies |
| 50.125 | stopped | captures and streams stopped |
| 50.154 | switch1 log | script,info networka primary-reboot end |
| 50.180 | switch2 log | script,info networka primary-reboot end |
| 50.181 | switch log | marker 'networka primary-reboot end' written on switch1, switch2 |
