# FAIL — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 183 at one ping every 100 ms | 18.1743 to 18.3824 s | fail |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 183 at one ping every 100 ms | 18.2651 to 18.4717 s | fail |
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

- Uptime before dispatch was 68 s. The switch reported 23 s at +30.87 s.
- Full lab state was pass at +32.5865 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.521 | test | reboot-a-secondary started in lab two-pair-strict |
| -3.958 | switch-a1 log | script,info networka reboot-a-secondary start |
| -3.386 | switch-a2 log | script,info networka reboot-a-secondary start |
| -2.821 | switch-b1 log | script,info networka reboot-a-secondary start |
| -2.276 | switch-b2 log | script,info networka reboot-a-secondary start |
| -2.271 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.111 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.736 | quiet window | clean |
| 3.736 | step | Baseline |
| 7.740 | step | Reboot switch-a2 |
| 7.794 | reboot | dispatching the reboot to switch-a2 |
| 7.862 | reboot | switch-a2 command returned: accepted |
| 8.204 | host2-to-host1 | 176 pings lost at one ping every 100 ms, traffic stopped for 18.265 to 18.472 s, reply absent at source, request absent at destination |
| 8.264 | host1-to-host2 | 175 pings lost at one ping every 100 ms, traffic stopped for 18.174 to 18.382 s, request absent at destination |
| 26.479 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 26.487 | switch-a1 log | bridge,warning "bridge" peer link down |
| 26.745 | host1-to-host2 | 8 pings lost at one ping every 100 ms, traffic stopped for 0.732 to 0.938 s, request absent at destination |
| 26.778 | host2-to-host1 | 7 pings lost at one ping every 100 ms, traffic stopped for 0.63 to 0.832 s, reply absent at source |
| 40.380 | recovery | full lab state after reboot of switch-a2: pass |
| 56.384 | step | Reboot recovery |
| 59.386 | steps | last step ended |
| 61.663 | state | check after the steps: pass |
| 61.663 | state | All four switches run RouterOS 7.26beta7. pass |
| 61.663 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 61.663 | state | All four switches run with spanning tree off. pass |
| 61.663 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 61.663 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 61.663 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 61.663 | state | Both cables of every host are eligible in its LACP bond. pass |
| 61.663 | streams | measurement ended; captures wait for final replies |
| 62.173 | stopped | captures and streams stopped |
| 62.209 | switch-a1 log | script,info networka reboot-a-secondary end |
| 62.261 | switch-a2 log | script,info networka reboot-a-secondary end |
| 62.310 | switch-b1 log | script,info networka reboot-a-secondary end |
| 62.350 | switch-b2 log | script,info networka reboot-a-secondary end |
| 62.357 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
