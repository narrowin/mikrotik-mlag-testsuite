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

- Uptime before dispatch was 46 s. The switch reported 10 s at +13.3657 s.
- Full lab state was pass at +19.8077 s, against a 60 s limit.

## Flood check

**fail**
- host1:bond0 → 10.110.0.255 · 469 frames at one every 100 ms, 17 returned to the sender, 43 reached the witness host2:bond0 once.
- host1:bond0 → 10.110.0.99 · 469 frames at one every 100 ms, 17 returned to the sender, 43 reached the witness host2:bond0 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.520 | test | secondary-reboot started in lab small-mlag-mac-move |
| -0.950 | state | lab state before the test, try 1: pass |
| -0.924 | switch1 log | script,info networka secondary-reboot start |
| -0.892 | switch2 log | script,info networka secondary-reboot start |
| -0.889 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.128 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:eth1 |
| -0.060 | capture | started at host1:eth2 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.255 |
| -0.000 | flood check | started from host1:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.462 | quiet window | clean |
| 4.463 | step | Baseline |
| 8.463 | step | Reboot switch2 |
| 8.543 | reboot | dispatching the reboot to switch2 |
| 8.580 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.582 | switch1 log | bridge,warning "bridge" peer link down |
| 8.583 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.584 | switch2 log | bridge,warning "bridge" peer link down |
| 8.587 | reboot | switch2 command returned: accepted |
| 16.494 | switch2 log | interface,info lo link up |
| 16.494 | switch2 log | interface,info mgmt link up |
| 16.494 | switch2 log | interface,info host1 link up |
| 16.494 | switch2 log | interface,info host2 link up |
| 21.220 | switch2 log | bridge,warning "bridge" peer link down |
| 22.622 | recovery | full lab state after reboot of switch2: fail |
| 23.592 | switch2 log | interface,info host1 link down |
| 23.594 | switch2 log | interface,info host1 link up |
| 23.599 | switch2 log | interface,info host2 link down |
| 23.601 | switch2 log | interface,info host2 link up |
| 28.351 | recovery | full lab state after reboot of switch2: pass |
| 44.351 | step | Reboot recovery |
| 47.352 | steps | last step ended |
| 48.682 | state | check after the steps: pass |
| 48.682 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 48.682 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 48.682 | streams | measurement ended; captures wait for final replies |
| 49.196 | stopped | captures and streams stopped |
| 49.223 | switch1 log | script,info networka secondary-reboot end |
| 49.255 | switch2 log | script,info networka secondary-reboot end |
| 49.256 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
