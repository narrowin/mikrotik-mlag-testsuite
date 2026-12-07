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

- Uptime before dispatch was 40 s. The switch reported 10 s at +12.2955 s.
- Full lab state was pass at +18.7354 s, against a 60 s limit.

## Flood check

**fail**
- host1:bond0 → 10.110.0.255 · 455 frames at one every 100 ms, 16 returned to the sender, 40 reached the witness host2:bond0 once.
- host1:bond0 → 10.110.0.99 · 455 frames at one every 100 ms, 16 returned to the sender, 40 reached the witness host2:bond0 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.466 | test | secondary-reboot started in lab small-mlag-mac-move |
| -0.936 | state | lab state before the test, try 1: pass |
| -0.907 | switch1 log | script,info networka secondary-reboot start |
| -0.874 | switch2 log | script,info networka secondary-reboot start |
| -0.871 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.125 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host1:eth1 |
| -0.059 | capture | started at host1:eth2 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | flood check | started from host1:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host1:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.258 | quiet window | clean |
| 4.258 | step | Baseline |
| 8.258 | step | Reboot switch2 |
| 8.321 | reboot | dispatching the reboot to switch2 |
| 8.360 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.361 | switch1 log | bridge,warning "bridge" peer link down |
| 8.362 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.363 | switch2 log | bridge,warning "bridge" peer link down |
| 8.364 | reboot | switch2 command returned: accepted |
| 14.702 | switch2 log | interface,info lo link up |
| 14.702 | switch2 log | interface,info mgmt link up |
| 14.702 | switch2 log | interface,info host1 link up |
| 14.702 | switch2 log | interface,info host2 link up |
| 19.406 | switch2 log | bridge,warning "bridge" peer link down |
| 21.332 | recovery | full lab state after reboot of switch2: fail |
| 23.366 | switch2 log | interface,info host1 link down |
| 23.367 | switch2 log | interface,info host1 link up |
| 23.373 | switch2 log | interface,info host2 link down |
| 23.375 | switch2 log | interface,info host2 link up |
| 27.056 | recovery | full lab state after reboot of switch2: pass |
| 43.057 | step | Reboot recovery |
| 46.057 | steps | last step ended |
| 47.368 | state | check after the steps: pass |
| 47.368 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 47.368 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 47.369 | streams | measurement ended; captures wait for final replies |
| 47.877 | stopped | captures and streams stopped |
| 47.909 | switch1 log | script,info networka secondary-reboot end |
| 47.949 | switch2 log | script,info networka secondary-reboot end |
| 47.953 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
