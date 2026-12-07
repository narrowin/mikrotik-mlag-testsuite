# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 135 at one ping every 100 ms | 13.935 to 14.144 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 137 at one ping every 100 ms | 13.96 to 14.168 s | fail |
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

- Uptime before dispatch was 238 s. The switch reported 10 s at +12.3437 s.
- Full lab state was pass at +19.6113 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.941 | test | reboot-a-primary started in lab two-pair |
| -1.396 | state | lab state before the test, try 1: pass |
| -1.357 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.326 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.285 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.240 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.235 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.110 | state | All four switches run with spanning tree off. pass |
| -0.110 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.110 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.832 | quiet window | clean |
| 3.832 | step | Baseline |
| 7.833 | step | Reboot switch-a1 |
| 7.906 | reboot | dispatching the reboot to switch-a1 |
| 7.943 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 7.943 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.944 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 7.945 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.949 | reboot | switch-a1 command returned: accepted |
| 8.113 | host2-to-host1 | 137 pings lost at one ping every 100 ms, traffic stopped for 13.96 to 14.168 s, request absent at destination |
| 8.114 | host1-to-host2 | 135 pings lost at one ping every 100 ms, traffic stopped for 13.935 to 14.144 s, request absent at destination |
| 14.398 | switch-a1 log | interface,info lo link up |
| 14.398 | switch-a1 log | interface,info mgmt link up |
| 14.398 | switch-a1 log | interface,info inter-pair link up |
| 14.398 | switch-a1 log | interface,info host2 link up |
| 19.137 | switch-a1 log | bridge,warning "bridge" peer link down |
| 21.393 | recovery | full lab state after reboot of switch-a1: fail |
| 22.950 | switch-a1 log | interface,info inter-pair link down |
| 22.951 | switch-a1 log | interface,info inter-pair link up |
| 22.956 | switch-a1 log | interface,info host2 link down |
| 22.958 | switch-a1 log | interface,info host2 link up |
| 27.517 | recovery | full lab state after reboot of switch-a1: pass |
| 43.517 | step | Reboot recovery |
| 46.518 | steps | last step ended |
| 48.271 | state | check after the steps: pass |
| 48.271 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.271 | state | All four switches run with spanning tree off. pass |
| 48.271 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.271 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.271 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.271 | streams | measurement ended; captures wait for final replies |
| 48.783 | stopped | captures and streams stopped |
| 48.822 | switch-a1 log | script,info networka reboot-a-primary end |
| 48.850 | switch-a2 log | script,info networka reboot-a-primary end |
| 48.894 | switch-b1 log | script,info networka reboot-a-primary end |
| 48.933 | switch-b2 log | script,info networka reboot-a-primary end |
| 48.939 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
