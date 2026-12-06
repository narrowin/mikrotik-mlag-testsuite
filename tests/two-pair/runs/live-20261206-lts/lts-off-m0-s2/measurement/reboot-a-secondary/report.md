# FAIL — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 247 at one ping every 100 ms | 17.0707 to 17.2777 s | fail |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 246 at one ping every 100 ms | 17.0793 to 17.2909 s | fail |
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

- Uptime before dispatch was 166 s. The switch reported 17 s at +24.4345 s.
- Full lab state was pass at +33.0071 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.024 | test | reboot-a-secondary started in lab lts-off-m0-s2 |
| -4.307 | switch-a1 log | script,info networka reboot-a-secondary start |
| -3.577 | switch-a2 log | script,info networka reboot-a-secondary start |
| -2.824 | switch-b1 log | script,info networka reboot-a-secondary start |
| -2.092 | switch-b2 log | script,info networka reboot-a-secondary start |
| -2.086 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | All four switches run RouterOS 7.24.7. pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.755 | quiet window | clean |
| 3.755 | step | Baseline |
| 7.759 | step | Reboot switch-a2 |
| 7.872 | reboot | dispatching the reboot to switch-a2 |
| 7.919 | reboot | switch-a2 command returned: accepted |
| 8.294 | host1-to-host2 | 165 pings lost at one ping every 100 ms, traffic stopped for 17.071 to 17.278 s, request absent at destination |
| 8.333 | host2-to-host1 | 165 pings lost at one ping every 100 ms, traffic stopped for 17.079 to 17.291 s, reply absent at source, request absent at destination |
| 23.650 | switch-a1 log | bridge,warning MLAG: remote heartbeat timeout |
| 25.158 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 25.171 | switch-a1 log | bridge,warning "bridge" peer link down |
| 25.570 | host1-to-host2 | 82 pings lost at one ping every 100 ms, traffic stopped for 8.466 to 8.672 s, request absent at destination |
| 25.618 | host2-to-host1 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.334 to 8.539 s, reply absent at source, request absent at destination |
| 34.048 | recovery | full lab state after reboot of switch-a2: fail |
| 40.880 | recovery | full lab state after reboot of switch-a2: pass |
| 56.880 | step | Reboot recovery |
| 59.881 | steps | last step ended |
| 62.023 | state | check after the steps: pass |
| 62.023 | state | All four switches run RouterOS 7.24.7. pass |
| 62.023 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 62.023 | state | All four switches run with spanning tree off. pass |
| 62.023 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 62.023 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 62.023 | state | Both cables of every host are eligible in its LACP bond. pass |
| 62.024 | streams | measurement ended; captures wait for final replies |
| 62.533 | stopped | captures and streams stopped |
| 62.579 | switch-a1 log | script,info networka reboot-a-secondary end |
| 62.631 | switch-a2 log | script,info networka reboot-a-secondary end |
| 62.696 | switch-b1 log | script,info networka reboot-a-secondary end |
| 62.757 | switch-b2 log | script,info networka reboot-a-secondary end |
| 62.767 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
