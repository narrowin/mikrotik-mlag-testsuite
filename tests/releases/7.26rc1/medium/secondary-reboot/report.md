# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | 30 at one ping every 100 ms | 2.91201 to 3.12244 s | pass |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | 30 at one ping every 100 ms | 2.91201 to 3.12254 s | pass |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch2

Reboot switch2 · pass

- Uptime before dispatch was 44 s. The switch reported 10 s at +14.3649 s.
- Full lab state was pass at +20.3602 s, against a 60 s limit.

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 469 frames at one every 100 ms, 16 returned to the sender, 41 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 470 frames at one every 100 ms, 16 returned to the sender, 42 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.257 | test | secondary-reboot started in lab medium-mlag |
| -0.753 | state | lab state before the test, try 1: pass |
| -0.727 | access-switch log | script,info networka secondary-reboot start |
| -0.701 | switch1 log | script,info networka secondary-reboot start |
| -0.661 | switch2 log | script,info networka secondary-reboot start |
| -0.655 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.119 | state | All three switches run with spanning tree off. pass |
| -0.119 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.119 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:eth1 |
| -0.057 | capture | started at host2:bond0 |
| -0.057 | capture | started at host2:eth1 |
| -0.057 | capture | started at host2:eth2 |
| -0.004 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.289 | quiet window | clean |
| 4.289 | step | Baseline |
| 8.289 | step | Reboot switch2 |
| 8.354 | reboot | dispatching the reboot to switch2 |
| 8.396 | switch1 log | bridge,warning "bridge" peer rebooted |
| 8.397 | switch1 log | bridge,warning "bridge" peer link down |
| 8.397 | reboot | switch2 command returned: accepted |
| 8.397 | switch2 log | bridge,warning "bridge" peer disconnected |
| 8.398 | switch2 log | bridge,warning "bridge" peer link down |
| 8.526 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.122 s, request absent at destination |
| 8.526 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.123 s, reply absent at source |
| 17.489 | switch2 log | interface,info lo link up |
| 17.489 | switch2 log | interface,info mgmt link up |
| 17.489 | switch2 log | interface,info access-switch link up |
| 17.489 | switch2 log | interface,info host2 link up |
| 22.251 | switch2 log | bridge,warning "bridge" peer link down |
| 23.204 | recovery | full lab state after reboot of switch2: fail |
| 23.395 | switch2 log | interface,info access-switch link down |
| 23.395 | switch2 log | interface,info access-switch link up |
| 23.401 | switch2 log | interface,info host2 link down |
| 23.401 | switch2 log | interface,info host2 link up |
| 23.710 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 23.710 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 28.714 | recovery | full lab state after reboot of switch2: pass |
| 44.714 | step | Reboot recovery |
| 47.714 | steps | last step ended |
| 48.801 | state | check after the steps: pass |
| 48.801 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 48.801 | state | All three switches run with spanning tree off. pass |
| 48.801 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 48.801 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 48.801 | streams | measurement ended; captures wait for final replies |
| 49.317 | stopped | captures and streams stopped |
| 49.347 | access-switch log | script,info networka secondary-reboot end |
| 49.377 | switch1 log | script,info networka secondary-reboot end |
| 49.416 | switch2 log | script,info networka secondary-reboot end |
| 49.426 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
