# FAIL — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 249 at one ping every 100 ms | 17.3601 to 17.5731 s | fail |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 249 at one ping every 100 ms | 17.3294 to 17.5379 s | fail |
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

- Uptime before dispatch was 156 s. The switch reported 18 s at +25.0903 s.
- Full lab state was pass at +33.0924 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.962 | test | reboot-a-secondary started in lab lts-off-m1-s2 |
| -4.233 | switch-a1 log | script,info networka reboot-a-secondary start |
| -3.507 | switch-a2 log | script,info networka reboot-a-secondary start |
| -2.786 | switch-b1 log | script,info networka reboot-a-secondary start |
| -2.059 | switch-b2 log | script,info networka reboot-a-secondary start |
| -2.053 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.24.7. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.775 | quiet window | clean |
| 3.775 | step | Baseline |
| 7.777 | step | Reboot switch-a2 |
| 7.893 | reboot | dispatching the reboot to switch-a2 |
| 7.935 | reboot | switch-a2 command returned: accepted |
| 8.308 | host1-to-host2 | 167 pings lost at one ping every 100 ms, traffic stopped for 17.36 to 17.573 s, request absent at destination |
| 8.339 | host2-to-host1 | 167 pings lost at one ping every 100 ms, traffic stopped for 17.329 to 17.538 s, reply absent at source, request absent at destination |
| 25.459 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 25.467 | switch-a1 log | bridge,warning "bridge" peer link down |
| 25.872 | host1-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.331 to 8.535 s, request absent at destination |
| 25.873 | host2-to-host1 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.331 to 8.537 s, reply absent at source, request absent at destination |
| 34.488 | recovery | full lab state after reboot of switch-a2: fail |
| 40.985 | recovery | full lab state after reboot of switch-a2: pass |
| 49.843 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 49.883 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, request absent at destination |
| 56.996 | step | Reboot recovery |
| 60.007 | steps | last step ended |
| 62.223 | state | check after the steps: pass |
| 62.223 | state | All four switches run RouterOS 7.24.7. pass |
| 62.223 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 62.223 | state | All four switches run with spanning tree off. pass |
| 62.223 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 62.223 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 62.223 | state | Both cables of every host are eligible in its LACP bond. pass |
| 62.223 | streams | measurement ended; captures wait for final replies |
| 62.736 | stopped | captures and streams stopped |
| 62.767 | switch-a1 log | script,info networka reboot-a-secondary end |
| 62.808 | switch-a2 log | script,info networka reboot-a-secondary end |
| 62.848 | switch-b1 log | script,info networka reboot-a-secondary end |
| 62.886 | switch-b2 log | script,info networka reboot-a-secondary end |
| 62.889 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
