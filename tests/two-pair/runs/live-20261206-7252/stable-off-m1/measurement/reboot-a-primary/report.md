# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 175 at one ping every 100 ms | 18.1122 to 18.3215 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 174 at one ping every 100 ms | 18.0101 to 18.2136 s | fail |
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

- Uptime before dispatch was 83 s. The switch reported 16 s at +23.1203 s.
- Full lab state was pass at +24.5919 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.589 | test | reboot-a-primary started in lab stable-off-m1 |
| -4.725 | switch-a1 log | script,info networka reboot-a-primary start |
| -3.874 | switch-a2 log | script,info networka reboot-a-primary start |
| -3.040 | switch-b1 log | script,info networka reboot-a-primary start |
| -2.168 | switch-b2 log | script,info networka reboot-a-primary start |
| -2.157 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.25.2. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.755 | quiet window | clean |
| 3.755 | step | Baseline |
| 7.757 | step | Reboot switch-a1 |
| 7.866 | reboot | dispatching the reboot to switch-a1 |
| 7.913 | reboot | switch-a1 command returned: accepted |
| 8.243 | host1-to-host2 | 175 pings lost at one ping every 100 ms, traffic stopped for 18.112 to 18.322 s, request absent at destination |
| 8.322 | host2-to-host1 | 174 pings lost at one ping every 100 ms, traffic stopped for 18.01 to 18.214 s, reply absent at source, request absent at destination |
| 18.302 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 23.297 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 24.029 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 24.035 | switch-a2 log | bridge,warning "bridge" peer link down |
| 32.457 | recovery | full lab state after reboot of switch-a1: pass |
| 48.459 | step | Reboot recovery |
| 51.463 | steps | last step ended |
| 53.615 | state | check after the steps: pass |
| 53.615 | state | All four switches run RouterOS 7.25.2. pass |
| 53.615 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 53.615 | state | All four switches run with spanning tree off. pass |
| 53.615 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 53.615 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 53.615 | state | Both cables of every host are eligible in its LACP bond. pass |
| 53.616 | streams | measurement ended; captures wait for final replies |
| 54.121 | stopped | captures and streams stopped |
| 54.180 | switch-a1 log | script,info networka reboot-a-primary end |
| 54.239 | switch-a2 log | script,info networka reboot-a-primary end |
| 54.287 | switch-b1 log | script,info networka reboot-a-primary end |
| 54.331 | switch-b2 log | script,info networka reboot-a-primary end |
| 54.334 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
