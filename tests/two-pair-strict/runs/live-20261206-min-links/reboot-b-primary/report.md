# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 165 at one ping every 100 ms | 16.2579 to 16.4618 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 166 at one ping every 100 ms | 17.2102 to 17.4137 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 509 s. The switch reported 16 s at +23.7416 s.
- Full lab state was pass at +25.4714 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.910 | test | reboot-b-primary started in lab two-pair-strict |
| -3.335 | switch-a1 log | script,info networka reboot-b-primary start |
| -2.979 | switch-a2 log | script,info networka reboot-b-primary start |
| -2.623 | switch-b1 log | script,info networka reboot-b-primary start |
| -2.263 | switch-b2 log | script,info networka reboot-b-primary start |
| -2.258 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.115 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.735 | quiet window | clean |
| 3.735 | step | Baseline |
| 7.738 | step | Reboot switch-b1 |
| 7.789 | reboot | dispatching the reboot to switch-b1 |
| 7.847 | reboot | switch-b1 command returned: accepted |
| 8.165 | host1-to-host2 | 157 pings lost at one ping every 100 ms, traffic stopped for 16.258 to 16.462 s, reply absent at source, request absent at destination |
| 8.214 | host2-to-host1 | 166 pings lost at one ping every 100 ms, traffic stopped for 17.21 to 17.414 s, request absent at destination |
| 19.785 | switch-b2 log | bridge,warning MLAG: remote heartbeat timeout |
| 24.477 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 24.485 | switch-b2 log | bridge,warning "bridge" peer link down |
| 24.626 | host1-to-host2 | 8 pings lost at one ping every 100 ms, traffic stopped for 0.73 to 0.938 s, reply absent at source |
| 33.261 | recovery | full lab state after reboot of switch-b1: pass |
| 49.264 | step | Reboot recovery |
| 52.265 | steps | last step ended |
| 54.496 | state | check after the steps: pass |
| 54.496 | state | All four switches run RouterOS 7.26beta7. pass |
| 54.496 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 54.496 | state | All four switches run with spanning tree off. pass |
| 54.496 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 54.496 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 54.496 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 54.496 | state | Both cables of every host are eligible in its LACP bond. pass |
| 54.496 | streams | measurement ended; captures wait for final replies |
| 54.999 | stopped | captures and streams stopped |
| 55.026 | switch-a1 log | script,info networka reboot-b-primary end |
| 55.065 | switch-a2 log | script,info networka reboot-b-primary end |
| 55.105 | switch-b1 log | script,info networka reboot-b-primary end |
| 55.140 | switch-b2 log | script,info networka reboot-b-primary end |
| 55.145 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
