# FAIL — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 243 at one ping every 100 ms | 25.2355 to 25.4397 s | fail |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 241 at one ping every 100 ms | 16.6709 to 16.8798 s | fail |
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

- Uptime before dispatch was 138 s. The switch reported 16 s at +24.1557 s.
- Full lab state was pass at +32.2541 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.908 | test | reboot-b-secondary started in lab lts-off-m0-s2 |
| -4.175 | switch-a1 log | script,info networka reboot-b-secondary start |
| -3.580 | switch-a2 log | script,info networka reboot-b-secondary start |
| -2.837 | switch-b1 log | script,info networka reboot-b-secondary start |
| -2.099 | switch-b2 log | script,info networka reboot-b-secondary start |
| -2.095 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | All four switches run RouterOS 7.24.7. pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.777 | quiet window | clean |
| 3.777 | step | Baseline |
| 7.778 | step | Reboot switch-b2 |
| 7.925 | reboot | dispatching the reboot to switch-b2 |
| 7.996 | reboot | switch-b2 command returned: accepted |
| 8.376 | host1-to-host2 | 243 pings lost at one ping every 100 ms, traffic stopped for 25.235 to 25.44 s, reply absent at source, request absent at destination |
| 8.420 | host2-to-host1 | 161 pings lost at one ping every 100 ms, traffic stopped for 16.671 to 16.88 s, request absent at destination |
| 24.109 | switch-b1 log | bridge,warning MLAG: remote heartbeat timeout |
| 24.817 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 24.822 | switch-b1 log | bridge,warning "bridge" peer link down |
| 25.297 | host2-to-host1 | 80 pings lost at one ping every 100 ms, traffic stopped for 8.269 to 8.471 s, request absent at destination |
| 33.596 | recovery | full lab state after reboot of switch-b2: fail |
| 40.179 | recovery | full lab state after reboot of switch-b2: pass |
| 56.180 | step | Reboot recovery |
| 59.183 | steps | last step ended |
| 61.334 | state | check after the steps: pass |
| 61.334 | state | All four switches run RouterOS 7.24.7. pass |
| 61.334 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 61.334 | state | All four switches run with spanning tree off. pass |
| 61.334 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 61.334 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 61.334 | state | Both cables of every host are eligible in its LACP bond. pass |
| 61.334 | streams | measurement ended; captures wait for final replies |
| 61.838 | stopped | captures and streams stopped |
| 61.868 | switch-a1 log | script,info networka reboot-b-secondary end |
| 61.914 | switch-a2 log | script,info networka reboot-b-secondary end |
| 61.966 | switch-b1 log | script,info networka reboot-b-secondary end |
| 62.002 | switch-b2 log | script,info networka reboot-b-secondary end |
| 62.006 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
