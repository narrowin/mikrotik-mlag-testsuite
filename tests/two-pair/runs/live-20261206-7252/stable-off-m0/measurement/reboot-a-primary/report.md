# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 172 at one ping every 100 ms | 15.8267 to 16.0323 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 174 at one ping every 100 ms | 15.8731 to 16.0783 s | fail |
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

- Uptime before dispatch was 75 s. The switch reported 16 s at +23.1069 s.
- Full lab state was pass at +24.5608 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.595 | test | reboot-a-primary started in lab stable-off-m0 |
| -4.710 | switch-a1 log | script,info networka reboot-a-primary start |
| -3.781 | switch-a2 log | script,info networka reboot-a-primary start |
| -3.033 | switch-b1 log | script,info networka reboot-a-primary start |
| -2.147 | switch-b2 log | script,info networka reboot-a-primary start |
| -2.143 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| 3.750 | quiet window | clean |
| 3.750 | step | Baseline |
| 7.752 | step | Reboot switch-a1 |
| 7.872 | reboot | dispatching the reboot to switch-a1 |
| 7.921 | reboot | switch-a1 command returned: accepted |
| 8.254 | host2-to-host1 | 153 pings lost at one ping every 100 ms, traffic stopped for 15.873 to 16.078 s, reply absent at source, request absent at destination |
| 8.309 | host1-to-host2 | 153 pings lost at one ping every 100 ms, traffic stopped for 15.827 to 16.032 s, request absent at destination |
| 24.142 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 24.150 | switch-a2 log | bridge,warning "bridge" peer link down |
| 24.432 | host2-to-host1 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.078 to 2.284 s, reply absent at source |
| 24.441 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.102 to 0.305 s, request absent at destination |
| 24.745 | host1-to-host2 | 17 pings lost at one ping every 100 ms, traffic stopped for 1.677 to 1.883 s, request absent at destination |
| 32.432 | recovery | full lab state after reboot of switch-a1: pass |
| 48.433 | step | Reboot recovery |
| 51.434 | steps | last step ended |
| 53.481 | state | check after the steps: pass |
| 53.481 | state | All four switches run RouterOS 7.25.2. pass |
| 53.481 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 53.481 | state | All four switches run with spanning tree off. pass |
| 53.481 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 53.481 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 53.481 | state | Both cables of every host are eligible in its LACP bond. pass |
| 53.482 | streams | measurement ended; captures wait for final replies |
| 53.987 | stopped | captures and streams stopped |
| 54.020 | switch-a1 log | script,info networka reboot-a-primary end |
| 54.051 | switch-a2 log | script,info networka reboot-a-primary end |
| 54.094 | switch-b1 log | script,info networka reboot-a-primary end |
| 54.127 | switch-b2 log | script,info networka reboot-a-primary end |
| 54.133 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
