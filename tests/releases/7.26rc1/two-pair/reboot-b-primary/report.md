# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 137 at one ping every 100 ms | 13.937 to 14.144 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 135 at one ping every 100 ms | 13.936 to 14.144 s | fail |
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

- Uptime before dispatch was 212 s. The switch reported 10 s at +12.3424 s.
- Full lab state was pass at +19.6168 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.949 | test | reboot-b-primary started in lab two-pair |
| -1.379 | state | lab state before the test, try 1: pass |
| -1.348 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.310 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.280 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.254 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.251 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.110 | state | All four switches run with spanning tree off. pass |
| -0.110 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.110 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.842 | quiet window | clean |
| 3.842 | step | Baseline |
| 7.842 | step | Reboot switch-b1 |
| 7.918 | reboot | dispatching the reboot to switch-b1 |
| 7.960 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.961 | reboot | switch-b1 command returned: accepted |
| 7.961 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.962 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.963 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.110 | host1-to-host2 | 137 pings lost at one ping every 100 ms, traffic stopped for 13.937 to 14.144 s, request absent at destination |
| 8.110 | host2-to-host1 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.936 to 14.144 s, request absent at destination |
| 14.433 | switch-b1 log | interface,info lo link up |
| 14.433 | switch-b1 log | interface,info mgmt link up |
| 14.433 | switch-b1 log | interface,info inter-pair link up |
| 14.433 | switch-b1 log | interface,info host1 link up |
| 19.165 | switch-b1 log | bridge,warning "bridge" peer link down |
| 21.424 | recovery | full lab state after reboot of switch-b1: fail |
| 22.967 | switch-b1 log | interface,info inter-pair link down |
| 22.969 | switch-b1 log | interface,info inter-pair link up |
| 22.974 | switch-b1 log | interface,info host1 link down |
| 22.976 | switch-b1 log | interface,info host1 link up |
| 27.535 | recovery | full lab state after reboot of switch-b1: pass |
| 43.535 | step | Reboot recovery |
| 46.535 | steps | last step ended |
| 48.253 | state | check after the steps: pass |
| 48.253 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.253 | state | All four switches run with spanning tree off. pass |
| 48.253 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.253 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.253 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.254 | streams | measurement ended; captures wait for final replies |
| 48.766 | stopped | captures and streams stopped |
| 48.796 | switch-a1 log | script,info networka reboot-b-primary end |
| 48.829 | switch-a2 log | script,info networka reboot-b-primary end |
| 48.871 | switch-b1 log | script,info networka reboot-b-primary end |
| 48.912 | switch-b2 log | script,info networka reboot-b-primary end |
| 48.917 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
