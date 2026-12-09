# FAIL — secondary-reboot

Reboot switch2 in its checked secondary role and measure both directions on the host bonds.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 46 s. The switch reported 10 s at +13.3383 s.
- Full lab state was pass at +19.7519 s, against a 60 s limit.

## Flood check

**fail**
- host1:bond0 → 10.110.0.255 · 466 frames at one every 100 ms, 16 returned to the sender, 42 reached the witness host2:bond0 once.
- host1:bond0 → 10.110.0.99 · 466 frames at one every 100 ms, 16 returned to the sender, 42 reached the witness host2:bond0 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.464 | test | secondary-reboot started in lab small-mlag-mac-move |
| -0.936 | state | lab state before the test, try 1: pass |
| -0.903 | switch1 log | script,info networka secondary-reboot start |
| -0.874 | switch2 log | script,info networka secondary-reboot start |
| -0.869 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.121 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host1:eth1 |
| -0.058 | capture | started at host1:eth2 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.255 |
| -0.000 | flood check | started from host1:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.271 | quiet window | clean |
| 4.271 | step | Baseline |
| 8.272 | step | Reboot switch2 |
| 8.335 | reboot | dispatching the reboot to switch2 |
| 8.372 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.373 | switch1 log | bridge,warning "bridge" peer link down |
| 8.374 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.375 | switch2 log | bridge,warning "bridge" peer link down |
| 8.378 | reboot | switch2 command returned: accepted |
| 15.913 | switch2 log | interface,info lo link up |
| 15.913 | switch2 log | interface,info mgmt link up |
| 15.913 | switch2 log | interface,info host1 link up |
| 15.913 | switch2 log | interface,info host2 link up |
| 20.679 | switch2 log | bridge,warning "bridge" peer link down |
| 22.388 | recovery | full lab state after reboot of switch2: fail |
| 23.376 | switch2 log | interface,info host1 link down |
| 23.377 | switch2 log | interface,info host1 link up |
| 23.383 | switch2 log | interface,info host2 link down |
| 23.386 | switch2 log | interface,info host2 link up |
| 28.087 | recovery | full lab state after reboot of switch2: pass |
| 44.087 | step | Reboot recovery |
| 47.088 | steps | last step ended |
| 48.413 | state | check after the steps: pass |
| 48.413 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 48.413 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 48.413 | streams | measurement ended; captures wait for final replies |
| 48.930 | stopped | captures and streams stopped |
| 48.950 | switch1 log | script,info networka secondary-reboot end |
| 48.990 | switch2 log | script,info networka secondary-reboot end |
| 48.996 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
