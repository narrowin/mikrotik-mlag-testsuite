# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 163 at one ping every 100 ms | 15.9315 to 16.1367 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 165 at one ping every 100 ms | 17.0642 to 17.2701 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 314 s. The switch reported 15 s at +22.7816 s.
- Full lab state was pass at +24.4815 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.603 | test | reboot-a-primary started in lab two-pair-strict |
| -4.004 | switch-a1 log | script,info networka reboot-a-primary start |
| -3.437 | switch-a2 log | script,info networka reboot-a-primary start |
| -2.843 | switch-b1 log | script,info networka reboot-a-primary start |
| -2.279 | switch-b2 log | script,info networka reboot-a-primary start |
| -2.272 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.118 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.848 | quiet window | clean |
| 3.849 | step | Baseline |
| 7.849 | step | Reboot switch-a1 |
| 7.906 | reboot | dispatching the reboot to switch-a1 |
| 7.947 | reboot | switch-a1 command returned: accepted |
| 8.279 | host2-to-host1 | 165 pings lost at one ping every 100 ms, traffic stopped for 17.064 to 17.27 s, reply absent at source, request absent at destination |
| 8.327 | host1-to-host2 | 154 pings lost at one ping every 100 ms, traffic stopped for 15.931 to 16.137 s, request absent at destination |
| 24.306 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 24.315 | switch-a2 log | bridge,warning "bridge" peer link down |
| 24.462 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.312 s, request absent at destination |
| 24.774 | host1-to-host2 | 7 pings lost at one ping every 100 ms, traffic stopped for 0.626 to 0.835 s, request absent at destination |
| 32.388 | recovery | full lab state after reboot of switch-a1: pass |
| 48.389 | step | Reboot recovery |
| 51.392 | steps | last step ended |
| 53.768 | state | check after the steps: pass |
| 53.768 | state | All four switches run RouterOS 7.26beta7. pass |
| 53.768 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 53.768 | state | All four switches run with spanning tree off. pass |
| 53.768 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 53.768 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 53.768 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 53.768 | state | Both cables of every host are eligible in its LACP bond. pass |
| 53.768 | streams | measurement ended; captures wait for final replies |
| 54.275 | stopped | captures and streams stopped |
| 54.305 | switch-a1 log | script,info networka reboot-a-primary end |
| 54.342 | switch-a2 log | script,info networka reboot-a-primary end |
| 54.392 | switch-b1 log | script,info networka reboot-a-primary end |
| 54.439 | switch-b2 log | script,info networka reboot-a-primary end |
| 54.442 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
