# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 181 at one ping every 100 ms | 16.8263 to 17.0295 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 182 at one ping every 100 ms | 16.7785 to 16.9849 s | fail |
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

- Uptime before dispatch was 73 s. The switch reported 17 s at +24.1288 s.
- Full lab state was pass at +26.1685 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.625 | test | reboot-b-primary started in lab stable-off-m0 |
| -4.887 | switch-a1 log | script,info networka reboot-b-primary start |
| -4.053 | switch-a2 log | script,info networka reboot-b-primary start |
| -3.111 | switch-b1 log | script,info networka reboot-b-primary start |
| -2.086 | switch-b2 log | script,info networka reboot-b-primary start |
| -2.077 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.25.2. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.937 | quiet window | clean |
| 3.937 | step | Baseline |
| 7.938 | step | Reboot switch-b1 |
| 8.083 | reboot | dispatching the reboot to switch-b1 |
| 8.126 | reboot | switch-b1 command returned: accepted |
| 8.547 | host1-to-host2 | 162 pings lost at one ping every 100 ms, traffic stopped for 16.826 to 17.029 s, reply absent at source, request absent at destination |
| 8.561 | host2-to-host1 | 162 pings lost at one ping every 100 ms, traffic stopped for 16.779 to 16.985 s, request absent at destination |
| 24.389 | switch-b2 log | bridge,warning MLAG: remote heartbeat timeout |
| 25.148 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 25.157 | switch-b2 log | bridge,warning "bridge" peer link down |
| 25.544 | host2-to-host1 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.98 to 2.187 s, request absent at destination |
| 25.578 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 25.784 | host1-to-host2 | 18 pings lost at one ping every 100 ms, traffic stopped for 1.772 to 1.977 s, reply absent at source |
| 34.252 | recovery | full lab state after reboot of switch-b1: pass |
| 50.254 | step | Reboot recovery |
| 53.260 | steps | last step ended |
| 55.931 | state | check after the steps: pass |
| 55.931 | state | All four switches run RouterOS 7.25.2. pass |
| 55.931 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 55.931 | state | All four switches run with spanning tree off. pass |
| 55.931 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 55.931 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 55.931 | state | Both cables of every host are eligible in its LACP bond. pass |
| 55.933 | streams | measurement ended; captures wait for final replies |
| 56.834 | stopped | captures and streams stopped |
| 56.869 | switch-a1 log | script,info networka reboot-b-primary end |
| 56.924 | switch-a2 log | script,info networka reboot-b-primary end |
| 56.986 | switch-b1 log | script,info networka reboot-b-primary end |
| 57.047 | switch-b2 log | script,info networka reboot-b-primary end |
| 57.062 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
