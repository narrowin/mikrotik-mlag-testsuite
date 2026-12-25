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

- Uptime before dispatch was 44 s. The switch reported 6 s at +9.3422 s.
- Full lab state was pass at +15.9173 s, against a 60 s limit.

## Flood check

**fail**
- host1:bond0 → 10.110.0.255 · 425 frames at one every 100 ms, 17 returned to the sender, 42 reached the witness host2:bond0 once.
- host1:bond0 → 10.110.0.99 · 425 frames at one every 100 ms, 17 returned to the sender, 42 reached the witness host2:bond0 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.960 | test | secondary-reboot started in lab small-mlag-mac-move |
| -0.450 | state | lab state before the test, try 1: pass |
| -0.416 | switch1 log | script,info networka secondary-reboot start |
| -0.368 | switch2 log | script,info networka secondary-reboot start |
| -0.363 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -0.122 | state | check before the steps: pass |
| -0.122 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.122 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host1:eth1 |
| -0.058 | capture | started at host1:eth2 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.255 |
| -0.000 | flood check | started from host1:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.297 | quiet window | clean |
| 4.297 | step | Baseline |
| 8.297 | step | Reboot switch2 |
| 8.383 | reboot | dispatching the reboot to switch2 |
| 8.419 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.420 | switch1 log | bridge,warning "bridge" peer link down |
| 8.421 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.421 | switch2 log | bridge,warning "bridge" peer link down |
| 8.427 | reboot | switch2 command returned: accepted |
| 17.387 | switch2 log | interface,info lo link up |
| 17.387 | switch2 log | interface,info mgmt link up |
| 17.387 | switch2 log | interface,info host1 link up |
| 17.387 | switch2 log | interface,info host2 link up |
| 18.524 | recovery | full lab state after reboot of switch2: fail |
| 22.149 | switch2 log | bridge,warning "bridge" peer link down |
| 23.433 | switch2 log | interface,info host1 link down |
| 23.435 | switch2 log | interface,info host1 link up |
| 23.441 | switch2 log | interface,info host2 link down |
| 23.444 | switch2 log | interface,info host2 link up |
| 24.301 | recovery | full lab state after reboot of switch2: pass |
| 40.301 | step | Reboot recovery |
| 43.302 | steps | last step ended |
| 44.175 | state | check after the steps: pass |
| 44.175 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 44.175 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 44.175 | streams | measurement ended; captures wait for final replies |
| 44.692 | stopped | captures and streams stopped |
| 44.733 | switch1 log | script,info networka secondary-reboot end |
| 44.774 | switch2 log | script,info networka secondary-reboot end |
| 44.778 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
