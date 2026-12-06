# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 186 at one ping every 100 ms | 17.2208 to 17.4276 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 187 at one ping every 100 ms | 17.2875 to 17.4929 s | fail |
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

- Uptime before dispatch was 68 s. The switch reported 17 s at +25.2344 s.
- Full lab state was pass at +26.8145 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.682 | test | reboot-b-primary started in lab stable-off-m1 |
| -4.749 | switch-a1 log | script,info networka reboot-b-primary start |
| -3.931 | switch-a2 log | script,info networka reboot-b-primary start |
| -3.050 | switch-b1 log | script,info networka reboot-b-primary start |
| -2.163 | switch-b2 log | script,info networka reboot-b-primary start |
| -2.158 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.25.2. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.752 | quiet window | clean |
| 3.753 | step | Baseline |
| 7.755 | step | Reboot switch-b1 |
| 7.880 | reboot | dispatching the reboot to switch-b1 |
| 7.927 | reboot | switch-b1 command returned: accepted |
| 8.699 | host2-to-host1 | 167 pings lost at one ping every 100 ms, traffic stopped for 17.288 to 17.493 s, request absent at destination |
| 8.743 | host1-to-host2 | 166 pings lost at one ping every 100 ms, traffic stopped for 17.221 to 17.428 s, reply absent at source, request absent at destination |
| 24.045 | switch-b2 log | bridge,warning MLAG: remote heartbeat timeout |
| 26.005 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 26.012 | switch-b2 log | bridge,warning "bridge" peer link down |
| 26.272 | host1-to-host2 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.978 to 2.183 s, reply absent at source, request absent at destination |
| 26.295 | host2-to-host1 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.982 to 2.184 s, request absent at destination |
| 34.694 | recovery | full lab state after reboot of switch-b1: pass |
| 50.696 | step | Reboot recovery |
| 53.698 | steps | last step ended |
| 56.437 | state | check after the steps: pass |
| 56.437 | state | All four switches run RouterOS 7.25.2. pass |
| 56.437 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 56.437 | state | All four switches run with spanning tree off. pass |
| 56.437 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 56.437 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 56.437 | state | Both cables of every host are eligible in its LACP bond. pass |
| 56.438 | streams | measurement ended; captures wait for final replies |
| 56.945 | stopped | captures and streams stopped |
| 56.980 | switch-a1 log | script,info networka reboot-b-primary end |
| 57.033 | switch-a2 log | script,info networka reboot-b-primary end |
| 57.090 | switch-b1 log | script,info networka reboot-b-primary end |
| 57.134 | switch-b2 log | script,info networka reboot-b-primary end |
| 57.140 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
