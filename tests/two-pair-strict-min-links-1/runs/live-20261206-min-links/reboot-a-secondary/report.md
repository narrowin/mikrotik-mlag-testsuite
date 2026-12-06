# PASS — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.936 to 3.14446 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 29 at one ping every 100 ms | 2.91762 to 3.12264 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 141 s. The switch reported 16 s at +23.8558 s.
- Full lab state was pass at +25.5411 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.812 | test | reboot-a-secondary started in lab two-pair-strict-min-links-1 |
| -4.201 | switch-a1 log | script,info networka reboot-a-secondary start |
| -3.576 | switch-a2 log | script,info networka reboot-a-secondary start |
| -2.976 | switch-b1 log | script,info networka reboot-a-secondary start |
| -2.346 | switch-b2 log | script,info networka reboot-a-secondary start |
| -2.341 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.115 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.742 | quiet window | clean |
| 3.742 | step | Baseline |
| 7.743 | step | Reboot switch-a2 |
| 7.792 | reboot | dispatching the reboot to switch-a2 |
| 7.841 | reboot | switch-a2 command returned: accepted |
| 8.206 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.936 to 3.144 s, reply absent at source, request absent at destination |
| 8.250 | host2-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.918 to 3.123 s, request absent at destination |
| 10.979 | switch-b2 log | interface,info inter-pair link down |
| 25.241 | switch-a1 log | bridge,warning MLAG: remote heartbeat timeout |
| 25.329 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 25.331 | switch-a1 log | bridge,warning "bridge" peer link down |
| 26.215 | switch-a2 log | interface,info inter-pair link up |
| 26.396 | switch-b2 log | interface,info inter-pair link up |
| 33.333 | recovery | full lab state after reboot of switch-a2: pass |
| 49.335 | step | Reboot recovery |
| 52.344 | steps | last step ended |
| 54.790 | state | check after the steps: pass |
| 54.790 | state | All four switches run RouterOS 7.26beta7. pass |
| 54.790 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 54.790 | state | All four switches run with spanning tree off. pass |
| 54.790 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 54.790 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 54.790 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 54.790 | state | Both cables of every host are eligible in its LACP bond. pass |
| 54.791 | streams | measurement ended; captures wait for final replies |
| 55.294 | stopped | captures and streams stopped |
| 55.322 | switch-a1 log | script,info networka reboot-a-secondary end |
| 55.360 | switch-a2 log | script,info networka reboot-a-secondary end |
| 55.393 | switch-b1 log | script,info networka reboot-a-secondary end |
| 55.427 | switch-b2 log | script,info networka reboot-a-secondary end |
| 55.432 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
