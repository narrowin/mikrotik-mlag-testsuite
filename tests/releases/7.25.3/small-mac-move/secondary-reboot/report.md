# PASS — secondary-reboot

Reboot switch2 in its checked secondary role and measure both directions on the host bonds.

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

- Uptime before dispatch was 46 s. The switch reported 10 s at +13.359 s.
- Full lab state was pass at +14.0515 s, against a 60 s limit.

## Flood check

**pass**
- host1:bond0 → 10.110.0.255 · 412 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host2:bond0 once.
- host1:bond0 → 10.110.0.99 · 412 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host2:bond0 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.468 | test | secondary-reboot started in lab small-mlag-mac-move |
| -0.917 | state | lab state before the test, try 1: pass |
| -0.880 | switch1 log | script,info networka secondary-reboot start |
| -0.842 | switch2 log | script,info networka secondary-reboot start |
| -0.840 | switch log | marker 'networka secondary-reboot start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.127 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host1:eth1 |
| -0.059 | capture | started at host1:eth2 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host1:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.391 | quiet window | clean |
| 4.391 | step | Baseline |
| 8.391 | step | Reboot switch2 |
| 8.471 | reboot | dispatching the reboot to switch2 |
| 8.514 | reboot | switch2 command returned: accepted |
| 16.000 | switch1 log | bridge,warning "bridge" peer disconnected |
| 16.001 | switch1 log | bridge,warning "bridge" peer link down |
| 17.010 | switch2 log | interface,info lo link up |
| 17.010 | switch2 log | interface,info mgmt link up |
| 17.010 | switch2 log | interface,info host1 link up |
| 17.010 | switch2 log | interface,info host2 link up |
| 17.010 | switch2 log | interface,info host1 link down |
| 17.010 | switch2 log | interface,info host1 link up |
| 17.010 | switch2 log | interface,info host2 link down |
| 17.010 | switch2 log | interface,info host2 link up |
| 22.522 | recovery | full lab state after reboot of switch2: pass |
| 38.523 | step | Reboot recovery |
| 41.523 | steps | last step ended |
| 42.833 | state | check after the steps: pass |
| 42.833 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 42.833 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 42.833 | streams | measurement ended; captures wait for final replies |
| 43.347 | stopped | captures and streams stopped |
| 43.388 | switch1 log | script,info networka secondary-reboot end |
| 43.424 | switch2 log | script,info networka secondary-reboot end |
| 43.433 | switch log | marker 'networka secondary-reboot end' written on switch1, switch2 |
