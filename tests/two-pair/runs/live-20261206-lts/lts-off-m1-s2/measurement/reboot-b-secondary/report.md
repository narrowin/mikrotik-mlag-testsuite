# FAIL — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 234 at one ping every 100 ms | 24.3063 to 24.5125 s | fail |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 235 at one ping every 100 ms | 24.3596 to 24.5643 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 136 s. The switch reported 16 s at +23.1408 s.
- Full lab state was pass at +31.2248 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.097 | test | reboot-b-secondary started in lab lts-off-m1-s2 |
| -4.283 | switch-a1 log | script,info networka reboot-b-secondary start |
| -3.552 | switch-a2 log | script,info networka reboot-b-secondary start |
| -2.836 | switch-b1 log | script,info networka reboot-b-secondary start |
| -2.126 | switch-b2 log | script,info networka reboot-b-secondary start |
| -2.122 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | All four switches run RouterOS 7.24.7. pass |
| -0.120 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.120 | state | All four switches run with spanning tree off. pass |
| -0.120 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.120 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.067 | capture | started at host1:bond0 |
| -0.067 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.751 | quiet window | clean |
| 3.752 | step | Baseline |
| 7.752 | step | Reboot switch-b2 |
| 7.885 | reboot | dispatching the reboot to switch-b2 |
| 7.946 | reboot | switch-b2 command returned: accepted |
| 8.304 | host2-to-host1 | 235 pings lost at one ping every 100 ms, traffic stopped for 24.36 to 24.564 s, request absent at destination |
| 8.365 | host1-to-host2 | 234 pings lost at one ping every 100 ms, traffic stopped for 24.306 to 24.512 s, reply absent at source, request absent at destination |
| 23.962 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 23.968 | switch-b1 log | bridge,warning "bridge" peer link down |
| 32.559 | recovery | full lab state after reboot of switch-b2: fail |
| 39.110 | recovery | full lab state after reboot of switch-b2: pass |
| 55.110 | step | Reboot recovery |
| 58.113 | steps | last step ended |
| 60.242 | state | check after the steps: pass |
| 60.242 | state | All four switches run RouterOS 7.24.7. pass |
| 60.242 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 60.242 | state | All four switches run with spanning tree off. pass |
| 60.242 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 60.242 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 60.242 | state | Both cables of every host are eligible in its LACP bond. pass |
| 60.242 | streams | measurement ended; captures wait for final replies |
| 60.745 | stopped | captures and streams stopped |
| 60.791 | switch-a1 log | script,info networka reboot-b-secondary end |
| 60.863 | switch-a2 log | script,info networka reboot-b-secondary end |
| 60.937 | switch-b1 log | script,info networka reboot-b-secondary end |
| 60.995 | switch-b2 log | script,info networka reboot-b-secondary end |
| 61.008 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
