# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 29 at one ping every 100 ms | 2.94179 to 3.14771 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 30 at one ping every 100 ms | 3.01655 to 3.22722 s | pass |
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

- Uptime before dispatch was 206 s. The switch reported 16 s at +22.9648 s.
- Full lab state was pass at +24.6688 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.440 | test | reboot-b-secondary started in lab two-pair-strict-min-links-1 |
| -3.144 | switch-a1 log | script,info networka reboot-b-secondary start |
| -2.853 | switch-a2 log | script,info networka reboot-b-secondary start |
| -2.557 | switch-b1 log | script,info networka reboot-b-secondary start |
| -2.268 | switch-b2 log | script,info networka reboot-b-secondary start |
| -2.258 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.753 | quiet window | clean |
| 3.753 | step | Baseline |
| 7.754 | step | Reboot switch-b2 |
| 7.812 | reboot | dispatching the reboot to switch-b2 |
| 7.874 | reboot | switch-b2 command returned: accepted |
| 8.226 | host2-to-host1 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.017 to 3.227 s, request absent at destination |
| 8.269 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.942 to 3.148 s, reply absent at source, request absent at destination |
| 11.261 | switch-a2 log | interface,info inter-pair link down |
| 19.987 | switch-b1 log | bridge,warning MLAG: remote heartbeat timeout |
| 24.216 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 24.222 | switch-b1 log | bridge,warning "bridge" peer link down |
| 25.107 | switch-b2 log | interface,info inter-pair link up |
| 25.230 | switch-a2 log | interface,info inter-pair link up |
| 32.481 | recovery | full lab state after reboot of switch-b2: pass |
| 48.484 | step | Reboot recovery |
| 51.487 | steps | last step ended |
| 53.796 | state | check after the steps: pass |
| 53.796 | state | All four switches run RouterOS 7.26beta7. pass |
| 53.796 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 53.796 | state | All four switches run with spanning tree off. pass |
| 53.796 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 53.796 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 53.796 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 53.796 | state | Both cables of every host are eligible in its LACP bond. pass |
| 53.797 | streams | measurement ended; captures wait for final replies |
| 54.301 | stopped | captures and streams stopped |
| 54.343 | switch-a1 log | script,info networka reboot-b-secondary end |
| 54.373 | switch-a2 log | script,info networka reboot-b-secondary end |
| 54.415 | switch-b1 log | script,info networka reboot-b-secondary end |
| 54.455 | switch-b2 log | script,info networka reboot-b-secondary end |
| 54.460 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
